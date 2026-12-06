# ftpas API Reference

This reference lists the public units, types, classes, functions, properties, and events exposed by `ftpas` in `src/main/pascal/`.

---

## 1. `ftpas.api`

Dynamic loader and C ABI function pointer declarations for `libft.so`.

- **Loader functions**:
  - `FtLoadLib(const ALibPath: string = ''): Boolean` — resolves and opens `libft.so` (`LIBFT_PATH`, local `./target/`, executable directory, sibling `floria-toolkit/target/`, `/usr/local/lib/`, system dynamic linker) and binds exported C symbols. Called automatically in unit `initialization`.
  - `FtUnloadLib()` — releases the shared library handle and resets bound function pointers (`finalization`).
  - `FtIsLibLoaded(): Boolean` — reports whether `libft.so` is loaded.
- **C ABI subsystem groups**:
  - Core lifecycle (`ft_init`, `ft_main_loop`, `ft_quit`)
  - Screen metrics, system font, font metrics, theme, CSS loading, and icon registry (`ft_screen_*`, `ft_font_*`, `ft_theme_*`, `ft_icon_*`, `ft_get_keyboard_modifiers`)
  - Window creation, X11/EGL properties, Extended Client Area, struts, and X11 XDND drag/drop (`ft_window_*`)
  - Widget geometry, style/CSS, focus, hints, flexbox, and 2D grid traits (`ft_widget_*`)
  - Bitmaps and 2D vector canvas (`ft_bitmap_*`, `ft_canvas_*`)
  - Controls (`ft_button_*`, `ft_window_button_*`, `ft_switch_*`, `ft_checkbox_*`, `ft_radio_*`, `ft_label_*`, `ft_entry_*`, `ft_textarea_*`, `ft_combobox_*`, `ft_segmented_*`, `ft_slider_*`, `ft_progressbar_*`, `ft_image_*`, `ft_scrollbar_*`, `ft_pathbar_*`, `ft_url_entry_*`)
  - Layouts and containers (`ft_container_*`, `ft_panel_*`, `ft_flexbox_*`, `ft_spacer_*`, `ft_floating_bar_*`, `ft_grid_*`, `ft_form_grid_*`, `ft_splitter_*`, `ft_notebook_*`, `ft_tab_page_*`, `ft_size_group_*`)
  - Data views (`ft_tree_*`, `ft_tree_node_*`, `ft_table_*`, `ft_icon_view_*`)
  - Menus and dialogs (`ft_main_menu_*`, `ft_popup_menu_*`, `ft_menu_item_*`, `ft_file_dialog_*`, `ft_message_dialog_*`)
  - Creative suite and GPU batching (`ft_drawing_area_*`, `ft_ruler_*`, `ft_number_scrubber_*`, `ft_camera2d_*`, `ft_gpu_*`, `ft_batch_*`, `ft_tessmesh_*`, `ft_tessellator_*`, `ft_renderer_*`)

For C signature semantics, refer to [ftpas.api.pas](../src/main/pascal/ftpas.api.pas) and `floria-toolkit/docs/api-reference.md`.

---

## 2. `ftpas.types`

Typed enumerations and geometry/color records wrapping `ftpas.api` integer constants.

