# tkFileDialog: notes

tkFileDialog is new in tkControls (built for tiko-studio). It replaces tiko-editor's
COM `IFileOpenDialog` and tpad's hand-rolled pump around `SDL_ShowOpenFileDialog`.

**What it is:**
- **The callback form.** `tkFileDialog_Show( kind, owner, filters, default, allowMany, cb, user )`
  returns at once. `cb( owner, paths, filterIndex, bError, user )` runs ON THE UI THREAD when the
  user answers, from whichever loop is pumping (a modal one included).
- **The waiting form.** `tkFileDialog_Wait` pumps until answered; `OpenFile` / `SaveFile` /
  `PickFolder` are its one-path shorthands.
- **Filters** are Win32's string shape, `"Tiko source|*.tiko;*.ti|All files|*.*"`. They become
  SDL's `tiko;ti` / `*`.
- **The answer crosses a thread.** SDL may call back on another thread (the portal's, a worker's).
  The callback copies the paths into one `SDL_malloc` block, with no tiko strings, sets an atomic,
  and pushes a user event. tkHost's new `tkHost_AddEventHook` (several hooks; tkApp keeps the
  single `SetEventHook`) delivers it.
- **A driver seam.** `tkFileDialog_SetDriver` replaces the native dialogs for tests.

**The built-in dialog (2026-12-26, LINUX ONLY):** a Linux system may have neither a portal nor
zenity, and SDL then answers with an error. Windows and macOS always have a dialog, so none of
this is compiled there: both modules `#error` on another OS, and the API doesn't exist.
- `fdModel` is the logic, with no window: the start folder, filters, sorting, hidden files, history,
  what a name or a row means, New Folder, the places. `fdBuiltin` is the window on it.
- **AUTO** (default): SDL first, the built-in one on its error, on the UI thread (`Settle`), for
  both forms. **ALWAYS** skips SDL: a portal's failure can arrive as a cancel, which can't be told
  from the user's. **NEVER** leaves the error to the caller. A driver switches AUTO off.
- Save never adds an extension: tkEdit asks for a new project's FOLDER with the Save dialog.
- Icons are drawn shapes, and its questions are its own small dialogs, not tkMessageBox (its close
  X is a glyph): a one-file program has no icon font beside it.
- A name that isn't valid UTF-8 is listed dimmed: std/fs loses its bytes.
- `#ifdef __FB_LINUX__` around its `#import`: the compiler gives TKO0363 for `TIKO_OS_LINUX` there.

**tkHost change:** `tkHost_AddEventHook` / `RemoveEventHook`, a list asked after tkApp's hook.

**Measured (2026-10-25):** examples/tkControls/tkFileDialog 17/17 on Windows, X11 and Wayland.
- The driver answers from a real second thread (`SDL_CreateThreadRuntime`). Covered: both paths
  (UTF-8, CJK), the filter, the UI thread, cancel, error, the waiting forms, and folder/save
  kinds.
- Built-in dialog (2026-12-26, WSL): modeltest 58/58; builtintest 43/43 on X11 and Wayland, its last
  part with SDL's own dialogs really failing.
- The dialog's column widths follow the scale (2026-12-27, WSL): they were raw pixels, so dates were
  cut off at 150 %. builtintest 45/45 on X11 and Wayland.
- A/B plant: dropping all but the first path failed 2 checks; reverted.

**Not verified:**
- The NATIVE dialogs: Windows' IFileDialog through SDL, the xdg portal or zenity on Linux. They
  are the author's interactive checklist; tpad's README shows the pattern working by hand.
- The built-in dialog on a real Linux desktop and on arm64; a dead network mount, which blocks it
  until the system gives up.
- `SDL_ShowFileDialogWithProperties` (title, accept label) is not wrapped.
