{ ************************************************************************** }
{                                                                          }
{   Floria Toolkit (Ft) — Object Pascal Views & Data Controls              }
{                                                                          }
{   Provides OOP wrappers for advanced desktop data presentation widgets:  }
{   TFtTreeView (hierarchical tree) and TFtTable (multi-column DataGrid).  }
{                                                                          }
{   Copyright (c) 2026 Dio Affriza                                         }
{   SPDX-License-Identifier: MPL-2.0                                       }
{                                                                          }
{ ************************************************************************** }

unit ftpas.views;

{$mode objfpc}{$H+}

interface

uses
  ctypes, Classes, SysUtils, ftpas.api, ftpas.types, ftpas.canvas, ftpas.widget,
  ftpas.layouts;

type
  { Forward Declarations }
  TFtTreeNode = class;
  TFtTreeView = class;
  TFtTable = class;
  TFtIconView = class;

  { Event Signatures }
  TFtTreeNodeSelectEvent = procedure(Sender: TObject; Node: TFtTreeNode) of object;
  TFtTableSelectEvent = procedure(Sender: TObject; RowIndex: Integer) of object;
  TFtTableActivateEvent = procedure(Sender: TObject; RowIndex: Integer) of object;
  TFtTableColumnClickEvent = procedure(Sender: TObject; ColumnIndex: Integer) of object;
  TFtTableColumnResizeEvent = procedure(Sender: TObject; ColumnIndex: Integer; NewWidth: Double) of object;
  TFtIconSelectEvent = procedure(Sender: TObject; ItemIndex: Integer) of object;
  TFtIconActivateEvent = procedure(Sender: TObject; ItemIndex: Integer) of object;
  TFtIconContextMenuEvent = procedure(Sender: TObject; ItemIndex: Integer; ScreenX, ScreenY: Integer) of object;
  TFtTableStartDragEvent = procedure(Sender: TObject; RowIndex, AX, AY: Integer) of object;
  TFtIconStartDragEvent = procedure(Sender: TObject; ItemIndex, AX, AY: Integer) of object;

  { TFtTreeNode — Node inside TFtTreeView }
  TFtTreeNode = class
  private
    FHandle: Pointer;
    FOwnsHandle: Boolean;
    FTree: TFtTreeView;

    function  GetText: string;
    procedure SetText(const AValue: string);
    function  GetExpanded: Boolean;
    procedure SetExpanded(AValue: Boolean);
    function  GetChildCount: Integer;
    function  GetChild(AIndex: Integer): TFtTreeNode;
    function  GetParent: TFtTreeNode;
    function  GetTag: Integer;
    procedure SetTag(AValue: Integer);
    function  GetData: Pointer;
    procedure SetData(AValue: Pointer);
    function  GetIsHeader: Boolean;
    procedure SetIsHeader(AValue: Boolean);
    function  GetIconSelected: TFtBitmap;
    procedure SetIconSelected(ABitmap: TFtBitmap);
  public
    constructor Wrap(AHandle: Pointer; AOwnsHandle: Boolean = False; ATree: TFtTreeView = nil);
    destructor Destroy; override;

    function  AddChild(const AText: string): TFtTreeNode;
    procedure DeleteChild(AIndex: Integer);
    procedure SetIcon(ABitmap: TFtBitmap);
    function  GetIcon(): TFtBitmap;

    property Handle: Pointer read FHandle;
    property Text: string read GetText write SetText;
    property Expanded: Boolean read GetExpanded write SetExpanded;
    property IsHeader: Boolean read GetIsHeader write SetIsHeader;
    property Icon: TFtBitmap read GetIcon write SetIcon;
    property IconSelected: TFtBitmap read GetIconSelected write SetIconSelected;
    property ChildCount: Integer read GetChildCount;
    property Children[AIndex: Integer]: TFtTreeNode read GetChild;
    property Parent: TFtTreeNode read GetParent;
    property Tag: Integer read GetTag write SetTag;
    property Data: Pointer read GetData write SetData;
  end;

  { TFtTreeView — Hierarchical TreeView widget }
  TFtTreeView = class(TFtContainer)
  private
    FOnSelect: TFtTreeNodeSelectEvent;
    FNodes: TFPList;

    function  ResolveNode(AHandle: Pointer): TFtTreeNode;
    procedure ReleaseNode(AHandle: Pointer);
    procedure ClearNodeCache();
    function  GetRoot: TFtTreeNode;
    function  GetSelectedNode: TFtTreeNode;
    procedure SetSelectedNode(AValue: TFtTreeNode);
    function  GetItemHeight: Double;
    procedure SetItemHeight(AValue: Double);
    function  GetIndentWidth: Double;
    procedure SetIndentWidth(AValue: Double);

    procedure SetOnSelect(AValue: TFtTreeNodeSelectEvent);
  protected
    procedure DoSelect(ANode: TFtTreeNode); virtual;
  public
    constructor Create(AParent: TFtWidget; AX, AY, AW, AH: Integer); reintroduce;
    destructor Destroy; override;

    function  AddRoot(const AText: string): TFtTreeNode;
    function  AddNode(const AText: string; AParentNode: TFtTreeNode = nil): TFtTreeNode;
    procedure Clear();
    function  NodeAt(AX, AY: Integer): TFtTreeNode;
    procedure SetDropHighlight(ANode: TFtTreeNode);

    property Root: TFtTreeNode read GetRoot;
    property SelectedNode: TFtTreeNode read GetSelectedNode write SetSelectedNode;
    property ItemHeight: Double read GetItemHeight write SetItemHeight;
    property IndentWidth: Double read GetIndentWidth write SetIndentWidth;

    property OnSelect: TFtTreeNodeSelectEvent read FOnSelect write SetOnSelect;
  end;

  { TFtTable — Multi-column DataGrid table widget }
  TFtTable = class(TFtContainer)
  private
    FOnSelect: TFtTableSelectEvent;
    FOnActivate: TFtTableActivateEvent;
    FOnColumnClick: TFtTableColumnClickEvent;
    FOnColumnResize: TFtTableColumnResizeEvent;
    FOnStartDrag: TFtTableStartDragEvent;

    function  GetColumnCount: Integer;
    function  GetColumnTitle(AColIdx: Integer): string;
    procedure SetColumnTitle(AColIdx: Integer; const AValue: string);
    function  GetColumnWidth(AColIdx: Integer): Double;
    procedure SetColumnWidth(AColIdx: Integer; AValue: Double);
    function  GetColumnAlign(AColIdx: Integer): TFtTextAlignment;
    procedure SetColumnAlign(AColIdx: Integer; AValue: TFtTextAlignment);
    function  GetAllowColumnResize: Boolean;
    procedure SetAllowColumnResize(AValue: Boolean);

    function  GetRowCount: Integer;

    function  GetSelectedRow: Integer;
    procedure SetSelectedRow(AValue: Integer);
    function  GetMultiSelect: Boolean;
    procedure SetMultiSelect(AValue: Boolean);
    function  GetSelectedRowCount: Integer;

    function  GetHeaderHeight: Double;
    procedure SetHeaderHeight(AValue: Double);
    function  GetRowHeight: Double;
    procedure SetRowHeight(AValue: Double);
    function  GetShowGridlines: Boolean;
    procedure SetShowGridlines(AValue: Boolean);
    function  GetZebraStriping: Boolean;
    procedure SetZebraStriping(AValue: Boolean);

    procedure SetOnSelect(AValue: TFtTableSelectEvent);
    procedure SetOnActivate(AValue: TFtTableActivateEvent);
    procedure SetOnColumnClick(AValue: TFtTableColumnClickEvent);
    procedure SetOnColumnResize(AValue: TFtTableColumnResizeEvent);
    procedure SetOnStartDrag(AValue: TFtTableStartDragEvent);
  protected
    procedure DoSelect(ARowIndex: Integer); virtual;
    procedure DoActivate(ARowIndex: Integer); virtual;
    procedure DoColumnClick(AColIndex: Integer); virtual;
    procedure DoColumnResize(AColIndex: Integer; ANewWidth: Double); virtual;
    procedure DoStartDrag(ARowIndex, AX, AY: Integer); virtual;
  public
    constructor Create(AParent: TFtWidget; AX, AY, AW, AH: Integer); reintroduce;

    { Column Management }
    function  AddColumn(const ATitle: string; AWidth: Double; AAlignment: TFtTextAlignment = fttaLeft): Integer;
    procedure SetColumnIcon(AColIdx: Integer; AIcon: TFtBitmap);
    function  GetColumnIcon(AColIdx: Integer): TFtBitmap;
    procedure SetColumnSortOrder(AColIdx: Integer; AValue: TFtSortOrder);
    function  GetColumnSortOrder(AColIdx: Integer): TFtSortOrder;
    procedure SetColumnResizable(AColIdx: Integer; AResizable: Boolean);
    function  GetColumnResizable(AColIdx: Integer): Boolean;
    procedure SetColumnMinWidth(AColIdx: Integer; AMinWidth: Double);
    function  GetColumnMinWidth(AColIdx: Integer): Double;
    procedure SetColumnMaxWidth(AColIdx: Integer; AMaxWidth: Double);
    function  GetColumnMaxWidth(AColIdx: Integer): Double;
    procedure AutoFitColumn(AColIdx: Integer);
    procedure AutoFitColumns();

    { Row Management }
    function  AddRow(): Integer;
    procedure DeleteRow(ARowIdx: Integer);
    procedure Clear();
    procedure ClearAll();

    { Cell Management }
    function  GetCell(ARow, ACol: Integer): string;
    procedure SetCell(ARow, ACol: Integer; const AValue: string);
    procedure SetCellIcon(ARow, ACol: Integer; AIcon: TFtBitmap);
    function  GetCellIcon(ARow, ACol: Integer): TFtBitmap;

    { Selection Management }
    function  IsRowSelected(ARowIdx: Integer): Boolean;
    procedure SetRowSelected(ARowIdx: Integer; ASelected: Boolean);
    procedure SelectAll();
    procedure ClearSelection();
    function  GetSelectedRows(var AOutIndices: array of Integer): Integer;
    function  RowAt(AX, AY: Integer): Integer;
    procedure SetDropHighlight(ARowIdx: Integer);

    { Properties }
    property ColumnCount: Integer read GetColumnCount;
    property ColumnTitles[AColIdx: Integer]: string read GetColumnTitle write SetColumnTitle;
    property ColumnWidths[AColIdx: Integer]: Double read GetColumnWidth write SetColumnWidth;
    property ColumnAlignments[AColIdx: Integer]: TFtTextAlignment read GetColumnAlign write SetColumnAlign;
    property ColumnSortOrders[AColIdx: Integer]: TFtSortOrder read GetColumnSortOrder write SetColumnSortOrder;

    property RowCount: Integer read GetRowCount;
    property Cells[ARow, ACol: Integer]: string read GetCell write SetCell; default;

    property SelectedRow: Integer read GetSelectedRow write SetSelectedRow;
    property MultiSelect: Boolean read GetMultiSelect write SetMultiSelect;
    property SelectedRowCount: Integer read GetSelectedRowCount;

    property HeaderHeight: Double read GetHeaderHeight write SetHeaderHeight;
    property RowHeight: Double read GetRowHeight write SetRowHeight;
    property ShowGridlines: Boolean read GetShowGridlines write SetShowGridlines;
    property ZebraStriping: Boolean read GetZebraStriping write SetZebraStriping;
    property AllowColumnResize: Boolean read GetAllowColumnResize write SetAllowColumnResize;

    property OnSelect: TFtTableSelectEvent read FOnSelect write SetOnSelect;
    property OnActivate: TFtTableActivateEvent read FOnActivate write SetOnActivate;
    property OnColumnClick: TFtTableColumnClickEvent read FOnColumnClick write SetOnColumnClick;
    property OnColumnResize: TFtTableColumnResizeEvent read FOnColumnResize write SetOnColumnResize;
    property OnStartDrag: TFtTableStartDragEvent read FOnStartDrag write SetOnStartDrag;
  end;

  { TFtIconView — Flow Grid / Icon View widget }
  TFtIconView = class(TFtContainer)
  private
    FOnSelect: TFtIconSelectEvent;
    FOnActivate: TFtIconActivateEvent;
    FOnContextMenu: TFtIconContextMenuEvent;
    FOnStartDrag: TFtIconStartDragEvent;

    function  GetItemCount: Integer;
    function  GetItemText(AIndex: Integer): string;
    procedure SetItemText(AIndex: Integer; const ACaption: string);
    function  GetItemSubtext(AIndex: Integer): string;
    procedure SetItemSubtext(AIndex: Integer; const ASubtext: string);
    function  GetItemIcon(AIndex: Integer): TFtBitmap;
    procedure SetItemIcon(AIndex: Integer; AIcon: TFtBitmap);
    function  GetItemIconName(AIndex: Integer): string;
    procedure SetItemIconName(AIndex: Integer; const AIconName: string);
    function  GetItemTag(AIndex: Integer): Integer;
    procedure SetItemTag(AIndex: Integer; ATag: Integer);
    function  GetItemData(AIndex: Integer): Pointer;
    procedure SetItemData(AIndex: Integer; AData: Pointer);

    function  GetSelectedIndex: Integer;
    procedure SetSelectedIndex(AValue: Integer);
    function  GetMultiSelect: Boolean;
    procedure SetMultiSelect(AValue: Boolean);
    function  GetSelectedCount: Integer;

    function  GetZoomLevel: TFtIconZoomLevel;
    procedure SetZoomLevel(AValue: TFtIconZoomLevel);
    function  GetIconSize: Integer;
    procedure SetIconSize(AValue: Integer);
    function  GetItemWidth: Double;
    procedure SetItemWidth(AValue: Double);
    function  GetItemHeight: Double;
    procedure SetItemHeight(AValue: Double);
    function  GetSpacingX: Double;
    procedure SetSpacingX(AValue: Double);
    function  GetSpacingY: Double;
    procedure SetSpacingY(AValue: Double);

    procedure SetOnSelect(AValue: TFtIconSelectEvent);
    procedure SetOnActivate(AValue: TFtIconActivateEvent);
    procedure SetOnContextMenu(AValue: TFtIconContextMenuEvent);
    procedure SetOnStartDrag(AValue: TFtIconStartDragEvent);
  protected
    procedure DoSelect(AIndex: Integer); virtual;
    procedure DoActivate(AIndex: Integer); virtual;
    procedure DoContextMenu(AIndex, AScreenX, AScreenY: Integer); virtual;
    procedure DoStartDrag(AIndex, AX, AY: Integer); virtual;
  public
    constructor Create(AParent: TFtWidget; AX, AY, AW, AH: Integer); reintroduce;

    function  AddItem(const ACaption: string; AIcon: TFtBitmap = nil): Integer;
    function  AddItemNamed(const ACaption, AIconName: string): Integer;
    function  InsertItem(AIndex: Integer; const ACaption: string; AIcon: TFtBitmap = nil): Integer;
    procedure DeleteItem(AIndex: Integer);
    procedure Clear();

    procedure ZoomIn();
    procedure ZoomOut();

    function  IsItemSelected(AIndex: Integer): Boolean;
    procedure SetItemSelected(AIndex: Integer; ASelected: Boolean);
    procedure SelectAll();
    procedure ClearSelection();
    function  GetSelectedIndices(var AOutIndices: array of Integer): Integer;
    procedure ScrollIntoView(AIndex: Integer);
    function  ItemAt(AX, AY: Integer): Integer;
    procedure SetDropHighlight(AIndex: Integer);

    property ItemCount: Integer read GetItemCount;
    property Texts[AIndex: Integer]: string read GetItemText write SetItemText;
    property Subtexts[AIndex: Integer]: string read GetItemSubtext write SetItemSubtext;
    property Icons[AIndex: Integer]: TFtBitmap read GetItemIcon write SetItemIcon;
    property IconNames[AIndex: Integer]: string read GetItemIconName write SetItemIconName;
    property Tags[AIndex: Integer]: Integer read GetItemTag write SetItemTag;
    property ItemDatas[AIndex: Integer]: Pointer read GetItemData write SetItemData;

    property SelectedIndex: Integer read GetSelectedIndex write SetSelectedIndex;
    property MultiSelect: Boolean read GetMultiSelect write SetMultiSelect;
    property SelectedCount: Integer read GetSelectedCount;

    property ZoomLevel: TFtIconZoomLevel read GetZoomLevel write SetZoomLevel;
    property IconSize: Integer read GetIconSize write SetIconSize;
    property ItemWidth: Double read GetItemWidth write SetItemWidth;
    property ItemHeight: Double read GetItemHeight write SetItemHeight;
    property SpacingX: Double read GetSpacingX write SetSpacingX;
    property SpacingY: Double read GetSpacingY write SetSpacingY;

    property OnSelect: TFtIconSelectEvent read FOnSelect write SetOnSelect;
    property OnActivate: TFtIconActivateEvent read FOnActivate write SetOnActivate;
    property OnContextMenu: TFtIconContextMenuEvent read FOnContextMenu write SetOnContextMenu;
    property OnStartDrag: TFtIconStartDragEvent read FOnStartDrag write SetOnStartDrag;
  end;