- **Enumerations**:
  - `TFtButtonState`: `ftbsNormal`, `ftbsHovered`, `ftbsPressed`
  - `TFtCursorType`: `ftcDefault`, `ftcIBeam`, `ftcSizeH`, `ftcSizeV`, `ftcHand`, `ftcCrosshair`, `ftcMove`
  - `TFtWindowType`: `ftwtNormal`, `ftwtDialog`, `ftwtPopupMenu`, `ftwtDropdownMenu`, `ftwtTooltip`, `ftwtUtility`, `ftwtDock`, `ftwtDesktop`
  - `TFtAlignSelf`: `ftasAuto`, `ftasStretch`, `ftasStart`, `ftasCenter`, `ftasEnd`
  - `TFtButtonIconPosition`: `ftbipLeft`, `ftbipRight`, `ftbipTop`, `ftbipOnly`
  - `TFtWindowButtonKind`: `ftwbClose`, `ftwbMinimize`, `ftwbMaximize`, `ftwbRestore`, `ftwbShade`, `ftwbPin`, `ftwbMenu`, `ftwbAdd`
  - `TFtWindowButtonStyle`: `ftwsCircle`, `ftwsSquircle`, `ftwsSquare`
  - `TFtTextAlignment`: `fttaLeft`, `fttaCenter`, `fttaRight`
  - `TFtSortOrder`: `ftsoNone`, `ftsoAscending`, `ftsoDescending`
  - `TFtPathBarMode`: `ftpbmBreadcrumbs`, `ftpbmEdit`
  - `TFtIconZoomLevel`: `ftizSmall`, `ftizNormal`, `ftizLarge`, `ftizHuge`
  - `TFtUrlSecurityState`: `ftussSecure`, `ftussInsecure`, `ftussInternal`, `ftussFile`, `ftussCustom`
  - `TFtOrientation`: `ftoHorizontal`, `ftoVertical`
  - `TFtScrollBarMode`: `ftsbmNone`, `ftsbmHorizontalOnly`, `ftsbmVerticalOnly`, `ftsbmAutoBoth`
  - `TFtDropAction`: `ftdaNone`, `ftdaCopy`, `ftdaMove`, `ftdaLink`, `ftdaAsk`, `ftdaPrivate`
  - `TFtFlexDirection`: `ftfdRow`, `ftfdColumn`
  - `TFtJustifyContent`: `ftjcStart`, `ftjcCenter`, `ftjcEnd`, `ftjcSpaceBetween`, `ftjcSpaceAround`, `ftjcSpaceEvenly`
  - `TFtAlignItems`: `ftaiStretch`, `ftaiStart`, `ftaiCenter`, `ftaiEnd`
  - `TFtFlexWrap`: `ftfwNoWrap`, `ftfwWrap`, `ftfwWrapReverse`
  - `TFtAnchorMode`: `ftamTopCenter`, `ftamBottomCenter`, `ftamTopLeft`, `ftamTopRight`, `ftamBottomLeft`, `ftamBottomRight`, `ftamCenter`
  - `TFtImageScaleMode`: `ftismFit`, `ftismStretch`, `ftismCenter`, `ftismNone`
  - `TFtSizeGroupMode`: `ftsgHorizontal`, `ftsgVertical`, `ftsgBoth`
  - `TFtFileDialogType`: `ftfdtOpen`, `ftfdtSave`, `ftfdtSelectFolder`
  - `TFtModalResult`: `ftmrNone`, `ftmrOk`, `ftmrCancel`, `ftmrYes`, `ftmrNo`, `ftmrAbort`, `ftmrRetry`, `ftmrIgnore`, `ftmrClose`
  - `TFtMessageDialogSeverity`: `ftmdCustom`, `ftmdInfo`, `ftmdWarning`, `ftmdError`, `ftmdQuestion`, `ftmdSuccess`
  - `TFtMessageDialogButtons`: `ftmbOk`, `ftmbOkCancel`, `ftmbYesNo`, `ftmbYesNoCancel`, `ftmbRetryCancel`, `ftmbCustom`
  - `TFtRulerUnit`: `ftruPixels`, `ftruPoints`, `ftruMillimeters`, `ftruCentimeters`, `ftruInches`
  - `TFtBlendMode`: `ftbmSrcOver`, `ftbmAdditive`, `ftbmMultiply`, `ftbmScreen`, `ftbmSrc`
- **Records & helpers**:
  - `TFtRect` (`Left`, `Top`, `Width`, `Height`) / `FtRect(...)`
  - `TFtWindowControlsInset` (`Left`, `Right`, `Top`, `Bottom`) / `FtControlsInset(...)`
  - `TFtColor` (`R`, `G`, `B`, `A`) / `FtColor(...)`, `FtColorHex(const AHex: string)`
  - `TFtWindowControlsInsetChangedEvent`

---

## 3. `ftpas.app`

Global application controller and display/theme state.

