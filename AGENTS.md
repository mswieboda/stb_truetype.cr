# Project: stb_truetype.cr (STBTT bindings)
- **Language:** Crystal 1.19.1 & C (`stb_truetype.h`)
- **Purpose:** Standalone, reusable, lightweight Crystal bindings for stb_truetype.

## Workflow & Constraints
- **Do NOT use postinstall hooks:** Avoid any `scripts` or `postinstall` directives in `shard.yml`. The project compiles C files lazily via the exported `stb_truetype.mk` Makefile include fragment.
- **Standlone Compilation:** You can build and check the native C library compiling standalone by running:
  ```bash
  make
  ```
  This creates `src/stb_truetype.o`. To clean up, run `make clean`.
- **Linking Conventions:** The bindings in `src/stb_truetype.cr` must link relatively to the source files using `#{__DIR__}`:
  ```crystal
  {% if flag?(:win32) %}
    @[Link(ldflags: "#{__DIR__}/stb_truetype_win_x64.obj")]
  {% else %}
    @[Link(ldflags: "#{__DIR__}/stb_truetype.o")]
  {% end %}
  ```
- **Windows Binary:** `src/stb_truetype_win_x64.obj` is pre-compiled and must be preserved for easy out-of-the-box linking on Windows platforms.

## Guidelines
- Do not check in `.o` files (Unix compiled objects) into Git (they are ignored in `.gitignore`).
- When adding new wrapper functions, ensure they perfectly match the signatures in `src/stb_truetype.h`.
- Trim all trailing whitespaces for any changes.