implementation

{ C Callback Dispatchers }

procedure TreeNodeSelectDispatcher(ATreeView: Pointer; ANode: Pointer; AUserData: Pointer); cdecl;
begin
  if (AUserData <> nil) and (ANode <> nil) then
    TFtTreeView(AUserData).DoSelect(TFtTreeView(AUserData).ResolveNode(ANode));
end;

procedure TableSelectDispatcher(ATable: Pointer; ARowIndex: cint32; AUserData: Pointer); cdecl;
begin
  if AUserData <> nil then
    TFtTable(AUserData).DoSelect(ARowIndex);
end;

procedure TableRowDblClickDispatcher(ATable: Pointer; ARowIndex: cint32; AUserData: Pointer); cdecl;
begin
  if AUserData <> nil then
    TFtTable(AUserData).DoActivate(ARowIndex);
end;

procedure TableColumnClickDispatcher(ATable: Pointer; AColIndex: cint32; AUserData: Pointer); cdecl;
begin
  if AUserData <> nil then
    TFtTable(AUserData).DoColumnClick(AColIndex);
end;

procedure TableColumnResizeDispatcher(ATable: Pointer; AColIndex: cint32; ANewWidth: Double; AUserData: Pointer); cdecl;
begin
  if AUserData <> nil then
    TFtTable(AUserData).DoColumnResize(AColIndex, ANewWidth);
