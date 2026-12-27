[Home](Home) › [All Categories](Categories) › [tkControls](Category-tkControls) › **tkFileDialog**

# tkFileDialog

Shows the system open, save and folder dialogs and returns the chosen paths.

tkFileDialog wraps the OS's own file dialogs (the Windows file dialog, the desktop portal or zenity on Linux, the system's panels on macOS) for a tkControls program. A Linux system with neither gets a dialog drawn by tkControls instead: see [On Linux](#on-linux). SDL's dialogs are asynchronous and may answer on another thread; tkFileDialog brings the answer back to the UI thread, so you can take it two ways:

- **Callback:** `tkFileDialog_Show` returns at once, and your callback runs on the UI thread when the user answers, from whichever loop is pumping (a modal form's included).
- **Waiting:** `tkFileDialog_Wait` keeps the program's loop running until the user answers, then returns the paths. `tkFileDialog_OpenFile`, `SaveFile` and `PickFolder` are its one-path shorthands, returning `""` when cancelled.

## Importing

```freebasic
#import "std/containers"
#import "vendor/tkControls/tkFileDialog"

using containers
using tkFileDialog
using tkHost
```

The answer is an `Array( of ustring )`, so import `std/containers` to name it. tkFileDialog re-exports [tkHost](tkHost).

## Example

```freebasic
sub OnOpened( byval owner as TK_HOST ptr, byref paths as Array( of ustring ), _
              byval filterIndex as long, byval bError as boolean, byval user as any ptr )
    if bError then print "no dialog: " & tkFileDialog_LastError() : exit sub
    for each p as ustring in paths          ' empty when the user cancelled
        print "open " & p
    next
end sub

' the callback form: returns at once
tkFileDialog_Show( TKFD_OPEN, tkForm_Host( f ), "Tiko source|*.tiko;*.ti|All files|*.*", "", true, @OnOpened )

' the waiting form
dim as ustring target = tkFileDialog_SaveFile( tkForm_Host( f ), "Text|*.txt" )
if len( target ) then print "save to " & target
```

`f` is a [tkApp](tkApp) form; the owner is a [tkHost](tkHost) surface, which the dialog is shown over.

- **Kinds:** `TKFD_OPEN` (with `allowMany` for several files), `TKFD_SAVE`, `TKFD_FOLDER`.
- **Filters** are one string of name and pattern pairs, `"Name|*.a;*.b|All files|*.*"`. The callback's `filterIndex` is the filter the user chose, or -1.
- **The default path** is a folder or file to start in; `""` lets the OS choose.
- **Saving** returns the name as it was typed: don't count on the filter's extension being added.
- **Errors:** `bError` (callback) or a FALSE `tkFileDialog_Wait` with `tkFileDialog_LastError` set means the dialog could not be shown at all. A cancel is not an error: the paths are just empty.
- **Tests:** `tkFileDialog_SetDriver` replaces the native dialogs with a procedure of your own that answers through the same path; `0` restores them.

## On Linux

The system's dialog comes from xdg-desktop-portal (with a file chooser backend) or from `zenity`. A system may have neither, so tkFileDialog has a dialog of its own. It opens by itself when the system's can't, and answers through the same calls: a program needs no change and no extra package.

It opens, saves and picks folders, with filters, a list of places, sortable columns, hidden files, a New folder button and a question before a file is replaced. It draws in your program's [tkTheme](tkTheme) colours.

| Key | Does |
| --- | --- |
| letters | go to the next name that starts with them |
| Enter | opens the folder, or takes the file |
| Backspace, Alt+Left, Alt+Right | the parent folder, back, forward |
| Ctrl+L | the path box |
| Ctrl+H | shows or hides hidden files |
| Esc | cancels |

`tkFileDialog_SetBuiltIn` chooses when it is used:

| Mode | The built-in dialog opens |
| --- | --- |
| `TKFD_BUILTIN_AUTO` (the default) | when the system has no dialog |
| `TKFD_BUILTIN_ALWAYS` | always; the system isn't asked |
| `TKFD_BUILTIN_NEVER` | never: no dialog is an error |

Offer your users `TKFD_BUILTIN_ALWAYS` as a setting. A portal that is installed but broken can look the same as a cancel, and then nothing opens.

Its texts are English until you give it others. `%1` stands for the name or the count:

```freebasic
#ifdef TIKO_OS_LINUX
tkFileDialog_SetBuiltIn( TKFD_BUILTIN_ALWAYS )
dim as fdBuiltin.TKFILEDIALOG_STRINGS texts = tkFileDialog_GetStrings()
texts.OpenTitle = "Datei öffnen"
texts.OpenButton = "Öffnen"
texts.Cancel = "Abbrechen"
tkFileDialog_SetStrings( texts )
#endif
```

**These names exist on Linux only**, so keep them inside `#ifdef TIKO_OS_LINUX`. Windows and macOS always show the system's dialog, and nothing of the built-in one is compiled into a program there.

A file whose name isn't valid UTF-8 is listed but can't be chosen.

## Public declarations

Every public name the module declares, as the source declares it. Signatures are exact; type bodies keep their field comments and drop the rest.

### Constants

```freebasic
const TKFD_OPEN = 0
const TKFD_SAVE = 1
const TKFD_FOLDER = 2

' Linux only
const TKFD_BUILTIN_AUTO = 0      ' the system's dialog, the built-in one when it has none
const TKFD_BUILTIN_ALWAYS = 1
const TKFD_BUILTIN_NEVER = 2     ' no dialog is an error, as on Windows and macOS
```

### Types

```freebasic
type TKFD_ResultSub as sub( byval owner as TK_HOST ptr, byref paths as Array( of ustring ), byval filterIndex as long, byval bError as boolean, byval user as any ptr )
type TKFD_DriverSub as sub( byval kind as long, byval cb as SDL_DialogFileCallback, byval userdata as any ptr, byval win as SDL_Window ptr, byval filters as const SDL_DialogFileFilter ptr, byval nFilters as long, byval defaultLocation as const zstring ptr, byval allowMany as boolean )

' Linux only, in the module fdBuiltin
type TKFILEDIALOG_STRINGS
    OpenTitle     as ustring = "Open File"
    SaveTitle     as ustring = "Save File"
    FolderTitle   as ustring = "Select Folder"
    OpenButton    as ustring = "Open"
    SaveButton    as ustring = "Save"
    SelectButton  as ustring = "Select"
    Cancel        as ustring = "Cancel"
    NewFolder     as ustring = "New folder"
    NewFolderName as ustring = "Name of the new folder"
    CreateButton  as ustring = "Create"
    Back          as ustring = "Back"
    Forward       as ustring = "Forward"
    ParentFolder  as ustring = "Parent folder"
    NameLabel     as ustring = "Name"
    SizeColumn    as ustring = "Size"
    ModifiedColumn as ustring = "Modified"
    ShowHidden    as ustring = "Show hidden files"
    ManySelected  as ustring = "%1 selected"
    Home          as ustring = "Home"
    Desktop       as ustring = "Desktop"
    Documents     as ustring = "Documents"
    Downloads     as ustring = "Downloads"
    Computer      as ustring = "Computer"
    ReplaceTitle  as ustring = "Replace File"
    ReplaceText   as ustring = """%1"" already exists. Replace it?"
    ReplaceButton as ustring = "Replace"
    NoFolder      as ustring = "The folder ""%1"" doesn't exist."
    CantRead      as ustring = "The folder ""%1"" can't be read."
    CantWrite     as ustring = "You can't save in the folder ""%1""."
    NotFound      as ustring = "The file ""%1"" doesn't exist."
    NameEmpty     as ustring = "Type or choose a name."
    BadName       as ustring = "The name ""%1"" isn't allowed."
    AlreadyExists as ustring = """%1"" already exists."
    CantOpen      as ustring = """%1"" can't be opened."
end type
```

### Procedures

```freebasic
function tkFileDialog_LastError() as string
sub tkFileDialog_SetDriver( byval d as TKFD_DriverSub )
sub tkFileDialog_Show( byval kind as long, byval owner as TK_HOST ptr, byref filters as string, byref defaultPath as ustring, byval allowMany as boolean, byval cb as TKFD_ResultSub, byval user as any ptr = 0 )
function tkFileDialog_Wait( byval kind as long, byval owner as TK_HOST ptr, byref filters as string, byref defaultPath as ustring, byval allowMany as boolean, byref paths as Array( of ustring ) ) as boolean
function tkFileDialog_OpenFile( byval owner as TK_HOST ptr, byref filters as string, byref defaultPath as ustring = "" ) as ustring
function tkFileDialog_SaveFile( byval owner as TK_HOST ptr, byref filters as string, byref defaultPath as ustring = "" ) as ustring
function tkFileDialog_PickFolder( byval owner as TK_HOST ptr, byref defaultPath as ustring = "" ) as ustring

' Linux only
sub tkFileDialog_SetBuiltIn( byval mode as long )
function tkFileDialog_GetBuiltIn() as long
sub tkFileDialog_SetStrings( byref s as fdBuiltin.TKFILEDIALOG_STRINGS )
function tkFileDialog_GetStrings() as fdBuiltin.TKFILEDIALOG_STRINGS
```

### See also

- [tkControls](Category-tkControls)
- [tkApp](tkApp), [tkHost](tkHost)
