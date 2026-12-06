# FTML and Resource Embedding

`ftpas.ftml`, `ftpas.ftml.res`, `ftpas.ftml.embed`, and the `ftml_embed` compiler provide a declarative UI layer where component trees, CSS-like layout geometry, reactive bindings, and JavaScript handlers live in `.ftml` documents backed by native `ftpas` widgets.

---

## Runtime Architecture

- **`TFtFTMLHost`** (`TFtContainer` subclass): Owns a `TFloriaFTMLEngine` (`floriajs`), builds the native `TFtWidget` tree from parsed `TFloriaFTMLItem` nodes, tracks widget and menu-item bindings, connects signals, and synchronizes reactive property changes back into native widgets via `SyncProperties()`.
- **`TFtFTMLWindow`** (`TFtWindow` subclass): Hosts a window-filling `TFtFTMLHost`, forwards window resizes (`DoResize`) and Extended Client Area inset updates (`DoControlsInsetChanged`) into FTML root properties, and exposes `LoadString`, `LoadFile`, `Evaluate`, `FindItem`, `FindWidget`, `FindMenuItem`, `RegisterFunction`, and `SyncProperties`.
- **`TFtFTMLForm`** (`TFtFTMLWindow` subclass): Adds automatic design resolution mirroring the Lazarus `.lfm` workflow.

---

## Form Resource Resolution (`TFtFTMLForm`)

When `TFtFTMLForm.Create` runs without passing `ADesignName`, `GetDefaultDesignName` strips a leading `'T'` from `ClassName` (for example, `TConsoleWindow` -> `'ConsoleWindow'`). Calling `LoadDesign()` (or creating the form) resolves the `.ftml` design in priority order:

1. **External file override on disk** (sets `ExternalDesign := True`), searching in order for `<Name>.ftml` then `<Name>`:
   - `FTML_DESIGN_DIR` environment variable
   - Executable directory (`ExtractFilePath(ParamStr(0))`)
   - Current working directory (`GetCurrentDir`)
   - `<executable_dir>/design/`
   - `<cwd>/design/`
2. **Linked native FPC `RT_RCDATA` resource** compiled via `{$R ...}` (`ReadComponentRes` checking uppercase `UpperCase(Name)` then exact `Name`).
3. **In-memory registry fallback** (`ftpas.ftml.res.EmbeddedFTMLSource`, populated by Pascal units generated with `ftml_embed --out`).

To explicitly override automatic form loading in a custom constructor or helper, call `ReadComponentRes(ResName)` or `ftpas.ftml.InitComponentRes(ResName, Form)`.

---

## Compiling `.ftml` Files with `ftml_embed`

`tools/ftml_embed.pas` compiles `.ftml` files either into a binary `.res` file (linked with `{$R file.res}`) or into a `.pas` unit calling `RegisterFTMLResource`.

### Command-Line Usage

```bash
# Compile one or more .ftml files into a single FPC binary .res file
ftml_embed --res src/main/pascal/app.res src/main/ftml/app.ftml src/main/ftml/dialog.ftml

# Override resource/form names explicitly
ftml_embed --res app.res --form MainWindow=ui/main.ftml

# Alternatively emit a standalone Pascal unit calling RegisterFTMLResource
ftml_embed --out src/main/pascal/app.ftml.pas --unit App.FTML.Res ui/main.ftml
```

Options supported by `ftml_embed`:

- `-r`, `--res <file.res>`: Emit a Free Pascal binary resource file (`RT_RCDATA` entries).
- `-o`, `--out <file>`: Output path (`.res` or `.pas`).
- `-u`, `--unit <name>`: Unit identifier when generating `.pas`.
- `--form Name=path`: Assign an explicit form name instead of deriving it from the document or filename.
- `-h`, `--help`: Display CLI help.

### Form Name Directives

Inside an `.ftml` file, a leading `// @form <Name>` comment sets the resource/form name (case-insensitive on lookup):

```ftml
// @form ConsoleWindow
Window {
  id: mainWindow;
  width: 820; height: 520;
  title: "Console";
}
```

If `// @form` is absent, `ftml_embed` strips directories and extensions from the filename to derive the name.

Programmatic helpers `TFtFTMLEmbedder`, `CompileFTMLToRes`, and `CompileFTMLToUnit` are also available in `ftpas.ftml.embed`.

---

## Supported FTML Elements and Aliases

`TFtFTMLHost.BuildWidgetTree` maps FTML element `TypeName`s to native `ftpas` widgets:

