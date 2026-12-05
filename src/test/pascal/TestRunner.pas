{ ************************************************************************** }
{                                                                          }
{   Floria Toolkit (Ft) — Object Pascal (ftpas) Test Suite                 }
{                                                                          }
{   Runs unit tests verifying OOP classes and libft.so interoperability.   }
{                                                                          }
{   Copyright (c) 2026 Dio Affriza                                         }
{   SPDX-License-Identifier: MPL-2.0                                       }
{                                                                          }
{ ************************************************************************** }

program TestRunner;

{$mode objfpc}{$H+}

uses
  Classes, SysUtils, Math,
  fpcunit, testregistry, consoletestrunner,
  ftpas.api, ftpas.types, ftpas.canvas, ftpas.widget, ftpas.window,
  ftpas.controls, ftpas.layouts, ftpas.views, ftpas.creative,
  ftpas.dialogs, ftpas.menus, ftpas.app, ftpas.gpu,
  floriajs, ftpas.ftml, ftpas;

type
  { Test 1: Dynamic Library Loading & Function Binding }
  TLibraryLoadingTest = class(TTestCase)
  published
    procedure TestLibraryLoaded();
    procedure TestCoreBindingsAssigned();
  end;

  { Test 2: Application Controller & Theming }
  TAppAndThemeTest = class(TTestCase)
  published
    procedure TestAppSingleton();
    procedure TestScreenMetrics();
    procedure TestThemeProperties();
    procedure TestCornerRadius();
    procedure TestDarkModeToggle();
  end;

  { Test 3: Bitmap & Canvas Vector Graphics }
  TBitmapAndCanvasTest = class(TTestCase)
  published
    procedure TestBitmapCreation();
    procedure TestBitmapScaling();
    procedure TestCanvasWrapper();
    procedure TestBitmapReleaseHandle();
  end;

  { Test 4: Widgets & Core Window Controls }
  TWidgetAndControlsTest = class(TTestCase)
  published
    procedure TestWindowCreation();
    procedure TestWindowExtendedClientArea();
    procedure TestButtonProperties();
    procedure TestLabelAndEntry();
    procedure TestSwitchAndCheckBox();
    procedure TestWidgetHierarchy();
    procedure TestWidgetVisibilityAndShowing();
    procedure TestImageAnimationAndToggleButton();
  end;

  { Test 5: Layout Containers & Size Group }
  TLayoutsTest = class(TTestCase)
  published
    procedure TestHBoxAndVBox();
    procedure TestFloatingBarProperties();
    procedure TestSizeGroup();
    procedure TestNotebookConstraintsAndScrolling();
  end;

  { Test 6: Data Views (Table, TreeView & IconView) }
  TViewsTest = class(TTestCase)
  published
    procedure TestTableColumnsAndRows();
    procedure TestTreeViewNodes();
    procedure TestIconView();
    procedure TestTableColumnResizeAndAutoFit();
    procedure TestTreeViewNodeCaching();
  end;

  { Test 7: Creative Tools Suite }
  TCreativeToolsTest = class(TTestCase)
  published
    procedure TestCamera2DTransform();
    procedure TestRulerProperties();
    procedure TestScrubberProperties();
  end;

  { Test 8: GPU Render Batch & Tessellator }
  TGPUTest = class(TTestCase)
  published
    procedure TestTessMesh();
    procedure TestRenderBatch();
  end;

  { Test 9: Declarative FTML Host, Bindings & Signals }
  TFTMLIntegrationTest = class(TTestCase)
  published
    procedure TestFTMLHostCreation();
    procedure TestFTMLLoadStringAndHierarchy();
    procedure TestFTMLReactivePropertyPropagation();
    procedure TestFTMLButtonClickSignalExecution();
    procedure TestFTMLHostFunctionInterop();
    procedure TestFTMLWindowLifecycle();
    procedure TestFTMLAnchorsAndGeometry();
    procedure TestFTMLFlexBoxAndGridContainers();
    procedure TestFTMLContainerAndPanel();
    procedure TestFTMLReadComponentRes();
    procedure TestFTMLEmbedderModule();
    procedure TestFTMLDeclarativeVisibility();
    procedure TestFTMLNotebookProperties();
    procedure TestFTMLExtendedClientAreaDeclarative();
    procedure TestFTMLUrlEntryDeclarative();
    procedure TestFTMLRemainingWidgetsDeclarative();
    procedure TestFTMLEntryCursorPositionPreservedOnEdit();
    procedure TestFTMLStrictCanonicalAndNewWidgets();
    procedure TestFTMLMenuItemDisabledAndReactiveSync();
  end;

{ TLibraryLoadingTest }

procedure TLibraryLoadingTest.TestLibraryLoaded();
begin
  if not FtIsLibLoaded() then
    AssertTrue('ftpas library should load', FtLoadLib());
  AssertTrue('Library must be loaded', FtIsLibLoaded());
end;

procedure TLibraryLoadingTest.TestCoreBindingsAssigned();
begin
  AssertTrue('ft_init must be assigned', Assigned(ft_init));
  AssertTrue('ft_quit must be assigned', Assigned(ft_quit));
  AssertTrue('ft_window_create must be assigned', Assigned(ft_window_create));
  AssertTrue('ft_window_set_extended_client_area must be assigned', Assigned(ft_window_set_extended_client_area));
  AssertTrue('ft_window_get_controls_inset must be assigned', Assigned(ft_window_get_controls_inset));
  AssertTrue('ft_window_begin_move must be assigned', Assigned(ft_window_begin_move));
  AssertTrue('ft_button_create must be assigned', Assigned(ft_button_create));
  AssertTrue('ft_bitmap_create must be assigned', Assigned(ft_bitmap_create));
end;

{ TAppAndThemeTest }

procedure TAppAndThemeTest.TestAppSingleton();
var
  app1, app2: TFtApp;
begin
  app1 := FtApp();
  app2 := FtApp();
  AssertNotNull('FtApp must not be nil', app1);
  AssertTrue('FtApp must return same singleton instance', app1 = app2);
  AssertTrue('Application must be initialized', app1.Initialized);
end;

procedure TAppAndThemeTest.TestScreenMetrics();
var
  app: TFtApp;
  dpi: Double;
begin
  app := FtApp();
  AssertNotNull('FtApp must not be nil', app);
  dpi := app.ScreenDPI;
  AssertTrue('Screen DPI should be positive', dpi > 0.0);

  app.ScreenDPI := 120.0;
  AssertEquals('Screen DPI should update to 120', 120.0, app.ScreenDPI);
  app.ScreenDPI := dpi; { restore }
end;

procedure TAppAndThemeTest.TestThemeProperties();
var
  app: TFtApp;
  avail: string;
begin
  app := FtApp();
  avail := app.AvailableThemes;
  AssertTrue('Available themes string should exist', Length(avail) >= 0);
end;

procedure TAppAndThemeTest.TestCornerRadius();
var
  app: TFtApp;
  orig: Double;
begin
  app := FtApp();
  orig := app.CornerRadius;
  app.CornerRadius := 8.5;
  AssertEquals('Theme CornerRadius should be 8.5', 8.5, app.CornerRadius);
  app.CornerRadius := orig; { restore }
end;

procedure TAppAndThemeTest.TestDarkModeToggle();
var
  app: TFtApp;
  orig: Boolean;
begin
  app := FtApp();
  orig := app.DarkMode;
  app.DarkMode := True;
  AssertTrue('Dark mode should be enabled', app.DarkMode);
  app.DarkMode := False;
  AssertFalse('Dark mode should be disabled', app.DarkMode);
  app.DarkMode := orig; { restore }
end;

{ TBitmapAndCanvasTest }

procedure TBitmapAndCanvasTest.TestBitmapCreation();
var
  bmp: TFtBitmap;
begin
  bmp := TFtBitmap.Create(80, 60);
  try
    AssertNotNull('Bitmap instance must not be nil', bmp);
    AssertNotNull('Bitmap handle must not be nil', bmp.Handle);
    AssertEquals('Bitmap width must be 80', 80, bmp.Width);
    AssertEquals('Bitmap height must be 60', 60, bmp.Height);
    AssertTrue('Bitmap stride must be >= 320', bmp.Stride >= 320);
    AssertNotNull('Bitmap pixels must not be nil', bmp.Pixels);
  finally
    bmp.Free();
  end;
end;

procedure TBitmapAndCanvasTest.TestBitmapScaling();
var
  bmp, scaled: TFtBitmap;
begin
  bmp := TFtBitmap.Create(100, 100);
  try
    scaled := bmp.CreateScaled(50, 50);
    try
      AssertNotNull('Scaled bitmap should exist', scaled);
      AssertEquals('Scaled width must be 50', 50, scaled.Width);
      AssertEquals('Scaled height must be 50', 50, scaled.Height);
    finally
      scaled.Free();
    end;
  finally
    bmp.Free();
  end;
end;

procedure TBitmapAndCanvasTest.TestCanvasWrapper();
var
  c: TFtCanvas;
begin
  { Test canvas OOP wrapper resilience and method bindings }
  c := TFtCanvas.Create(nil);
  try
    AssertNotNull('Canvas instance should exist', c);
    c.DrawRect(0, 0, 100, 100, 1.0, 0.0, 0.0, 1.0);
    c.DrawRoundedRect(10, 10, 80, 80, 4.0, 0.0, 1.0, 0.0, 1.0);
    c.DrawShadow(10, 10, 80, 80, 4.0, 0.0, 2.0, 6.0, 0.0, 0.0, 0.0, 0.25);
    c.DrawLine(0, 0, 50, 50, 2.0, 0.0, 0.0, 1.0, 1.0);
    c.DrawCircle(25, 25, 10, 1.0, 1.0, 0.0, 1.0);
    c.PushClipRect(5, 5, 40, 40);
    c.PopClipRect();
    c.PushAlpha(0.7);
    c.PopAlpha();
  finally
    c.Free();
  end;
end;

procedure TBitmapAndCanvasTest.TestBitmapReleaseHandle();
var
  win: TFtWindow;
  btn: TFtButton;
  img: TFtImage;
  bmp1, bmp2: TFtBitmap;
