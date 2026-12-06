# ftpas Architecture

`ftpas` bridges the C ABI exported by Floria Toolkit (`libft.so`) into Object Pascal classes and a declarative FTML runtime built on `florialib` and `floriajs`.

---

## Layered Structure

```
┌─────────────────────────────────────────────────────────────────────────┐
│ Pascal Application (OOP subclasses or TFtFTMLForm / .ftml UI)           │
├──────────────────────────────┬──────────────────────────────────────────┤
│ ftpas OOP Wrappers           │ ftpas.ftml + ftpas.ftml.res / .embed     │
│ (TFtWindow, TFtButton,       │ (TFtFTMLHost, signal bridges, reactive   │
│  TFtTable, TFtCanvas, ...)   │  SyncProperties, embedded resources)     │
├──────────────────────────────┴──────────────────────────────────────────┤
│ ftpas.api (dynlibs C ABI loader + function pointer table)               │
├─────────────────────────────────────────────────────────────────────────┤
│ libft.so (Floria Toolkit shared library — X11/XCB, AGG, EGL, CSS theme) │
└─────────────────────────────────────────────────────────────────────────┘
```

- **Low-level C ABI (`ftpas.api`)**: Declares C structs, callback types, constants, and `cdecl` function pointer variables bound dynamically from `libft.so`.
- **Typed wrappers (`ftpas.types` through `ftpas.gpu`)**: Wrap raw `Pointer` handles in Pascal classes with typed enums, Pascal strings, property getters/setters, and `of object` event dispatchers.
- **Declarative FTML runtime (`ftpas.ftml`, `ftpas.ftml.res`, `ftpas.ftml.embed`)**: Integrates `TFloriaFTMLEngine` (`floriajs`) with native `ftpas` widgets so FTML trees can instantiate widgets, run JS expressions, bind properties reactively, and load designs from `RT_RCDATA` resources.

---

## Object Ownership and Widget Registry

Every widget wrapper inherits from `TFtWidget` (`ftpas.widget`). Native `libft.so` objects and Pascal wrapper objects follow dual-sided ownership rules so neither leaks nor double-frees.

### Creating vs. Wrapping Handles

- **`constructor Create(AParent: TFtWidget)`**: Creates a native widget via the corresponding `ft_*_create` C function and stores it with `FOwnsHandle := True`. If `AParent <> nil`, `Self` is added to `AParent.Children`.
- **`constructor Wrap(AHandle: Pointer; AParent: TFtWidget = nil; AOwnsHandle: Boolean = False)`**: Attaches a Pascal wrapper around an existing native handle returned by `libft.so` (for example, `TFtTabPage`, `TFtMainMenu.AddMenu`, `TFtTreeNode`, `TFtMenuItem`, or `TFtBitmap`). Non-owning wrappers avoid destroying native handles owned by a parent widget.

### Global Handle Registry and Native Destruction

`TFtWidget` maintains a mapping (`RegisterWidget`, `UnregisterWidget`, `FindWidget`) from native `Pointer` handle to Pascal `TFtWidget` instance.

When `SetHandle` binds a handle:

1. `RegisterWidget(Self)` records the `(FHandle, Self)` pair.
2. `ft_widget_on_destroy(FHandle, @NativeDestroyDispatcher, Pointer(Self))` installs a C destruction callback.
3. If `libft.so` destroys the native widget independently first, `NativeDestroyDispatcher` calls `HandleNativeDestroyed()`, which clears `FHandle := nil` on the Pascal wrapper so a later `TFtWidget.Destroy` will not call `ft_widget_destroy` on a stale pointer.

During Pascal `TFtWidget.Destroy`:

1. Child Pascal wrappers in `FChildren` are freed first (bottom-up), with `child.FParent := nil`.
2. `Self` removes itself from `FParent.FChildren` if still attached.
3. `UnregisterWidget(Self)` removes the handle entry and clears the native destroy callback (`ft_widget_on_destroy(FHandle, nil, nil)`).
4. If `FOwnsHandle` is `True` and `ft_widget_is_valid(FHandle) <> 0`, `ft_widget_destroy(FHandle)` destroys the native widget.

### Non-Widget Wrappers

- **`TFtBitmap` (`ftpas.canvas`)**: `ReleaseHandle()` clears `FOwnsHandle := False` and returns `FHandle` when ownership of pixel buffers is transferred to C APIs or threads.
- **`TFtFontRef` (`ftpas.font`)**: Always sets `FOwnsHandle := False` because `libft.so`'s font manager caches and owns font instances globally.
- **`TFtTreeNode` (`ftpas.views`)**: Managed per-`TFtTreeView` via `ResolveNode` / `ReleaseNode` caches; `TFtTreeView.Destroy` clears cached node wrappers.
- **`TFtMenuItem` (`ftpas.menus`)**: Non-widget handle wrapper (`FHandle`) created by `TFtContextMenu` or `TFtMainMenu` methods (`Wrap`). In `floria-toolkit`, `TFtContextMenu.Destroy` detaches its `FParentMenuItem.FSubMenu` pointer to avoid double-frees when parent/child menus tear down in either order.

---

## Callback and Event Conventions

Native C callbacks accept `cdecl` function pointers plus a `user_data: Pointer`. Each `ftpas` unit implements module-level `cdecl` dispatchers that cast `AUserData` back to the Pascal wrapper instance and invoke a `protected virtual` `Do*` method, which in turn fires the published `On*` `of object` event property.

- All high-level event signatures follow the Object Pascal `Sender: TObject` convention as their first parameter (including `TFtButtonClickEvent`, `TFtWindowButtonClickEvent`, `TFtMenuClickEvent`, and all view/layout/creative events).
- Applications can either assign `On*` handlers from an enclosing form/controller or override `Do*` methods in widget/window subclasses.

---

## Main Loop and Threading

- **FPU exception mask**: `TFtApp.Initialize` calls `SetExceptionMask([exInvalidOp, exDenormalized, exZeroDivide, exOverflow, exUnderflow, exPrecision])` to prevent C/OpenGL/AGG floating-point edge cases from raising Pascal FPU exceptions.
- **UI thread affinity**: Native window creation, widget mutation, bitmap/EGL resource allocation, and `FtApp.Run()` (`ft_main_loop`) must execute on the main UI thread. Background workers should marshal UI updates back via `TThread.Synchronize` / `TThread.Queue` (pumped by the toolkit main loop and modal loops).
- **Direct GPU rendering vs. widget tree**: Windows created with `TFtWindow.CreateEGL` use hardware-accelerated OpenGL ES 2.0 when `FtApp.EglAvailable` is true. Enabling `SetDirectGPUMode(True)` delegates painting to `OnGLDraw(Sender, Width, Height)` inside a current EGL context (`MakeCurrent` / `ReleaseCurrent`).