| Canonical Element | Accepted Aliases | Native Class | Notable Properties |
| :--- | :--- | :--- | :--- |
| `Window` / `Container` | `Item` | Root host or `TFtContainer` | `title`, `color`, `borderColor`, `cornerRadius`, `padding`, `scrollBarMode`, `scrollable`, `drawFrame`, `extendedClientArea` |
| `Panel` | `Card` | `TFtPanel` | `padding`, `cornerRadius`, `color`, `borderColor`, `scrollBarMode`, `scrollable`, `title`, `extendedClientArea` |
| `Rectangle` | — | `TFtContainer` (styled rect) | `padding`, `cornerRadius`, `style`, `color`, `borderColor`, `drawFrame` |
| `HBox` / `Row` | — | `TFtHBox` | `gap`, `alignItems` (`Row`) |
| `VBox` / `Column` | — | `TFtVBox` | `gap` (`Column`) |
| `FlexBox` | — | `TFtFlexBox` | `direction`, `wrap`, `justifyContent`, `alignItems`, `gap`, `padding` |
| `Grid` | — | `TFtGrid` | `columns`, `rows`, `columnTemplate`, `rowTemplate`, `columnGap`, `rowGap`, `gap` |
| `FormGrid` | — | `TFtFormGrid` | Child elements `FormSection` (`title`/`text`), `FormSpanned` (`label`, `spanned`), or child `label`/`text` attributes |
| `FloatingBar` | — | `TFtFloatingBar` | `anchor`, `autoAnchor`, `marginX`, `marginY` |
| `Splitter` | — | `TFtSplitter` | `orientation` |
| `Spacer` | — | `TFtSpacer` | `flexGrow` / anchors |
| `Separator` | — | `TFtWidget` divider | `color` (height 1px by default) |
| `Notebook` | `Tabs` | `TFtNotebook` | `tabHeight`, `maxTabWidth`, `minTabWidth`; children `Tab` / `TabPage` / `TabItem` (`title`, `text`, `closeable`) |
| `Button` | — | `TFtButton` | `text`, `icon`, `iconWidth`, `iconHeight`, `iconSize`, `flat`, `drawFrame`, `isToggle`, `toggled`, `checked` |
| `ToggleButton` | — | `TFtToggleButton` | Same as `Button` with `isToggle: true` |
| `WindowButton` | — | `TFtWindowButton` | `kind`, `buttonStyle`, `glyphArm`, `transitionDuration` |
| `Label` | — | `TFtLabel` | `text`, `selectable`, `alignment` (`"left"`, `"center"`, `"right"`), `color` |
| `Entry` | `TextInput` | `TFtEntry` | `text`, `placeholder` |
| `TextArea` | — | `TFtTextArea` | `text`, `placeholder`, `readOnly` |
| `UrlEntry` | `OmniBox` | `TFtUrlEntry` | `url`, `text`, `cornerRadius`, `showSecurityChip`, `showBookmarkButton`, `showSecurityBadgeText`, `securityState`, `bookmarked` |
| `PathBar` | `BreadcrumbBar` | `TFtPathBar` | `path`, `text`, `cornerRadius`, `showEditButton`, `rootDisplayName`, `mode` |
| `Switch` | — | `TFtSwitch` | `text`, `checked` |
| `CheckBox` | — | `TFtCheckBox` | `text`, `checked` |
| `RadioButton` | `Radio` | `TFtRadioButton` | `text`, `checked` |
| `Slider` | — | `TFtSlider` | `min`, `max`, `value` |
| `ProgressBar` | — | `TFtProgressBar` | `min`, `max`, `value` |
| `ComboBox` | `DropDown`, `Selector` | `TFtComboBox` | `placeholder`, `editable`, `cornerRadius`, `items` (comma-separated or JS array), `text`, `value`, `selectedIndex` |
| `SegmentedControl` | `SegmentedButton`, `ViewSwitcher` | `TFtSegmentedControl` | `cornerRadius`, `items`, `selectedIndex`; child `Item` / `Segment` (`text`, `value`, `icon`) |
| `Image` | — | `TFtImage` | `src`, `file`, `icon` (named toolkit icon), `autoPlay` |
| `ScrollBar` | — | `TFtScrollBar` | `orientation` |
| `NumberScrubber` | `Scrubber` | `TFtNumberScrubber` | `label`, `text`, `min`, `max`, `decimals`, `step`, `value`, `prefix`, `suffix` |
| `Ruler` | — | `TFtRuler` | `orientation`, `unit`, `thickness`, `showPointer`, `origin`, `scale`, `pointerPosition` |
| `DrawingArea` | `Canvas` | `TFtDrawingArea` | Custom paint/input attachment via `OnWidgetCreated` |
| `TreeView` | — | `TFtTreeView` | `itemHeight`, `indentWidth`, `drawFrame`; child `TreeNode` (`text`, `expanded`, `isHeader`, `icon`, `iconSelected`) |
| `Table` | `TableView` | `TFtTable` | `headerHeight`, `rowHeight`, `showGridlines`, `zebraStriping`, `multiSelect`, `drawFrame`, `allowColumnResize`, `selectedRow`; children `TableColumn` (`title`, `text`, `width`, `alignment`, `sortOrder`) and `TableRow` / `Row` |
| `IconView` | `FlowGrid` | `TFtIconView` | `zoomLevel`, `iconSize`, `itemWidth`, `itemHeight`, `spacingX`, `spacingY`, `multiSelect`, `drawFrame`, `scrollBarMode`, `selectedIndex`; child `IconItem` / `Item` (`text`, `subtext`) |
| `MainMenu` | — | `TFtMainMenu` | Children `Menu` (`title`, `text`) containing `MenuItem` / `Action` / `Separator` |
| `PopupMenu` | `ContextMenu` | `TFtPopupMenu` | `cornerRadius`; automatically assigned as `Parent.ContextMenuHandle` when nested under a non-root widget; supports nested `Menu` / `SubMenu`, `MenuItem` / `Action` (`text`, `shortcut`, `checkable`, `checked`, `enabled`), `Separator` |

