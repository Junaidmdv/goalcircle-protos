VERSION  := v1
SERVICES := user order payment notification

# generate one service
# make gen SERVICE=user

VERSION ?= v1

.PHONY: gen

# Usage: make gen SERVICE=team VERSION=v1
gen:
ifndef SERVICE
	$(error SERVICE is required. Usage: make gen SERVICE=team)
endif
	@echo "Generating common v1..."
	protoc \
		--proto_path=. \
		--go_out=. \
		--go_opt=paths=source_relative \
		./common/v1/common.proto

	@echo "Generating $(SERVICE) $(VERSION)..."
	protoc \
		--proto_path=. \
		--go_out=. \
		--go_opt=paths=source_relative \
		--go-grpc_out=. \
		--go-grpc_opt=paths=source_relative \
		./$(SERVICE)/$(VERSION)/$(SERVICE)_service.proto

	@echo "Done → /$(SERVICE)/$(VERSION)"

