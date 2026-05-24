STB_TRUETYPE_DIR ?= lib/stb_truetype
STB_TRUETYPE_OBJ := $(STB_TRUETYPE_DIR)/src/stb_truetype.o
CC ?= gcc

ifeq ($(OS),Windows_NT)
  # Windows uses the pre-compiled .obj, so no C compilation is needed here
else
$(STB_TRUETYPE_OBJ): $(STB_TRUETYPE_DIR)/src/stb_truetype.c $(STB_TRUETYPE_DIR)/src/stb_truetype.h
	@mkdir -p $(dir $@)
	$(CC) -O3 -fPIC -c $< -o $@
endif