end;

procedure IconViewSelectDispatcher(ASender: Pointer; AItemIndex: cint32; AUserData: Pointer); cdecl;
begin
  if AUserData <> nil then
    TFtIconView(AUserData).DoSelect(AItemIndex);
end;

procedure IconViewActivateDispatcher(ASender: Pointer; AItemIndex: cint32; AUserData: Pointer); cdecl;
begin
  if AUserData <> nil then
    TFtIconView(AUserData).DoActivate(AItemIndex);
end;

procedure IconViewContextMenuDispatcher(ASender: Pointer; AItemIndex, AScreenX, AScreenY: cint32; AUserData: Pointer); cdecl;
begin
  if AUserData <> nil then
    TFtIconView(AUserData).DoContextMenu(AItemIndex, AScreenX, AScreenY);
end;

procedure TableStartDragDispatcher(ATable: Pointer; ARowIndex, AX, AY: cint32; AUserData: Pointer); cdecl;
begin
  if AUserData <> nil then
    TFtTable(AUserData).DoStartDrag(ARowIndex, AX, AY);
end;

procedure IconViewStartDragDispatcher(ASender: Pointer; AItemIndex, AX, AY: cint32; AUserData: Pointer); cdecl;
begin
  if AUserData <> nil then
    TFtIconView(AUserData).DoStartDrag(AItemIndex, AX, AY);
end;

{ TFtTreeNode }

constructor TFtTreeNode.Wrap(AHandle: Pointer; AOwnsHandle: Boolean = False; ATree: TFtTreeView = nil);
begin
  inherited Create;
  FHandle := AHandle;
  FOwnsHandle := AOwnsHandle;
  FTree := ATree;
end;

destructor TFtTreeNode.Destroy;
begin
  if (FTree <> nil) and (FTree.FNodes <> nil) then
    FTree.FNodes.Remove(Self);
  inherited Destroy;
end;

function TFtTreeNode.GetText: string;
begin
  if (FHandle <> nil) and Assigned(ft_tree_node_get_text) then
    Result := StrPas(ft_tree_node_get_text(FHandle))
  else
    Result := '';
end;

procedure TFtTreeNode.SetText(const AValue: string);
begin
  if (FHandle <> nil) and Assigned(ft_tree_node_set_text) then
    ft_tree_node_set_text(FHandle, PChar(AValue));
end;

function TFtTreeNode.GetExpanded: Boolean;
begin
  if (FHandle <> nil) and Assigned(ft_tree_node_get_expanded) then
    Result := (ft_tree_node_get_expanded(FHandle) <> 0)
  else
    Result := False;
end;

procedure TFtTreeNode.SetExpanded(AValue: Boolean);
begin
  if (FHandle <> nil) and Assigned(ft_tree_node_set_expanded) then
    ft_tree_node_set_expanded(FHandle, Ord(AValue));
end;

function TFtTreeNode.GetChildCount: Integer;
begin
  if (FHandle <> nil) and Assigned(ft_tree_node_get_child_count) then
    Result := ft_tree_node_get_child_count(FHandle)
  else
    Result := 0;
end;

function TFtTreeNode.GetChild(AIndex: Integer): TFtTreeNode;
var
  ch: Pointer;
begin
  if (FHandle <> nil) and Assigned(ft_tree_node_get_child) then
  begin
    ch := ft_tree_node_get_child(FHandle, AIndex);
    if ch <> nil then
    begin
      if FTree <> nil then
        Result := FTree.ResolveNode(ch)
      else
        Result := TFtTreeNode.Wrap(ch, False);
    end
    else
      Result := nil;
  end
  else
    Result := nil;
end;

function TFtTreeNode.GetParent: TFtTreeNode;
var
  ph: Pointer;
begin
  if (FHandle <> nil) and Assigned(ft_tree_node_get_parent) then
  begin
    ph := ft_tree_node_get_parent(FHandle);
    if ph <> nil then
    begin
      if FTree <> nil then
        Result := FTree.ResolveNode(ph)
      else
        Result := TFtTreeNode.Wrap(ph, False);
    end
    else
      Result := nil;
  end
  else
    Result := nil;
end;

function TFtTreeNode.GetTag: Integer;
begin
  if (FHandle <> nil) and Assigned(ft_tree_node_get_tag) then
    Result := ft_tree_node_get_tag(FHandle)
  else
    Result := 0;
end;

procedure TFtTreeNode.SetTag(AValue: Integer);
begin
  if (FHandle <> nil) and Assigned(ft_tree_node_set_tag) then
    ft_tree_node_set_tag(FHandle, AValue);
end;

function TFtTreeNode.GetData: Pointer;
begin
  if (FHandle <> nil) and Assigned(ft_tree_node_get_data) then
    Result := ft_tree_node_get_data(FHandle)
  else
    Result := nil;
end;

procedure TFtTreeNode.SetData(AValue: Pointer);
begin
  if (FHandle <> nil) and Assigned(ft_tree_node_set_data) then
    ft_tree_node_set_data(FHandle, AValue);
end;

function TFtTreeNode.AddChild(const AText: string): TFtTreeNode;
var
  ch: Pointer;
