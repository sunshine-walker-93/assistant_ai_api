# Assistant AI API

This repository contains the Protocol Buffer definitions and generated code (Go and Python) for the Assistant AI service gRPC API.

## Structure

```
.
├── proto/              # Protocol Buffer definition files
│   └── ai/v1/         # AI service API definitions
├── pkg/               # Generated Go code
│   └── pb/            # Protocol Buffer generated code
├── python/            # Generated Python code
│   └── pb/            # Python Protocol Buffer generated code
├── scripts/           # Build scripts
└── go.mod             # Go module definition
```

## Prerequisites

- Go 1.25.0 or later (for Go code generation)
- Python 3.11+ (for Python code generation)
- `protoc` (Protocol Buffer compiler)
- `protoc-gen-go` plugin
- `protoc-gen-go-grpc` plugin
- `grpcio` and `grpcio-tools` (for Python code generation)

### Install Go plugins:
```bash
go install google.golang.org/protobuf/cmd/protoc-gen-go@latest
go install google.golang.org/grpc/cmd/protoc-gen-go-grpc@latest
```

### Install Python tools:
```bash
pip install grpcio grpcio-tools
```

## Generating Code

Run the generation script:
```bash
make gen-proto
```

Or manually:
```bash
./scripts/gen-proto.sh
```

This will generate:
- Go code in `pkg/pb/`
- Python code in `python/pb/`

## Usage

### Go

Other Go services can import this module:

```go
import (
    aipb "github.com/sunshine-walker-93/assistant_ai_api/pkg/pb/ai/v1"
)
```

Add to your `go.mod`:
```bash
go get github.com/sunshine-walker-93/assistant_ai_api@latest
```

### Python

Python services can use the generated code:

```python
import sys
sys.path.insert(0, '/path/to/assistant_ai_api/python')

from pb.ai.v1 import ai_pb2
from pb.ai.v1 import ai_pb2_grpc
```

Or install as a package:
```bash
pip install -e /path/to/assistant_ai_api/python
```

## API Definitions

### AI Service (`ai.v1.AIService`)

- `Process` - Unified entry point for processing user requests
- `ProcessStream` - Stream response support for real-time interactions
- `ListAgents` - List all available agents

See `proto/ai/v1/ai.proto` for detailed message definitions.

## Versioning

This module follows semantic versioning. Tag releases appropriately:
```bash
git tag v1.0.0
git push origin v1.0.0
```

