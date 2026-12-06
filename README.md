# ftpas — Floria Toolkit Object Pascal Bindings (Retired)

> [!NOTE]
> This repository is retired. Every feature previously provided by `ftpas` has been merged into [florialib](https://github.com/kiranaproject/florialib).

## Migration to `florialib`

Object Pascal applications now use `florialib` directly with static linkage instead of `ftpas` and dynamic `libft.so` bindings:

- **Widgets, windows, layouts, themes, canvas, dialogs, menus, and GPU helpers**: Merged into the `floria-toolkit` module of `florialib` (`uses Floria.Toolkit;`).
- **Declarative FTML host, `TFtFTMLHost`, `TFtFTMLWindow`, and `TFtFTMLForm`**: Merged into the `floria-ftml` module of `florialib` (`uses Floria.Toolkit.FTML;`).
- **FTML compiler (`ftml_embed`)**: Moved into `tools/ftml-embed` inside `florialib`, generating FPC `RT_RCDATA` `.res` files and Pascal units.
- **Standalone C ABI (`libft.so`)**: Retained in [ft](https://github.com/kiranaproject/ft) for C and foreign-language interoperability.

---

## Historical Overview (`ftpas`)

`ftpas` previously provided Object Pascal (`{$mode objfpc}{$H+}`) bindings, OOP widget wrappers, and a declarative FTML UI host on top of the Floria Toolkit C ABI (`libft.so`), `florialib`, and `floriajs`.

---

## Documentation

Structured documentation lives in [docs/](docs/README.md):

- [Getting started](docs/getting-started.md) — dependencies, `libft.so` resolution, PasBuild integration, `ftml_embed`, and examples.
- [Architecture](docs/architecture.md) — layered binding model, widget handle registry, ownership rules, callback dispatch, and event-loop behavior.
- [Widgets and layouts](docs/widgets-and-layouts.md) — windows (including Extended Client Area and EGL), controls, layout containers, data views, menus, dialogs, creative canvas tools, GPU batching, and X11 XDND drag-and-drop.
- [FTML and resource embedding](docs/ftml-and-embedder.md) — `TFtFTMLHost`, `TFtFTMLWindow`, `TFtFTMLForm`, supported FTML elements and properties, signal bridging, Pascal/JavaScript interop, and `ftml_embed`.
- [API reference](docs/api-reference.md) — unit-by-unit summary of types, classes, properties, and methods across all 18 Pascal units.

---

## Unit Hierarchy

`ftpas` is organized into 18 units under `src/main/pascal/`. Applications can import individual units or `uses ftpas;` to re-export the core types and helpers.

| Unit | Purpose | Primary Types |
| :--- | :--- | :--- |
| [ftpas.api](src/main/pascal/ftpas.api.pas) | Dynamic `libft.so` loader (`dynlibs`) and C ABI function pointers | `FtLoadLib`, `FtUnloadLib`, `FtIsLibLoaded` |
| [ftpas.types](src/main/pascal/ftpas.types.pas) | Typed enumerations, geometry/color records, record constructors | `TFtRect`, `TFtColor`, `TFtWindowControlsInset`, `TFtDropAction` |
| [ftpas.app](src/main/pascal/ftpas.app.pas) | Singleton lifecycle, display metrics, themes, CSS loading, clipboard, icons | `TFtApp`, `FtApp` |
| [ftpas.font](src/main/pascal/ftpas.font.pas) | Cached Floria font wrapper and glyph metrics | `TFtFontRef` |
| [ftpas.canvas](src/main/pascal/ftpas.canvas.pas) | 2D vector canvas, clip/alpha stacks, pixel buffers, SVG rasterizer | `TFtCanvas`, `TFtBitmap` |
| [ftpas.widget](src/main/pascal/ftpas.widget.pas) | Base widget wrapper, handle registry, flexbox/grid traits | `TFtWidget` |
| [ftpas.window](src/main/pascal/ftpas.window.pas) | Top-level X11/EGL windows, input/drag events, struts, ECA insets | `TFtWindow` |
| [ftpas.controls](src/main/pascal/ftpas.controls.pas) | Interactive controls and text widgets | `TFtButton`, `TFtSwitch`, `TFtCheckBox`, `TFtTextInput`, `TFtTextArea`, `TFtComboBox`, `TFtSegmentedControl`, `TFtSlider`, `TFtProgressBar`, `TFtImage`, `TFtPathBar`, `TFtUrlBar` |
| [ftpas.layouts](src/main/pascal/ftpas.layouts.pas) | Containers, flexbox, 2D grids, splitters, floating bars, notebooks | `TFtContainer`, `TFtPanel`, `TFtFlexBox`, `TFtHBox`, `TFtVBox`, `TFtSpacer`, `TFtFloatingBar`, `TFtGrid`, `TFtFormGrid`, `TFtSplitter`, `TFtNotebook`, `TFtTabPage`, `TFtSizeGroup` |
| [ftpas.views](src/main/pascal/ftpas.views.pas) | Data views with selection, sorting, hit-testing, and drop highlights | `TFtTreeView`, `TFtTreeNode`, `TFtTable`, `TFtIconView` |
| [ftpas.creative](src/main/pascal/ftpas.creative.pas) | Interactive drawing surface, rulers, scrubbers, and 2D viewport camera | `TFtDrawingArea`, `TFtRuler`, `TFtScrubber`, `TFtCamera2D` |
| [ftpas.dialogs](src/main/pascal/ftpas.dialogs.pas) | Native file chooser and message/confirmation dialogs | `TFtFileDialog`, `TFtMessageDialog` |
| [ftpas.menus](src/main/pascal/ftpas.menus.pas) | Window menu bars, popup context menus, and menu items | `TFtMainMenu`, `TFtContextMenu`, `TFtMenuItem` |
| [ftpas.gpu](src/main/pascal/ftpas.gpu.pas) | GPU 2D vertex batching, polyline/bezier tessellation, hardware renderer | `TFtRenderBatch`, `TFtTessMesh`, `TFtGPUTessellator`, `TFtGPURenderer` |
| [ftpas.ftml](src/main/pascal/ftpas.ftml.pas) | Declarative FTML host, reactive bindings, `TFtFTMLWindow`, `TFtFTMLForm` | `TFtFTMLHost`, `TFtFTMLWindow`, `TFtFTMLForm`, `ReadComponentRes` |
| [ftpas.ftml.res](src/main/pascal/ftpas.ftml.res.pas) | In-memory embedded FTML resource registry | `TFtFTMLResource`, `RegisterFTMLResource`, `EmbeddedFTMLSource` |
| [ftpas.ftml.embed](src/main/pascal/ftpas.ftml.embed.pas) | Programmatic `.ftml` to `.res` / `.pas` resource compiler | `TFtFTMLEmbedder`, `CompileFTMLToRes`, `CompileFTMLToUnit` |
| [ftpas](src/main/pascal/ftpas.pas) | Umbrella unit re-exporting public types, classes, and helpers | `uses ftpas;` |

Companion CLI tool: [tools/ftml_embed.pas](tools/ftml_embed.pas) builds the `ftml_embed` compiler binary for packaging `.ftml` UI definitions into FPC `.res` resources or generated Pascal units.

---

## Quickstart: OOP Pascal

Procedural/OOP applications subclass `TFtWindow` and pass `Self` (or a container) as the parent to child widgets. Event callbacks use `Sender: TObject` to match standard Object Pascal dispatch conventions.

```pascal
program hello_world;

{$mode objfpc}{$H+}

uses
  SysUtils, ftpas;

type
  THelloWindow = class(TFtWindow)
  private
    FLabel: TFtLabel;
    FButton: TFtButton;
    FCount: Integer;
    procedure HandleButtonClick(Sender: TObject);
  public
    constructor Create(); reintroduce;
  end;

constructor THelloWindow.Create();
begin
  inherited Create(480, 320, 'Hello ftpas');
  FCount := 0;

  FLabel := TFtLabel.Create(Self, 40, 60, 400, 36, 'Ready');
  FLabel.Alignment := fttaCenter;

  FButton := TFtButton.Create(Self, 160, 140, 160, 40, 'Increment');
  FButton.OnClick := @HandleButtonClick;
end;

procedure THelloWindow.HandleButtonClick(Sender: TObject);
begin
  Inc(FCount);
  FLabel.Text := Format('Count: %d', [FCount]);
end;

var
  MainWindow: THelloWindow;
begin
  MainWindow := THelloWindow.Create();
  try
    MainWindow.Show();
    FtApp.Run();
  finally
    MainWindow.Free();
  end;
end.
```

---

## Quickstart: Declarative FTML

Declarative UIs define component hierarchies, JavaScript bindings, and inline signals in `.ftml` files, compiled with `ftml_embed` into a `.res` resource and hosted by a `TFtFTMLForm` subclass. See [ftml_declarative_demo.pas](examples/ftml_declarative_demo.pas) and [docs/ftml-and-embedder.md](docs/ftml-and-embedder.md) for the complete flow.

```ftml
// @form MainWindow
Window {
  id: root;
  width: 480; height: 320;
  title: "Declarative ftpas";
  property int clicks: 0;

  VBox {
    anchors.fill: parent;
    anchors.margins: 24;
    gap: 12;

    Label {
      id: statusLabel;
      text: "Clicks: " + root.clicks;
    }

    Button {
      id: actionBtn;
      height: 36;
      text: "Increment";
      onClicked: {
        root.clicks = root.clicks + 1;
      }
    }
  }
}
```

Compile the resource and link it in Pascal:

```bash
ftml_embed --res mainwindow.res mainwindow.ftml
```

```pascal
{$R mainwindow.res}

type
  TMainWindow = class(TFtFTMLForm)
  end;
```

Calling `TMainWindow.Create(480, 320, 'Declarative ftpas')` resolves `MainWindow` (from disk override if present, otherwise from the linked `RT_RCDATA` resource), instantiates the native widget tree, and wires property/signal updates.

---

## Building, Installing, and Testing

`ftpas` uses [PasBuild](https://github.com/graemeg/pasbuild) (`project.xml`) and depends on `florialib` and `floriajs` in the local PasBuild repository, plus `libft.so` from `floria-toolkit` at runtime.

```bash
# Compile ftpas and tools/ftml-embed
./build.sh compile

# Install ftpas units into ~/.pasbuild/repository and ftml_embed into ~/.local/bin
./build.sh install

# Run the fpcunit test suite (requires libft.so discoverable by FtLoadLib)
./build.sh test

# Copy libft.so from ../floria-toolkit/target/ into ./target/
./copy-libft.sh

# Build example binaries under ./examples/
./build.sh examples
```

---

## License

MPL-2.0. Copyright (c) 2026 Dio Affriza. See [LICENSE](LICENSE).