begin
  if (FHandle <> nil) and Assigned(ft_tree_node_add_child) then
  begin
    ch := ft_tree_node_add_child(FHandle, PChar(AText));
    if ch <> nil then
    begin
      if FTree <> nil then
        Result := FTree.ResolveNode(ch)
      else
        Result := TFtTreeNode.Wrap(ch, False);
    end
    else
      Result := nil;
  end
  else
    Result := nil;
end;

procedure TFtTreeNode.DeleteChild(AIndex: Integer);
var
  ch: Pointer;
begin
  if (FTree <> nil) and (FHandle <> nil) and Assigned(ft_tree_node_get_child) then
  begin
    ch := ft_tree_node_get_child(FHandle, AIndex);
    if ch <> nil then
      FTree.ReleaseNode(ch);
  end;
  if (FHandle <> nil) and Assigned(ft_tree_node_delete_child) then
    ft_tree_node_delete_child(FHandle, AIndex);
end;

procedure TFtTreeNode.SetIcon(ABitmap: TFtBitmap);
var
  bh: Pointer;
begin
  if ABitmap <> nil then bh := ABitmap.Handle else bh := nil;
  if (FHandle <> nil) and Assigned(ft_tree_node_set_icon) then
    ft_tree_node_set_icon(FHandle, bh);
end;

function TFtTreeNode.GetIcon(): TFtBitmap;
var
  bh: Pointer;
begin
  if (FHandle <> nil) and Assigned(ft_tree_node_get_icon) then
  begin
    bh := ft_tree_node_get_icon(FHandle);
    if bh <> nil then
      Result := TFtBitmap.Wrap(bh, False)
    else
      Result := nil;
  end
  else
    Result := nil;
end;

procedure TFtTreeNode.SetIconSelected(ABitmap: TFtBitmap);
var
  bh: Pointer;
begin
  if ABitmap <> nil then bh := ABitmap.Handle else bh := nil;
  if (FHandle <> nil) and Assigned(ft_tree_node_set_icon_selected) then
    ft_tree_node_set_icon_selected(FHandle, bh);
end;

function TFtTreeNode.GetIconSelected(): TFtBitmap;
var
  bh: Pointer;
begin
  if (FHandle <> nil) and Assigned(ft_tree_node_get_icon_selected) then
  begin
    bh := ft_tree_node_get_icon_selected(FHandle);
    if bh <> nil then
      Result := TFtBitmap.Wrap(bh, False)
    else
      Result := nil;
  end
  else
    Result := nil;
end;

procedure TFtTreeNode.SetIsHeader(AValue: Boolean);
var
  v: cint32;
begin
  if AValue then v := 1 else v := 0;
  if (FHandle <> nil) and Assigned(ft_tree_node_set_is_header) then
    ft_tree_node_set_is_header(FHandle, v);
end;

function TFtTreeNode.GetIsHeader(): Boolean;
begin
  if (FHandle <> nil) and Assigned(ft_tree_node_get_is_header) then
    Result := ft_tree_node_get_is_header(FHandle) <> 0
  else
    Result := False;
end;

{ TFtTreeView }

constructor TFtTreeView.Create(AParent: TFtWidget; AX, AY, AW, AH: Integer);
var
  pHandle, h: Pointer;
begin
  CreateRaw(AParent);
  FNodes := TFPList.Create;
  if AParent <> nil then pHandle := AParent.Handle else pHandle := nil;
  if Assigned(ft_tree_view_create) then
    h := ft_tree_view_create(pHandle, AX, AY, AW, AH)
  else
    h := nil;
  SetHandle(h, True);
end;

destructor TFtTreeView.Destroy;
begin
  ClearNodeCache();
  FreeAndNil(FNodes);
  inherited Destroy;
end;

function TFtTreeView.ResolveNode(AHandle: Pointer): TFtTreeNode;
var
  i: Integer;
  node: TFtTreeNode;
begin
  if AHandle = nil then
    Exit(nil);
  if FNodes = nil then
    FNodes := TFPList.Create;
  for i := 0 to FNodes.Count - 1 do
  begin
    node := TFtTreeNode(FNodes[i]);
    if node.Handle = AHandle then
      Exit(node);
  end;
  Result := TFtTreeNode.Wrap(AHandle, False, Self);
  FNodes.Add(Result);
end;

procedure TFtTreeView.ReleaseNode(AHandle: Pointer);
var
  i: Integer;
  node: TFtTreeNode;
begin
  if (AHandle = nil) or (FNodes = nil) then
    Exit;
  for i := FNodes.Count - 1 downto 0 do
  begin
    node := TFtTreeNode(FNodes[i]);
    if node.Handle = AHandle then
    begin
      FNodes.Delete(i);
      node.FTree := nil;
      node.Free;
    end;
  end;
end;

procedure TFtTreeView.ClearNodeCache();
var
  i: Integer;
  node: TFtTreeNode;
begin
  if FNodes = nil then
    Exit;
  for i := 0 to FNodes.Count - 1 do
  begin
    node := TFtTreeNode(FNodes[i]);
    node.FTree := nil;
    node.Free;
  end;
  FNodes.Clear;
end;

function TFtTreeView.AddRoot(const AText: string): TFtTreeNode;
begin
  Result := AddNode(AText, nil);
end;

function TFtTreeView.AddNode(const AText: string; AParentNode: TFtTreeNode = nil): TFtTreeNode;
var
  ph, nh: Pointer;
begin
  if AParentNode <> nil then ph := AParentNode.Handle else ph := nil;
  if (Handle <> nil) and Assigned(ft_tree_view_add_node) then
  begin
    nh := ft_tree_view_add_node(Handle, PChar(AText), ph);
    Result := ResolveNode(nh);
  end
  else
    Result := nil;
end;

procedure TFtTreeView.Clear();
begin
  if (Handle <> nil) and Assigned(ft_tree_view_clear) then
    ft_tree_view_clear(Handle);
  ClearNodeCache();
end;

function TFtTreeView.GetRoot: TFtTreeNode;
var
  rh: Pointer;
begin
  if (Handle <> nil) and Assigned(ft_tree_view_get_root) then
  begin
    rh := ft_tree_view_get_root(Handle);
    Result := ResolveNode(rh);
  end
  else
    Result := nil;
end;

function TFtTreeView.GetSelectedNode: TFtTreeNode;
var
  sh: Pointer;
begin
  if (Handle <> nil) and Assigned(ft_tree_view_get_selected_node) then
  begin
    sh := ft_tree_view_get_selected_node(Handle);
    Result := ResolveNode(sh);
  end
  else
    Result := nil;
end;

procedure TFtTreeView.SetSelectedNode(AValue: TFtTreeNode);
var
  sh: Pointer;
begin
  if AValue <> nil then sh := AValue.Handle else sh := nil;
  if (Handle <> nil) and Assigned(ft_tree_view_set_selected_node) then
    ft_tree_view_set_selected_node(Handle, sh);
end;

function TFtTreeView.GetItemHeight: Double;
begin
  if (Handle <> nil) and Assigned(ft_tree_view_get_item_height) then
    Result := ft_tree_view_get_item_height(Handle)
  else
    Result := 24.0;
end;

procedure TFtTreeView.SetItemHeight(AValue: Double);
begin
  if (Handle <> nil) and Assigned(ft_tree_view_set_item_height) then
    ft_tree_view_set_item_height(Handle, AValue);
end;

function TFtTreeView.GetIndentWidth: Double;
begin
  if (Handle <> nil) and Assigned(ft_tree_view_get_indent_width) then
    Result := ft_tree_view_get_indent_width(Handle)
  else
    Result := 16.0;
end;

procedure TFtTreeView.SetIndentWidth(AValue: Double);
begin
  if (Handle <> nil) and Assigned(ft_tree_view_set_indent_width) then
    ft_tree_view_set_indent_width(Handle, AValue);
end;

procedure TFtTreeView.SetOnSelect(AValue: TFtTreeNodeSelectEvent);
begin
  FOnSelect := AValue;
  if (Handle <> nil) and Assigned(ft_tree_view_on_select) then
    ft_tree_view_on_select(Handle, @TreeNodeSelectDispatcher, Self);
