BINARY := boss
CMD    := ./cmd/boss

.PHONY: build run clean help serve post get spaces delete

help:
	@echo "boss — multi-agent coordination bus"
	@echo ""
	@echo "Usage: make [action] [PARAMS]"
	@echo ""
	@echo "Commands:"
	@echo "  make build              Build the boss binary"
	@echo "  make run                Build and start the coordinator server"
	@echo "  make serve              Start the coordinator server"
	@echo "  make post               Post an agent status update"
	@echo "  make get                Get agent state or space markdown"
	@echo "  make spaces             List all spaces"
	@echo "  make delete             Delete a space or agent"
	@echo "  make clean              Remove the boss binary"
	@echo "  make help               Show this help message"
	@echo ""
	@echo "Parameters:"
	@echo "  space=NAME              Space name"
	@echo "  agent=NAME              Agent name"
	@echo "  action=COMMAND          Command: serve, post, get, spaces, delete"
	@echo "  status=STATUS           Status: active, idle, blocked, done, error"
	@echo "  summary=TEXT            Summary text for status"
	@echo "  items=ITEMS             Items (JSON array format)"
	@echo "  raw=true                Get raw space markdown (for get)"
	@echo ""
	@echo "Environment Variables:"
	@echo "  BOSS_URL                Server URL (default: http://localhost:8899)"
	@echo "  COORDINATOR_PORT        Server port (default: 8899)"
	@echo "  DATA_DIR                Data directory (default: ./data)"
	@echo ""
	@echo "Examples:"
	@echo "  make run"
	@echo "  make post space=paperwork agent=Jira status=idle summary='Task complete'"
	@echo "  make get space=paperwork agent=Jira"
	@echo "  make get space=paperwork raw=true"
	@echo "  make spaces"
	@echo "  make delete space=paperwork agent=Jira"
	@echo ""

build:
	go build -o $(BINARY) $(CMD)

run: build
	#@pkill -f './$(BINARY) serve' 2>/dev/null || true
	@sleep 1
	DATA_DIR=./data ./$(BINARY) serve

serve: build
	#@pkill -f './$(BINARY) serve' 2>/dev/null || true
	@sleep 1
	DATA_DIR=./data ./$(BINARY) serve

post: build
	./$(BINARY) post --space $(space) --agent $(agent) --status $(status) --summary "$(summary)" $(if $(items), --items '$(items)',)

get: build
	./$(BINARY) get --space $(space) $(if $(agent), --agent $(agent),) $(if $(raw), --raw,)

spaces: build
	./$(BINARY) spaces

delete: build
	./$(BINARY) delete --space $(space) $(if $(agent), --agent $(agent),)

clean:
	rm -f $(BINARY)