begin
  win := TFtWindow.Create(300, 200, 'BitmapReleaseTest');
  try
    btn := TFtButton.Create(win, 10, 10, 100, 32, 'Icon');
    img := TFtImage.Create(win, 10, 50, 32, 32);

    bmp1 := TFtBitmap.Create(16, 16);
    AssertTrue('bmp1 initially owns handle', bmp1.OwnsHandle);
    btn.SetIconBitmap(bmp1, True);
    AssertFalse('bmp1 releases ownership after SetIconBitmap(True)', bmp1.OwnsHandle);
    bmp1.Free();

    bmp2 := TFtBitmap.Create(24, 24);
    AssertTrue('bmp2 initially owns handle', bmp2.OwnsHandle);
    img.SetBitmap(bmp2, True);
    AssertFalse('bmp2 releases ownership after SetBitmap(True)', bmp2.OwnsHandle);
    bmp2.Free();
  finally
    win.Free();
  end;
end;

{ TWidgetAndControlsTest }

procedure TWidgetAndControlsTest.TestWindowCreation();
var
  win: TFtWindow;
begin
  win := TFtWindow.Create(320, 240, 'Test Window');
  try
    AssertNotNull('Window handle should exist', win.Handle);
    AssertEquals('Window title should match', 'Test Window', win.Title);
    AssertEquals('Window width should be 320', 320, win.Width);
    AssertEquals('Window height should be 240', 240, win.Height);
    win.Title := 'Updated Title';
    AssertEquals('Window title should update', 'Updated Title', win.Title);
  finally
    win.Free();
  end;
end;

procedure TWidgetAndControlsTest.TestWindowExtendedClientArea();
var
  win: TFtWindow;
  ins: TFtWindowControlsInset;
begin
  win := TFtWindow.Create(400, 300, 'ECA Test Window');
  try
    AssertFalse('Default ExtendedClientArea must be false', win.ExtendedClientArea);
    win.ExtendedClientArea := True;
    AssertTrue('ExtendedClientArea must be true after assignment', win.ExtendedClientArea);
    ins := win.WindowControlsInset;
    AssertEquals('Initial Inset.Left should be 0', 0, ins.Left);
    AssertEquals('Initial Inset.Right should be 0', 0, ins.Right);
    AssertEquals('Initial Inset.Top should be 0', 0, ins.Top);
    AssertEquals('Initial Inset.Bottom should be 0', 0, ins.Bottom);
    win.ExtendedClientArea := False;
    AssertFalse('ExtendedClientArea must revert to false', win.ExtendedClientArea);
  finally
    win.Free();
  end;
end;

procedure TWidgetAndControlsTest.TestButtonProperties();
var
  win: TFtWindow;
  btn: TFtButton;
begin
  win := TFtWindow.Create(300, 200, 'BtnTest');
  try
    btn := TFtButton.Create(win, 10, 10, 120, 32, 'Submit');
    AssertNotNull('Button handle should exist', btn.Handle);
    AssertEquals('Button caption should match', 'Submit', btn.Text);
    btn.Text := 'Cancel';
    AssertEquals('Button caption should update', 'Cancel', btn.Text);
    AssertTrue('Button should be enabled by default', btn.Enabled);
    btn.Enabled := False;
    AssertFalse('Button enabled should be false', btn.Enabled);
    btn.Enabled := True;
    AssertEquals('Button default alignment should be center', Ord(fttaCenter), Ord(btn.Alignment));
    btn.Alignment := fttaLeft;
    AssertEquals('Button alignment should update to left', Ord(fttaLeft), Ord(btn.Alignment));
    btn.Alignment := fttaRight;
    AssertEquals('Button alignment should update to right', Ord(fttaRight), Ord(btn.Alignment));
    AssertEquals('Button default padding_x should be 8.0', 8.0, btn.PaddingX);
    btn.PaddingX := 12.0;
    AssertEquals('Button padding_x should update to 12.0', 12.0, btn.PaddingX);
    AssertFalse('Button default Flat should be false', btn.Flat);
    btn.Flat := True;
    AssertTrue('Button Flat should update to true', btn.Flat);
    btn.Flat := False;
    AssertFalse('Button Flat should reset to false', btn.Flat);
  finally
    win.Free();
  end;
end;

procedure TWidgetAndControlsTest.TestLabelAndEntry();
var
  win: TFtWindow;
  lbl: TFtLabel;
  entry: TFtEntry;
begin
  win := TFtWindow.Create(300, 200, 'CtrlTest');
  try
    lbl := TFtLabel.Create(win, 10, 10, 100, 24, 'Username:');
    AssertEquals('Label text should match', 'Username:', lbl.Text);
    lbl.Text := 'Email:';
    AssertEquals('Label text should update', 'Email:', lbl.Text);

    entry := TFtEntry.Create(win, 10, 40, 200, 30);
    AssertNotNull('Entry handle should exist', entry.Handle);
    entry.Text := 'alice@example.com';
    AssertEquals('Entry text should match', 'alice@example.com', entry.Text);
    entry.Placeholder := 'Enter email';
    AssertEquals('Entry placeholder should match', 'Enter email', entry.Placeholder);
    AssertEquals('Entry default corner radius should resolve to CSS border-radius', 5.0, entry.CornerRadius, 0.001);
    entry.CornerRadius := 8.0;
    AssertEquals('Entry corner radius should update to 8.0', 8.0, entry.CornerRadius, 0.001);
  finally
    win.Free();
  end;
end;

procedure TWidgetAndControlsTest.TestSwitchAndCheckBox();
var
  win: TFtWindow;
  sw: TFtSwitch;
  cb: TFtCheckBox;
begin
  win := TFtWindow.Create(300, 200, 'ToggleTest');
  try
    sw := TFtSwitch.Create(win, 10, 10, 50, 24);
    AssertNotNull('Switch handle should exist', sw.Handle);
    sw.Checked := True;
    AssertTrue('Switch checked should be true', sw.Checked);
    sw.Checked := False;
    AssertFalse('Switch checked should be false', sw.Checked);

    cb := TFtCheckBox.Create(win, 10, 50, 120, 24, 'Accept Terms');
    AssertNotNull('CheckBox handle should exist', cb.Handle);
    AssertEquals('CheckBox caption should match', 'Accept Terms', cb.Text);
    cb.Checked := True;
    AssertTrue('CheckBox checked should be true', cb.Checked);
    cb.Checked := False;
    AssertFalse('CheckBox checked should be false', cb.Checked);
  finally
    win.Free();
  end;
end;

procedure TWidgetAndControlsTest.TestWidgetHierarchy();
var
  win: TFtWindow;
  btn: TFtButton;
begin
  win := TFtWindow.Create(300, 200, 'HierarchyTest');
  try
    btn := TFtButton.Create(win, 10, 10, 80, 30, 'Child');
    AssertTrue('Button parent should be window', btn.Parent = win);
    btn.Tag := 12345;
    AssertEquals('Widget tag should match', 12345, btn.Tag);
  finally
    win.Free();
  end;
end;

procedure TWidgetAndControlsTest.TestWidgetVisibilityAndShowing();
var
  win: TFtWindow;
  panel: TFtPanel;
  btn: TFtButton;
begin
  win := TFtWindow.Create(400, 300, 'VisibilityTest');
  try
    panel := TFtPanel.Create(win, 10, 10, 200, 100);
    btn := TFtButton.Create(panel, 5, 5, 80, 30, 'Action');

    { Initial state: window starts hidden, child widgets start visible }
    AssertFalse('Window hidden by default', win.Visible);
    AssertFalse('Window not showing by default', win.Showing);
    AssertTrue('Panel visible by default', panel.Visible);
    AssertFalse('Panel not showing when window is hidden', panel.Showing);
    AssertTrue('Button visible by default', btn.Visible);
    AssertFalse('Button not showing when window is hidden', btn.Showing);

    { Show window -> everything becomes showing }
    win.Show();
    AssertTrue('Window visible after Show()', win.Visible);
    AssertTrue('Window showing after Show()', win.Showing);
    AssertTrue('Panel showing after window Show()', panel.Showing);
    AssertTrue('Button showing after window Show()', btn.Showing);

    { Hide button directly }
    btn.Visible := False;
    AssertFalse('Button not visible after setting False', btn.Visible);
    AssertFalse('Button not showing after setting False', btn.Showing);
    AssertTrue('Panel still showing', panel.Showing);

    { Re-show button via Show() }
    btn.Show();
    AssertTrue('Button visible after Show()', btn.Visible);
    AssertTrue('Button showing after Show()', btn.Showing);

    { Hide parent panel: button.Visible is True, but button.Showing must be False }
    panel.Hide();
    AssertFalse('Panel not visible after Hide()', panel.Visible);
    AssertFalse('Panel not showing after Hide()', panel.Showing);
    AssertTrue('Button visible remains True', btn.Visible);
    AssertFalse('Button showing becomes False when parent hidden', btn.Showing);

    { Re-show panel: button becomes showing again }
    panel.Visible := True;
    AssertTrue('Panel visible after Visible := True', panel.Visible);
    AssertTrue('Panel showing after Visible := True', panel.Showing);
    AssertTrue('Button showing after parent shown', btn.Showing);

    { Hide top-level window: cascades through hierarchy }
    win.Visible := False;
    AssertFalse('Window not visible', win.Visible);
    AssertFalse('Window not showing', win.Showing);
    AssertFalse('Panel not showing when window hidden', panel.Showing);
    AssertFalse('Button not showing when window hidden', btn.Showing);
  finally
    win.Free();
  end;
end;

procedure TWidgetAndControlsTest.TestImageAnimationAndToggleButton();
var
  win: TFtWindow;
  tb: TFtToggleButton;
  img: TFtImage;
  sc: TFtNumberScrubber;
begin
  win := TFtWindow.Create(320, 240, 'AnimAndToggleTest');
  try
    win.WindowClass := 'KiranaTestApp';
    tb := TFtToggleButton.Create(win, 10, 10, 120, 32, 'ToggleMe');
    AssertTrue('TFtToggleButton inherits TFtButton', tb is TFtButton);
    AssertEquals('ToggleButton text matches', 'ToggleMe', tb.Text);

    img := TFtImage.Create(win, 10, 50, 48, 48);
    img.AutoPlay := False;
    AssertFalse('Image AutoPlay false', img.AutoPlay);
    img.AutoPlay := True;
    AssertTrue('Image AutoPlay true', img.AutoPlay);
    img.Play();
    img.Pause();
    img.Stop();
    AssertEquals('Static image frame count >= 0', 0, img.FrameCount);

    sc := TFtNumberScrubber.Create(win, 10, 110, 140, 28, 'Scale');
    sc.SetRange(5.0, 250.0);
    AssertEquals('Scrubber Min reads 5.0', 5.0, sc.Min, 0.001);
    AssertEquals('Scrubber Max reads 250.0', 250.0, sc.Max, 0.001);
  finally
    win.Free();
  end;