end;

function TFtTreeView.NodeAt(AX, AY: Integer): TFtTreeNode;
var
  nh: Pointer;
begin
  Result := nil;
  if (Handle <> nil) and Assigned(ft_tree_view_node_at) then
  begin
    nh := ft_tree_view_node_at(Handle, AX, AY);
    if nh <> nil then
      Result := ResolveNode(nh);
  end;
end;

procedure TFtTreeView.SetDropHighlight(ANode: TFtTreeNode);
var
  nh: Pointer;
begin
  if (Handle <> nil) and Assigned(ft_tree_view_set_drop_highlight) then
  begin
    if ANode <> nil then nh := ANode.Handle else nh := nil;
    ft_tree_view_set_drop_highlight(Handle, nh);
  end;
end;

procedure TFtTreeView.DoSelect(ANode: TFtTreeNode);
begin
  if Assigned(FOnSelect) then
    FOnSelect(Self, ANode);
end;

{ TFtTable }

constructor TFtTable.Create(AParent: TFtWidget; AX, AY, AW, AH: Integer);
var
  pHandle, h: Pointer;
begin
  CreateRaw(AParent);
  if AParent <> nil then pHandle := AParent.Handle else pHandle := nil;
  if Assigned(ft_table_create) then
    h := ft_table_create(pHandle, AX, AY, AW, AH)
  else
    h := nil;
  SetHandle(h, True);
end;

function TFtTable.AddColumn(const ATitle: string; AWidth: Double; AAlignment: TFtTextAlignment = fttaLeft): Integer;
begin
  if (Handle <> nil) and Assigned(ft_table_add_column) then
    Result := ft_table_add_column(Handle, PChar(ATitle), AWidth, Ord(AAlignment))
  else
    Result := -1;
end;

function TFtTable.GetColumnCount: Integer;
begin
  if (Handle <> nil) and Assigned(ft_table_get_column_count) then
    Result := ft_table_get_column_count(Handle)
  else
    Result := 0;
end;

function TFtTable.GetColumnTitle(AColIdx: Integer): string;
begin
  if (Handle <> nil) and Assigned(ft_table_get_column_title) then
    Result := StrPas(ft_table_get_column_title(Handle, AColIdx))
  else
    Result := '';
end;

procedure TFtTable.SetColumnTitle(AColIdx: Integer; const AValue: string);
begin
  if (Handle <> nil) and Assigned(ft_table_set_column_title) then
    ft_table_set_column_title(Handle, AColIdx, PChar(AValue));
end;

function TFtTable.GetColumnWidth(AColIdx: Integer): Double;
begin
  if (Handle <> nil) and Assigned(ft_table_get_column_width) then
    Result := ft_table_get_column_width(Handle, AColIdx)
  else
    Result := 100.0;
end;

procedure TFtTable.SetColumnWidth(AColIdx: Integer; AValue: Double);
begin
  if (Handle <> nil) and Assigned(ft_table_set_column_width) then
    ft_table_set_column_width(Handle, AColIdx, AValue);
end;

function TFtTable.GetColumnAlign(AColIdx: Integer): TFtTextAlignment;
begin
  if (Handle <> nil) and Assigned(ft_table_get_column_alignment) then
    Result := TFtTextAlignment(ft_table_get_column_alignment(Handle, AColIdx))
  else
    Result := fttaLeft;
end;

procedure TFtTable.SetColumnAlign(AColIdx: Integer; AValue: TFtTextAlignment);
begin
  if (Handle <> nil) and Assigned(ft_table_set_column_alignment) then
    ft_table_set_column_alignment(Handle, AColIdx, Ord(AValue));
end;

function TFtTable.GetColumnSortOrder(AColIdx: Integer): TFtSortOrder;
begin
  if (Handle <> nil) and Assigned(ft_table_get_column_sort_order) then
    Result := TFtSortOrder(ft_table_get_column_sort_order(Handle, AColIdx))
  else
    Result := ftsoNone;
end;

procedure TFtTable.SetColumnSortOrder(AColIdx: Integer; AValue: TFtSortOrder);
begin
  if (Handle <> nil) and Assigned(ft_table_set_column_sort_order) then
    ft_table_set_column_sort_order(Handle, AColIdx, Ord(AValue));
end;

procedure TFtTable.SetColumnIcon(AColIdx: Integer; AIcon: TFtBitmap);
var
  bh: Pointer;
begin
  if AIcon <> nil then bh := AIcon.Handle else bh := nil;
  if (Handle <> nil) and Assigned(ft_table_set_column_icon) then
    ft_table_set_column_icon(Handle, AColIdx, bh);
end;

function TFtTable.GetColumnIcon(AColIdx: Integer): TFtBitmap;
var
  bh: Pointer;
begin
  if (Handle <> nil) and Assigned(ft_table_get_column_icon) then
  begin
    bh := ft_table_get_column_icon(Handle, AColIdx);
    if bh <> nil then
      Result := TFtBitmap.Wrap(bh, False)
    else
      Result := nil;
  end
  else
    Result := nil;
end;

function TFtTable.AddRow(): Integer;
begin
  if (Handle <> nil) and Assigned(ft_table_add_row) then
    Result := ft_table_add_row(Handle)
  else
    Result := -1;
end;

procedure TFtTable.DeleteRow(ARowIdx: Integer);
begin
  if (Handle <> nil) and Assigned(ft_table_delete_row) then
    ft_table_delete_row(Handle, ARowIdx);
end;

procedure TFtTable.Clear();
begin
  if (Handle <> nil) and Assigned(ft_table_clear) then
    ft_table_clear(Handle);
end;

procedure TFtTable.ClearAll();
begin
  if (Handle <> nil) and Assigned(ft_table_clear_all) then
    ft_table_clear_all(Handle);
end;

function TFtTable.GetRowCount: Integer;
begin
  if (Handle <> nil) and Assigned(ft_table_get_row_count) then
    Result := ft_table_get_row_count(Handle)
  else
    Result := 0;
end;

function TFtTable.GetCell(ARow, ACol: Integer): string;
begin
  if (Handle <> nil) and Assigned(ft_table_get_cell) then
    Result := StrPas(ft_table_get_cell(Handle, ARow, ACol))
  else
    Result := '';
end;

procedure TFtTable.SetCell(ARow, ACol: Integer; const AValue: string);
begin
  if (Handle <> nil) and Assigned(ft_table_set_cell) then
    ft_table_set_cell(Handle, ARow, ACol, PChar(AValue));
end;

procedure TFtTable.SetCellIcon(ARow, ACol: Integer; AIcon: TFtBitmap);
var
  bh: Pointer;
begin
  if AIcon <> nil then bh := AIcon.Handle else bh := nil;
  if (Handle <> nil) and Assigned(ft_table_set_cell_icon) then
    ft_table_set_cell_icon(Handle, ARow, ACol, bh);
end;

function TFtTable.GetCellIcon(ARow, ACol: Integer): TFtBitmap;
var
  bh: Pointer;
begin
  if (Handle <> nil) and Assigned(ft_table_get_cell_icon) then
  begin
    bh := ft_table_get_cell_icon(Handle, ARow, ACol);
    if bh <> nil then
      Result := TFtBitmap.Wrap(bh, False)
    else
      Result := nil;
  end
  else
    Result := nil;
end;

function TFtTable.GetSelectedRow: Integer;
begin
  if (Handle <> nil) and Assigned(ft_table_get_selected_row) then
    Result := ft_table_get_selected_row(Handle)
  else
    Result := -1;
end;

procedure TFtTable.SetSelectedRow(AValue: Integer);
begin
  if (Handle <> nil) and Assigned(ft_table_set_selected_row) then
    ft_table_set_selected_row(Handle, AValue);
end;

function TFtTable.GetMultiSelect: Boolean;
begin
  if (Handle <> nil) and Assigned(ft_table_get_multi_select) then
    Result := (ft_table_get_multi_select(Handle) <> 0)
  else
    Result := False;
