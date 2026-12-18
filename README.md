# Pulso · Plataforma de datos: Infraestructura base e ingesta real-time (Pre-entregas 1 y 2)

Infraestructura como código para el entorno **dev** de la plataforma de datos de Pulso
(e-commerce ficticio). Corre contra **LocalStack**: no necesitás cuenta de AWS.

- **Pre-entrega 1:** red privada, buckets del data lake, roles IAM y state remoto con locking.
- **Pre-entrega 2:** ingesta real-time con Kinesis Data Streams y Firehose hacia la capa bronze.

## Qué crea

| Módulo | Recursos |
|---|---|
| `bootstrap/` | Bucket del state remoto (versionado, cifrado SSE, sin acceso público, `prevent_destroy`) y **tabla DynamoDB de locking** (`aws_dynamodb_table`, clave `LockID`, `prevent_destroy`). 5 recursos |
| `modules/network` | VPC de datos, 2 subredes privadas en AZ distintas, tabla de ruteo privada, **Gateway Endpoint de S3** con política acotada a los buckets del proyecto |
| `modules/s3_data_lake` | Buckets `bronze`, `silver` y `gold` con cifrado, bloqueo de acceso público y versionado configurable |
| `modules/identity` | Rol de **procesamiento** (Lambda / Flink) con acceso solo a `silver/eventos/*` y rol de **auditoría** de solo lectura, asumible únicamente por un principal concreto |
| `modules/kinesis` | Stream de Kinesis (`PROVISIONED`, 2 shards, cifrado KMS), clave KMS, delivery stream de Firehose hacia `bronze/ingesta/`, rol IAM de Firehose, log group y 2 alarmas de CloudWatch |

El entorno `dev` crea **35 recursos** (25 de la base y 10 de ingesta).

## Estructura del repositorio

```
.
├── docker-compose.yml
├── bootstrap/              # bucket y tabla de locking del state remoto
├── modules/
│   ├── network/
│   ├── s3_data_lake/
│   ├── identity/
│   └── kinesis/            # stream, Firehose, KMS, IAM y alarmas
├── environments/dev/       # llama a los módulos y configura el backend
├── scripts/producer/       # productor Python (Boto3) para la prueba de ingesta
├── PLAN_OUTPUT.md          # salida de bootstrap, plan, apply, describe-vpc-endpoints y describe-table
└── README.md
```

## Requisitos

- Docker Desktop (o Docker Engine) en ejecución, con al menos 8 GB de RAM
- Terraform **>= 1.11**
- Python **>= 3.10**, `terraform-local` (`pip install terraform-local`), que provee el comando `tflocal`, y `boto3` (`pip install boto3`) para el productor
- AWS CLI v2 (para verificar)
- Cuenta gratuita de LocalStack (plan Hobby) y su Auth Token

> Usá siempre `tflocal` en lugar de `terraform`: es Terraform estándar redirigido
> a LocalStack. Así evitás apuntar a AWS real por error. Las versiones recientes
> muestran un aviso de que `tflocal` está obsoleto en favor de `lstk`; es solo un
> aviso y el comando sigue funcionando.

## Cómo levantarlo

### 1. LocalStack

El token se guarda **solo en una variable de entorno**; nunca en un archivo del repositorio.

**Linux / macOS / Git Bash:**
```bash
export LOCALSTACK_AUTH_TOKEN=ls-xxxx
docker compose up -d
curl -s localhost:4566/_localstack/health   # s3, iam, ec2, sts, dynamodb, kinesis, firehose deben figurar como "available" o "running"
```

**PowerShell:**
```powershell
$env:LOCALSTACK_AUTH_TOKEN="ls-xxxx"
docker compose up -d
Invoke-RestMethod http://localhost:4566/_localstack/health
```

Esperá a que el contenedor de LocalStack pase a `healthy` (`docker compose ps`).

### 2. Bucket y tabla del state (`bootstrap/`, state local, una sola vez)

> **Por qué existe `bootstrap/`:** Terraform necesita el bucket y la tabla de locking
> antes de poder usar un backend remoto, pero esos recursos no pueden guardarse en un
> backend que todavía no existe (el huevo y la gallina). Por eso `bootstrap/` usa state
> **local** y crea ambos recursos una única vez; después, `environments/dev` los usa como
> backend. El orden es siempre: `bootstrap` → `tflocal init` en `environments/dev`.

```bash
cd bootstrap
tflocal init
tflocal apply        # Plan: 5 to add (bucket, versionado, cifrado, bloqueo público, tabla DynamoDB)
```

