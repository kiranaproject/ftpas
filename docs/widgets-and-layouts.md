# Widgets and Layouts

This guide describes the desktop widget classes, layout containers, views, dialogs, menus, graphics/font wrappers, and drag-and-drop support exposed by `ftpas`.

---

## Windows and Desktop Integration (`ftpas.window`)

`TFtWindow` (`ftpas.window`) inherits from `TFtWidget` and manages top-level X11/XCB and optional EGL surfaces.

- **Constructors**:
  - `Create(AWidth, AHeight: Integer; const ATitle: string = '')` — software-backed window.
  - `CreateEGL(AWidth, AHeight: Integer; const ATitle: string = '')` — hardware-accelerated EGL surface when `FtApp.EglAvailable` is `True`.
- **Extended Client Area (ECA)**:
  - Set `ExtendedClientArea := True` to extend client drawing under window manager controls while receiving button inset bounds via `WindowControlsInset` (`TFtWindowControlsInset`: `Left`, `Right`, `Top`, `Bottom`) and `OnControlsInsetChanged`.
  - Initiate interactive compositor move/resize drags via `BeginWindowMove(RootX, RootY)` and `BeginWindowResize(RootX, RootY, Direction)`.
- **Window Roles & Compositor Attributes**:
  - `WindowType` (`TFtWindowType`: `ftwtNormal`, `ftwtDialog`, `ftwtPopupMenu`, `ftwtDropdownMenu`, `ftwtTooltip`, `ftwtUtility`, `ftwtDock`, `ftwtDesktop`).
  - `Borderless`, `SkipTaskbar`, `WindowClass`, `BackgroundOpacity`, `BackgroundBlur`, `HardwareAccelerated`, `SwapInterval`.
  - `SetStrutPartial(...)` reserves panel/dock edge geometry (`_NET_WM_STRUT_PARTIAL`).
  - `SetPosition(X, Y)` and `SetSize(W, H)` resize or move a window in place without destroying its strut or native XID.
- **Modal Execution & Grabs**:
  - `ShowModal()` runs a nested modal loop controlled by `ModalResult`.
  - `GrabInput()`, `GrabPopupInput()`, and `UngrabInput()` control pointer grabbing for popups and overlays (`OnPopupDismiss`).
- **Drag and Drop (XDND v5)**:
  - Outgoing drag: call `BeginDragUris(AUris, AAllowedActions)` (default `$07`) returning the negotiated `TFtDropAction` (`ftdaNone`, `ftdaCopy`, `ftdaMove`, `ftdaLink`, `ftdaAsk`, `ftdaPrivate`).
  - Incoming drops: assign `OnDropEnter`, `OnDropOver`, `OnDropLeave`, and `OnDropData` on `TFtWindow`. Dispatch targets can query widget-level coordinates using `TreeView.NodeAt(X, Y)`, `Table.RowAt(X, Y)`, `IconView.ItemAt(X, Y)`, `PathBar.SegmentAt(X, Y)`, and `Notebook.TabAt(X, Y)`, and highlight drop targets with `SetDropHighlight(...)`.

---

## Controls (`ftpas.controls`)

All controls inherit from `TFtWidget` (or `TFtContainer` where scrollable) and accept `AParent: TFtWidget` plus initial bounds `(AX, AY, AW, AH)`.

