"""Configuracion centralizada del cliente Boto3 para LocalStack.

Todos los scripts crean sus clientes con get_client(): asi el endpoint local
se define en un unico lugar y nunca se conectan a AWS real por error.
"""
import os

import boto3

ENDPOINT_URL = os.getenv("LOCALSTACK_ENDPOINT", "http://localhost:4566")
REGION = os.getenv("AWS_DEFAULT_REGION", "us-east-1")


def get_client(service: str):
    return boto3.client(
        service,
        endpoint_url=ENDPOINT_URL,
        region_name=REGION,
        aws_access_key_id="test",      # credenciales falsas: LocalStack no las valida
        aws_secret_access_key="test",
    )