### 3. Entorno dev (state remoto en S3 con locking en DynamoDB)

```bash
cd ../environments/dev
tflocal init
tflocal validate
tflocal plan -out=dev.tfplan     # Plan: 35 to add, 0 to change, 0 to destroy
tflocal apply dev.tfplan
tflocal output
```

Opcional: `tflint` para validar la calidad del HCL.

> **Locking:** el backend usa `dynamodb_table` (tabla creada por `bootstrap/`) porque el
> enunciado exige locking con DynamoDB. Terraform >= 1.11 muestra un aviso de deprecación
> (la alternativa nativa es `use_lockfile`); es solo un aviso y el locking funciona.

## Verificación

Credenciales falsas (LocalStack no las valida, pero el AWS CLI las exige):

**Bash:**
```bash
export AWS_ACCESS_KEY_ID=test AWS_SECRET_ACCESS_KEY=test AWS_DEFAULT_REGION=us-east-1
alias awsls='aws --endpoint-url=http://localhost:4566'
```

**PowerShell:**
```powershell
$env:AWS_ACCESS_KEY_ID="test"; $env:AWS_SECRET_ACCESS_KEY="test"; $env:AWS_DEFAULT_REGION="us-east-1"
function awsls { aws --endpoint-url=http://localhost:4566 @args }
```

Comprobaciones:

```bash
# Buckets: tfstate + bronze/silver/gold
awsls s3 ls

# State remoto guardado
awsls s3 ls s3://pulso-tfstate-dev --recursive        # dev/plataforma/terraform.tfstate

# Cifrado del bucket de state
awsls s3api get-bucket-encryption --bucket pulso-tfstate-dev

# Tabla de locking (creada por IaC)
awsls dynamodb describe-table --table-name pulso-tflock-dev --query 'Table.{Nombre:TableName,Clave:KeySchema,Estado:TableStatus}'

# Gateway Endpoint de S3 asociado a las rutas privadas
awsls ec2 describe-vpc-endpoints --query 'VpcEndpoints[].{Tipo:VpcEndpointType,Servicio:ServiceName,Rutas:RouteTableIds}'

# Política del endpoint: solo los buckets del proyecto
awsls ec2 describe-vpc-endpoints --query "VpcEndpoints[?State=='available'].PolicyDocument" --output text

# Sin acceso desde internet: no debe haber Internet Gateway (resultado: [])
awsls ec2 describe-internet-gateways --query 'InternetGateways[].InternetGatewayId'

# Roles IAM y trust policy del rol de auditoría (debe nombrar al usuario auditor, no :root)
awsls iam list-roles --query 'Roles[].RoleName'
awsls iam get-role --role-name pulso-dev-rol-auditoria --query 'Role.AssumeRolePolicyDocument'

# Ingesta (Pre-entrega 2)
awsls kinesis describe-stream-summary --stream-name pulso-dev-ingesta
awsls firehose describe-delivery-stream --delivery-stream-name pulso-dev-ingesta-bronze
awsls cloudwatch describe-alarms --query 'MetricAlarms[].{Nombre:AlarmName,Estado:StateValue}'
```

Resultado esperado: el endpoint de S3 es de tipo `Gateway`, apunta a
`com.amazonaws.us-east-1.s3` y está asociado a la tabla de ruteo de las dos
subredes privadas; el stream tiene 2 shards, modo `PROVISIONED` y cifrado `KMS`.

## Outputs

| Output | Uso |
|---|---|
| `vpc_id`, `private_subnet_ids` | Inputs de la próxima pre-entrega |
| `s3_endpoint_id` | Verificar el Gateway Endpoint |
| `procesamiento_role_arn`, `auditoria_role_arn` | Roles para Lambda/Flink y para auditoría |
| `bucket_arns` | Buckets bronze, silver y gold |
| `kinesis_stream_name` | Nombre del stream que usan los productores |
| `firehose_name` | Delivery stream de Firehose hacia bronze |
| `firehose_role_arn` | Rol que asume Firehose |

## Seguridad

- Subredes privadas **sin Internet Gateway ni NAT**: no hay acceso directo desde internet.
- El tráfico a S3 sale por el Gateway Endpoint, dentro de la red de AWS (sin costo de NAT y con baja latencia).
- **Política del Gateway Endpoint acotada:** solo permite acceder a los buckets del proyecto
  (`bronze`, `silver`, `gold`). Cualquier otro bucket queda bloqueado desde la VPC. Si se
  añaden buckets que deban usarse desde la VPC, hay que incluirlos en `allowed_bucket_arns`.