end;

{ TLayoutsTest }

procedure TLayoutsTest.TestHBoxAndVBox();
var
  win: TFtWindow;
  hbox: TFtHBox;
  vbox: TFtVBox;
  sp: TFtSpacer;
begin
  win := TFtWindow.Create(400, 300, 'LayoutTest');
  try
    hbox := TFtHBox.Create(win, 0, 0, 400, 50);
    hbox.Gap := 12.0;
    AssertEquals('HBox gap should be 12', 12.0, hbox.Gap);
    hbox.JustifyContent := ftjcSpaceBetween;
    AssertTrue('JustifyContent should be ftjcSpaceBetween', hbox.JustifyContent = ftjcSpaceBetween);

    sp := TFtSpacer.Create(hbox);
    AssertNotNull('Spacer handle should exist', sp.Handle);

    vbox := TFtVBox.Create(win, 0, 60, 200, 200);
    vbox.Gap := 6.0;
    AssertEquals('VBox gap should be 6', 6.0, vbox.Gap);
  finally
    win.Free();
  end;
end;

procedure TLayoutsTest.TestFloatingBarProperties();
var
  win: TFtWindow;
  bar: TFtFloatingBar;
  mx, my: Double;
begin
  win := TFtWindow.Create(500, 400, 'FloatingTest');
  try
    bar := TFtFloatingBar.Create(win, ftamBottomCenter, 240, 48);
    AssertNotNull('Floating bar handle should exist', bar.Handle);
    AssertTrue('Anchor should be ftamBottomCenter', bar.Anchor = ftamBottomCenter);
    bar.SetMargins(16.0, 20.0);
    bar.GetMargins(mx, my);
    AssertEquals('Margin X should be 16', 16.0, mx);
    AssertEquals('Margin Y should be 20', 20.0, my);
    bar.AutoAnchor := True;
    AssertTrue('AutoAnchor should be true', bar.AutoAnchor);
    bar.UpdateAnchor();
  finally
    win.Free();
  end;
end;

procedure TLayoutsTest.TestSizeGroup();
var
  win: TFtWindow;
  btn1, btn2: TFtButton;
  sg: TFtSizeGroup;
begin
  win := TFtWindow.Create(400, 300, 'SizeGroupTest');
  try
    btn1 := TFtButton.Create(win, 10, 10, 60, 30, 'Short');
    btn2 := TFtButton.Create(win, 10, 50, 140, 30, 'Much Longer Caption');

    sg := TFtSizeGroup.Create(ftsgHorizontal);
    try
      sg.Add(btn1);
      sg.Add(btn2);
      sg.Synchronize();
      sg.Remove(btn1);
    finally
      sg.Free();
    end;
  finally
    win.Free();
  end;
end;

procedure TLayoutsTest.TestNotebookConstraintsAndScrolling();
var
  win: TFtWindow;
  nb: TFtNotebook;
  p1, p2, p3: TFtTabPage;
begin
  win := TFtWindow.Create(600, 400, 'NotebookTest');
  try
    nb := TFtNotebook.Create(win, 10, 10, 500, 300);
    p1 := nb.AddTab('Tab One', False);
    p2 := nb.AddTab('Tab Two With Long Title That Might Overflow', True);
    p3 := nb.AddTab('Tab Three', False);

    AssertTrue('TabPage inherits TFtContainer', p1 is TFtContainer);
    AssertTrue('GetPage(0) returns cached p1 instance', nb.GetPage(0) = p1);
    AssertTrue('GetPage(1) returns cached p2 instance', nb.GetPage(1) = p2);

    AssertEquals('PageCount is 3', 3, nb.PageCount);
    AssertEquals('ActiveIndex defaults to 0', 0, nb.ActiveIndex);
    AssertEquals('Default MaxTabWidth is 200.0', 200.0, nb.MaxTabWidth);
    AssertEquals('Default MinTabWidth is 70.0', 70.0, nb.MinTabWidth);
    AssertEquals('Default ScrollOffset is 0.0', 0.0, nb.ScrollOffset);

    // Set custom constraints
    nb.MaxTabWidth := 150.0;
    AssertEquals('MaxTabWidth updated to 150.0', 150.0, nb.MaxTabWidth);

    nb.MinTabWidth := 80.0;
    AssertEquals('MinTabWidth updated to 80.0', 80.0, nb.MinTabWidth);

    // Scrolling operations
    nb.ScrollOffset := 50.0;
    nb.EnsureTabVisible(2);

    nb.ActiveIndex := 1;
    AssertEquals('ActiveIndex updated to 1', 1, nb.ActiveIndex);

    nb.RemoveTab(0);
    AssertEquals('PageCount is 2 after remove', 2, nb.PageCount);

    nb.Clear();
    AssertEquals('PageCount is 0 after clear', 0, nb.PageCount);
  finally
    win.Free();
  end;
end;

{ TViewsTest }

procedure TViewsTest.TestTableColumnsAndRows();
var
  win: TFtWindow;
  tbl: TFtTable;
  rIdx: Integer;
begin
  win := TFtWindow.Create(400, 300, 'TableTest');
  try
    tbl := TFtTable.Create(win, 10, 10, 380, 260);
    tbl.AddColumn('ID', 50.0);
    tbl.AddColumn('Name', 150.0);
    tbl.AddColumn('Role', 120.0);
    AssertEquals('Table column count should be 3', 3, tbl.ColumnCount);

    rIdx := tbl.AddRow();
    tbl.SetCell(rIdx, 0, '1');
    tbl.SetCell(rIdx, 1, 'Alice');
    tbl.SetCell(rIdx, 2, 'Admin');
    AssertEquals('Table row count should be 1', 1, tbl.RowCount);
    AssertEquals('Cell text should match', 'Alice', tbl.GetCell(rIdx, 1));

    AssertEquals('Initial sort order should be none', Ord(ftsoNone), Ord(tbl.ColumnSortOrders[0]));
    tbl.ColumnSortOrders[0] := ftsoAscending;
    AssertEquals('Sort order should be ascending', Ord(ftsoAscending), Ord(tbl.ColumnSortOrders[0]));
    tbl.ColumnSortOrders[0] := ftsoDescending;
    AssertEquals('Sort order should be descending', Ord(ftsoDescending), Ord(tbl.ColumnSortOrders[0]));
    tbl.SetColumnSortOrder(0, ftsoNone);
    AssertEquals('Sort order should be none after reset', Ord(ftsoNone), Ord(tbl.GetColumnSortOrder(0)));
  finally
    win.Free();
  end;
end;

procedure TViewsTest.TestTreeViewNodes();
var
  win: TFtWindow;
  tree: TFtTreeView;
  rootNode, childNode: TFtTreeNode;
begin
  win := TFtWindow.Create(300, 400, 'TreeTest');
  try
    tree := TFtTreeView.Create(win, 10, 10, 280, 360);
    rootNode := tree.AddRoot('Documents');
    AssertNotNull('Root node should exist', rootNode);
    AssertEquals('Node text should match', 'Documents', rootNode.Text);

    childNode := rootNode.AddChild('Projects');
    AssertNotNull('Child node should exist', childNode);
    AssertEquals('Child node text should match', 'Projects', childNode.Text);

    rootNode.Expanded := True;
    AssertTrue('Root node should be expanded', rootNode.Expanded);
    rootNode.Expanded := False;
    AssertFalse('Root node should be collapsed', rootNode.Expanded);
  finally
    win.Free();
  end;
end;

procedure TViewsTest.TestIconView();
var
  win: TFtWindow;
  iv: TFtIconView;
  idx0, idx1: Integer;
begin
  win := TFtWindow.Create(500, 400, 'IconViewTest');
  try
    iv := TFtIconView.Create(win, 10, 10, 480, 360);
    idx0 := iv.AddItem('Document.pdf');
    iv.Subtexts[idx0] := '1.2 MB';
    idx1 := iv.AddItem('Photo.png');
    iv.Subtexts[idx1] := '3.4 MB';
    iv.IconNames[idx1] := 'file-image';

    AssertEquals('IconView item count should be 2', 2, iv.ItemCount);
    AssertEquals('Item 0 caption should match', 'Document.pdf', iv.Texts[idx0]);
    AssertEquals('Item 0 subtext should match', '1.2 MB', iv.Subtexts[idx0]);
    AssertEquals('Item 1 caption should match', 'Photo.png', iv.Texts[idx1]);
    AssertEquals('Item 1 icon name should match', 'file-image', iv.IconNames[idx1]);

    iv.ZoomLevel := ftizLarge;
    AssertEquals('ZoomLevel should be large', Ord(ftizLarge), Ord(iv.ZoomLevel));
    AssertEquals('Icon size for large should be 64', 64, iv.IconSize);

    iv.ZoomIn();
    AssertEquals('ZoomLevel should be huge after ZoomIn', Ord(ftizHuge), Ord(iv.ZoomLevel));
    AssertEquals('Icon size for huge should be 96', 96, iv.IconSize);

    iv.ZoomOut();
    AssertEquals('ZoomLevel should be large after ZoomOut', Ord(ftizLarge), Ord(iv.ZoomLevel));

    iv.SelectedIndex := idx1;
    AssertEquals('Selected index should be 1', idx1, iv.SelectedIndex);
    AssertTrue('Item 1 should be selected', iv.IsItemSelected(idx1));

    iv.ClearSelection();
    AssertEquals('Selected index after clear should be -1', -1, iv.SelectedIndex);

    iv.Clear();
    AssertEquals('Item count after clear should be 0', 0, iv.ItemCount);
  finally
    win.Free();
  end;
end;

procedure TViewsTest.TestTableColumnResizeAndAutoFit();
var
  win: TFtWindow;
  tbl: TFtTable;
  rIdx: Integer;
