#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}" )/.." && pwd)"
cd "$ROOT_DIR"

PROTO_FILES=$(find proto -name '*.proto' -print)
if [[ -z "$PROTO_FILES" ]]; then
  echo "No proto files found"
  exit 0
fi

# Generate Go code
echo "Generating Go Protocol Buffer code..."
protoc \
  -I proto \
  --go_out=. --go_opt=module=github.com/sunshine-walker-93/assistant_ai_api \
  --go-grpc_out=. --go-grpc_opt=module=github.com/sunshine-walker-93/assistant_ai_api \
  $PROTO_FILES

# Generate Python code
echo "Generating Python Protocol Buffer code..."
mkdir -p python/pb

# Use python -m grpc_tools.protoc instead of direct protoc for Python
python3 -m grpc_tools.protoc \
  -I proto \
  --python_out=python/pb \
  --grpc_python_out=python/pb \
  $PROTO_FILES

# Create __init__.py files for Python package structure
mkdir -p python/pb/ai
mkdir -p python/pb/ai/v1
touch python/pb/__init__.py
touch python/pb/ai/__init__.py
touch python/pb/ai/v1/__init__.py

# Fix import paths in generated grpc files (common issue)
find python/pb -name "*_pb2_grpc.py" -exec sed -i '' 's/^from ai\.v1 import/from pb.ai.v1 import/g' {} \; 2>/dev/null || \
find python/pb -name "*_pb2_grpc.py" -exec sed -i 's/^from ai\.v1 import/from pb.ai.v1 import/g' {} \; 2>/dev/null || true

echo "Protocol Buffer code generation completed!"

