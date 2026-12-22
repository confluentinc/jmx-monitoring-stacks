#!/usr/bin/env bash
# Create KIP-714 client-metrics subscriptions (prefix match, 30s push).
# Run inside a broker container or anywhere kafka-client-metrics is on PATH.
set -euo pipefail
BOOTSTRAP="${BOOTSTRAP:-kafka1:29092}"
INTERVAL_MS="${INTERVAL_MS:-30000}"

subscribe() {
  kafka-client-metrics --bootstrap-server "$BOOTSTRAP" --alter \
    --name "$1" --metrics "$2" --interval "$INTERVAL_MS"
}

subscribe consumer-lag        "org.apache.kafka.consumer.fetch.manager.records.lag"
subscribe producer-batch      "org.apache.kafka.producer.batch.size"
subscribe producer-latency    "org.apache.kafka.producer.request.latency"
subscribe consumer-latency    "org.apache.kafka.consumer.node.request.latency"

kafka-client-metrics --bootstrap-server "$BOOTSTRAP" --list