end;

procedure TFtTable.SetMultiSelect(AValue: Boolean);
begin
  if (Handle <> nil) and Assigned(ft_table_set_multi_select) then
    ft_table_set_multi_select(Handle, Ord(AValue));
end;

function TFtTable.IsRowSelected(ARowIdx: Integer): Boolean;
begin
  if (Handle <> nil) and Assigned(ft_table_is_row_selected) then
    Result := (ft_table_is_row_selected(Handle, ARowIdx) <> 0)
  else
    Result := False;
end;

procedure TFtTable.SetRowSelected(ARowIdx: Integer; ASelected: Boolean);
begin
  if (Handle <> nil) and Assigned(ft_table_set_row_selected) then
    ft_table_set_row_selected(Handle, ARowIdx, Ord(ASelected));
end;

procedure TFtTable.SelectAll();
begin
  if (Handle <> nil) and Assigned(ft_table_select_all) then
    ft_table_select_all(Handle);
end;

procedure TFtTable.ClearSelection();
begin
  if (Handle <> nil) and Assigned(ft_table_clear_selection) then
    ft_table_clear_selection(Handle);
end;

function TFtTable.GetSelectedRowCount: Integer;
begin
  if (Handle <> nil) and Assigned(ft_table_get_selected_row_count) then
    Result := ft_table_get_selected_row_count(Handle)
  else
    Result := 0;
end;

function TFtTable.GetSelectedRows(var AOutIndices: array of Integer): Integer;
var
  buf: array of cint32;
  count, i: Integer;
begin
  if (Handle <> nil) and Assigned(ft_table_get_selected_rows) and (Length(AOutIndices) > 0) then
  begin
    SetLength(buf, Length(AOutIndices));
    count := ft_table_get_selected_rows(Handle, @buf[0], Length(buf));
    for i := 0 to count - 1 do
      AOutIndices[i] := buf[i];
    Result := count;
  end
  else
    Result := 0;
end;

function TFtTable.GetHeaderHeight: Double;
begin
  if (Handle <> nil) and Assigned(ft_table_get_header_height) then
    Result := ft_table_get_header_height(Handle)
  else
    Result := 28.0;
end;

procedure TFtTable.SetHeaderHeight(AValue: Double);
begin
  if (Handle <> nil) and Assigned(ft_table_set_header_height) then
    ft_table_set_header_height(Handle, AValue);
end;

function TFtTable.GetRowHeight: Double;
begin
  if (Handle <> nil) and Assigned(ft_table_get_row_height) then
    Result := ft_table_get_row_height(Handle)
  else
    Result := 24.0;
end;

procedure TFtTable.SetRowHeight(AValue: Double);
begin
  if (Handle <> nil) and Assigned(ft_table_set_row_height) then
    ft_table_set_row_height(Handle, AValue);
end;

function TFtTable.GetShowGridlines: Boolean;
begin
  if (Handle <> nil) and Assigned(ft_table_get_show_gridlines) then
    Result := (ft_table_get_show_gridlines(Handle) <> 0)
  else
    Result := True;
end;

procedure TFtTable.SetShowGridlines(AValue: Boolean);
begin
  if (Handle <> nil) and Assigned(ft_table_set_show_gridlines) then
    ft_table_set_show_gridlines(Handle, Ord(AValue));
end;

function TFtTable.GetZebraStriping: Boolean;
begin
  if (Handle <> nil) and Assigned(ft_table_get_zebra_striping) then
    Result := (ft_table_get_zebra_striping(Handle) <> 0)
  else
    Result := True;
end;

procedure TFtTable.SetZebraStriping(AValue: Boolean);
begin
  if (Handle <> nil) and Assigned(ft_table_set_zebra_striping) then
    ft_table_set_zebra_striping(Handle, Ord(AValue));
end;

procedure TFtTable.SetOnSelect(AValue: TFtTableSelectEvent);
begin
  FOnSelect := AValue;
  if (Handle <> nil) and Assigned(ft_table_on_select) then
    ft_table_on_select(Handle, @TableSelectDispatcher, Self);
end;

procedure TFtTable.SetOnActivate(AValue: TFtTableActivateEvent);
begin
  FOnActivate := AValue;
  if (Handle <> nil) and Assigned(ft_table_on_activate) then
    ft_table_on_activate(Handle, @TableRowDblClickDispatcher, Self);
end;

procedure TFtTable.DoSelect(ARowIndex: Integer);
begin
  if Assigned(FOnSelect) then
    FOnSelect(Self, ARowIndex);
end;

procedure TFtTable.DoActivate(ARowIndex: Integer);
begin
  if Assigned(FOnActivate) then
    FOnActivate(Self, ARowIndex);
end;

procedure TFtTable.SetOnColumnClick(AValue: TFtTableColumnClickEvent);
begin
  FOnColumnClick := AValue;
  if (Handle <> nil) and Assigned(ft_table_on_column_click) then
    ft_table_on_column_click(Handle, @TableColumnClickDispatcher, Self);
end;

procedure TFtTable.DoColumnClick(AColIndex: Integer);
begin
  if Assigned(FOnColumnClick) then
    FOnColumnClick(Self, AColIndex);
end;

function TFtTable.RowAt(AX, AY: Integer): Integer;
begin
  Result := -1;
  if (Handle <> nil) and Assigned(ft_table_row_at) then
    Result := ft_table_row_at(Handle, AX, AY);
end;

procedure TFtTable.SetDropHighlight(ARowIdx: Integer);
begin
  if (Handle <> nil) and Assigned(ft_table_set_drop_highlight) then
    ft_table_set_drop_highlight(Handle, ARowIdx);
end;

procedure TFtTable.SetOnStartDrag(AValue: TFtTableStartDragEvent);
begin
  FOnStartDrag := AValue;
  if (Handle <> nil) and Assigned(ft_table_on_start_drag) then
    ft_table_on_start_drag(Handle, @TableStartDragDispatcher, Self);
end;

procedure TFtTable.DoStartDrag(ARowIndex, AX, AY: Integer);
begin
  if Assigned(FOnStartDrag) then
    FOnStartDrag(Self, ARowIndex, AX, AY);
end;

function TFtTable.GetAllowColumnResize: Boolean;
begin
  if (Handle <> nil) and Assigned(ft_table_get_allow_column_resize) then
    Result := (ft_table_get_allow_column_resize(Handle) <> 0)
  else
    Result := False;
end;

procedure TFtTable.SetAllowColumnResize(AValue: Boolean);
begin
  if (Handle <> nil) and Assigned(ft_table_set_allow_column_resize) then
    ft_table_set_allow_column_resize(Handle, Ord(AValue));
end;

procedure TFtTable.SetColumnResizable(AColIdx: Integer; AResizable: Boolean);
begin
  if (Handle <> nil) and Assigned(ft_table_set_column_resizable) then
    ft_table_set_column_resizable(Handle, AColIdx, Ord(AResizable));
end;

function TFtTable.GetColumnResizable(AColIdx: Integer): Boolean;
begin
  if (Handle <> nil) and Assigned(ft_table_get_column_resizable) then
    Result := (ft_table_get_column_resizable(Handle, AColIdx) <> 0)
  else
    Result := True;
end;

procedure TFtTable.SetColumnMinWidth(AColIdx: Integer; AMinWidth: Double);
begin
  if (Handle <> nil) and Assigned(ft_table_set_column_min_width) then
    ft_table_set_column_min_width(Handle, AColIdx, AMinWidth);
end;

function TFtTable.GetColumnMinWidth(AColIdx: Integer): Double;
begin
  if (Handle <> nil) and Assigned(ft_table_get_column_min_width) then
    Result := ft_table_get_column_min_width(Handle, AColIdx)
  else
    Result := 0.0;
end;

procedure TFtTable.SetColumnMaxWidth(AColIdx: Integer; AMaxWidth: Double);
begin
  if (Handle <> nil) and Assigned(ft_table_set_column_max_width) then
    ft_table_set_column_max_width(Handle, AColIdx, AMaxWidth);
