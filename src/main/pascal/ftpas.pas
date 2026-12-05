{ ************************************************************************** }
{                                                                          }
{   Floria Toolkit (Ft) — Object Pascal OOP Wrapper Umbrella Unit          }
{                                                                          }
{   Re-exports all major Ft classes, records, and functions for convenient }
{   single-unit inclusion (`uses ftpas;`).                                 }
{                                                                          }
{   Copyright (c) 2026 Dio Affriza                                         }
{   SPDX-License-Identifier: MPL-2.0                                       }
{                                                                          }
{ ************************************************************************** }

unit ftpas;

{$mode objfpc}{$H+}

interface

uses
  ftpas.api,
  ftpas.types,
  ftpas.font,
  ftpas.canvas,
  ftpas.widget,
  ftpas.window,
  ftpas.controls,
  ftpas.layouts,
  ftpas.views,
  ftpas.creative,
  ftpas.dialogs,
  ftpas.menus,
  ftpas.app,
  ftpas.gpu,
  floriajs,
  ftpas.ftml,
  ftpas.ftml.res,
  ftpas.ftml.embed;

type
  { Core Records & Enums }
  TFtRect                = ftpas.types.TFtRect;
  TFtWindowControlsInset = ftpas.types.TFtWindowControlsInset;
  TFtWindowControlsInsetChangedEvent = ftpas.types.TFtWindowControlsInsetChangedEvent;
  TFtColor               = ftpas.types.TFtColor;
  TFtButtonState         = ftpas.types.TFtButtonState;
  TFtCursorType          = ftpas.types.TFtCursorType;
  TFtWindowType          = ftpas.types.TFtWindowType;
  TFtAlignSelf           = ftpas.types.TFtAlignSelf;
  TFtButtonIconPosition  = ftpas.types.TFtButtonIconPosition;
  TFtWindowButtonKind    = ftpas.types.TFtWindowButtonKind;
  TFtWindowButtonStyle   = ftpas.types.TFtWindowButtonStyle;
  TFtTextAlignment       = ftpas.types.TFtTextAlignment;
  TFtSortOrder           = ftpas.types.TFtSortOrder;
  TFtIconZoomLevel       = ftpas.types.TFtIconZoomLevel;
  TFtPathBarMode         = ftpas.types.TFtPathBarMode;
  TFtUrlSecurityState    = ftpas.types.TFtUrlSecurityState;
  TFtOrientation         = ftpas.types.TFtOrientation;
  TFtScrollBarMode       = ftpas.types.TFtScrollBarMode;
  TFtDropAction          = ftpas.types.TFtDropAction;
  TFtFlexDirection       = ftpas.types.TFtFlexDirection;
  TFtJustifyContent      = ftpas.types.TFtJustifyContent;
  TFtAlignItems          = ftpas.types.TFtAlignItems;
  TFtFlexWrap            = ftpas.types.TFtFlexWrap;
  TFtAnchorMode          = ftpas.types.TFtAnchorMode;
  TFtImageScaleMode      = ftpas.types.TFtImageScaleMode;
  TFtSizeGroupMode       = ftpas.types.TFtSizeGroupMode;
  TFtRulerUnit           = ftpas.types.TFtRulerUnit;
  TFtFileDialogType      = ftpas.types.TFtFileDialogType;
  TFtModalResult         = ftpas.types.TFtModalResult;
  TFtMessageDialogSeverity = ftpas.types.TFtMessageDialogSeverity;
  TFtMessageDialogButtons  = ftpas.types.TFtMessageDialogButtons;
  TFtBlendMode             = ftpas.types.TFtBlendMode;

  { Application & Canvas }
  TFtApp                 = ftpas.app.TFtApp;
  TFtFontRef             = ftpas.font.TFtFontRef;
  TFtBitmap              = ftpas.canvas.TFtBitmap;
  TFtCanvas              = ftpas.canvas.TFtCanvas;

  { Widgets & Window }
  TFtWidget              = ftpas.widget.TFtWidget;
  TFtWindow              = ftpas.window.TFtWindow;

  { Standard Controls }
  TFtButton              = ftpas.controls.TFtButton;
  TFtToggleButton        = ftpas.controls.TFtToggleButton;
  TFtWindowButton        = ftpas.controls.TFtWindowButton;
  TFtSwitch              = ftpas.controls.TFtSwitch;
  TFtCheckBox            = ftpas.controls.TFtCheckBox;
  TFtRadioButton         = ftpas.controls.TFtRadioButton;
  TFtLabel               = ftpas.controls.TFtLabel;
  TFtEntry               = ftpas.controls.TFtEntry;
  TFtTextArea            = ftpas.controls.TFtTextArea;
  TFtComboBox            = ftpas.controls.TFtComboBox;
  TFtSlider              = ftpas.controls.TFtSlider;
  TFtProgressBar         = ftpas.controls.TFtProgressBar;
  TFtImage               = ftpas.controls.TFtImage;
  TFtScrollBar           = ftpas.controls.TFtScrollBar;
  TFtPathBar             = ftpas.controls.TFtPathBar;
  TFtUrlEntry            = ftpas.controls.TFtUrlEntry;

  { Layout Containers }
  TFtContainer           = ftpas.layouts.TFtContainer;
  TFtPanel               = ftpas.layouts.TFtPanel;
  TFtFlexBox             = ftpas.layouts.TFtFlexBox;
  TFtHBox                = ftpas.layouts.TFtHBox;
  TFtVBox                = ftpas.layouts.TFtVBox;
  TFtSpacer              = ftpas.layouts.TFtSpacer;
  TFtFloatingBar         = ftpas.layouts.TFtFloatingBar;
  TFtGrid                = ftpas.layouts.TFtGrid;
  TFtFormGrid            = ftpas.layouts.TFtFormGrid;
  TFtSplitter            = ftpas.layouts.TFtSplitter;
  TFtNotebook            = ftpas.layouts.TFtNotebook;
  TFtTabPage             = ftpas.layouts.TFtTabPage;
  TFtSizeGroup           = ftpas.layouts.TFtSizeGroup;

  { Complex Views }
  TFtTreeNode            = ftpas.views.TFtTreeNode;
  TFtTreeView            = ftpas.views.TFtTreeView;
  TFtTable               = ftpas.views.TFtTable;
  TFtIconView            = ftpas.views.TFtIconView;
  TFtTableSelectEvent       = ftpas.views.TFtTableSelectEvent;
  TFtTableActivateEvent     = ftpas.views.TFtTableActivateEvent;
  TFtTableColumnClickEvent  = ftpas.views.TFtTableColumnClickEvent;
  TFtTableColumnResizeEvent = ftpas.views.TFtTableColumnResizeEvent;

  { Creative Suite }
  TFtDrawingArea         = ftpas.creative.TFtDrawingArea;
  TFtRuler               = ftpas.creative.TFtRuler;
  TFtNumberScrubber      = ftpas.creative.TFtNumberScrubber;
  TFtCamera2D            = ftpas.creative.TFtCamera2D;

  { Dialogs }
  TFtFileDialog          = ftpas.dialogs.TFtFileDialog;
  TFtMessageDialog       = ftpas.dialogs.TFtMessageDialog;

  { Menus }
  TFtMenuItem            = ftpas.menus.TFtMenuItem;
  TFtPopupMenu           = ftpas.menus.TFtPopupMenu;
  TFtMainMenu            = ftpas.menus.TFtMainMenu;

  { GPU Acceleration }
  TFtPoint2D             = ftpas.gpu.TFtPoint2D;
  PFtPoint2D             = ftpas.gpu.PFtPoint2D;
  TFtBatchStats          = ftpas.gpu.TFtBatchStats;
  TFtTessMesh            = ftpas.gpu.TFtTessMesh;
  TFtRenderBatch         = ftpas.gpu.TFtRenderBatch;
  TFtGPUTessellator      = ftpas.gpu.TFtGPUTessellator;
  TFtGPURenderer         = ftpas.gpu.TFtGPURenderer;

  { Declarative FTML (Floria Toolkit Markup Language) & Scripting }
  TFtFTMLHost            = ftpas.ftml.TFtFTMLHost;
  TFtFTMLWindow          = ftpas.ftml.TFtFTMLWindow;
  TFtFTMLForm            = ftpas.ftml.TFtFTMLForm;
  TFtFTMLWidgetCreatedEvent = ftpas.ftml.TFtFTMLWidgetCreatedEvent;
  TFtFTMLResource        = ftpas.ftml.res.TFtFTMLResource;
  TFtFTMLEmbedItem       = ftpas.ftml.embed.TFtFTMLEmbedItem;
  TFtFTMLEmbedder        = ftpas.ftml.embed.TFtFTMLEmbedder;
  TFloriaFTMLEngine      = floriajs.TFloriaFTMLEngine;
  TFloriaFTMLItem        = floriajs.TFloriaFTMLItem;
  TFloriaJSValue         = floriajs.TFloriaJSValue;
  TFloriaJSNativeProc    = floriajs.TFloriaJSNativeProc;