- Ninguna política usa `Action: "*"`. El rol de procesamiento tiene únicamente
  `s3:ListBucket`, `s3:GetObject` y `s3:PutObject` sobre `silver/eventos/*`.
- **Rol de auditoría:** de solo lectura y con una policy propia (no la managed `SecurityAudit`).
  Su trust policy nombra a un principal concreto (`pulso-dev-auditor`); el módulo rechaza
  `:root`. `Resource: "*"` aparece únicamente en el bloque `DescribirRed`, porque las
  acciones `ec2:Describe*` no admiten restricción por recurso; los buckets y roles se acotan
  a los del proyecto. En AWS real se recomienda además exigir MFA en la trust policy.
- State remoto cifrado (SSE), versionado, sin acceso público y con locking en DynamoDB.
- El stream de Kinesis está cifrado con una clave KMS propia, con rotación automática.
- El rol de Firehose solo puede leer de **ese** stream, descifrar con **esa** clave,
  escribir bajo `ingesta/` e `ingesta-errores/` del bucket bronze y registrar logs en
  **su** log group. No usa `Action: "*"` ni `Resource: "*"`.
- El token de LocalStack nunca se versiona. Las credenciales `test` del backend son
  falsas y solo sirven para LocalStack.

## Reutilizar para otro entorno (prod)

1. Copiar `environments/dev` a `environments/prod`.
2. Cambiar `environment`, `vpc_cidr` y los nombres en las variables.
3. Cambiar `bucket`, `key` y `dynamodb_table` en `backend.tf`
   (el bloque `backend` no admite variables).
4. Ejecutar `bootstrap` con los nombres de prod (`state_bucket` y `lock_table`).
5. En `main.tf`, indicar el principal de auditoría de prod en `audit_trusted_principal_arns`
   (en AWS real, el ARN de un rol de SSO o de un usuario del equipo).
6. En AWS real, borrar del `backend.tf` y de los `provider` las líneas marcadas como "solo para LocalStack".

## Evidencia (Pre-entrega 1)

`PLAN_OUTPUT.md` contiene, ejecutadas contra LocalStack **desde un entorno vacío**:
el `apply` de `bootstrap` (bucket y tabla de locking por IaC), el `plan` y el `apply`
de `environments/dev` (35 recursos), el `describe-vpc-endpoints` donde se ve el Gateway
Endpoint de S3 y el `describe-table` de la tabla de locking.

> **Nota (LocalStack):** un segundo `tflocal plan` puede mostrar un cambio en `policy` del
> Gateway Endpoint que solo añade `Version = "2012-10-17"`. LocalStack guarda la política sin
> ese campo; los `Statement` coinciden. En AWS real no ocurre. No se usa `ignore_changes`
> para no perder la detección de cambios manuales sobre un control de seguridad.

---

## Pre-entrega 2: ingesta real-time (Kinesis + Firehose)

### Arquitectura

```
Productor (Python / Boto3)
        │  put_records (PartitionKey = user_id)
        ▼
Kinesis Data Stream  pulso-dev-ingesta   (PROVISIONED, 2 shards, KMS)
        │
        ▼
Kinesis Data Firehose  pulso-dev-ingesta-bronze   (buffer 5 MB / 60 s)
        │
        ▼
S3  pulso-dev-bronze/ingesta/year=YYYY/month=MM/day=DD/hour=HH/
```

### Qué crea el módulo `modules/kinesis`

| Recurso | Detalle |
|---|---|
| `aws_kinesis_stream` | Modo `PROVISIONED`, 2 shards, retención 24 h, cifrado `KMS` y métricas por shard habilitadas |
| `aws_kms_key` + `aws_kms_alias` | Clave propia con rotación automática para cifrar el stream |
| `aws_kinesis_firehose_delivery_stream` | Origen: el stream de Kinesis. Destino S3 (`extended_s3`) en `pulso-dev-bronze`. Buffer: 5 MB / 60 s |
| `aws_iam_role` + `aws_iam_role_policy` | Rol de Firehose con permisos mínimos (ver Seguridad) |
| `aws_cloudwatch_log_group` + `aws_cloudwatch_log_stream` | Logs de entrega de Firehose |
| 2 × `aws_cloudwatch_metric_alarm` | `WriteProvisionedThroughputExceeded` y `ReadProvisionedThroughputExceeded` |