- **Accessors**: `FtApp(): TFtApp`, `Application: TFtApp`.
- **`TFtApp`**:
  - Lifecycle: `Initialize`, `Run`, `Terminate`, `Initialized`.
  - Display & fonts: `ScreenWidth`, `ScreenHeight`, `ScreenDPI`, `SystemFont`, `FontGamma`, `AnimationRunning`, `GetKeyboardModifiers`.
  - Theme & CSS: `Theme`, `AvailableThemes`, `CornerRadius`, `Shadow`, `DarkMode`, `ExplicitDarkMode`, `HasDarkMode`, `LoadThemeFile`, `LoadThemeDir`, `LoadCssFile`, `LoadCssString`, `AppendCssString`.
  - Clipboard & GPU: `ClipboardText`, `EglAvailable`, `EglEnabled`, `GpuAvailable`.
  - Icons: `GetIconSvg`, `GetIconBitmap`, `RegisterIcon`, `HasIcon`, `SetIconMonochromeColors`.

---

## 4. `ftpas.font`

Cached native font wrapper (`FOwnsHandle = False`).

- **`TFtFontRef`**:
  - `Create(const ADesc: string = '')`
  - `AsciiAdvance(AChar: AnsiChar): Double`
  - `TextWidth(const AText: string): Double`
  - `GetMetrics(out AAscent, ADescent, AHeight, AMaxAdvance: Double)`
  - Properties: `Handle`, `Valid`

---

## 5. `ftpas.canvas`

Bitmap buffers and 2D drawing context.

- **`TFtBitmap`**:
  - Constructors: `Create(W, H)`, `CreateFromFile`, `CreateFromMemory`, `CreateFromRGBA`, `CreateFromBGRA`, `CreateFromSVG`, `CreateFromSVGFile`, `Wrap`.
  - Methods: `ReleaseHandle`, `CreateScaled`, `SaveToFile`.
  - Properties: `Handle`, `OwnsHandle`, `Width`, `Height`, `Stride`, `Pixels`.
- **`TFtCanvas`**:
  - Shapes: `DrawRect`, `DrawRoundedRect`, `DrawRoundedRectOutline`, `DrawShadow`, `DrawLine`, `DrawCircle`.
  - Text: `DrawText`, `DrawTextLeft`, `DrawTextCentered`.
  - Images: `DrawImage`, `DrawImageScaled`, `DrawImagePart`, `DrawSVG`, `DrawSVGFile`.
  - State stacks: `PushClipRect`, `PopClipRect`, `PushClipRoundedRect`, `PopClipRoundedRect`, `ResetClipping`, `PushAlpha`, `PopAlpha`, `ResetAlpha`, `Alpha`, `Handle`.

---

## 6. `ftpas.widget`

Base widget wrapper and handle registry.

- **`TFtWidget`**:
  - Construction: `Create(AParent)`, `Wrap(AHandle, AParent, AOwnsHandle)`.
  - Registry: `class RegisterWidget`, `class UnregisterWidget`, `class FindWidget`.
  - Actions: `Show`, `Hide`, `Invalidate`, `SetFocus`, `SetBounds`, `GetBounds`, `GetParentRenderArea`, `SetMargin`, `SetMarginAll`, `SetGridCell`.
  - Geometry & traits: `Handle`, `Parent`, `Children`, `OwnsHandle`, `X`, `Y`, `Width`, `Height`, `Visible`, `Showing`, `Enabled`, `Focused`, `Focusable`, `AcceptsTab`, `Opacity`, `Tag`, `ContextMenuHandle`.
  - Styling: `StyleClass`, `StyleId`, `Style`, `Font`, `Hint`, `EffectiveHint`, `ShowHint`.
  - Flexbox & Grid: `FlexGrow`, `FlexShrink`, `FlexBasis`, `AlignSelf`, `GridCol`, `GridRow`, `GridColSpan`, `GridRowSpan`.

---

## 7. `ftpas.window`

Top-level X11/EGL window class.