begin
  win := TFtWindow.Create(500, 300, 'TableResizeTest');
  try
    tbl := TFtTable.Create(win, 10, 10, 480, 260);
    tbl.AddColumn('Key', 80.0);
    tbl.AddColumn('Description', 160.0);
    rIdx := tbl.AddRow();
    tbl.SetCell(rIdx, 0, 'alpha');
    tbl.SetCell(rIdx, 1, 'A longer sample table description');

    tbl.AllowColumnResize := True;
    AssertTrue('AllowColumnResize should be true', tbl.AllowColumnResize);
    tbl.SetColumnResizable(0, False);
    AssertFalse('Column 0 resizable should be false', tbl.GetColumnResizable(0));
    tbl.SetColumnMinWidth(1, 90.0);
    AssertEquals('Column 1 min width should be 90', 90.0, tbl.GetColumnMinWidth(1), 0.001);
    tbl.SetColumnMaxWidth(1, 320.0);
    AssertEquals('Column 1 max width should be 320', 320.0, tbl.GetColumnMaxWidth(1), 0.001);
    tbl.AutoFitColumn(1);
    tbl.AutoFitColumns();
    tbl.Clear();
    AssertEquals('RowCount after Clear is 0', 0, tbl.RowCount);
    AssertEquals('ColumnCount retained after Clear', 2, tbl.ColumnCount);
  finally
    win.Free();
  end;
end;

procedure TViewsTest.TestTreeViewNodeCaching();
var
  win: TFtWindow;
  tree: TFtTreeView;
  rootNode, childNode: TFtTreeNode;
begin
  win := TFtWindow.Create(300, 400, 'TreeCacheTest');
  try
    tree := TFtTreeView.Create(win, 10, 10, 280, 360);
    rootNode := tree.AddRoot('Workspace');
    childNode := rootNode.AddChild('src');
    AssertTrue('tree.Root.Children[0] returns same cached wrapper', tree.Root.Children[0] = rootNode);
    AssertTrue('childNode.Parent returns same cached wrapper', childNode.Parent = rootNode);
    AssertTrue('rootNode.Children[0] returns same cached wrapper', rootNode.Children[0] = childNode);
    tree.Clear();
    AssertEquals('Root ChildCount is 0 after Clear', 0, tree.Root.ChildCount);
  finally
    win.Free();
  end;
end;

{ TCreativeToolsTest }

procedure TCreativeToolsTest.TestCamera2DTransform();
var
  cam: TFtCamera2D;
  sx, sy, wx, wy: Double;
begin
  cam := TFtCamera2D.Create();
  try
    cam.SetPan(100.0, 50.0);
    cam.Zoom := 2.0;

    cam.WorldToScreen(0.0, 0.0, sx, sy);
    cam.ScreenToWorld(sx, sy, wx, wy);
    AssertTrue('Roundtrip X should match within epsilon', Abs(wx - 0.0) < 0.01);
    AssertTrue('Roundtrip Y should match within epsilon', Abs(wy - 0.0) < 0.01);
  finally
    cam.Free();
  end;
end;

procedure TCreativeToolsTest.TestRulerProperties();
var
  win: TFtWindow;
  ruler: TFtRuler;
begin
  win := TFtWindow.Create(400, 300, 'RulerTest');
  try
    ruler := TFtRuler.Create(win, ftoHorizontal, 0, 0, 400, 24);
    AssertNotNull('Ruler handle should exist', ruler.Handle);
    ruler.SetOriginAndScale(50.0, 1.5);
    ruler.Thickness := 28;
    ruler.ShowPointer := True;
    ruler.UnitKind := ftruPixels;
    AssertTrue('Ruler UnitKind should be ftruPixels', ruler.UnitKind = ftruPixels);
  finally
    win.Free();
  end;
end;

procedure TCreativeToolsTest.TestScrubberProperties();
var
  win: TFtWindow;
  scrub: TFtNumberScrubber;
begin
  win := TFtWindow.Create(300, 200, 'ScrubTest');
  try
    scrub := TFtNumberScrubber.Create(win, 10, 10, 120, 28, 'Radius');
    AssertNotNull('Scrubber handle should exist', scrub.Handle);
    scrub.SetRange(0.0, 100.0);
    scrub.Decimals := 1;
    scrub.Value := 42.0;
    AssertEquals('Scrubber initial value should be 42', 42.0, scrub.Value);
    scrub.Value := 75.5;
    AssertEquals('Scrubber value should update', 75.5, scrub.Value);
    scrub.Suffix := ' px';
  finally
    win.Free();
  end;
end;

{ TGPUTest }

procedure TGPUTest.TestTessMesh();
var
  mesh: TFtTessMesh;
begin
  mesh := TFtTessMesh.Create();
  try
    AssertNotNull('Mesh handle should exist', mesh.Handle);
    AssertEquals('Initial vertex count should be 0', 0, mesh.VertexCount);
    AssertEquals('Initial index count should be 0', 0, mesh.IndexCount);
  finally
    mesh.Free();
  end;
end;

procedure TGPUTest.TestRenderBatch();
var
  batch: TFtRenderBatch;
  stats: TFtBatchStats;
begin
  batch := TFtRenderBatch.Create();
  try
    AssertNotNull('Batch handle should exist', batch.Handle);
    batch.Clear();
    batch.EmitRect(10, 10, 100, 50, $FF0000FF, 0);
    stats := batch.GetStats();
    AssertTrue('Draw calls or vertices should be updated', (stats.draw_calls > 0) or (stats.vertex_count > 0));
  finally
    batch.Free();
  end;
end;

{ TFTMLIntegrationTest }

function HostNativeAdd(const AArgs: array of TFloriaJSValue; AThis: TFloriaJSValue): TFloriaJSValue;
begin
  if Length(AArgs) >= 2 then
    Result := JSMakeNumber(AArgs[0].ToNumber() + AArgs[1].ToNumber())
  else
    Result := JSMakeNumber(0.0);
end;

procedure TFTMLIntegrationTest.TestFTMLHostCreation();
var
  win: TFtWindow;
  host: TFtFTMLHost;
begin
  win := TFtWindow.Create(400, 300, 'Test Win');
  try
    host := TFtFTMLHost.Create(win, 0, 0, 400, 300);
    AssertNotNull('Host engine should be initialized', host.Engine);
    AssertNull('Initial RootItem is nil', host.RootItem);
    AssertNull('Initial RootWidget is nil', host.RootWidget);
    AssertFalse('Should have no errors', host.HasErrors);
  finally
    win.Free();
  end;
end;

procedure TFTMLIntegrationTest.TestFTMLLoadStringAndHierarchy();
var
  win: TFtWindow;
  host: TFtFTMLHost;
  root: TFloriaFTMLItem;
  cardW, titleW, btnW: TFtWidget;
const
  SRC =
    'Rectangle {' + LineEnding +
    '  id: mainCard;' + LineEnding +
    '  width: 300; height: 200;' + LineEnding +
    '  cornerRadius: 8;' + LineEnding +
    '  color: "#222233";' + LineEnding +
    '  Label {' + LineEnding +
    '    id: titleLabel;' + LineEnding +
    '    text: "Welcome to FTML";' + LineEnding +
    '  }' + LineEnding +
    '  Button {' + LineEnding +
    '    id: actionBtn;' + LineEnding +
    '    text: "Click Here";' + LineEnding +
    '  }' + LineEnding +
    '}';
begin
  win := TFtWindow.Create(400, 300, 'Test Win');
  try
    host := TFtFTMLHost.Create(win, 0, 0, 400, 300);
    root := host.LoadString(SRC);
    AssertNotNull('Root item returned', root);
    AssertEquals('Root item type', 'Rectangle', root.TypeName);
    AssertEquals('Root item ID', 'mainCard', root.Id);

    cardW := host.FindWidget('mainCard');
    AssertNotNull('Found mainCard widget', cardW);
    AssertTrue('mainCard is TFtContainer', cardW is TFtContainer);
    AssertEquals('Container radius', 8.0, TFtContainer(cardW).CornerRadius, 0.001);

    titleW := host.FindWidget('titleLabel');
    AssertNotNull('Found titleLabel widget', titleW);
    AssertTrue('titleLabel is TFtLabel', titleW is TFtLabel);
    AssertEquals('titleLabel text', 'Welcome to FTML', TFtLabel(titleW).Text);

    btnW := host.FindWidget('actionBtn');
    AssertNotNull('Found actionBtn widget', btnW);
    AssertTrue('actionBtn is TFtButton', btnW is TFtButton);
    AssertEquals('actionBtn caption', 'Click Here', TFtButton(btnW).Text);
  finally
    win.Free();
  end;
end;

procedure TFTMLIntegrationTest.TestFTMLReactivePropertyPropagation();
var
  win: TFtWindow;
  host: TFtFTMLHost;
  root: TFloriaFTMLItem;
  labelW: TFtWidget;
const
  SRC =
    'Rectangle {' + LineEnding +
    '  id: root;' + LineEnding +
    '  property string statusMsg: "Initializing";' + LineEnding +
    '  Label {' + LineEnding +
    '    id: statusLbl;' + LineEnding +
    '    text: "Status: " + root.statusMsg;' + LineEnding +
    '  }' + LineEnding +
    '}';
begin
  win := TFtWindow.Create(400, 300, 'Test Win');
  try
    host := TFtFTMLHost.Create(win, 0, 0, 400, 300);
    root := host.LoadString(SRC);
    AssertNotNull('Root item', root);

    labelW := host.FindWidget('statusLbl');
    AssertNotNull('Found statusLbl', labelW);
    AssertEquals('Initial label text', 'Status: Initializing', TFtLabel(labelW).Text);

    // Update statusMsg on root
    root.SetProperty('statusMsg', JSMakeString('Ready'));
    host.SyncProperties();
    AssertEquals('Updated label text', 'Status: Ready', TFtLabel(labelW).Text);
  finally
    win.Free();
  end;
end;

procedure TFTMLIntegrationTest.TestFTMLButtonClickSignalExecution();
var
  win: TFtWindow;
  host: TFtFTMLHost;
  root: TFloriaFTMLItem;
  btnW, countW: TFtWidget;
const
  SRC =
    'Rectangle {' + LineEnding +
    '  id: counterRoot;' + LineEnding +
    '  property int count: 0;' + LineEnding +
    '  Button {' + LineEnding +
    '    id: incBtn;' + LineEnding +
    '    text: "Add";' + LineEnding +
    '    onClicked: {' + LineEnding +
    '      counterRoot.count = counterRoot.count + 1;' + LineEnding +
    '    }' + LineEnding +
    '  }' + LineEnding +
    '  Label {' + LineEnding +
    '    id: countLbl;' + LineEnding +
    '    text: "Count: " + counterRoot.count;' + LineEnding +
    '  }' + LineEnding +
    '}';