end;

function TFtTable.GetColumnMaxWidth(AColIdx: Integer): Double;
begin
  if (Handle <> nil) and Assigned(ft_table_get_column_max_width) then
    Result := ft_table_get_column_max_width(Handle, AColIdx)
  else
    Result := 0.0;
end;

procedure TFtTable.AutoFitColumn(AColIdx: Integer);
begin
  if (Handle <> nil) and Assigned(ft_table_auto_fit_column) then
    ft_table_auto_fit_column(Handle, AColIdx);
end;

procedure TFtTable.AutoFitColumns();
begin
  if (Handle <> nil) and Assigned(ft_table_auto_fit_columns) then
    ft_table_auto_fit_columns(Handle);
end;

procedure TFtTable.SetOnColumnResize(AValue: TFtTableColumnResizeEvent);
begin
  FOnColumnResize := AValue;
  if (Handle <> nil) and Assigned(ft_table_on_column_resize) then
    ft_table_on_column_resize(Handle, @TableColumnResizeDispatcher, Self);
end;

procedure TFtTable.DoColumnResize(AColIndex: Integer; ANewWidth: Double);
begin
  if Assigned(FOnColumnResize) then
    FOnColumnResize(Self, AColIndex, ANewWidth);
end;

{ TFtIconView }

constructor TFtIconView.Create(AParent: TFtWidget; AX, AY, AW, AH: Integer);
var
  pHandle, h: Pointer;
begin
  CreateRaw(AParent);
  if AParent <> nil then pHandle := AParent.Handle else pHandle := nil;
  if Assigned(ft_icon_view_create) then
    h := ft_icon_view_create(pHandle, AX, AY, AW, AH)
  else
    h := nil;
  SetHandle(h, True);
end;

function TFtIconView.AddItem(const ACaption: string; AIcon: TFtBitmap = nil): Integer;
var
  bh: Pointer;
begin
  if AIcon <> nil then bh := AIcon.Handle else bh := nil;
  if (Handle <> nil) and Assigned(ft_icon_view_add_item) then
    Result := ft_icon_view_add_item(Handle, PChar(ACaption), bh)
  else
    Result := -1;
end;

function TFtIconView.AddItemNamed(const ACaption, AIconName: string): Integer;
begin
  if (Handle <> nil) and Assigned(ft_icon_view_add_item_named) then
    Result := ft_icon_view_add_item_named(Handle, PChar(ACaption), PChar(AIconName))
  else
    Result := -1;
end;

function TFtIconView.InsertItem(AIndex: Integer; const ACaption: string; AIcon: TFtBitmap = nil): Integer;
var
  bh: Pointer;
begin
  if AIcon <> nil then bh := AIcon.Handle else bh := nil;
  if (Handle <> nil) and Assigned(ft_icon_view_insert_item) then
    Result := ft_icon_view_insert_item(Handle, AIndex, PChar(ACaption), bh)
  else
    Result := -1;
end;

procedure TFtIconView.DeleteItem(AIndex: Integer);
begin
  if (Handle <> nil) and Assigned(ft_icon_view_delete_item) then
    ft_icon_view_delete_item(Handle, AIndex);
end;

procedure TFtIconView.Clear();
begin
  if (Handle <> nil) and Assigned(ft_icon_view_clear) then
    ft_icon_view_clear(Handle);
end;

function TFtIconView.GetItemCount: Integer;
begin
  if (Handle <> nil) and Assigned(ft_icon_view_get_item_count) then
    Result := ft_icon_view_get_item_count(Handle)
  else
    Result := 0;
end;

function TFtIconView.GetItemText(AIndex: Integer): string;
var
  p: PChar;
begin
  if (Handle <> nil) and Assigned(ft_icon_view_get_item_text) then
  begin
    p := ft_icon_view_get_item_text(Handle, AIndex);
    if p <> nil then
      Result := StrPas(p)
    else
      Result := '';
  end
  else
    Result := '';
end;

procedure TFtIconView.SetItemText(AIndex: Integer; const ACaption: string);
begin
  if (Handle <> nil) and Assigned(ft_icon_view_set_item_text) then
    ft_icon_view_set_item_text(Handle, AIndex, PChar(ACaption));
end;

function TFtIconView.GetItemSubtext(AIndex: Integer): string;
var
  p: PChar;
begin
  if (Handle <> nil) and Assigned(ft_icon_view_get_item_subtext) then
  begin
    p := ft_icon_view_get_item_subtext(Handle, AIndex);
    if p <> nil then
      Result := StrPas(p)
    else
      Result := '';
  end
  else
    Result := '';
end;

procedure TFtIconView.SetItemSubtext(AIndex: Integer; const ASubtext: string);
begin
  if (Handle <> nil) and Assigned(ft_icon_view_set_item_subtext) then
    ft_icon_view_set_item_subtext(Handle, AIndex, PChar(ASubtext));
end;

function TFtIconView.GetItemIcon(AIndex: Integer): TFtBitmap;
var
  bh: Pointer;
begin
  if (Handle <> nil) and Assigned(ft_icon_view_get_item_icon) then
  begin
    bh := ft_icon_view_get_item_icon(Handle, AIndex);
    if bh <> nil then
      Result := TFtBitmap.Wrap(bh, False)
    else
      Result := nil;
  end
  else
    Result := nil;
end;

procedure TFtIconView.SetItemIcon(AIndex: Integer; AIcon: TFtBitmap);
var
  bh: Pointer;
begin
  if AIcon <> nil then bh := AIcon.Handle else bh := nil;
  if (Handle <> nil) and Assigned(ft_icon_view_set_item_icon) then
    ft_icon_view_set_item_icon(Handle, AIndex, bh);
end;

function TFtIconView.GetItemIconName(AIndex: Integer): string;
var
  p: PChar;
begin
  if (Handle <> nil) and Assigned(ft_icon_view_item_get_icon_name) then
  begin
    p := ft_icon_view_item_get_icon_name(Handle, AIndex);
    if p <> nil then Result := StrPas(p) else Result := '';
  end
  else
    Result := '';
end;

procedure TFtIconView.SetItemIconName(AIndex: Integer; const AIconName: string);
begin
  if (Handle <> nil) and Assigned(ft_icon_view_item_set_icon_name) then
    ft_icon_view_item_set_icon_name(Handle, AIndex, PChar(AIconName));
end;

procedure TFtIconView.ZoomIn();
begin
  if (Handle <> nil) and Assigned(ft_icon_view_zoom_in) then
    ft_icon_view_zoom_in(Handle);
end;

procedure TFtIconView.ZoomOut();
begin
  if (Handle <> nil) and Assigned(ft_icon_view_zoom_out) then
    ft_icon_view_zoom_out(Handle);
end;

function TFtIconView.GetItemTag(AIndex: Integer): Integer;
begin
  if (Handle <> nil) and Assigned(ft_icon_view_get_item_tag) then
    Result := ft_icon_view_get_item_tag(Handle, AIndex)
  else
    Result := 0;
end;

procedure TFtIconView.SetItemTag(AIndex: Integer; ATag: Integer);
begin
  if (Handle <> nil) and Assigned(ft_icon_view_set_item_tag) then
    ft_icon_view_set_item_tag(Handle, AIndex, ATag);
end;

function TFtIconView.GetItemData(AIndex: Integer): Pointer;
begin
  if (Handle <> nil) and Assigned(ft_icon_view_get_item_data) then
    Result := ft_icon_view_get_item_data(Handle, AIndex)
  else
    Result := nil;
end;

procedure TFtIconView.SetItemData(AIndex: Integer; AData: Pointer);
begin
  if (Handle <> nil) and Assigned(ft_icon_view_set_item_data) then
    ft_icon_view_set_item_data(Handle, AIndex, AData);
end;

function TFtIconView.GetSelectedIndex: Integer;
begin
  if (Handle <> nil) and Assigned(ft_icon_view_get_selected_index) then
    Result := ft_icon_view_get_selected_index(Handle)
  else
    Result := -1;
