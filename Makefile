.PHONY: gen-proto clean test deps verify

# Generate Protocol Buffer code (Go and Python)
gen-proto:
	@echo "Generating Protocol Buffer code..."
	@chmod +x scripts/gen-proto.sh
	@./scripts/gen-proto.sh

# Clean generated files
clean:
	@echo "Cleaning generated files..."
	@rm -rf pkg/pb
	@rm -rf python/pb

# Run tests (if any)
test:
	@go test ./...

# Install dependencies
deps:
	@go mod download
	@go mod tidy

# Verify code generation
verify: gen-proto
	@echo "Verifying generated code..."
	@go build ./...