begin
  win := TFtWindow.Create(400, 300, 'Test Win');
  try
    host := TFtFTMLHost.Create(win, 0, 0, 400, 300);
    root := host.LoadString(SRC);
    AssertNotNull('Loaded root', root);

    btnW := host.FindWidget('incBtn');
    countW := host.FindWidget('countLbl');
    AssertNotNull('btn found', btnW);
    AssertNotNull('countLbl found', countW);
    AssertEquals('Initial count text', 'Count: 0', TFtLabel(countW).Text);

    // Simulate clicking button through FTML emit signal
    host.EmitItemSignal(host.FindItem('incBtn'), 'clicked');
    AssertEquals('Count text after 1st click', 'Count: 1', TFtLabel(countW).Text);
    AssertEquals('Property value', 1.0, root.GetPropertyAsNumber('count'), 0.001);

    host.EmitItemSignal(host.FindItem('incBtn'), 'clicked');
    AssertEquals('Count text after 2nd click', 'Count: 2', TFtLabel(countW).Text);
    AssertEquals('Property value', 2.0, root.GetPropertyAsNumber('count'), 0.001);
  finally
    win.Free();
  end;
end;

procedure TFTMLIntegrationTest.TestFTMLHostFunctionInterop();
var
  win: TFtWindow;
  host: TFtFTMLHost;
  val: TFloriaJSValue;
begin
  win := TFtWindow.Create(400, 300, 'Test Win');
  try
    host := TFtFTMLHost.Create(win, 0, 0, 400, 300);
    host.RegisterFunction('addNumbers', @HostNativeAdd);
    val := host.Evaluate('addNumbers(17, 25);');
    AssertTrue('Result is number', val.IsNumber());
    AssertEquals('17 + 25 = 42', 42.0, val.NumVal, 0.001);
  finally
    win.Free();
  end;
end;

procedure TFTMLIntegrationTest.TestFTMLWindowLifecycle();
var
  ftmlWin: TFtFTMLWindow;
  root: TFloriaFTMLItem;
  bgW: TFtWidget;
begin
  ftmlWin := TFtFTMLWindow.Create(600, 400, 'Declarative FTML Window');
  try
    root := ftmlWin.LoadString('Rectangle { id: bgView; width: parent.width; height: parent.height; }');
    AssertNotNull('Root loaded into window', root);
    bgW := ftmlWin.FindWidget('bgView');
    AssertNotNull('Found bgView widget in window', bgW);

    // Test resize delegation
    ftmlWin.SetBounds(0, 0, 800, 500);
    AssertEquals('Host width updated', 800, ftmlWin.Host.Width);
    AssertEquals('Host height updated', 500, ftmlWin.Host.Height);
  finally
    ftmlWin.Free();
  end;
end;

procedure TFTMLIntegrationTest.TestFTMLAnchorsAndGeometry();
var
  win: TFtWindow;
  host: TFtFTMLHost;
  root: TFloriaFTMLItem;
  headerW, bodyW: TFtWidget;
const
  SRC =
    'Rectangle {' + LineEnding +
    '  id: rootCard;' + LineEnding +
    '  width: 600; height: 400;' + LineEnding +
    '  Rectangle {' + LineEnding +
    '    id: header;' + LineEnding +
    '    anchors.top: parent.top;' + LineEnding +
    '    anchors.left: parent.left;' + LineEnding +
    '    anchors.right: parent.right;' + LineEnding +
    '    anchors.margins: 20;' + LineEnding +
    '    height: 80;' + LineEnding +
    '  }' + LineEnding +
    '  Rectangle {' + LineEnding +
    '    id: body;' + LineEnding +
    '    anchors.top: header.bottom;' + LineEnding +
    '    anchors.left: parent.left;' + LineEnding +
    '    anchors.right: parent.right;' + LineEnding +
    '    anchors.bottom: parent.bottom;' + LineEnding +
    '    anchors.margins: 20;' + LineEnding +
    '    anchors.topMargin: 10;' + LineEnding +
    '  }' + LineEnding +
    '}';
begin
  win := TFtWindow.Create(600, 400, 'Test Anchors');
  try
    host := TFtFTMLHost.Create(win, 0, 0, 600, 400);
    root := host.LoadString(SRC);
    AssertNotNull('Loaded root', root);

    headerW := host.FindWidget('header');
    AssertNotNull('Header widget found', headerW);
    // Header bounds: x = 20, y = 20, width = 600 - 20 - 20 = 560, height = 80
    AssertEquals('Header X', 20, headerW.X);
    AssertEquals('Header Y', 20, headerW.Y);
    AssertEquals('Header Width', 560, headerW.Width);
    AssertEquals('Header Height', 80, headerW.Height);

    bodyW := host.FindWidget('body');
    AssertNotNull('Body widget found', bodyW);
    // Body bounds: x = 20, y = 20 + 80 + 10 = 110, width = 560, height = 400 - 20 - 110 = 270
    AssertEquals('Body X', 20, bodyW.X);
    AssertEquals('Body Y', 110, bodyW.Y);
    AssertEquals('Body Width', 560, bodyW.Width);
    AssertEquals('Body Height', 270, bodyW.Height);

    // Test resize reflow
    host.SetBounds(0, 0, 800, 500);
    root.Width := 800;
    root.Height := 500;
    host.SyncProperties();

    AssertEquals('Header Width after resize', 760, headerW.Width);
    AssertEquals('Body Width after resize', 760, bodyW.Width);
    AssertEquals('Body Height after resize', 370, bodyW.Height);
  finally
    win.Free();
  end;
end;

procedure TFTMLIntegrationTest.TestFTMLFlexBoxAndGridContainers();
var
  win: TFtWindow;
  host: TFtFTMLHost;
  root: TFloriaFTMLItem;
  flexW, gridW, btn1W, cellW: TFtWidget;
const
  SRC =
    'Rectangle {' + LineEnding +
    '  id: container;' + LineEnding +
    '  width: 500; height: 500;' + LineEnding +
    '  FlexBox {' + LineEnding +
    '    id: myFlex;' + LineEnding +
    '    direction: "row";' + LineEnding +
    '    wrap: "wrap";' + LineEnding +
    '    justifyContent: "space-between";' + LineEnding +
    '    gap: 12;' + LineEnding +
    '    Button {' + LineEnding +
    '      id: flexBtn1;' + LineEnding +
    '      text: "F1";' + LineEnding +
    '      flexGrow: 2.0;' + LineEnding +
    '      alignSelf: "center";' + LineEnding +
    '    }' + LineEnding +
    '  }' + LineEnding +
    '  Grid {' + LineEnding +
    '    id: myGrid;' + LineEnding +
    '    columns: 3; rows: 2;' + LineEnding +
    '    columnGap: 8; rowGap: 16;' + LineEnding +
    '    Rectangle {' + LineEnding +
    '      id: gridCell1;' + LineEnding +
    '      gridColumn: 1; gridRow: 0; colSpan: 2;' + LineEnding +
    '    }' + LineEnding +
    '  }' + LineEnding +
    '}';
begin
  win := TFtWindow.Create(500, 500, 'Test Layouts');
  try
    host := TFtFTMLHost.Create(win, 0, 0, 500, 500);
    root := host.LoadString(SRC);
    AssertNotNull('Loaded root', root);

    flexW := host.FindWidget('myFlex');
    AssertNotNull('FlexBox found', flexW);
    AssertTrue('flexW is TFtFlexBox', flexW is TFtFlexBox);
    AssertTrue('Direction is ftfdRow', TFtFlexBox(flexW).Direction = ftfdRow);
    AssertTrue('Wrap is ftfwWrap', TFtFlexBox(flexW).Wrap = ftfwWrap);
    AssertTrue('JustifyContent is ftjcSpaceBetween', TFtFlexBox(flexW).JustifyContent = ftjcSpaceBetween);
    AssertEquals('Gap is 12', 12.0, TFtFlexBox(flexW).Gap, 0.001);

    btn1W := host.FindWidget('flexBtn1');
    AssertNotNull('flexBtn1 found', btn1W);
    AssertEquals('Button flexGrow', 2.0, btn1W.FlexGrow, 0.001);
    AssertTrue('Button alignSelf', btn1W.AlignSelf = ftasCenter);

    gridW := host.FindWidget('myGrid');
    AssertNotNull('Grid found', gridW);
    AssertTrue('gridW is TFtGrid', gridW is TFtGrid);
    AssertEquals('Grid columns', 3, TFtGrid(gridW).ColumnCount);
    AssertEquals('Grid rows', 2, TFtGrid(gridW).RowCount);

    cellW := host.FindWidget('gridCell1');
    AssertNotNull('gridCell1 found', cellW);
  finally
    win.Free();
  end;
end;

procedure TFTMLIntegrationTest.TestFTMLContainerAndPanel();
var
  win: TFtWindow;
  host: TFtFTMLHost;
  root: TFloriaFTMLItem;
  contW, panW, rectW: TFtWidget;
const
  SRC =
    'Container {' + LineEnding +
    '  id: rootContainer;' + LineEnding +
    '  width: 500; height: 400;' + LineEnding +
    '  Container {' + LineEnding +
    '    id: childBox;' + LineEnding +
    '    width: 200; height: 100;' + LineEnding +
    '  }' + LineEnding +
    '  Panel {' + LineEnding +
    '    id: childPanel;' + LineEnding +
    '    width: 200; height: 100;' + LineEnding +
    '    cornerRadius: 8;' + LineEnding +
    '  }' + LineEnding +
    '  Rectangle {' + LineEnding +
    '    id: childRect;' + LineEnding +
    '    width: 100; height: 50;' + LineEnding +
    '  }' + LineEnding +
    '}';
begin
  win := TFtWindow.Create(500, 400, 'Test Container Panel');
  try
    host := TFtFTMLHost.Create(win, 0, 0, 500, 400);
    // Root container must be transparent (DrawFrame = False)
    AssertFalse('Host DrawFrame is False', host.DrawFrame);

    root := host.LoadString(SRC);
    AssertNotNull('Root item parsed', root);
    AssertEquals('Root item type', 'Container', root.TypeName);

    // Child Container: transparent (DrawFrame = False)
    contW := host.FindWidget('childBox');
    AssertNotNull('childBox widget found', contW);
    AssertTrue('childBox is TFtContainer', contW is TFtContainer);
    AssertFalse('childBox is not TFtPanel', contW is TFtPanel);
    AssertFalse('childBox DrawFrame is False', TFtContainer(contW).DrawFrame);

    // Child Panel: styled (DrawFrame = True, is TFtPanel)
    panW := host.FindWidget('childPanel');
    AssertNotNull('childPanel widget found', panW);
    AssertTrue('childPanel is TFtPanel', panW is TFtPanel);
    AssertTrue('childPanel DrawFrame is True', TFtPanel(panW).DrawFrame);
    AssertEquals('childPanel radius is 8.0', 8.0, TFtPanel(panW).CornerRadius, 0.001);

    // Child Rectangle: flat shape (DrawFrame = False)
    rectW := host.FindWidget('childRect');
    AssertNotNull('childRect widget found', rectW);
    AssertTrue('childRect is TFtContainer', rectW is TFtContainer);
    AssertFalse('childRect is not TFtPanel', rectW is TFtPanel);
    AssertFalse('childRect DrawFrame is False', TFtContainer(rectW).DrawFrame);
  finally
    win.Free();
  end;