- **Event types**: `TFtWindowResizeEvent`, `TFtWindowMouseEvent`, `TFtWindowMouseMoveEvent`, `TFtWindowKeyEvent`, `TFtWindowGLDrawEvent`, `TFtWindowCloseEvent`, `TFtWindowPopupDismissEvent`, `TFtWindowDropEnterEvent`, `TFtWindowDropOverEvent`, `TFtWindowDropLeaveEvent`, `TFtWindowDropDataEvent`.
- **`TFtWindow`** (`TFtWidget` subclass):
  - Constructors: `Create()`, `Create(W, H, Title)`, `CreateEGL(W, H, Title)`.
  - Methods: `Close`, `ShowModal`, `BringToFront`, `GrabInput`, `GrabPopupInput`, `UngrabInput`, `Repaint`, `SetPosition`, `SetSize`, `GetPosition`, `SetLayout`, `SetDirectGPUMode`, `MakeCurrent`, `ReleaseCurrent`, `BeginWindowMove`, `BeginWindowResize`, `BeginDragUris`, `SetStrutPartial`.
  - Properties: `Title`, `WindowClass`, `Borderless`, `ExtendedClientArea`, `WindowControlsInset`, `SkipTaskbar`, `WindowType`, `ModalResult`, `BackgroundOpacity`, `BackgroundBlur`, `HardwareAccelerated`, `SwapInterval`, `NativeHandle`.
  - Events: `OnResize`, `OnMouseDown`, `OnMouseUp`, `OnMouseMove`, `OnKey`, `OnGLDraw`, `OnClose`, `OnPopupDismiss`, `OnDropEnter`, `OnDropOver`, `OnDropLeave`, `OnDropData`, `OnControlsInsetChanged`.

---

## 8. `ftpas.controls`

Standard interactive controls (`TFtWidget` / `TFtContainer` subclasses).

- **`TFtButton` / `TFtToggleButton`**: `Create`, `CreateToggle`, `SetIconFile`, `SetIconSVG`, `SetIconBitmap`, `ClearIcon`, `SetIconSize`, `GetIconSize`, `SetOnPaint`, `SetOnPaintIcon`; properties `Text`, `CornerRadius`, `Shadow`, `Flat`, `IsToggle`, `Toggled`, `State`, `IconPosition`, `IconGap`, `Alignment`, `PaddingX`; events `OnClick`, `OnHover`, `OnPress`, `OnToggle`.
- **`TFtWindowButton`**: `Kind`, `Style`, `GlyphArm`, `TransitionDuration`, `HoverProgress`, `OnClick`.
- **`TFtSwitch`**: `Text`, `Checked`, `Toggle`, `CornerRadius`, `Shadow`, `State`, `TransitionDuration`, `OnChange`.
- **`TFtCheckBox`**: `Text`, `Checked`, `Toggle`, `CornerRadius`, `OnChange`.
- **`TFtRadioButton`**: `Text`, `Checked`, `Group`, `OnChange`.
- **`TFtLabel`**: `Text`, `Alignment`, `Selectable`, `SelectedText`, `WordWrap`, `SetColor`, `ResetColor`, `SelectAll`, `ClearSelection`, `Copy`.
- **`TFtEntry`**: `Text`, `Placeholder`, `CursorPos`, `IsPassword`, `ReadOnly`, `CornerRadius`, `SelectAll`, `ClearSelection`, `OnChange`, `OnSubmit`.
- **`TFtTextArea`**: `Text`, `Placeholder`, `ReadOnly`, `CornerRadius`, `ScrollBarMode`, `OnChange`.
- **`TFtComboBox`**: `AddItem`, `Clear`, `Popup`, `ItemCount`, `Items[]`, `SelectedIndex`, `SelectedText`, `Text`, `Placeholder`, `Editable`, `CornerRadius`, `OnChange`.
- **`TFtSegmentedControl`**: `AddSegment`, `Clear`, `GetSegmentText`, `SetSegmentText`, `AttachToNotebook`, `SegmentCount`, `SelectedIndex`, `SelectedText`, `ItemsText`, `CornerRadius`, `OnSelect`.
- **`TFtSlider`**: `SetRange`, `Orientation`, `Min`, `Max`, `Value`, `Step`, `ThumbSize`, `OnChange`.
- **`TFtProgressBar`**: `SetRange`, `Orientation`, `Min`, `Max`, `Value`, `Indeterminate`, `ShowText`, `TextFormat`, `CornerRadius`.
- **`TFtImage`**: `LoadFile`, `LoadMemory`, `LoadSVGFile`, `LoadSVGString`, `InvalidateCache`, `SetBitmap`, `GetBitmap`, `Play`, `Pause`, `Stop`, `ScaleMode`, `IsPlaying`, `FrameCount`, `CurrentFrame`, `AutoPlay`, `IsSVGAnimated`.
- **`TFtScrollBar`**: `SetRange`, `Orientation`, `Value`, `Min`, `Max`, `PageSize`, `Step`, `CornerRadius`, `OnScroll`.
- **`TFtPathBar`**: `SegmentAt`, `GetSegmentPath`, `SetDropHighlight`, `Path`, `Mode`, `ShowEditButton`, `RootDisplayName`, `CornerRadius`, `OnNavigate`, `OnModeChange`.
- **`TFtUrlEntry`**: `Url`, `SecurityState`, `Bookmarked`, `ShowSecurityChip`, `ShowSecurityBadgeText`, `ShowBookmarkButton`, `AutoPrefixHttps`, `CornerRadius`, `Editing`, `OnSubmit`, `OnSecurityClick`, `OnBookmarkClick`.