### Decisiones de diseño

- **Dimensionamiento de shards:** para un throughput hipotético de 2 MB/s de entrada y
  1 MB/s por shard, hacen falta `2 / 1 = 2` shards. El módulo valida que `shard_count` sea al menos 2.
- **Destino `extended_s3`:** es el destino S3 que admite prefijos dinámicos
  (`!{timestamp:yyyy}`), buffering y logging. Como el prefijo usa expresiones, se define
  también `error_output_prefix` (`ingesta-errores/`), fuera de `ingesta/` para no mezclar errores con datos.
- **Buffer agresivo para desarrollo:** `size = 5` MB e `interval = 60` s. Con un buffer
  grande y poco tráfico, los archivos tardarían mucho en aparecer en S3.
- **Una línea por evento:** el productor añade un salto de línea a cada registro, porque
  Firehose concatena los registros en un mismo archivo.
- **Cliente Boto3 centralizado:** `scripts/producer/aws_client.py` crea todos los clientes
  con `endpoint_url="http://localhost:4566"`, para no repetirlo en cada script ni
  conectarse a AWS real por error.
- **Alarmas:** LocalStack no genera las métricas de throughput de Kinesis, por lo que las
  alarmas quedan en estado `INSUFFICIENT_DATA`. En AWS real se activarían con tráfico real.

### Prueba de ingesta

**1. Evento de prueba con el AWS CLI** (el dato es `{"event":"test"}` en base64):

```powershell
aws --endpoint-url=http://localhost:4566 kinesis put-record --stream-name pulso-dev-ingesta --partition-key user-123 --data "eyJldmVudCI6InRlc3QifQ=="
```

Respuesta:

```json
{
    "ShardId": "shardId-000000000001",
    "SequenceNumber": "49680986845707423377420454651179660348076457596714745874",
    "EncryptionType": "KMS"
}
```

**2. Productor en Python.** Envía 100 registros con `put_records`, usando un `user_id`
variable como `PartitionKey`:

```powershell
pip install -r scripts/producer/requirements.txt
cd scripts\producer
python producer.py --stream pulso-dev-ingesta
```

Distribución de los 100 registros por shard:

| ShardId | Registros | % |
|---|---|---|
| shardId-000000000000 | 58 | 58% |
| shardId-000000000001 | 42 | 42% |

El reparto es equilibrado: ningún shard concentra el tráfico, así que no hay hot shard.

**Contraste con una clave estática.** Con `--static-key`, el productor usa una
`PartitionKey` constante. Todos los registros caen en el mismo shard y la capacidad de
escritura queda limitada a 1 MB/s sin importar cuántos shards existan:

| ShardId | Registros | % |
|---|---|---|
| shardId-000000000001 | 100 | 100% |

**3. Archivos entregados por Firehose en S3.** Tras esperar el buffer de 60 segundos:

```powershell
aws --endpoint-url=http://localhost:4566 s3 ls s3://pulso-dev-bronze/ingesta/ --recursive
```

```
2026-12-10 11:11:47       9756 ingesta/year=!{timestamp:yyyy}/month=!{timestamp:MM}/day=!{timestamp:dd}/hour=!{timestamp:HH}/2026/12/10/10/pulso-dev-ingesta-bronze-2026-12-10-10-11-47-51df5d75-2ced-409c-bbd2-381250342c80
2026-12-10 11:11:47       6501 ingesta/year=!{timestamp:yyyy}/month=!{timestamp:MM}/day=!{timestamp:dd}/hour=!{timestamp:HH}/2026/12/10/10/pulso-dev-ingesta-bronze-2026-12-10-10-11-47-8e8ddc19-ef2b-417f-894b-54eaac291e30
2026-12-10 11:11:54       6959 ingesta/year=!{timestamp:yyyy}/month=!{timestamp:MM}/day=!{timestamp:dd}/hour=!{timestamp:HH}/2026/12/10/10/pulso-dev-ingesta-bronze-2026-12-10-10-11-54-d3ad0ccb-a9b5-4a88-945a-e90826c34a57
2026-12-10 11:11:54       9236 ingesta/year=!{timestamp:yyyy}/month=!{timestamp:MM}/day=!{timestamp:dd}/hour=!{timestamp:HH}/2026/12/10/10/pulso-dev-ingesta-bronze-2026-12-10-10-11-54-d5564264-5dc9-4590-8cfc-cf105e5435ec
```

