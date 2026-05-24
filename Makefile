STB_TRUETYPE_DIR := .
CC ?= gcc
CRYSTAL_COMPILER ?= crystal
BUILD_DIR := build
MKDIR := mkdir -p

all: src/stb_truetype.o

include stb_truetype.mk

.PHONY: all clean build run

clean:
	rm -f src/stb_truetype.o
	rm -rf $(BUILD_DIR)

build: src/stb_truetype.o
	@if [ -z "$(EXAMPLE)" ]; then \
		echo "Error: You must provide EXAMPLE=name"; \
		exit 1; \
	fi
	@$(MKDIR) $(BUILD_DIR)
	@echo "Building example: $(EXAMPLE)..."
	$(CRYSTAL_COMPILER) build examples/$(EXAMPLE).cr -o $(BUILD_DIR)/$(EXAMPLE) -p

run: build
	@if [ -z "$(EXAMPLE)" ]; then \
		echo "Error: You must provide EXAMPLE=name"; \
		exit 1; \
	fi
	@echo "Running example: $(EXAMPLE)..."
	./$(BUILD_DIR)/$(EXAMPLE)