---

## 9. `ftpas.layouts`

Containers, flexboxes, grids, splitters, tabs, and size groups.

- **`TFtContainer`**: `SetContentSize`, `GetContentSize`, `SetScrollPos`, `SetPadding`, `GetClientRect`, `GetRenderArea`, `UpdateScrollbars`, `ScrollBarMode`, `ScrollX`, `ScrollY`, `CornerRadius`, `BackdropBlur`, `DrawFrame`, `DrawFocusRing`, `AutoContentSize`, `InnerRadius`, `EffectiveCornerRadius`, `OnScroll`.
- **`TFtPanel`**: `TFtContainer` subclass with themed panel styling.
- **`TFtFlexBox` / `TFtHBox` / `TFtVBox`**: `Direction`, `Wrap`, `JustifyContent`, `AlignItems`, `Gap`, `UpdateLayout`, `AddSplitter`.
- **`TFtSpacer`**: Flexible box spacer (`Create(AParent)`).
- **`TFtFloatingBar`**: `Create(AParent, AnchorMode, W, H)`, `Anchor`, `AutoAnchor`, `SetMargins`, `GetMargins`, `UpdateAnchor`.
- **`TFtGrid`**: `ColumnCount`, `RowCount`, `SetGaps`, `SetColumnFixed`, `SetColumnFlex`, `SetColumnAuto`, `SetRowFixed`, `SetRowFlex`, `SetRowAuto`, `SetColumnTemplate`, `SetRowTemplate`, `AddWidget`, `UpdateLayout`.
- **`TFtFormGrid`**: `AddRow`, `AddRowWidgets`, `AddSpanned`, `AddSection`.
- **`TFtSplitter`**: `Orientation`, `SetPanes`, `SetMinSizes`, `Pos`, `Ratio`, `SplitterSize`, `MinPane1Size`, `MinPane2Size`, `OnPositionChange`.
- **`TFtTabPage`**: `Title`, `Closeable`, `SetIcon`, `GetIcon`.
- **`TFtNotebook`**: `AddTab`, `RemoveTab`, `Clear`, `GetPage`, `EnsureTabVisible`, `TabAt`, `SetDropHighlight`, `PageCount`, `ActiveIndex`, `TabHeight`, `MaxTabWidth`, `MinTabWidth`, `ScrollOffset`, `OnTabChange`, `OnTabClose`.
- **`TFtSizeGroup`**: `Create(Mode)`, `Add`, `Remove`, `Synchronize`, `Handle`, `Mode`.

---

## 10. `ftpas.views`

Data view classes and events.