end;

procedure TFtIconView.SetSelectedIndex(AValue: Integer);
begin
  if (Handle <> nil) and Assigned(ft_icon_view_set_selected_index) then
    ft_icon_view_set_selected_index(Handle, AValue);
end;

function TFtIconView.GetMultiSelect: Boolean;
begin
  if (Handle <> nil) and Assigned(ft_icon_view_get_multi_select) then
    Result := ft_icon_view_get_multi_select(Handle) <> 0
  else
    Result := False;
end;

procedure TFtIconView.SetMultiSelect(AValue: Boolean);
begin
  if (Handle <> nil) and Assigned(ft_icon_view_set_multi_select) then
    ft_icon_view_set_multi_select(Handle, Ord(AValue));
end;

function TFtIconView.IsItemSelected(AIndex: Integer): Boolean;
begin
  if (Handle <> nil) and Assigned(ft_icon_view_is_item_selected) then
    Result := ft_icon_view_is_item_selected(Handle, AIndex) <> 0
  else
    Result := False;
end;

procedure TFtIconView.SetItemSelected(AIndex: Integer; ASelected: Boolean);
begin
  if (Handle <> nil) and Assigned(ft_icon_view_set_item_selected) then
    ft_icon_view_set_item_selected(Handle, AIndex, Ord(ASelected));
end;

procedure TFtIconView.SelectAll();
begin
  if (Handle <> nil) and Assigned(ft_icon_view_select_all) then
    ft_icon_view_select_all(Handle);
end;

procedure TFtIconView.ClearSelection();
begin
  if (Handle <> nil) and Assigned(ft_icon_view_clear_selection) then
    ft_icon_view_clear_selection(Handle);
end;

function TFtIconView.GetSelectedCount: Integer;
begin
  if (Handle <> nil) and Assigned(ft_icon_view_get_selected_count) then
    Result := ft_icon_view_get_selected_count(Handle)
  else
    Result := 0;
end;

function TFtIconView.GetSelectedIndices(var AOutIndices: array of Integer): Integer;
begin
  if (Handle <> nil) and Assigned(ft_icon_view_get_selected_indices) and (Length(AOutIndices) > 0) then
    Result := ft_icon_view_get_selected_indices(Handle, @AOutIndices[0], Length(AOutIndices))
  else
    Result := 0;
end;

function TFtIconView.GetZoomLevel: TFtIconZoomLevel;
begin
  if (Handle <> nil) and Assigned(ft_icon_view_get_zoom_level) then
    Result := TFtIconZoomLevel(ft_icon_view_get_zoom_level(Handle))
  else
    Result := ftizNormal;
end;

procedure TFtIconView.SetZoomLevel(AValue: TFtIconZoomLevel);
begin
  if (Handle <> nil) and Assigned(ft_icon_view_set_zoom_level) then
    ft_icon_view_set_zoom_level(Handle, Ord(AValue));
end;

function TFtIconView.GetIconSize: Integer;
begin
  if (Handle <> nil) and Assigned(ft_icon_view_get_icon_size) then
    Result := ft_icon_view_get_icon_size(Handle)
  else
    Result := 48;
end;

procedure TFtIconView.SetIconSize(AValue: Integer);
begin
  if (Handle <> nil) and Assigned(ft_icon_view_set_icon_size) then
    ft_icon_view_set_icon_size(Handle, AValue);
end;

function TFtIconView.GetItemWidth: Double;
begin
  if (Handle <> nil) and Assigned(ft_icon_view_get_item_width) then
    Result := ft_icon_view_get_item_width(Handle)
  else
    Result := 96.0;
end;

procedure TFtIconView.SetItemWidth(AValue: Double);
begin
  if (Handle <> nil) and Assigned(ft_icon_view_set_item_width) then
    ft_icon_view_set_item_width(Handle, AValue);
end;

function TFtIconView.GetItemHeight: Double;
begin
  if (Handle <> nil) and Assigned(ft_icon_view_get_item_height) then
    Result := ft_icon_view_get_item_height(Handle)
  else
    Result := 88.0;
end;

procedure TFtIconView.SetItemHeight(AValue: Double);
begin
  if (Handle <> nil) and Assigned(ft_icon_view_set_item_height) then
    ft_icon_view_set_item_height(Handle, AValue);
end;

function TFtIconView.GetSpacingX: Double;
begin
  if (Handle <> nil) and Assigned(ft_icon_view_get_spacing_x) then
    Result := ft_icon_view_get_spacing_x(Handle)
  else
    Result := 12.0;
end;

procedure TFtIconView.SetSpacingX(AValue: Double);
begin
  if (Handle <> nil) and Assigned(ft_icon_view_set_spacing_x) then
    ft_icon_view_set_spacing_x(Handle, AValue);
end;

function TFtIconView.GetSpacingY: Double;
begin
  if (Handle <> nil) and Assigned(ft_icon_view_get_spacing_y) then
    Result := ft_icon_view_get_spacing_y(Handle)
  else
    Result := 12.0;
end;

procedure TFtIconView.SetSpacingY(AValue: Double);
begin
  if (Handle <> nil) and Assigned(ft_icon_view_set_spacing_y) then
    ft_icon_view_set_spacing_y(Handle, AValue);
end;

procedure TFtIconView.ScrollIntoView(AIndex: Integer);
begin
  if (Handle <> nil) and Assigned(ft_icon_view_scroll_into_view) then
    ft_icon_view_scroll_into_view(Handle, AIndex);
end;

procedure TFtIconView.SetOnSelect(AValue: TFtIconSelectEvent);
begin
  FOnSelect := AValue;
  if (Handle <> nil) and Assigned(ft_icon_view_on_select) then
    ft_icon_view_on_select(Handle, @IconViewSelectDispatcher, Self);
end;

procedure TFtIconView.SetOnActivate(AValue: TFtIconActivateEvent);
begin
  FOnActivate := AValue;
  if (Handle <> nil) and Assigned(ft_icon_view_on_activate) then
    ft_icon_view_on_activate(Handle, @IconViewActivateDispatcher, Self);
end;

procedure TFtIconView.SetOnContextMenu(AValue: TFtIconContextMenuEvent);
begin
  FOnContextMenu := AValue;
  if (Handle <> nil) and Assigned(ft_icon_view_on_context_menu) then
    ft_icon_view_on_context_menu(Handle, @IconViewContextMenuDispatcher, Self);
end;

procedure TFtIconView.DoSelect(AIndex: Integer);
begin
  if Assigned(FOnSelect) then
    FOnSelect(Self, AIndex);
end;

procedure TFtIconView.DoActivate(AIndex: Integer);
begin
  if Assigned(FOnActivate) then
    FOnActivate(Self, AIndex);
end;

procedure TFtIconView.DoContextMenu(AIndex, AScreenX, AScreenY: Integer);
begin
  if Assigned(FOnContextMenu) then
    FOnContextMenu(Self, AIndex, AScreenX, AScreenY);
end;

function TFtIconView.ItemAt(AX, AY: Integer): Integer;
begin
  Result := -1;
  if (Handle <> nil) and Assigned(ft_icon_view_item_at) then
    Result := ft_icon_view_item_at(Handle, AX, AY);
end;

procedure TFtIconView.SetDropHighlight(AIndex: Integer);
begin
  if (Handle <> nil) and Assigned(ft_icon_view_set_drop_highlight) then
    ft_icon_view_set_drop_highlight(Handle, AIndex);
end;

procedure TFtIconView.SetOnStartDrag(AValue: TFtIconStartDragEvent);
begin
  FOnStartDrag := AValue;
  if (Handle <> nil) and Assigned(ft_icon_view_on_start_drag) then
    ft_icon_view_on_start_drag(Handle, @IconViewStartDragDispatcher, Self);
end;

procedure TFtIconView.DoStartDrag(AIndex, AX, AY: Integer);
begin
  if Assigned(FOnStartDrag) then
    FOnStartDrag(Self, AIndex, AX, AY);
end;

end.