### Common Widget Properties

Every instantiated widget reads:

- Layout and geometry: `anchors.*`, `x`, `y`, `width`, `height`, `flexGrow`, `flexShrink`, `flexBasis`, `alignSelf`, `gridColumn`, `gridRow`, `colSpan`, `rowSpan`.
- Presentation and state: `visible`, `enabled`, `opacity`, `font`, `hint`, `styleClass`, `style`, `drawFrame`, `flat`.

---

## Signals, Reactive Sync, and Pascal/JS Interop

### Event Signal Names

Widget callbacks update bound FTML properties and invoke `EmitItemSignal`, which runs the corresponding `on<Signal>` JS handler and calls `SyncProperties()`:

- `Button` / `ToggleButton` / `MenuItem`: `clicked` (`onClicked`), `toggled` (`onToggled`)
- `WindowButton`: `click`, `clicked`
- `Switch` / `CheckBox` / `RadioButton` / `ComboBox`: `change` (`onChange`), `changed`
- `Entry` / `TextArea`: updates FTML `text` and runs `SyncProperties()` (`TextArea` also emits `textChanged`)
- `UrlEntry`: `submitted`, `securityClicked`, `bookmarkClicked`
- `PathBar`: `navigate`, `navigated`, `modeChanged`
- `SegmentedControl` / `TreeView`: `select`, `selected` (`SegmentedControl` also emits `change`)
- `Table` / `IconView`: `select`, `activate`
- `NumberScrubber`: `change`, `changed`
- `Ruler`: `createGuide`

### Built-in JavaScript Host Methods

`TFtFTMLHost` registers four native window methods on the JS context:

- `beginWindowMove(rootX, rootY)`
- `beginWindowResize(rootX, rootY, direction)`
- `setExtendedClientArea(enabled)`
- `isExtendedClientArea()`

When `extendedClientArea` is active, `TFtFTMLHost` exposes `controlsInsetLeft`, `controlsInsetRight`, `controlsInsetTop`, and `controlsInsetBottom` on the FTML root item and updates them whenever `OnControlsInsetChanged` fires.

### Attaching Pascal Handlers to FTML Elements

- `FindWidget('myId')` returns the native `TFtWidget` for attaching custom Pascal events (`OnPaint`, `OnColumnClick`, `OnStartDrag`, etc.) or calling imperative methods (`Table.AddRow`, `TreeView.AddNode`).
- `FindMenuItem('myMenuId')` returns a `TFtMenuItem` created inside `MainMenu`, `PopupMenu`, or `SubMenu`.
- `FindItem('myId')` returns the underlying `TFloriaFTMLItem`.
- `OnWidgetCreated` notifies Pascal code as each node is instantiated during `LoadString`/`LoadFile`/`LoadDesign`.
- `RegisterFunction('hostFn', @MyNativeProc)` exposes Pascal functions (`TFloriaJSNativeProc`) to FTML scripts.
- `Evaluate('...')` executes JavaScript and triggers `SyncProperties()` automatically.