- **`TFtTreeNode`**: `Wrap`, `AddChild`, `DeleteChild`, `SetIcon`, `GetIcon`, `Handle`, `Text`, `Expanded`, `IsHeader`, `Icon`, `IconSelected`, `ChildCount`, `Children[]`, `Parent`, `Tag`, `Data`.
- **`TFtTreeView`**: `AddRoot`, `AddNode`, `Clear`, `NodeAt`, `SetDropHighlight`, `Root`, `SelectedNode`, `ItemHeight`, `IndentWidth`, `OnSelect`.
- **`TFtTable`**: `AddColumn`, `SetColumnIcon`, `GetColumnIcon`, `SetColumnSortOrder`, `GetColumnSortOrder`, `SetColumnResizable`, `GetColumnResizable`, `SetColumnMinWidth`, `GetColumnMinWidth`, `SetColumnMaxWidth`, `GetColumnMaxWidth`, `AutoFitColumn`, `AutoFitColumns`, `AddRow`, `DeleteRow`, `Clear`, `ClearAll`, `GetCell`, `SetCell`, `SetCellIcon`, `GetCellIcon`, `IsRowSelected`, `SetRowSelected`, `SelectAll`, `ClearSelection`, `GetSelectedRows`, `RowAt`, `SetDropHighlight`; indexed properties `ColumnTitles[]`, `ColumnWidths[]`, `ColumnAlignments[]`, `ColumnSortOrders[]`, `Cells[]`; properties `ColumnCount`, `RowCount`, `SelectedRow`, `MultiSelect`, `SelectedRowCount`, `HeaderHeight`, `RowHeight`, `ShowGridlines`, `ZebraStriping`, `AllowColumnResize`; events `OnSelect`, `OnActivate`, `OnColumnClick`, `OnColumnResize`, `OnStartDrag`.
- **`TFtIconView`**: `AddItem`, `AddItemNamed`, `InsertItem`, `DeleteItem`, `Clear`, `ZoomIn`, `ZoomOut`, `IsItemSelected`, `SetItemSelected`, `SelectAll`, `ClearSelection`, `GetSelectedIndices`, `ScrollIntoView`, `ItemAt`, `SetDropHighlight`; indexed properties `Texts[]`, `Subtexts[]`, `Icons[]`, `IconNames[]`, `Tags[]`, `ItemDatas[]`; properties `ItemCount`, `SelectedIndex`, `MultiSelect`, `SelectedCount`, `ZoomLevel`, `IconSize`, `ItemWidth`, `ItemHeight`, `SpacingX`, `SpacingY`; events `OnSelect`, `OnActivate`, `OnContextMenu`, `OnStartDrag`.

---

## 11. `ftpas.creative`

Interactive drawing canvas, rulers, scrubbers, and 2D camera.

- **`TFtDrawingArea`**: `Cursor`, `ClipToBounds`, `SetBounds`, `OnPaint`, `OnMouseDown`, `OnMouseUp`, `OnMouseMove`, `OnMouseWheel`, `OnMouseEnter`, `OnMouseLeave`, `OnKeyDown`, `OnKeyUp`, `OnResize`.
- **`TFtRuler`**: `Create(AParent, Orientation, X, Y, W, H)`, `SetOriginAndScale`, `PointerPosition`, `UnitKind`, `ShowPointer`, `Thickness`, `OnCreateGuide`.
- **`TFtNumberScrubber`**: `Create(AParent, X, Y, W, H, Label)`, `SetRange`, `Min`, `Max`, `Value`, `Step`, `Decimals`, `Suffix`, `Prefix`, `OnChange`.
- **`TFtCamera2D`**: `Create(MinZoom, MaxZoom)`, `Reset`, `WorldToScreen`, `ScreenToWorld`, `ZoomAt`, `SetZoomAt`, `PanBy`, `FitRect`, `GetPan`, `SetPan`, `Handle`, `Zoom`, `Rotation`.

---

## 12. `ftpas.dialogs`

Modal file and message dialogs.

- **`TFtFileDialog`**: `Create(ADialogType)`, `ShowModal`, `class OpenFile`, `class SaveFile`, `class SelectFolder`, `Handle`, `Directory`, `DefaultName`, `Filter`, `ShowHidden`, `SelectedPath`.
- **`TFtMessageDialog`**: `Create(Title, Instruction, Message, DialogType, ButtonsType)`, `SetCustomIconSVG`, `AddButton`, `ClearButtons`, `ShowModal`, `class ShowMessage`, `class ShowInfo`, `class ShowWarning`, `class ShowError`, `class Confirm`, `class ConfirmWithVerification`, `Handle`, `Details`, `VerificationText`, `VerificationChecked`.

---

## 13. `ftpas.menus`

Main menu bar and popup context menus.