| Class | Role | Notable Members |
| :--- | :--- | :--- |
| `TFtButton` | Push button / latching toggle (`CreateToggle`) | `Text`, `CornerRadius`, `Shadow`, `Flat`, `IsToggle`, `Toggled`, `State`, `IconPosition`, `IconGap`, `Alignment`, `PaddingX`, `SetIconFile`, `SetIconSVG`, `SetIconBitmap`, `SetOnPaint`, `SetOnPaintIcon`, `OnClick`, `OnHover`, `OnPress`, `OnToggle` |
| `TFtToggleButton` | Toggle button subclass (`IsToggle := True`) | Inherits `TFtButton` |
| `TFtWindowButton` | Caption/tab control glyph button | `Kind` (`ftwbClose`..`ftwbAdd`), `Style` (`ftwsCircle`, `ftwsSquircle`, `ftwsSquare`), `GlyphArm`, `TransitionDuration`, `HoverProgress`, `OnClick` |
| `TFtSwitch` | Binary pill switch | `Text`, `Checked`, `Toggle`, `CornerRadius`, `Shadow`, `TransitionDuration`, `OnChange` |
| `TFtCheckBox` | Binary check box | `Text`, `Checked`, `Toggle`, `CornerRadius`, `OnChange` |
| `TFtRadioButton` | Grouped radio option | `Text`, `Checked`, `Group`, `OnChange` |
| `TFtLabel` | Static or selectable text | `Text`, `Alignment` (`TFtTextAlignment`: `fttaLeft`, `fttaCenter`, `fttaRight`), `Selectable`, `SelectedText`, `WordWrap`, `SetColor`, `ResetColor`, `SelectAll`, `ClearSelection`, `Copy` |
| `TFtEntry` | Single-line text editor (`TFtContainer` subclass) | `Text`, `Placeholder`, `CursorPos`, `IsPassword`, `ReadOnly`, `CornerRadius`, `SelectAll`, `ClearSelection`, `OnChange`, `OnSubmit` |
| `TFtTextArea` | Multi-line scrollable editor | `Text`, `Placeholder`, `ReadOnly`, `CornerRadius`, `ScrollBarMode`, `OnChange` |
| `TFtComboBox` | Dropdown selector with optional edit mode | `AddItem`, `Clear`, `Popup`, `Items[]`, `SelectedIndex`, `SelectedText`, `Text`, `Placeholder`, `Editable`, `OnChange` |
| `TFtSegmentedControl` | Tab/view segment switcher | `AddSegment`, `Clear`, `GetSegmentText`, `SetSegmentText`, `ItemsText`, `AttachToNotebook`, `SelectedIndex`, `SelectedText`, `OnSelect` |
| `TFtSlider` | Continuous or stepped value slider | `Orientation`, `SetRange(Min, Max)`, `Value`, `Step`, `ThumbSize`, `OnChange` |
| `TFtProgressBar` | Determinate/indeterminate progress indicator | `Orientation`, `SetRange`, `Value`, `Indeterminate`, `ShowText`, `TextFormat`, `CornerRadius` |
| `TFtImage` | Raster (PNG/JPEG/GIF/APNG/WebP) and SVG image | `LoadFile`, `LoadMemory`, `LoadSVGFile`, `LoadSVGString`, `SetBitmap`, `GetBitmap`, `ScaleMode`, `Play`, `Pause`, `Stop`, `FrameCount`, `CurrentFrame`, `AutoPlay`, `IsPlaying`, `IsSVGAnimated` |
| `TFtScrollBar` | Standalone horizontal/vertical scrollbar | `Orientation`, `SetRange(Min, Max, PageSize)`, `Value`, `Step`, `OnScroll` |
| `TFtPathBar` | Breadcrumb filesystem path bar with edit toggle | `Path`, `Mode` (`ftpbmBreadcrumbs`, `ftpbmEdit`), `ShowEditButton`, `RootDisplayName`, `SegmentAt`, `GetSegmentPath`, `SetDropHighlight`, `OnNavigate`, `OnModeChange` |
| `TFtUrlEntry` | Address bar with security chip and bookmark action | `Url`, `SecurityState` (`TFtUrlSecurityState`), `Bookmarked`, `ShowSecurityChip`, `ShowSecurityBadgeText`, `ShowBookmarkButton`, `AutoPrefixHttps`, `Editing`, `OnSubmit`, `OnSecurityClick`, `OnBookmarkClick` |

---

## Layout Containers (`ftpas.layouts`)

### Containers and Micro-Flexbox

- `TFtContainer`: Base scrollable viewport (`ScrollBarMode`, `SetContentSize`, `SetScrollPos`, `SetPadding`, `AutoContentSize`, `DrawFrame`, `DrawFocusRing`, `CornerRadius`, `BackdropBlur`, `GetClientRect`, `GetRenderArea`, `OnScroll`).
- `TFtPanel`: `TFtContainer` subclass styled with panel CSS defaults (surface fill, border, padding).
- `TFtFlexBox`, `TFtHBox`, `TFtVBox`: Arrange children using `Direction` (`ftfdRow`, `ftfdColumn`), `Wrap` (`ftfwNoWrap`, `ftfwWrap`, `ftfwWrapReverse`), `JustifyContent` (`TFtJustifyContent`), `AlignItems` (`TFtAlignItems`), `Gap`, and `AddSplitter()`. Child widgets configure sizing through `TFtWidget` properties `FlexGrow`, `FlexShrink`, `FlexBasis`, `AlignSelf`, `SetMargin`, and `SetMarginAll`.
- `TFtSpacer`: Flexible blank expander for `TFtHBox`/`TFtVBox`.
- `TFtFloatingBar`: Anchored overlay capsule bar (`Anchor`: `ftamTopCenter`, `ftamBottomCenter`, `ftamTopLeft`, `ftamTopRight`, `ftamBottomLeft`, `ftamBottomRight`, `ftamCenter`; `AutoAnchor`, `SetMargins`, `UpdateAnchor`).

