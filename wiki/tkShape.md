[Home](Home) › [All Categories](Categories) › [tkControls](Category-tkControls) › **tkShape**

# tkShape

Draws a line or a basic shape on a form, with an outline and a fill.

`tkShape` is the [tkControls](Category-tkControls) decoration: a separator between groups of
controls, a frame round some of them, a coloured backdrop. It does the job of a
[tkPanel](tkPanel) or [tkGroupBox](tkGroupBox) when no container is needed: the controls stay
children of the form.

A shape takes no focus and no keys, and **the mouse goes through it** to whatever is under it,
until you set a click callback. It has no background of its own. What is under it shows outside
the outline, and inside an unfilled one.

## Importing

```freebasic
#import "vendor/tkControls/tkShape"

using tkShape
using tkHost
using tkPaint             ' tkRGB, TK_PENDASH_*
```

The module brings in [tkHost](tkHost) (and through it [tkPaint](tkPaint), SDL3 and SDL_ttf) and
[tkTheme](tkTheme).

## Example

`host` is a `TK_HOST ptr` from `tkHost_Create`, set up as in the [tkButton](tkButton) example.

```freebasic
' a separator in the theme's border colour
dim as TK_WIDGET ptr sep = tkShape_Create( tkHost_Root( host ), 100, TKSHAPE_HLINE )
tkWidget_SetPos( sep, tkHost_Scale( host, 20 ), tkHost_Scale( host, 60 ), _
                 tkHost_Scale( host, 300 ), tkHost_Scale( host, 8 ) )

' a rounded backdrop, filled top to bottom. Create it before the controls that go on it
dim as TK_WIDGET ptr back = tkShape_Create( tkHost_Root( host ), 101, TKSHAPE_ROUNDRECT )
tkShape_SetFillStyle( back, TKSHAPE_FILL_VERTICAL )
tkShape_SetFillColor( back, tkRGB( 21, 101, 192 ) )
tkShape_SetFillColor2( back, tkRGB( 128, 222, 234 ) )
tkWidget_SetPos( back, tkHost_Scale( host, 20 ), tkHost_Scale( host, 80 ), _
                 tkHost_Scale( host, 300 ), tkHost_Scale( host, 120 ) )
```

## Kinds

`tkShape_Create`'s third argument, or `tkShape_SetKind` at any time:

| Kind | What it draws |
| --- | --- |
| `TKSHAPE_RECTANGLE` (the default) | the whole box |
| `TKSHAPE_ROUNDRECT` | the whole box, with corners of `SetCornerRadius` (8 by default) |
| `TKSHAPE_SQUARE`, `TKSHAPE_CIRCLE` | the largest that fits, centred |
| `TKSHAPE_ELLIPSE` | an ellipse touching the four sides |
| `TKSHAPE_TRIANGLE` | point up, its base the bottom side |
| `TKSHAPE_DIAMOND` | its points at the middles of the four sides |
| `TKSHAPE_HLINE`, `TKSHAPE_VLINE` | a line across, or down, the middle of the box |
| `TKSHAPE_LINEDOWN`, `TKSHAPE_LINEUP` | a diagonal: top left to bottom right, or bottom left to top right |

`tkShape_IsLineKind( nKind )` is true for the last four, which ignore the fill.

## Outline

- `SetLineWidth( h, n )` is in design units, 1 by default. 0 draws no outline, so a line kind then
  draws nothing. The outline always lies inside the box; one too thick for its box is drawn thinner.
- `SetLineStyle( h, n )` is `TK_PENDASH_SOLID` (the default), `TK_PENDASH_DASH`, `TK_PENDASH_DOT` or
  `TK_PENDASH_DASHDOT`. The pattern is in line widths, stretched slightly to fit: a line starts and
  ends on a dash, and an outline has no odd dash where it closes.

## Fill

`SetFillStyle( h, n )`:

| Fill | What it draws |
| --- | --- |
| `TKSHAPE_FILL_NONE` (the default) | nothing: what is under the shape shows |
| `TKSHAPE_FILL_SOLID` | FillColor |
| `TKSHAPE_FILL_HORIZONTAL` | FillColor at the left to FillColor2 at the right |
| `TKSHAPE_FILL_VERTICAL` | FillColor at the top to FillColor2 at the bottom |
| `TKSHAPE_FILL_FDIAGONAL` | top left to bottom right |
| `TKSHAPE_FILL_BDIAGONAL` | top right to bottom left |

Colours are ARGB, so a fill or an outline can be translucent: `tkRGBA( 21, 101, 192, 64 )`.

## Z-order

A filled shape hides the siblings it was created after. Create it before the controls that go on
it, or call `tkWidget_SendToBack( h )`.

## Click

`tkShape_SetClickCallback( h, @cb )` makes the shape take the mouse, anywhere in its box and not
only inside the outline. Pass 0 to let the mouse through again. While the mouse goes through, the
shape has no MouseMove event and no context menu of its own either: they belong to what is under
it. Any widget can be made to behave this way with `tkWidget_SetHitThrough` (see [tkHost](tkHost)).

## Colours and theme

| Field | From the theme |
| --- | --- |
| LineColor | Border |
| FillColor | Divider |
| FillColor2 | Window |

`SetLineColor`, `SetFillColor`, `SetFillColor2` and `SetColors` pin the shape's colours: they then
survive a theme change until `tkShape_UnpinColors`.

