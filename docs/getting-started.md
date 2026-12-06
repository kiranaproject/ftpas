# Getting Started with ftpas

This guide covers building `ftpas`, installing it for downstream PasBuild projects, resolving `libft.so` at runtime, using `ftml_embed`, and running tests and examples.

---

## Prerequisites

1. **Free Pascal Compiler (FPC)**: Tested with FPC 3.2.3 on `x86_64-linux`.
2. **PasBuild**: Build and dependency manager (`pasbuild`) driving `project.xml`.
3. **Installed Pascal dependencies**:
   - `florialib` (`0.0.1-SNAPSHOT`)
   - `floriajs` (`0.0.1-SNAPSHOT`)
4. **Native shared library**: `libft.so` compiled from `floria-toolkit`.

---

## Building and Installing ftpas

`ftpas` provides `build.sh` as a wrapper around `pasbuild`:

```bash
cd ftpas

# Build the ftpas library and ftml_embed tool
./build.sh compile

# Run fpcunit tests
./build.sh test

# Install ftpas units into ~/.pasbuild/repository and copy ftml_embed
./build.sh install
```

Running `./build.sh install` performs three steps:

1. Installs compiled units into `~/.pasbuild/repository/ftpas/0.0.1-SNAPSHOT/<arch>/`.
2. Compiles `tools/ftml-embed/project.xml` into `bin/ftml_embed`.
3. Copies `ftml_embed` to both `~/.local/bin/ftml_embed` and the `bin/` directory inside the PasBuild repository package.

To clean generated `target/`, `bin/`, and example executables:

```bash
./build.sh clean
```

---

## Using ftpas in a Consumer Project

Add `ftpas` to `<dependencies>` in the consumer `project.xml`:

```xml
<dependencies>
  <dependency>
    <name>florialib</name>
    <version>0.0.1-SNAPSHOT</version>
  </dependency>
  <dependency>
    <name>ftpas</name>
    <version>0.0.1-SNAPSHOT</version>
  </dependency>
</dependencies>
```

For declarative applications using `.ftml` resources, invoke `ftml_embed` before `pasbuild compile` (as `filesama/build.sh` does) to generate a `.res` file included with `{$R app.res}`.

---

## Runtime Resolution of `libft.so`

At unit initialization (`ftpas.api`), `FtLoadLib` searches for `libft.so` in the following order and stops on the first handle successfully opened with `LoadLibrary`:

1. Explicit `ALibPath` argument passed to `FtLoadLib(ALibPath)` (if called manually).
2. `LIBFT_PATH` environment variable (when non-empty).
3. `./target/libft.so` (relative to current working directory).
4. `./libft.so` (current working directory).
5. `<executable_dir>/target/libft.so`.
6. `<executable_dir>/libft.so`.
7. `../floria-toolkit/target/libft.so`.
8. `../../floria-toolkit/target/libft.so`.
9. `/usr/local/lib/libft.so`.
10. `libft.so` via standard dynamic linker resolution (`LD_LIBRARY_PATH` / `/etc/ld.so.conf`).

Note: `ftpas.api` calls `FtLoadLib()` in its `initialization` section and `FtUnloadLib()` in `finalization`. Check `FtIsLibLoaded()` before calling toolkit APIs in environments where `libft.so` may not be present at startup, or set `LIBFT_PATH` prior to launching the binary.

During development against a sibling `floria-toolkit` checkout, `./copy-libft.sh` copies `../floria-toolkit/target/libft.so` into `ftpas/target/libft.so`.

---

## Building and Running Examples

Six standalone programs reside in `examples/`:

| Example | Demonstrates |
| :--- | :--- |
| [hello_world.pas](../examples/hello_world.pas) | Window subclassing, `TFtLabel`, `TFtButton`, `TFtMessageDialog` |
| [form_controls.pas](../examples/form_controls.pas) | Standard input controls (`TFtEntry`, `TFtSwitch`, `TFtCheckBox`, `TFtComboBox`, `TFtSlider`, `TFtProgressBar`, `TFtRadioButton`) |
| [floating_navbar.pas](../examples/floating_navbar.pas) | `TFtFloatingBar`, `TFtUrlEntry`, anchor positioning |
| [creative_canvas.pas](../examples/creative_canvas.pas) | `TFtDrawingArea`, `TFtCamera2D`, `TFtRuler`, `TFtNumberScrubber`, `TFtCanvas` |
| [ftml_declarative_demo.pas](../examples/ftml_declarative_demo.pas) | Declarative FTML string loading, reactive expressions, host JS functions |
| [eca_browser_demo.pas](../examples/eca_browser_demo.pas) | Extended Client Area window (`extendedClientArea: true`), `controlsInset*` reactive margins, window move/resize JS bridge |

Compile and run an example:

```bash
./copy-libft.sh
./build.sh examples
./examples/hello_world
```

---

## Test Suite

The test suite in `src/test/pascal/TestRunner.pas` uses `fpcunit` across 9 test cases:

- `TLibraryLoadingTest` — `FtIsLibLoaded` and core bindings.
- `TAppAndThemeTest` — `TFtApp` singleton, screen metrics, theme/corner-radius/dark-mode properties.
- `TBitmapAndCanvasTest` — `TFtBitmap` creation, scaling, `ReleaseHandle`, and `TFtCanvas`.
- `TWidgetAndControlsTest` — windows, Extended Client Area, buttons, labels, entries, switches, hierarchy, visibility, animated images.
- `TLayoutsTest` — `TFtHBox`, `TFtVBox`, `TFtFloatingBar`, `TFtSizeGroup`, `TFtNotebook` constraints/scrolling.
- `TViewsTest` — `TFtTable` columns/rows/resize/auto-fit, `TFtTreeView` node caching, `TFtIconView`.
- `TCreativeToolsTest` — `TFtCamera2D`, `TFtRuler`, `TFtNumberScrubber`.
- `TGPUTest` — `TFtTessMesh` and `TFtRenderBatch`.
- `TFTMLIntegrationTest` — `TFtFTMLHost`, anchors, flexbox/grid/containers, `ReadComponentRes`, `TFtFTMLEmbedder`, visibility, notebooks, ECA, canonical properties, cursor preservation on reactive edits, and menu item `enabled` sync.

Run headless under Xvfb if no X11 display is active:

```bash
xvfb-run -a ./build.sh test
```