### Grids, Splitters, Tabs, and Size Groups

- `TFtGrid`: 2D track grid supporting `SetColumnFixed`, `SetColumnFlex`, `SetColumnAuto`, `SetRowFixed`, `SetRowFlex`, `SetRowAuto`, `SetColumnTemplate`, `SetRowTemplate`, `SetGaps`, and `AddWidget(Widget, Col, Row, ColSpan, RowSpan)`. Child widgets can inspect assigned cells via `GridCol`, `GridRow`, `GridColSpan`, `GridRowSpan`, or assign via `SetGridCell`.
- `TFtFormGrid`: Two-column form layout helper providing `AddRow(Label, Control)`, `AddRowWidgets`, `AddSpanned`, and `AddSection(Title)`.
- `TFtSplitter`: Two-pane resizable divider (`Orientation`, `SetPanes`, `SetMinSizes`, `Pos`, `Ratio`, `SplitterSize`, `OnPositionChange`).
- `TFtNotebook` and `TFtTabPage`: Multi-tab container (`AddTab(Title, Closeable)`, `RemoveTab`, `Clear`, `GetPage`, `ActiveIndex`, `TabHeight`, `MinTabWidth`, `MaxTabWidth`, `ScrollOffset`, `EnsureTabVisible`, `TabAt`, `SetDropHighlight`, `OnTabChange`, `OnTabClose` with `var CanClose: Boolean`). Each `TFtTabPage` supports `Title`, `Closeable`, `SetIcon`, and `GetIcon`.
- `TFtSizeGroup`: Enforces shared width/height across added widgets (`ftsgHorizontal`, `ftsgVertical`, `ftsgBoth`; `Add`, `Remove`, `Synchronize`).

---

## Views (`ftpas.views`)

- **`TFtTreeView` & `TFtTreeNode`**:
  - Hierarchical tree (`AddRoot`, `AddNode`, `Clear`, `Root`, `SelectedNode`, `ItemHeight`, `IndentWidth`, `NodeAt(X, Y)`, `SetDropHighlight(Node)`, `OnSelect`).
  - Nodes support `Text`, `Expanded`, `IsHeader`, `Icon`, `IconSelected`, `AddChild`, `DeleteChild`, `ChildCount`, `Children[]`, `Parent`, `Tag`, and `Data`.
- **`TFtTable`**:
  - Multi-column data table (`AddColumn(Title, Width, Alignment)`, `AddRow`, `DeleteRow`, `Clear`, `ClearAll`, `Cells[Row, Col]` default property, `SetCellIcon`).
  - Column configuration: `ColumnTitles[]`, `ColumnWidths[]`, `ColumnAlignments[]`, `ColumnSortOrders[]` (`TFtSortOrder`: `ftsoNone`, `ftsoAscending`, `ftsoDescending`), `SetColumnResizable`, `SetColumnMinWidth`, `SetColumnMaxWidth`, `AutoFitColumn`, `AutoFitColumns`, `AllowColumnResize`.
  - Selection and DnD: `MultiSelect`, `IsRowSelected`, `SetRowSelected`, `SelectAll`, `ClearSelection`, `GetSelectedRows`, `RowAt(X, Y)`, `SetDropHighlight(RowIdx)`, `OnSelect`, `OnActivate`, `OnColumnClick`, `OnColumnResize`, `OnStartDrag`.
- **`TFtIconView`**:
  - Flow-grid view (`AddItem`, `AddItemNamed`, `InsertItem`, `DeleteItem`, `Clear`, `Texts[]`, `Subtexts[]`, `Icons[]`, `IconNames[]`, `Tags[]`, `ItemDatas[]`).
  - Zoom and metrics: `ZoomLevel` (`TFtIconZoomLevel`: `ftizSmall`, `ftizNormal`, `ftizLarge`, `ftizHuge`), `ZoomIn`, `ZoomOut`, `IconSize`, `ItemWidth`, `ItemHeight`, `SpacingX`, `SpacingY`.
  - Selection and DnD: `MultiSelect`, `SelectedIndex`, `IsItemSelected`, `SetItemSelected`, `GetSelectedIndices`, `ScrollIntoView`, `ItemAt(X, Y)`, `SetDropHighlight(Index)`, `OnSelect`, `OnActivate`, `OnContextMenu`, `OnStartDrag`.

