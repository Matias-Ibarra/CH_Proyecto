# Pulso · Plataforma de datos: Infraestructura base (Pre-entrega 1)

Infraestructura como código para el entorno **dev** de la plataforma de datos de Pulso
(e-commerce ficticio). Corre contra **LocalStack**: no necesitás cuenta de AWS.

## Qué crea

| Módulo | Recursos |
|---|---|
| `bootstrap/` | Bucket del state remoto (versionado, cifrado SSE, sin acceso público, `prevent_destroy`) y tabla DynamoDB para el locking |
| `modules/network` | VPC de datos, 2 subredes privadas en AZ distintas, tabla de ruteo privada, **Gateway Endpoint de S3** |
| `modules/s3_data_lake` | Buckets `bronze`, `silver` y `gold` con cifrado, bloqueo de acceso público y versionado configurable |
| `modules/identity` | Rol de **procesamiento** (Lambda / Flink) con acceso solo a `silver/eventos/*` y rol de **auditoría** de solo lectura |

## Estructura del repositorio

```
.
├── docker-compose.yml
├── bootstrap/              # bucket y tabla de locking del state remoto
├── modules/
│   ├── network/
│   ├── s3_data_lake/
│   └── identity/
├── environments/dev/       # llama a los módulos y configura el backend
├── PLAN_OUTPUT.md          # salida de plan, apply y describe-vpc-endpoints
└── README.md
```

## Requisitos

- Docker Desktop (o Docker Engine) en ejecución, con al menos 8 GB de RAM
- Terraform **>= 1.5**
- Python **>= 3.10** y `terraform-local` (`pip install terraform-local`), que provee el comando `tflocal`
- AWS CLI v2 (para verificar)
- Cuenta gratuita de LocalStack (plan Hobby) y su Auth Token

> Usá siempre `tflocal` en lugar de `terraform`: es Terraform estándar redirigido
> a LocalStack. Así evitás apuntar a AWS real por error.

## Cómo levantarlo

### 1. LocalStack

El token se guarda **solo en una variable de entorno**; nunca en un archivo del repositorio.

**Linux / macOS / Git Bash:**
```bash
export LOCALSTACK_AUTH_TOKEN=ls-xxxx
docker compose up -d
curl -s localhost:4566/_localstack/health   # s3, iam, ec2, sts, dynamodb deben figurar como "available" o "running"
```

**PowerShell:**
```powershell
$env:LOCALSTACK_AUTH_TOKEN="ls-xxxx"
docker compose up -d
Invoke-RestMethod http://localhost:4566/_localstack/health
```

Esperá a que el contenedor de LocalStack pase a `healthy` (`docker compose ps`).

### 2. Bucket y tabla del state (state local, una sola vez)

```bash
cd bootstrap
tflocal init
tflocal apply
```

### 3. Entorno dev (state remoto en S3 con locking en DynamoDB)

```bash
cd ../environments/dev
tflocal init
tflocal validate
tflocal plan -out=dev.tfplan     # esperado: Plan: 23 to add, 0 to change, 0 to destroy
tflocal apply dev.tfplan
tflocal output
```

Opcional: `tflint` para validar la calidad del HCL.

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

# Tabla de locking
awsls dynamodb list-tables                            # pulso-tflock-dev

# Gateway Endpoint de S3 asociado a las rutas privadas
awsls ec2 describe-vpc-endpoints --query 'VpcEndpoints[].{Tipo:VpcEndpointType,Servicio:ServiceName,Rutas:RouteTableIds}'

# Sin acceso desde internet: no debe haber Internet Gateway (resultado: [])
awsls ec2 describe-internet-gateways --query 'InternetGateways[].InternetGatewayId'

# Roles IAM
awsls iam list-roles --query 'Roles[].RoleName'
```

Resultado esperado: el endpoint es de tipo `Gateway`, apunta a
`com.amazonaws.us-east-1.s3` y está asociado a la tabla de ruteo de las dos
subredes privadas.

## Outputs

| Output | Uso |
|---|---|
| `vpc_id`, `private_subnet_ids` | Inputs de la próxima pre-entrega |
| `s3_endpoint_id` | Verificar el Gateway Endpoint |
| `procesamiento_role_arn`, `auditoria_role_arn` | Roles para Lambda/Flink y para auditoría |
| `bucket_arns` | Buckets bronze, silver y gold |

## Seguridad

- Subredes privadas **sin Internet Gateway ni NAT**: no hay acceso directo desde internet.
- El tráfico a S3 sale por el Gateway Endpoint, dentro de la red de AWS (sin costo de NAT y con baja latencia).
- Ninguna política usa `Action: "*"`. El rol de procesamiento tiene únicamente
  `s3:ListBucket`, `s3:GetObject` y `s3:PutObject` sobre `silver/eventos/*`.
  `Resource: "*"` aparece solo en el rol de auditoría, porque las acciones
  `Describe`/`List` no admiten restricción por recurso.
- State remoto cifrado (SSE), versionado, sin acceso público y con locking en DynamoDB.
- El token de LocalStack nunca se versiona. Las credenciales `test` del backend son
  falsas y solo sirven para LocalStack.

## Reutilizar para otro entorno (prod)

1. Copiar `environments/dev` a `environments/prod`.
2. Cambiar `environment`, `vpc_cidr` y los nombres en las variables.
3. Cambiar `bucket`, `key` y `dynamodb_table` en `backend.tf`
   (el bloque `backend` no admite variables).
4. Ejecutar `bootstrap` con los nombres de prod.
5. En AWS real, borrar del `backend.tf` las líneas marcadas como "solo para LocalStack".

## Evidencia

`PLAN_OUTPUT.md` contiene la salida de `tflocal plan`, `tflocal apply` y
`aws ec2 describe-vpc-endpoints`, ejecutados contra LocalStack, donde se ve el
Gateway Endpoint de S3.

## Limpieza

```bash
cd environments/dev && tflocal destroy
cd ../../ && docker compose down
```

El bucket y la tabla del state tienen `prevent_destroy`: se borran a mano si
realmente querés eliminarlos.

> LocalStack Hobby no persiste datos entre reinicios del contenedor: si lo reiniciás,
> volvé a correr `bootstrap` y luego `tflocal init -reconfigure` en `environments/dev`.

## Problemas frecuentes

| Síntoma | Causa y solución |
|---|---|
| `port is already allocated` o `Only one usage of each socket address` | Otro LocalStack ocupa el puerto 4566. Ejecutá `docker compose down` en el otro proyecto y volvé a levantar. |
| `curl` falla o muestra un error raro en PowerShell | En PowerShell `curl` es un alias. Usá `Invoke-RestMethod` o `curl.exe`. |
| LocalStack no arranca | Revisá que `LOCALSTACK_AUTH_TOKEN` esté definido en esa misma terminal: `docker compose logs localstack`. |
| `NoSuchBucket` o error de backend en `init` | Falta correr `bootstrap` (o LocalStack se reinició). Corré `bootstrap` y luego `tflocal init -reconfigure`. |
| Aviso de deprecación por `dynamodb_table` | Aparece con Terraform >= 1.11. Es solo un aviso; el locking funciona. |
| `plan` dice `No changes` y querés regenerar la evidencia | Ejecutá `tflocal destroy` y repetí plan y apply. |
