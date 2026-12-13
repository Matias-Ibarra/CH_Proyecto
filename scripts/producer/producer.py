#!/usr/bin/env python3
"""Productor simulado para Kinesis.

Envia N eventos con put_records usando una PartitionKey VARIABLE (user_id) y
cuenta cuantos registros recibio cada shard, para comprobar que no hay hot shards.

Uso:
    python producer.py --stream pulso-dev-ingesta
    python producer.py --stream pulso-dev-ingesta --static-key   # demo de hot shard (MAL)
"""
import argparse
import json
import random
import uuid
from collections import Counter
from datetime import datetime, timezone

from aws_client import get_client

EVENT_TYPES = ["page_view", "add_to_cart", "purchase", "search", "login"]
MAX_BATCH = 500  # limite de put_records por llamada


def build_event(user_id: str) -> dict:
    return {
        "event_id": str(uuid.uuid4()),
        "user_id": user_id,
        "event_type": random.choice(EVENT_TYPES),
        "amount": round(random.uniform(5, 500), 2),
        "ts": datetime.now(timezone.utc).isoformat(),
    }


def build_records(total: int, static_key: bool) -> list[dict]:
    records = []
    for _ in range(total):
        user_id = f"user-{random.randint(1, 5000)}"
        event = build_event(user_id)
        records.append(
            {
                # El "\n" separa los eventos al concatenarlos Firehose en un mismo archivo
                "Data": (json.dumps(event) + "\n").encode("utf-8"),
                # Clave variable = reparto uniforme. Clave constante = TODO al mismo shard.
                "PartitionKey": "user_event" if static_key else user_id,
            }
        )
    return records


def main() -> None:
    parser = argparse.ArgumentParser(description="Productor simulado de Kinesis")
    parser.add_argument("--stream", default="pulso-dev-ingesta", help="Nombre del stream")
    parser.add_argument("--records", type=int, default=100, help="Cantidad de registros")
    parser.add_argument("--static-key", action="store_true",
                        help="Usa una PartitionKey constante (para demostrar un hot shard)")
    args = parser.parse_args()

    kinesis = get_client("kinesis")
    records = build_records(args.records, args.static_key)

    per_shard: Counter = Counter()
    failed = 0
    for i in range(0, len(records), MAX_BATCH):
        resp = kinesis.put_records(StreamName=args.stream, Records=records[i:i + MAX_BATCH])
        failed += resp["FailedRecordCount"]
        for r in resp["Records"]:
            if "ShardId" in r:
                per_shard[r["ShardId"]] += 1

    ok = sum(per_shard.values())
    modo = "PartitionKey CONSTANTE" if args.static_key else "PartitionKey variable (user_id)"
    print(f"Stream: {args.stream} | {modo}")
    print(f"Enviados: {len(records)} | OK: {ok} | Fallidos: {failed}\n")
    print("| ShardId | Registros | % |")
    print("|---|---|---|")
    for shard_id, count in sorted(per_shard.items()):
        print(f"| {shard_id} | {count} | {count / ok * 100:.0f}% |")


if __name__ == "__main__":
    main()
