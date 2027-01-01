xControls - port to OpenEuphoria 4.x, 64-bit
============================================
MODIFIED version (original by Don Phillips in ..\xControls).
Requires win32lib64. The modules from Include are also in
win32lib64\Include, so "include xControls.ew" is all you need.

To run, from the folder of the example (PicMenuTst needs its pictures there):
  cd Examples\PicMenu
  ..\..\..\win32lib64\oe64.bat PicMenuTst.exw

EuGrid with xControls: ..\eugrid64\xctest.exw

Changes for 64-bit
- 64-bit handles and pointers, layout of DRAWITEMSTRUCT and TEXTRANGE.
- Syntax.ew: the variable "loop" is now called "loop1" (reserved word).

Fixed - with win32lib 0.70 the original has these bugs under Euphoria 3 too
- Geometry.ew: onResize[] no longer exists, none of the examples started. The
  window's own w32HResize handlers are still called.
- PicMenu.ew: abort with "GetDC failed" when opening the menu.
- Syntax.ew: the RichEdit returns Unicode. As a result almost nothing was
  coloured, and short texts caused an abort.
- Syntax.ew: while typing, words in other lines turned bold because they were
  painted over several times. Now only the newly drawn lines are coloured.
- Syntax.ew: a comment or text directly after a word or a string
  (x-- comment) stayed black.
- SynTest.exw displays itself if Win32Lib.ew is not in the start folder.

As in the original
- A PicMenu (submenu) has no picture, only a PicMenuItem does.

Different from Euphoria 3
- The picture of a disabled menu item stays coloured, only the text is grey.