- **`TFtMenuItem`**: `Wrap`, `SetSubMenu`, `Handle`, `Text`, `Shortcut`, `Enabled`, `Checked`, `Checkable`, `Tag`, `OnClick`.
- **`TFtPopupMenu`**: `Create(AParent)`, `AddItem`, `AddCheckItem`, `AddSeparator`, `AddSubMenu`, `Show(X, Y)`, `Close`, `Clear`, `ItemCount`, `Items[]`, `CornerRadius`.
- **`TFtMainMenu`**: `Create(AWindow)`, `AddMenu`, `AddItem`, `Close`, `ItemCount`, `Items[]`.

---

## 14. `ftpas.gpu`

GPU batch emitters, path tessellator, and hardware renderer.

- **Types & helpers**: `TFtPoint2D`, `PFtPoint2D`, `TFtBatchStats`, `PFtBatchStats`, `FtPoint2D(X, Y)`.
- **`TFtTessMesh`**: `Create`, `Wrap`, `Clear`, `Handle`, `VertexCount`, `IndexCount`.
- **`TFtRenderBatch`**: `Create`, `Wrap`, `Clear`, `GetStats`, `EmitRect`, `EmitTexturedRect`, `EmitRoundedRect`, `EmitBoxShadow`, `EmitLinearGradient`, `EmitPathMesh`, `Handle`.
- **`TFtGPUTessellator`**: `Create`, `Wrap`, `StrokePolyline`, `StrokeBezier`, `FillPolygon`, `Handle`.
- **`TFtGPURenderer`**: `Create`, `BeginFrame`, `EndFrame`, `Batch`, `Tessellator`, `Handle`.

---

## 15. `ftpas.ftml`

Declarative FTML runtime and form loader.

- **Types**: `TFtFTMLWidgetCreatedEvent`, `TFtFTMLMenuItemBinding`, `TFtFTMLItemBinding`, `TFtFTMLSignalBridge`.
- **`TFtFTMLHost`** (`TFtContainer` subclass): `LoadString`, `LoadFile`, `Evaluate`, `FindItem`, `FindWidget`, `FindMenuItem`, `RegisterFunction`, `SyncProperties`, `EmitItemSignal`, `NotifyControlsInsetChanged`, `Engine`, `RootItem`, `RootWidget`, `LastError`, `HasErrors`, `OnWidgetCreated`.
- **`TFtFTMLWindow`** (`TFtWindow` subclass): Wraps `TFtFTMLHost` inside a top-level window and forwards resize and ECA inset changes.
- **`TFtFTMLForm`** (`TFtFTMLWindow` subclass): `Create(W, H, Title, DesignName)`, `LoadDesign`, `ReadComponentRes`, `DesignName`, `DesignFileName`, `ExternalDesign`.
- **Resource helpers**: `ReadComponentRes`, `InitComponentRes`.

---

## 16. `ftpas.ftml.res`

In-memory embedded FTML registry used by generated Pascal resource units.

- **Types**: `TFtFTMLResource` (`Name`, `FileName`, `Data`, `Size`), `PFtFTMLResource`.
- **Functions**: `RegisterFTMLResource`, `FindFTMLResource`, `EmbeddedFTMLSource`, `EmbeddedFTMLNames`, `ClearFTMLResources`.

---

## 17. `ftpas.ftml.embed`

FTML resource compiler engine (shared by `tools/ftml_embed.pas`).

- **Types**: `TFtFTMLEmbedItem`, `PFtFTMLEmbedItem`.
- **`TFtFTMLEmbedder`**: `AddFile`, `AddSource`, `Clear`, `EmitRes`, `EmitUnit`, `GetItem`, `ItemCount`.
- **Helpers**: `CompileFTMLToRes`, `CompileFTMLToUnit`.

---

## 18. `ftpas`

Umbrella unit re-exporting core enums, records, wrapper classes, `floriajs` interop types (`TFloriaFTMLEngine`, `TFloriaFTMLItem`, `TFloriaJSValue`, `TFloriaJSNativeProc`), and global helpers (`FtApp`, `FtColor`, `FtColorHex`, `FtRect`, `FtControlsInset`, `FtPoint2D`, `ReadComponentRes`, `InitComponentRes`, `RegisterFTMLResource`, `CompileFTMLToRes`, `CompileFTMLToUnit`).