end;

procedure TFTMLIntegrationTest.TestFTMLReadComponentRes();
const
  RES_MARKUP =
    'Container {' + LineEnding +
    '  id: testResRoot;' + LineEnding +
    '  width: 450; height: 350;' + LineEnding +
    '  Button {' + LineEnding +
    '    id: testResBtn;' + LineEnding +
    '    text: "Resource Button";' + LineEnding +
    '  }' + LineEnding +
    '}';
var
  src: string;
  form: TFtFTMLForm;
  btn: TFtWidget;
begin
  // Non-existent design returns false
  AssertFalse('Non-existent design returns False', ReadComponentRes('TNonExistentDesign', src));

  // Register in-memory FTML resource
  RegisterFTMLResource('TTestFormRes', 'test_form.ftml', PChar(RES_MARKUP), Length(RES_MARKUP));

  // ReadComponentRes loads raw string
  AssertTrue('ReadComponentRes loads registered design', ReadComponentRes('TTestFormRes', src));
  AssertEquals('Loaded string matches markup', RES_MARKUP, src);

  // TFtFTMLForm creates window and resolves via ReadComponentRes
  form := TFtFTMLForm.Create(450, 350, 'Resource Bound Form', 'TTestFormRes');
  try
    AssertEquals('Form design name', 'TTestFormRes', form.DesignName);
    AssertNotNull('Form root item exists', form.RootItem);
    btn := form.FindWidget('testResBtn');
    AssertNotNull('Widget from resource found', btn);
    AssertTrue('Widget is TFtButton', btn is TFtButton);
    AssertEquals('Button text matches', 'Resource Button', TFtButton(btn).Text);

    // Explicit ReadComponentRes call on form instance
    AssertTrue('Explicit ReadComponentRes call succeeds', form.ReadComponentRes('TTestFormRes'));
  finally
    form.Free();
  end;
end;

procedure TFTMLIntegrationTest.TestFTMLEmbedderModule();
var
  embedder: TFtFTMLEmbedder;
  item: TFtFTMLEmbedItem;
  tmpRes: string;
begin
  embedder := TFtFTMLEmbedder.Create();
  try
    embedder.AddSource('TModuleTestWin', 'test_win.ftml', 'Container { id: moduleBox; width: 100; height: 100; }');
    AssertEquals('Embedder item count is 1', 1, embedder.ItemCount);
    item := embedder.GetItem(0);
    AssertEquals('Form name is TModuleTestWin', 'TModuleTestWin', item.FormName);
    AssertEquals('File name is test_win.ftml', 'test_win.ftml', item.FileName);

    tmpRes := '/tmp/ftpas_module_test.res';
    if FileExists(tmpRes) then DeleteFile(tmpRes);
    embedder.EmitRes(tmpRes);
    AssertTrue('Emitted .res file exists', FileExists(tmpRes));
    DeleteFile(tmpRes);
  finally
    embedder.Free();
  end;
end;

procedure TFTMLIntegrationTest.TestFTMLDeclarativeVisibility();
const
  MARKUP =
    'Container {' + LineEnding +
    '  id: rootBox;' + LineEnding +
    '  width: 400; height: 300;' + LineEnding +
    '  Button {' + LineEnding +
    '    id: visBtn;' + LineEnding +
    '    text: "Visible Button";' + LineEnding +
    '    visible: true;' + LineEnding +
    '  }' + LineEnding +
    '  Panel {' + LineEnding +
    '    id: hiddenPanel;' + LineEnding +
    '    visible: false;' + LineEnding +
    '    height: 50;' + LineEnding +
    '    Button {' + LineEnding +
    '      id: childBtn;' + LineEnding +
    '      text: "Child in Hidden";' + LineEnding +
    '    }' + LineEnding +
    '  }' + LineEnding +
    '}';
var
  win: TFtFTMLWindow;
  btn, pan, cbtn: TFtWidget;
begin
  win := TFtFTMLWindow.Create(400, 300, 'VisTest');
  try
    win.LoadString(MARKUP);
    btn := win.FindWidget('visBtn');
    pan := win.FindWidget('hiddenPanel');
    cbtn := win.FindWidget('childBtn');
    AssertNotNull('visBtn should exist', btn);
    AssertNotNull('hiddenPanel should exist', pan);
    AssertNotNull('childBtn should exist', cbtn);

    AssertTrue('visBtn is visible', btn.Visible);
    AssertFalse('hiddenPanel is not visible', pan.Visible);
    AssertFalse('hiddenPanel is not showing', pan.Showing);
    AssertFalse('childBtn is not showing because parent panel is hidden', cbtn.Showing);

    // Dynamic visibility change
    pan.Visible := True;
    AssertTrue('hiddenPanel is visible after pan.Visible := True', pan.Visible);
  finally
    win.Free();
  end;
end;

procedure TFTMLIntegrationTest.TestFTMLNotebookProperties();
var
  win: TFtWindow;
  host: TFtFTMLHost;
  nbW: TFtWidget;
  nb: TFtNotebook;
const
  SRC =
    'Notebook {' + LineEnding +
    '  id: myNotebook;' + LineEnding +
    '  width: 500; height: 300;' + LineEnding +
    '  maxTabWidth: 160;' + LineEnding +
    '  minTabWidth: 80;' + LineEnding +
    '  tabHeight: 36;' + LineEnding +
    '  Tab { id: tab1; title: "First Tab"; }' + LineEnding +
    '  Tab { id: tab2; title: "Second Tab With Long Title"; }' + LineEnding +
    '}' + LineEnding;
begin
  win := TFtWindow.Create(500, 400, 'Test Notebook FTML');
  try
    host := TFtFTMLHost.Create(win, 0, 0, 500, 400);
    AssertNotNull('LoadString should succeed', host.LoadString(SRC));
    nbW := host.FindWidget('myNotebook');
    AssertNotNull('Notebook widget resolved', nbW);
    AssertTrue('Widget is TFtNotebook', nbW is TFtNotebook);
    nb := TFtNotebook(nbW);
    AssertEquals('MaxTabWidth parsed from FTML', 160.0, nb.MaxTabWidth);
    AssertEquals('MinTabWidth parsed from FTML', 80.0, nb.MinTabWidth);
    AssertEquals('TabHeight parsed from FTML', 36.0, nb.TabHeight);
    AssertEquals('PageCount is 2', 2, nb.PageCount);
  finally
    win.Free();
  end;
end;

type
  TTestECAWindow = class(TFtFTMLWindow)
  public
    procedure TriggerControlsInset(const AInset: TFtWindowControlsInset);
  end;

procedure TTestECAWindow.TriggerControlsInset(const AInset: TFtWindowControlsInset);
begin
  DoControlsInsetChanged(AInset);
end;

procedure TFTMLIntegrationTest.TestFTMLExtendedClientAreaDeclarative();
var
  win: TTestECAWindow;
  w: TFtWidget;
const
  SRC =
    'Window {' + LineEnding +
    '  id: mainWindow;' + LineEnding +
    '  title: "Declarative ECA Browser";' + LineEnding +
    '  extendedClientArea: true;' + LineEnding +
    '  Rectangle {' + LineEnding +
    '    id: headerBar;' + LineEnding +
    '    x: mainWindow.controlsInsetLeft;' + LineEnding +
    '    y: 0; width: 400; height: 34;' + LineEnding +
    '  }' + LineEnding +
    '}' + LineEnding;
begin
  win := TTestECAWindow.Create(600, 400, 'Original Title');
  try
    AssertFalse('Default ECA is false', win.ExtendedClientArea);
    AssertNotNull('FTML root item should load', win.LoadString(SRC));
    AssertTrue('Window ECA must be activated by FTML declaration', win.ExtendedClientArea);
    AssertEquals('Window title must be updated from FTML declaration', 'Declarative ECA Browser', win.Title);

    // Simulate inset update from window manager
    win.TriggerControlsInset(FtControlsInset(85, 0, 34, 0));
    AssertEquals('WindowControlsInset.Left should be 85', 85, win.WindowControlsInset.Left);
    AssertEquals('WindowControlsInset.Top should be 34', 34, win.WindowControlsInset.Top);

    // Verify reactive property update on root item
    AssertEquals('FTML rootItem.controlsInsetLeft should reactively be 85', 85.0, win.RootItem.GetPropertyAsNumber('controlsInsetLeft', 0.0), 0.001);
    w := win.FindWidget('headerBar');
    AssertNotNull('headerBar widget should exist', w);
    AssertEquals('Header bar X should update reactively from controlsInsetLeft', 85, w.X);
  finally
    win.Free();
  end;
end;

procedure TFTMLIntegrationTest.TestFTMLUrlEntryDeclarative();
var
  win: TFtFTMLWindow;
  w: TFtWidget;
  urlEntry: TFtUrlEntry;
const
  SRC =
    'Window {' + LineEnding +
    '  id: mainWindow;' + LineEnding +
    '  property string currentUrl: "https://floria.dev/overview";' + LineEnding +
    '  property int secState: 0;' + LineEnding +
    '  UrlEntry {' + LineEnding +
    '    id: omniBox;' + LineEnding +
    '    width: 500; height: 36;' + LineEnding +
    '    url: mainWindow.currentUrl;' + LineEnding +
    '    cornerRadius: 18;' + LineEnding +
    '    showSecurityChip: true;' + LineEnding +
    '    showBookmarkButton: true;' + LineEnding +
    '    securityState: mainWindow.secState;' + LineEnding +
    '  }' + LineEnding +
    '}' + LineEnding;
