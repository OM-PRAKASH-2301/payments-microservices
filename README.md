# payments-microservices

A payments platform built in Go as a set of cooperating microservices — designed to
demonstrate production distributed-systems patterns: gRPC service contracts, Kafka
event streaming, idempotency, the outbox pattern, and saga-based distributed
transactions.

> **Status:** 🚧 Early development. Building incrementally, one service at a time.
> Currently scaffolding the repo and the **Wallet** service.

## Services

| Service | Responsibility | Owns |
|---------|----------------|------|
| **Wallet**  | User balances + double-entry ledger (credit / debit) | `wallets`, `ledger` |
| **Payment** | Processes payments, enforces idempotency, calls Wallet | `payments`, `outbox` |
| **Order**   | Orchestrates an order → payment flow | `orders` |

## Architecture (target)

```
           ┌──────────────┐
  client ─▶│ Order Service│
           └──────┬───────┘
                  │ gRPC
                  ▼
           ┌──────────────┐   Kafka events   ┌───────────────┐
           │Payment Service│ ───────────────▶ │  consumers    │
           └──────┬───────┘ (PaymentCompleted) └───────────────┘
             gRPC │
                  ▼
           ┌──────────────┐
           │Wallet Service│
           └──────────────┘
```

**Patterns showcased:** idempotency · outbox · saga / compensation · database-per-service.
**Money is handled as integer minor units (cents) — never floats.**

## Repository layout

```
proto/                # gRPC service contracts (.proto) + generated code
cmd/
  wallet/  payment/  order/   # service entry points (main.go)
internal/
  wallet/  payment/  order/   # per-service domain logic
  platform/                   # shared: db, kafka, config helpers
deploy/                       # Dockerfiles, compose, k8s manifests
```

## Tooling

Code generation uses `protoc` with `protoc-gen-go` + `protoc-gen-go-grpc`:

```bash
make proto    # regenerate Go/gRPC code from proto/
make build    # go build ./...
make test     # go test -race ./...
```

## Roadmap

- [ ] Phase 0 — repo scaffold
- [ ] Phase 1 — Wallet service (gRPC + Postgres ledger)
- [ ] Phase 2 — Payment service (gRPC → Wallet, idempotency via Redis)
- [ ] Phase 3 — Order service (orchestration)
- [ ] Phase 4 — Kafka events + outbox pattern
- [ ] Phase 5 — Saga + compensation (failure handling / refunds)
- [ ] Phase 6 — Redis caching + rate limiting
- [ ] Phase 7 — Docker + docker-compose
- [ ] Phase 8 — Kubernetes manifests
- [ ] Phase 9 — CI/CD + observability
- [ ] Phase 10 — Docs, diagrams, writeup

## License

MIT — see [LICENSE](LICENSE).