{ Global Helper Functions }
function  FtApp(): TFtApp; inline;
function  FtColor(R, G, B: Double; A: Double = 1.0): TFtColor; inline;
function  FtColorHex(const AHex: string): TFtColor; inline;
function  FtRect(AX, AY, AW, AH: Integer): TFtRect; inline;
function  FtControlsInset(ALeft, ARight, ATop, ABottom: Integer): TFtWindowControlsInset; inline;
function  FtPoint2D(AX, AY: Single): TFtPoint2D; inline;
function  ReadComponentRes(const AResName: string; AForm: TFtFTMLForm): Boolean; inline; overload;
function  ReadComponentRes(const AResName: string; out ASource: string): Boolean; inline; overload;
function  InitComponentRes(const AResName: string; AForm: TFtFTMLForm): Boolean; inline;
procedure RegisterFTMLResource(const AName, AFileName: string; AData: PChar; ASize: Integer); inline;
function  CompileFTMLToRes(const AInputFiles: array of string; const AOutResFile: string): Boolean; inline;
function  CompileFTMLToUnit(const AInputFiles: array of string; const AOutPasFile, AUnitName: string): Boolean; inline;

implementation

function FtApp(): TFtApp;
begin
  Result := ftpas.app.FtApp();
end;

function FtColor(R, G, B: Double; A: Double): TFtColor;
begin
  Result := ftpas.types.FtColor(R, G, B, A);