---

## Menus and Dialogs

- **Menus (`ftpas.menus`)**:
  - `TFtPopupMenu`: `AddItem`, `AddCheckItem`, `AddSeparator`, `AddSubMenu`, `Show(X, Y)`, `Close`, `Clear`, `Items[]`, `ItemCount`, `CornerRadius`. Attach to a widget for automatic right-click popups via `Widget.ContextMenuHandle := PopupMenu.Handle`.
  - `TFtMainMenu`: Top menu bar bound to a `TFtWindow` (`AddMenu`, `AddItem`, `Close`, `Items[]`, `ItemCount`).
  - `TFtMenuItem`: `Text`, `Shortcut`, `Enabled`, `Checked`, `Checkable`, `Tag`, `SetSubMenu`, `OnClick`.
- **Dialogs (`ftpas.dialogs`)**:
  - `TFtFileDialog`: File open/save and folder picker (`TFtFileDialogType`: `ftfdtOpen`, `ftfdtSave`, `ftfdtSelectFolder`; `Directory`, `DefaultName`, `Filter`, `ShowHidden`, `SelectedPath`, `ShowModal`), plus static helpers `OpenFile`, `SaveFile`, and `SelectFolder`.
  - `TFtMessageDialog`: Modal alerts (`TFtMessageDialogSeverity`, `TFtMessageDialogButtons`, `TFtModalResult`), supporting `Details`, `VerificationText`, `VerificationChecked`, `SetCustomIconSVG`, `AddButton`, plus static helpers `ShowMessage`, `ShowInfo`, `ShowWarning`, `ShowError`, `Confirm`, and `ConfirmWithVerification`.

---

## Canvas, Fonts, Creative Tools, and GPU

- **`ftpas.canvas` (`TFtCanvas`, `TFtBitmap`)**:
  - `TFtBitmap` loads from files, memory buffers, raw RGBA/BGRA arrays, SVG strings, or SVG files (`CreateScaled`, `SaveToFile`, `ReleaseHandle`).
  - `TFtCanvas` provides `DrawRect`, `DrawRoundedRect`, `DrawRoundedRectOutline`, `DrawShadow`, `DrawLine`, `DrawCircle`, `DrawText`, `DrawTextLeft`, `DrawTextCentered`, `DrawImage`, `DrawImageScaled`, `DrawImagePart`, `DrawSVG`, `DrawSVGFile`, clip stacks (`PushClipRect`, `PopClipRect`, `PushClipRoundedRect`, `PopClipRoundedRect`, `ResetClipping`), and alpha stacks (`PushAlpha`, `PopAlpha`, `ResetAlpha`).
- **`ftpas.font` (`TFtFontRef`)**:
  - Wraps `ft_font_create(ADesc)` (`''` selects the active system font) and exposes `Handle`, `Valid`, `AsciiAdvance`, `TextWidth`, and `GetMetrics(Ascent, Descent, Height, MaxAdvance)`.
- **`ftpas.creative` (`TFtDrawingArea`, `TFtRuler`, `TFtNumberScrubber`, `TFtCamera2D`)**:
  - `TFtDrawingArea`: Custom-painted interactive surface with `Cursor`, `ClipToBounds`, `OnPaint(Sender, Canvas)`, mouse, wheel, keyboard, and resize events.
  - `TFtRuler`: Precision ruler (`TFtRulerUnit`, `SetOriginAndScale`, `PointerPosition`, `ShowPointer`, `Thickness`, `OnCreateGuide`).
  - `TFtNumberScrubber`: Drag numeric input (`SetRange`, `Value`, `Step`, `Decimals`, `Prefix`, `Suffix`, `OnChange`).
  - `TFtCamera2D`: Pan/zoom/rotation transform (`WorldToScreen`, `ScreenToWorld`, `ZoomAt`, `SetZoomAt`, `PanBy`, `FitRect`, `GetPan`, `SetPan`).
- **`ftpas.gpu` (`TFtTessMesh`, `TFtRenderBatch`, `TFtGPUTessellator`, `TFtGPURenderer`)**:
  - Supports batched quads/rounded rects/shadows/gradients (`EmitRect`, `EmitTexturedRect`, `EmitRoundedRect`, `EmitBoxShadow`, `EmitLinearGradient`, `EmitPathMesh`) and vector path tessellation (`StrokePolyline`, `StrokeBezier`, `FillPolygon`) inside `TFtGPURenderer.BeginFrame` / `EndFrame`.