begin
  win := TFtFTMLWindow.Create(600, 400, 'UrlEntry Test');
  try
    AssertNotNull('FTML root item should load', win.LoadString(SRC));
    w := win.FindWidget('omniBox');
    AssertNotNull('omniBox widget should exist', w);
    AssertTrue('omniBox must be an instance of TFtUrlEntry', w is TFtUrlEntry);

    urlEntry := TFtUrlEntry(w);
    AssertEquals('Initial URL must match FTML binding', 'https://floria.dev/overview', urlEntry.Url);
    AssertEquals('CornerRadius must be 18.0', 18.0, urlEntry.CornerRadius, 0.001);
    AssertTrue('ShowSecurityChip must be true', urlEntry.ShowSecurityChip);
    AssertTrue('ShowBookmarkButton must be true', urlEntry.ShowBookmarkButton);
    AssertEquals('SecurityState must be ftussSecure (0)', Integer(ftussSecure), Integer(urlEntry.SecurityState));

    // Reactive update from JavaScript / FTML property
    win.Evaluate('mainWindow.currentUrl = "https://floria.dev/updated-url";');
    win.Evaluate('mainWindow.secState = 1;');
    win.SyncProperties();

    AssertEquals('Reactive URL must update in TFtUrlEntry', 'https://floria.dev/updated-url', urlEntry.Url);
    AssertEquals('Reactive SecurityState must update to ftussInsecure (1)', Integer(ftussInsecure), Integer(urlEntry.SecurityState));
  finally
    win.Free();
  end;
end;

procedure TFTMLIntegrationTest.TestFTMLRemainingWidgetsDeclarative();
var
  win: TFtFTMLWindow;
  cbW, pbW, wbW, scW, ruW, fbW, fgW, tvW, tbW, pmW, ueW, segW: TFtWidget;
  cb: TFtComboBox;
  seg: TFtSegmentedControl;
  pb: TFtPathBar;
  wb: TFtWindowButton;
  sc: TFtNumberScrubber;
  ru: TFtRuler;
  fb: TFtFloatingBar;
  fg: TFtFormGrid;
  tv: TFtTreeView;
  tb: TFtTable;
  pm: TFtPopupMenu;
const
  SRC =
    'Window {' + LineEnding +
    '  id: mainWindow;' + LineEnding +
    '  property int comboIdx: 1;' + LineEnding +
    '  property string currentPath: "/home/user/documents";' + LineEnding +
    '  property double scrubVal: 42.5;' + LineEnding +
    '  property int selectedTableRow: 0;' + LineEnding +
    '' + LineEnding +
    '  ComboBox {' + LineEnding +
    '    id: myCombo;' + LineEnding +
    '    width: 180; height: 32;' + LineEnding +
    '    placeholder: "Select item...";' + LineEnding +
    '    selectedIndex: mainWindow.comboIdx;' + LineEnding +
    '    Item { text: "Alpha"; }' + LineEnding +
    '    Item { text: "Beta"; }' + LineEnding +
    '    Item { text: "Gamma"; }' + LineEnding +
    '  }' + LineEnding +
    '' + LineEnding +
    '  SegmentedControl {' + LineEnding +
    '    id: mySegCtrl;' + LineEnding +
    '    items: "100%, 125%, 150%, 175%, 200%";' + LineEnding +
    '    selectedIndex: 2;' + LineEnding +
    '  }' + LineEnding +
    '' + LineEnding +
    '  PathBar {' + LineEnding +
    '    id: myPathBar;' + LineEnding +
    '    width: 320; height: 32;' + LineEnding +
    '    path: mainWindow.currentPath;' + LineEnding +
    '    mode: "breadcrumbs";' + LineEnding +
    '    rootDisplayName: "Home";' + LineEnding +
    '  }' + LineEnding +
    '' + LineEnding +
    '  WindowButton {' + LineEnding +
    '    id: myWinBtn;' + LineEnding +
    '    kind: "close";' + LineEnding +
    '    buttonStyle: "squircle";' + LineEnding +
    '    glyphArm: 7.0;' + LineEnding +
    '  }' + LineEnding +
    '' + LineEnding +
    '  NumberScrubber {' + LineEnding +
    '    id: myScrubber;' + LineEnding +
    '    label: "Zoom:";' + LineEnding +
    '    min: 10.0; max: 200.0; step: 0.5; decimals: 1;' + LineEnding +
    '    value: mainWindow.scrubVal;' + LineEnding +
    '    suffix: "%";' + LineEnding +
    '  }' + LineEnding +
    '' + LineEnding +
    '  Ruler {' + LineEnding +
    '    id: myRuler;' + LineEnding +
    '    orientation: "horizontal";' + LineEnding +
    '    unit: "pixels";' + LineEnding +
    '    thickness: 24;' + LineEnding +
    '    showPointer: true;' + LineEnding +
    '  }' + LineEnding +
    '' + LineEnding +
    '  FloatingBar {' + LineEnding +
    '    id: myFloatingBar;' + LineEnding +
    '    width: 250; height: 40;' + LineEnding +
    '    anchor: "bottomCenter";' + LineEnding +
    '    marginX: 12; marginY: 16;' + LineEnding +
    '  }' + LineEnding +
    '' + LineEnding +
    '  FormGrid {' + LineEnding +
    '    id: myFormGrid;' + LineEnding +
    '    width: 350; height: 200;' + LineEnding +
    '    FormRow {' + LineEnding +
    '      label: "Username";' + LineEnding +
    '      Entry { id: userEntry; text: "admin"; }' + LineEnding +
    '    }' + LineEnding +
    '    FormSection {' + LineEnding +
    '      title: "Settings";' + LineEnding +
    '    }' + LineEnding +
    '  }' + LineEnding +
    '' + LineEnding +
    '  TreeView {' + LineEnding +
    '    id: myTree;' + LineEnding +
    '    width: 200; height: 200;' + LineEnding +
    '    TreeNode {' + LineEnding +
    '      text: "RootNode";' + LineEnding +
    '      TreeNode { text: "Child1"; }' + LineEnding +
    '      TreeNode { text: "Child2"; }' + LineEnding +
    '    }' + LineEnding +
    '  }' + LineEnding +
    '' + LineEnding +
    '  Table {' + LineEnding +
    '    id: myTable;' + LineEnding +
    '    width: 350; height: 180;' + LineEnding +
    '    selectedRow: mainWindow.selectedTableRow;' + LineEnding +
    '    TableColumn { title: "ID"; width: 60; }' + LineEnding +
    '    TableColumn { title: "Name"; width: 140; }' + LineEnding +
    '    TableRow {' + LineEnding +
    '      Item { text: "1"; }' + LineEnding +
    '      Item { text: "First Item"; }' + LineEnding +
    '    }' + LineEnding +
    '    TableRow {' + LineEnding +
    '      Item { text: "2"; }' + LineEnding +
    '      Item { text: "Second Item"; }' + LineEnding +
    '    }' + LineEnding +
    '  }' + LineEnding +
    '' + LineEnding +
    '  PopupMenu {' + LineEnding +
    '    id: myPopup;' + LineEnding +
    '    MenuItem { id: menuCopy; text: "Copy"; shortcut: "Ctrl+C"; }' + LineEnding +
    '    Separator {}' + LineEnding +
    '    MenuItem { id: menuCheck; text: "Toggle"; checkable: true; checked: true; }' + LineEnding +
    '  }' + LineEnding +
    '}' + LineEnding;
begin
  win := TFtFTMLWindow.Create(800, 600, 'Remaining Widgets Test');
  try
    AssertNotNull('FTML root item should load', win.LoadString(SRC));

    // 1. ComboBox
    cbW := win.FindWidget('myCombo');
    AssertNotNull('ComboBox found', cbW);
    AssertTrue('is TFtComboBox', cbW is TFtComboBox);
    cb := TFtComboBox(cbW);
    AssertEquals('ItemCount is 3', 3, cb.ItemCount);
    AssertEquals('SelectedIndex is 1', 1, cb.SelectedIndex);
    AssertEquals('Item 0 is Alpha', 'Alpha', cb.Items[0]);
    AssertEquals('Item 1 is Beta', 'Beta', cb.Items[1]);

    // SegmentedControl
    segW := win.FindWidget('mySegCtrl');
    AssertNotNull('SegmentedControl found', segW);
    AssertTrue('is TFtSegmentedControl', segW is TFtSegmentedControl);
    seg := TFtSegmentedControl(segW);
    AssertEquals('SegmentCount is 5', 5, seg.SegmentCount);
    AssertEquals('SelectedIndex is 2', 2, seg.SelectedIndex);
    AssertEquals('SelectedText is 150%', '150%', seg.SelectedText);

    // 2. PathBar
    pbW := win.FindWidget('myPathBar');
    AssertNotNull('PathBar found', pbW);
    AssertTrue('is TFtPathBar', pbW is TFtPathBar);
    pb := TFtPathBar(pbW);
    AssertEquals('Path matches', '/home/user/documents', pb.Path);
    AssertEquals('Mode is Breadcrumbs', Integer(ftpbmBreadcrumbs), Integer(pb.Mode));
    AssertEquals('RootDisplayName', 'Home', pb.RootDisplayName);

    // 3. WindowButton
    wbW := win.FindWidget('myWinBtn');
    AssertNotNull('WindowButton found', wbW);
    AssertTrue('is TFtWindowButton', wbW is TFtWindowButton);
    wb := TFtWindowButton(wbW);
    AssertEquals('Kind is Close', Integer(ftwbClose), Integer(wb.Kind));
    AssertEquals('Style is Squircle', Integer(ftwsSquircle), Integer(wb.Style));
    AssertEquals('GlyphArm is 7.0', 7.0, wb.GlyphArm, 0.001);

    // 4. NumberScrubber
    scW := win.FindWidget('myScrubber');
    AssertNotNull('NumberScrubber found', scW);
    AssertTrue('is TFtNumberScrubber', scW is TFtNumberScrubber);
    sc := TFtNumberScrubber(scW);
    AssertEquals('Value is 42.5', 42.5, sc.Value, 0.001);

    // 5. Ruler
    ruW := win.FindWidget('myRuler');
    AssertNotNull('Ruler found', ruW);
    AssertTrue('is TFtRuler', ruW is TFtRuler);
    ru := TFtRuler(ruW);
    AssertEquals('UnitKind is Pixels', Integer(ftruPixels), Integer(ru.UnitKind));

    // 6. FloatingBar
    fbW := win.FindWidget('myFloatingBar');
    AssertNotNull('FloatingBar found', fbW);
    AssertTrue('is TFtFloatingBar', fbW is TFtFloatingBar);
    fb := TFtFloatingBar(fbW);
    AssertEquals('Anchor is BottomCenter', Integer(ftamBottomCenter), Integer(fb.Anchor));

    // 7. FormGrid
    fgW := win.FindWidget('myFormGrid');
    AssertNotNull('FormGrid found', fgW);
    AssertTrue('is TFtFormGrid', fgW is TFtFormGrid);
    ueW := win.FindWidget('userEntry');
    AssertNotNull('userEntry inside FormRow found', ueW);
    AssertTrue('userEntry is TFtEntry', ueW is TFtEntry);
    AssertEquals('userEntry text is admin', 'admin', TFtEntry(ueW).Text);

    // 8. TreeView
    tvW := win.FindWidget('myTree');
    AssertNotNull('TreeView found', tvW);
    AssertTrue('is TFtTreeView', tvW is TFtTreeView);
    tv := TFtTreeView(tvW);
    AssertNotNull('tv.Root should not be nil', tv.Root);

    // 9. Table
    tbW := win.FindWidget('myTable');
    AssertNotNull('Table found', tbW);
    AssertTrue('is TFtTable', tbW is TFtTable);
    tb := TFtTable(tbW);
    AssertEquals('ColumnCount is 2', 2, tb.ColumnCount);
    AssertEquals('RowCount is 2', 2, tb.RowCount);
    AssertEquals('Cell 0,0 is 1', '1', tb.GetCell(0, 0));
    AssertEquals('Cell 0,1 is First Item', 'First Item', tb.GetCell(0, 1));
    AssertEquals('SelectedRow is 0', 0, tb.SelectedRow);

    // 10. PopupMenu
    pmW := win.FindWidget('myPopup');
    AssertNotNull('PopupMenu found', pmW);
    AssertTrue('is TFtPopupMenu', pmW is TFtPopupMenu);
    pm := TFtPopupMenu(pmW);
    AssertEquals('ItemCount is 3', 3, pm.ItemCount);
    AssertEquals('Item 0 caption is Copy', 'Copy', pm.Items[0].Text);
    AssertEquals('Item 0 shortcut is Ctrl+C', 'Ctrl+C', pm.Items[0].Shortcut);
    AssertTrue('Item 2 is checked', pm.Items[2].Checked);

    // Reactive Updates via JavaScript
    win.Evaluate('mainWindow.comboIdx = 2;');
    win.Evaluate('mainWindow.currentPath = "/var/log";');
    win.Evaluate('mainWindow.scrubVal = 85.0;');
    win.Evaluate('mainWindow.selectedTableRow = 1;');
    win.SyncProperties();

    AssertEquals('Reactive ComboBox SelectedIndex', 2, cb.SelectedIndex);
    AssertEquals('Reactive PathBar Path', '/var/log', pb.Path);
    AssertEquals('Reactive Scrubber Value', 85.0, sc.Value, 0.001);
    AssertEquals('Reactive Table SelectedRow', 1, tb.SelectedRow);
  finally
    win.Free();
  end;
