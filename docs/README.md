# ftpas Documentation Index

Technical documentation for `ftpas` (Floria Toolkit Object Pascal bindings and declarative FTML runtime).

---

## Guides

- [Getting started](getting-started.md) — build prerequisites, `pasbuild` workflow, `libft.so` dynamic library search order, consumer project setup, examples, and tests.
- [Architecture](architecture.md) — binding layers, `TFtWidget` registry and handle ownership (`Create` vs. `Wrap`, `FOwnsHandle`, `NativeDestroyDispatcher`), callback conventions, and threading.
- [Widgets and layouts](widgets-and-layouts.md) — windows (Extended Client Area, EGL, XDND v5), interactive controls, layout containers, views, menus, dialogs, canvas, fonts, creative widgets, and GPU batching.
- [FTML and resource embedding](ftml-and-embedder.md) — `TFtFTMLHost`, `TFtFTMLWindow`, `TFtFTMLForm`, element/property mapping, signal dispatch, JS-Pascal interop, and `ftml_embed`.
- [API reference](api-reference.md) — unit-by-unit symbol index across all 18 Pascal units in `src/main/pascal/`.