end;

function FtColorHex(const AHex: string): TFtColor;
begin
  Result := ftpas.types.FtColorHex(AHex);
end;

function FtRect(AX, AY, AW, AH: Integer): TFtRect;
begin
  Result := ftpas.types.FtRect(AX, AY, AW, AH);
end;

function FtControlsInset(ALeft, ARight, ATop, ABottom: Integer): TFtWindowControlsInset;
begin
  Result := ftpas.types.FtControlsInset(ALeft, ARight, ATop, ABottom);
end;

function FtPoint2D(AX, AY: Single): TFtPoint2D;
begin
  Result := ftpas.gpu.FtPoint2D(AX, AY);
end;

function ReadComponentRes(const AResName: string; AForm: TFtFTMLForm): Boolean;
begin
  Result := ftpas.ftml.ReadComponentRes(AResName, AForm);
end;

function ReadComponentRes(const AResName: string; out ASource: string): Boolean;
begin
  Result := ftpas.ftml.ReadComponentRes(AResName, ASource);
end;

function InitComponentRes(const AResName: string; AForm: TFtFTMLForm): Boolean;
begin
  Result := ftpas.ftml.InitComponentRes(AResName, AForm);
end;

procedure RegisterFTMLResource(const AName, AFileName: string; AData: PChar; ASize: Integer);
begin
  ftpas.ftml.res.RegisterFTMLResource(AName, AFileName, AData, ASize);
end;

function CompileFTMLToRes(const AInputFiles: array of string; const AOutResFile: string): Boolean;
begin
  Result := ftpas.ftml.embed.CompileFTMLToRes(AInputFiles, AOutResFile);
end;

function CompileFTMLToUnit(const AInputFiles: array of string; const AOutPasFile, AUnitName: string): Boolean;
begin
  Result := ftpas.ftml.embed.CompileFTMLToUnit(AInputFiles, AOutPasFile, AUnitName);
end;

end.