end;

procedure TFTMLIntegrationTest.TestFTMLEntryCursorPositionPreservedOnEdit();
var
  win: TFtFTMLWindow;
  w: TFtWidget;
  entry: TFtEntry;
const
  SRC =
    'Window {' + LineEnding +
    '  id: mainWindow;' + LineEnding +
    '  Entry {' + LineEnding +
    '    id: testInput;' + LineEnding +
    '    width: 250; height: 32;' + LineEnding +
    '    text: "abcdefgh";' + LineEnding +
    '  }' + LineEnding +
    '}' + LineEnding;
begin
  win := TFtFTMLWindow.Create(400, 300, 'Entry Cursor Test');
  try
    AssertNotNull('FTML root item should load', win.LoadString(SRC));
    w := win.FindWidget('testInput');
    AssertNotNull('testInput widget should exist', w);
    AssertTrue('testInput must be TFtEntry', w is TFtEntry);

    entry := TFtEntry(w);
    AssertEquals('Initial entry text matches FTML', 'abcdefgh', entry.Text);

    // Set cursor to position 3 (between 'c' and 'd')
    entry.CursorPos := 3;
    AssertEquals('Cursor positioned at 3', 3, entry.CursorPos);

    // SyncProperties must not reset cursor position on entry
    win.SyncProperties();
    AssertEquals('Cursor position must be preserved at 3 after sync pass', 3, entry.CursorPos);

    // Setting identical text on widget must not reset cursor position
    entry.Text := 'abcdefgh';
    AssertEquals('Cursor position must be preserved at 3 after identical text assignment', 3, entry.CursorPos);
  finally
    win.Free();
  end;
end;

procedure TFTMLIntegrationTest.TestFTMLStrictCanonicalAndNewWidgets();
var
  win: TFtFTMLWindow;
  w: TFtWidget;
const
  SRC =
    'Window {' + LineEnding +
    '  id: canonWin;' + LineEnding +
    '  width: 600; height: 420;' + LineEnding +
    '  MainMenu {' + LineEnding +
    '    id: canonMenu;' + LineEnding +
    '    Menu { title: "File"; MenuItem { text: "Quit"; } }' + LineEnding +
    '  }' + LineEnding +
    '  Row {' + LineEnding +
    '    id: canonRow;' + LineEnding +
    '    gap: 14;' + LineEnding +
    '    Label { id: canonLabel; text: "Canonical"; alignment: "center"; }' + LineEnding +
    '    ToggleButton { id: canonToggle; text: "Pin"; toggled: true; hint: "Pin window"; }' + LineEnding +
    '    ProgressBar { id: canonProg; value: 0.45; }' + LineEnding +
    '    Image { id: canonImg; autoPlay: false; }' + LineEnding +
    '  }' + LineEnding +
    '  Table {' + LineEnding +
    '    id: canonTable;' + LineEnding +
    '    allowColumnResize: true;' + LineEnding +
    '    TableColumn { title: "Col"; width: 100; alignment: "right"; }' + LineEnding +
    '  }' + LineEnding +
    '}' + LineEnding;
begin
  win := TFtFTMLWindow.Create(600, 420, 'Canonical FTML');
  try
    AssertNotNull('Canonical FTML loads', win.LoadString(SRC));
    w := win.FindWidget('canonMenu');
    AssertTrue('MainMenu is TFtMainMenu', w is TFtMainMenu);
    w := win.FindWidget('canonRow');
    AssertEquals('Row gap is 14', 14.0, TFtHBox(w).Gap, 0.001);
    w := win.FindWidget('canonLabel');
    AssertTrue('Label is TFtLabel', w is TFtLabel);
    AssertEquals('Label alignment is center', Ord(fttaCenter), Ord(TFtLabel(w).Alignment));
    w := win.FindWidget('canonToggle');
    AssertTrue('ToggleButton is TFtToggleButton', w is TFtToggleButton);
    AssertTrue('ToggleButton is toggled', TFtToggleButton(w).Toggled);
    AssertEquals('Hint matches', 'Pin window', w.Hint);
    w := win.FindWidget('canonProg');
    AssertEquals('ProgressBar value is 0.45', 0.45, TFtProgressBar(w).Value, 0.001);
    w := win.FindWidget('canonImg');
    AssertFalse('Image autoPlay is false', TFtImage(w).AutoPlay);
    w := win.FindWidget('canonTable');
    AssertTrue('Table allowColumnResize is true', TFtTable(w).AllowColumnResize);
  finally
    win.Free();
  end;
end;

procedure TFTMLIntegrationTest.TestFTMLMenuItemDisabledAndReactiveSync();
var
  win: TFtFTMLWindow;
  miDis, miSubDis, miToggle: TFtMenuItem;
const
  SRC =
    'Window {' + LineEnding +
    '  MainMenu {' + LineEnding +
    '    Menu {' + LineEnding +
    '      title: "Edit";' + LineEnding +
    '      MenuItem { id: miCut; text: "Cut"; shortcut: "Ctrl+X"; enabled: false; }' + LineEnding +
    '    }' + LineEnding +
    '  }' + LineEnding +
    '  PopupMenu {' + LineEnding +
    '    id: ctx;' + LineEnding +
    '    MenuItem { id: miOpen; text: "Open"; enabled: true; }' + LineEnding +
    '    MenuItem { id: miCheck; text: "Lock"; checkable: true; checked: true; enabled: false; }' + LineEnding +
    '    SubMenu {' + LineEnding +
    '      title: "More";' + LineEnding +
    '      MenuItem { id: miSubDis; text: "Restore"; enabled: false; }' + LineEnding +
    '    }' + LineEnding +
    '  }' + LineEnding +
    '}' + LineEnding;
begin
  win := TFtFTMLWindow.Create(400, 300, 'Menu Enabled FTML');
  try
    AssertNotNull('Menu FTML loads', win.LoadString(SRC));
    miDis := win.Host.FindMenuItem('miCut');
    AssertNotNull('miCut found', miDis);
    AssertFalse('miCut initialized disabled', miDis.Enabled);

    miToggle := win.Host.FindMenuItem('miCheck');
    AssertNotNull('miCheck found', miToggle);
    AssertTrue('miCheck checked', miToggle.Checked);
    AssertFalse('miCheck initialized disabled', miToggle.Enabled);

    miSubDis := win.Host.FindMenuItem('miSubDis');
    AssertNotNull('miSubDis found', miSubDis);
    AssertFalse('miSubDis initialized disabled', miSubDis.Enabled);

    win.Host.Evaluate('miCut.enabled = true; miCut.text = "Cut Item"; miCut.shortcut = "Ctrl+K"; miOpen.enabled = false; miCheck.checked = false;');
    AssertTrue('miCut enabled after JS update', miDis.Enabled);
    AssertEquals('miCut text updated after JS update', 'Cut Item', miDis.Text);
    AssertEquals('miCut shortcut updated after JS update', 'Ctrl+K', miDis.Shortcut);
    AssertFalse('miOpen disabled after JS update', win.Host.FindMenuItem('miOpen').Enabled);
    AssertFalse('miCheck unchecked after JS update', miToggle.Checked);
  finally
    win.Free();
  end;
end;

var
  Application: TTestRunner;

begin
  Application := TTestRunner.Create(nil);
  try
    RegisterTest(TLibraryLoadingTest);
    RegisterTest(TAppAndThemeTest);
    RegisterTest(TBitmapAndCanvasTest);
    RegisterTest(TWidgetAndControlsTest);
    RegisterTest(TLayoutsTest);
    RegisterTest(TViewsTest);
    RegisterTest(TCreativeToolsTest);
    RegisterTest(TGPUTest);
    RegisterTest(TFTMLIntegrationTest);
    Application.Initialize;
    Application.Run;
  finally
    Application.Free;
  end;
end.