## In the Form Designer

**Shape** is in the Toolbox. Its rows are Kind, LineWidth, LineStyle, FillStyle and CornerRadius;
its three colours are in the Colors dialog. A colour you leave alone there still follows the theme.

A shape goes in **under** the controls already there, above older shapes, so you can draw a frame
round finished controls. **Bring to Front** and **Send to Back** move it. Give its Click event a
handler and it takes the mouse at run time.

## Typed wrapper

The module also provides `Shape`, a typed value for designed forms (see [tkForms](tkForms) and the
[Form Designer](Form-Designer)). `Shape.Handle` is the `TK_WIDGET ptr`. It has
`Create( hParent, id )`, `SetFocus( )`, and these properties, each read and write:

`Enabled`, `Visible`, `TooltipText`, `Kind`, `LineWidth`, `LineStyle`, `FillStyle`, `CornerRadius`, `LineColor`,
`FillColor`, `FillColor2`.

## Public declarations

Every public name the module declares, as the source declares it.

### Constants

```freebasic
enum
    TKSHAPE_RECTANGLE = 0
    TKSHAPE_ROUNDRECT
    TKSHAPE_SQUARE
    TKSHAPE_ELLIPSE
    TKSHAPE_CIRCLE
    TKSHAPE_TRIANGLE
    TKSHAPE_DIAMOND
    TKSHAPE_HLINE
    TKSHAPE_VLINE
    TKSHAPE_LINEDOWN
    TKSHAPE_LINEUP
end enum

enum
    TKSHAPE_FILL_NONE = 0
    TKSHAPE_FILL_SOLID
    TKSHAPE_FILL_HORIZONTAL
    TKSHAPE_FILL_VERTICAL
    TKSHAPE_FILL_FDIAGONAL
    TKSHAPE_FILL_BDIAGONAL
end enum

const as int32 TKSHAPE_DEFAULT_LINEWIDTH = 1
const as int32 TKSHAPE_DEFAULT_RADIUS = 8
```

### Types

```freebasic
type TKSHAPE_COLORS
    LineColor  as uint32
    FillColor  as uint32
    FillColor2 as uint32         ' a gradient's end
end type

type SHP_ClickCallbackSub as sub( byval hShape as TK_WIDGET ptr, byval id as int32 )

type TKSHAPE_STATE   ' per-instance state; reach it through the procedures
```

### Procedures

```freebasic
function tkShape_IsLineKind( byval nKind as int32 ) as boolean
function tkShape_Create( byval hParent as TK_WIDGET ptr, byval ctrlId as int32, byval nKind as int32 = TKSHAPE_RECTANGLE ) as TK_WIDGET ptr
function tkShape_GetID( byval hShape as TK_WIDGET ptr ) as int32
sub tkShape_SetKind( byval hShape as TK_WIDGET ptr, byval nKind as int32 )
function tkShape_GetKind( byval hShape as TK_WIDGET ptr ) as int32
sub tkShape_SetLineWidth( byval hShape as TK_WIDGET ptr, byval nWidth as int32 )
function tkShape_GetLineWidth( byval hShape as TK_WIDGET ptr ) as int32
sub tkShape_SetLineStyle( byval hShape as TK_WIDGET ptr, byval nStyle as int32 )
function tkShape_GetLineStyle( byval hShape as TK_WIDGET ptr ) as int32
sub tkShape_SetFillStyle( byval hShape as TK_WIDGET ptr, byval nStyle as int32 )
function tkShape_GetFillStyle( byval hShape as TK_WIDGET ptr ) as int32
sub tkShape_SetCornerRadius( byval hShape as TK_WIDGET ptr, byval nRadius as int32 )
function tkShape_GetCornerRadius( byval hShape as TK_WIDGET ptr ) as int32
function tkShape_GetLineColor( byval hShape as TK_WIDGET ptr ) as uint32
sub tkShape_SetLineColor( byval hShape as TK_WIDGET ptr, byval clr as uint32 )
function tkShape_GetFillColor( byval hShape as TK_WIDGET ptr ) as uint32
sub tkShape_SetFillColor( byval hShape as TK_WIDGET ptr, byval clr as uint32 )
function tkShape_GetFillColor2( byval hShape as TK_WIDGET ptr ) as uint32
sub tkShape_SetFillColor2( byval hShape as TK_WIDGET ptr, byval clr as uint32 )
sub tkShape_GetColors( byval hShape as TK_WIDGET ptr, byval pColors as TKSHAPE_COLORS ptr )
sub tkShape_SetColors( byval hShape as TK_WIDGET ptr, byval pColors as TKSHAPE_COLORS ptr )
function tkShape_ThemeColors( byref t as TKTHEME_COLORS ) as TKSHAPE_COLORS
sub tkShape_ApplyTheme( byval hShape as TK_WIDGET ptr, byref t as TKTHEME_COLORS )
sub tkShape_UnpinColors( byval hShape as TK_WIDGET ptr )
sub tkShape_SetClickCallback( byval hShape as TK_WIDGET ptr, byval usersub as SHP_ClickCallbackSub )
```

### See also

- [tkControls](Category-tkControls)
- [tkPanel](tkPanel), [tkGroupBox](tkGroupBox), [tkPicture](tkPicture), [tkSplitter](tkSplitter)
- [tkHost](tkHost), [tkPaint](tkPaint), [tkTheme](tkTheme)