**Nota sobre el prefijo:** el módulo configura el prefijo dinámico
`ingesta/year=!{timestamp:yyyy}/month=!{timestamp:MM}/day=!{timestamp:dd}/hour=!{timestamp:HH}/`.
LocalStack no evalúa esas expresiones: las guarda como texto literal y añade su propia
partición `YYYY/MM/DD/HH`. En AWS real las claves serían del tipo
`ingesta/year=2026/month=12/day=10/hour=10/...`. Lo que se comprueba aquí es que Firehose
entrega los datos del stream en `ingesta/` del bucket bronze.

---

## Reiniciar el entorno

LocalStack (plan Hobby) **no persiste datos**: al apagar el equipo o reiniciar el
contenedor se pierden los recursos. El código no se pierde. Para reconstruir:

```powershell
# 1. Abrir Docker Desktop y esperar a "Engine running"
cd <ruta-al-repositorio>

# 2. Variables de la terminal
$env:LOCALSTACK_AUTH_TOKEN="ls-xxxx"
$env:AWS_ACCESS_KEY_ID="test"
$env:AWS_SECRET_ACCESS_KEY="test"
$env:AWS_DEFAULT_REGION="us-east-1"
$ep="http://localhost:4566"

# 3. LocalStack
docker compose up -d

# 4. State remoto (el state local de bootstrap quedó desactualizado: se borra)
cd bootstrap
Remove-Item terraform.tfstate, terraform.tfstate.backup -ErrorAction SilentlyContinue
tflocal init
tflocal apply -auto-approve

# 5. Infraestructura completa
cd ..\environments\dev
tflocal init -reconfigure
tflocal apply -auto-approve
```

## Limpieza

```bash
cd environments/dev && tflocal destroy
cd ../../ && docker compose down
```

El bucket y la tabla del state tienen `prevent_destroy`: se borran a mano si
realmente querés eliminarlos.

## Problemas frecuentes

| Síntoma | Causa y solución |
|---|---|
| `port is already allocated` o `Only one usage of each socket address` | Otro LocalStack ocupa el puerto 4566. Ejecutá `docker compose down` en el otro proyecto y volvé a levantar. |
| `failed to connect to the docker API ... dockerDesktopLinuxEngine` | Docker Desktop no está en ejecución. Abrilo y esperá a "Engine running". |
| `Providers override file ... already exists - please delete it first` | Un comando de `tflocal` se interrumpió y dejó `localstack_providers_override.tf`. Borralo (está en `.gitignore`) y repetí. No interrumpas `tflocal` con `Ctrl+C`. |
| `curl` falla o muestra un error raro en PowerShell | En PowerShell `curl` es un alias. Usá `Invoke-RestMethod` o `curl.exe`. |
| LocalStack no arranca | Revisá que `LOCALSTACK_AUTH_TOKEN` esté definido en esa misma terminal: `docker compose logs localstack`. |
| `NoSuchBucket` o error de backend en `init` | Falta correr `bootstrap` (o LocalStack se reinició). Corré `bootstrap` y luego `tflocal init -reconfigure`. |
| `Backend configuration changed` en `init` | Cambió la configuración del backend o LocalStack se reinició. Con el bucket y la tabla ya creados, ejecutá `tflocal init -reconfigure`. |
| `ResourceInUseException` en `bootstrap` | La tabla de locking ya existe (por ejemplo, se creó a mano). Reiniciá LocalStack o borrala con `aws dynamodb delete-table`. |
| `ResourceNotFoundException` al consultar el stream | El stream no existe: el módulo `kinesis` no está aplicado o LocalStack se reinició. Ejecutá `tflocal apply` en `environments/dev`. |
| `s3 ls s3://pulso-dev-bronze/ingesta/` no muestra nada | Firehose espera hasta 60 s (buffer). Esperá un par de minutos y repetí. |
| El boto3 intenta conectarse a AWS real | El cliente se creó sin `endpoint_url`. Usá siempre `aws_client.get_client()`. |
| Aviso de que `tflocal` está obsoleto | Es solo un aviso; el comando funciona. |
| Aviso `Deprecated Parameter` por `dynamodb_table` | Aparece con Terraform >= 1.11. Es solo un aviso; el locking funciona. |
| Un segundo `plan` propone cambiar `policy` del endpoint | Diferencia del campo `Version` en LocalStack (ver nota en Evidencia). No hace falta aplicarlo. |
| `plan` dice `No changes` y querés regenerar la evidencia | Ejecutá `tflocal destroy` y repetí plan y apply. |