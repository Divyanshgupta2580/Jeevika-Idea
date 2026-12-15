# Personal Privacy Node

## Retired prototype

The standalone experiment used local Aya generation and nomic embeddings with SQLite, LanceDB and Ladybug. Its runner and dependency lockfile were retired because the dependency chain requires an affected version of `orjson` and the deployed application has no consumer of the runner.

## Verification and remaining acceptance criteria

Local remember/recall succeeded on synthetic input; docs/benchmarks/privacy-node.json records actual outcome. Python socket guard is not system-wide egress proof. E2EE sync, encrypted durable health store and UI connection remain pending.

All demo flows retain synthetic labels. See REQUIREMENTS.md for traceability, COMPLIANCE.md for controls and DEMO_SCRIPT.md for the tested journey. A screen is not evidence that the corresponding live clinical service is complete.
