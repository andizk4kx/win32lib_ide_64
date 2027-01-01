win32lib 0.70.4 - port to OpenEuphoria 4.x, 64-bit
==================================================

This is a MODIFIED version of win32lib. The original (Euphoria 3, 32-bit) is
unchanged. Tested with OpenEuphoria 4.2, Windows 11, 64-bit.
The port only runs with a 64-bit interpreter.


Getting started
---------------
  oe64.bat Demo\EX05.EXW

oe64.bat sets EUDIR and EUINC. By hand:

  set EUDIR=<OpenEuphoria folder>
  set EUINC=<win32lib64>\Include

EUINC must point to win32lib64\Include, which has its own versions of dll.e
and msgbox.e. The old dll.e supplied with OpenEuphoria uses 32-bit pointers
and is not suitable.

IMPORTANT: In your own programs, no "include dll.e" next to win32lib.ew. The
interpreter then uses its own dll.e despite EUINC (C_POINTER only 32-bit).
win32lib.ew brings everything along. Programs without win32lib use
"include std/dll.e" and "include std/machine.e" (see Demo\apidemo.exw).

Loading time: while loading, interpreter 4.2 looks for non-existent language
files very often. Without a countermeasure, starting takes 7 to 12 seconds;
with the option -ldb and an absolute path (oe64.bat does this) it takes about
1.5 seconds:

  eui -ldb C:\nix\teksto prog.exw

The path must be absolute, otherwise it does not help; it need not exist.
The option can also be put in an eu.cfg in the start folder (one line):

  -ldb C:\nix\teksto

Warnings "module constant 'M_ALLOC_LOW' is not used" after the program ends are
harmless. They come from OpenEuphoria's machine.e, not from win32lib.
Turn them off with -wf nul, also as a line in eu.cfg (errors remain visible):

  -wf nul

Do not switch win32lib.ew to std/machine.e or std/dll.e: everything would then
be declared twice ("has been declared more than once").

Programs translated with euc are not affected:

  euc -gcc -o prog.exe prog.exw


Adapting your own programs
--------------------------
* Your own structures: define pointers, handles, WPARAM and LPARAM with the new
  type Ptr, not with Long:
      myHwnd = w32allot( Ptr )
  Fields are aligned as in C. For packed structures call w32packing(n) first
  (valid until the next w32allotted_size()).
* Pointers in memory: w32peek_ptr / w32poke_ptr instead of peek4u / poke4.
  SIZEOF_Ptr is 8.
* Replace fixed offsets such as lParam+12 with w32fetch( lParam, FIELD ).
* Your own DLL calls: C_POINTER for pointers and handles, also as the return
  type. C_LONG, C_INT, C_UINT and C_ULONG are 32-bit.
* xGetWindowLong/xSetWindowLong/xGetClassLong/xSetClassLong call the
  ...LongPtr functions.
* lParam, wParam and handles arrive as signed 64-bit numbers. not_bits() and
  xor_bits(), on the other hand, return unsigned 64-bit values, which do not
  fit into an integer variable.
* Handles (HBITMAP, HDC, HBRUSH ...) can be negative. Never test them with > 0
  or <= 0, but with != 0 or = 0.
* New reserved words in OpenEuphoria that can no longer be used as names:
  break case continue deprecate entry enum export fallthru goto ifdef label
  loop override public retry routine switch until (and elsedef, elsifdef).


Additional modules in Include
-----------------------------
* eugrid.ew (EuGrid 1.3.4) and systray.ew, ported to 64-bit. Demos and
  documentation: ..\eugrid64 and ..\systray64. No further copying needed.
* xControls.ew with Geometry, HSplitter, VSplitter, LimitSize, PicMenu, Syntax.
  Examples and documentation: ..\xControls64.

Bugs of the original fixed along the way
----------------------------------------
* setClipboard/getClipboard: swapped parameters, wrong handle, clipboard was
  left open, text was returned as a handle.
* w32release_handle: abort although the memory was merely locked elsewhere.
* setPrinterPointers: size and flags swapped in the memory request.
* CBEN_ENDEDIT (ComboBoxEx): the reason was read from the wrong place.
* TreeView: setText on an item and taking over a foreign TreeView used wrong
  values.
* usBuffer fields (Unicode) were read incorrectly.
* NMCBEENDEDIT_szText had no fixed length.
* xReleaseDC in getFontSize was called with one parameter too few.
* ComboBoxEx: crash on closing with Common Controls 6 (eui.exe loads version 6,
  the old exw.exe version 5).

Known and left unchanged
------------------------
* xCharUpperBuff calls CharLowerBuffA, xGetShortPathName calls
  GetLongPathNameA.
* The demo bitmap_zoom aborts if you cancel the file dialog, and splash aborts
  if you close the splash screen - as under Euphoria 3.


Test status
-----------
* All 247 programs in Demo were started and closed again. Three of them are
  console programs; www.exw only opens a web page.
* Two test programs (controls, menus, messages, timers, clipboard, RichEdit
  streams, fonts, file names) returned the same values under Euphoria 3 /
  32-bit and OpenEuphoria 4.2 / 64-bit. Only the ListView sorting differs: here
  the 64-bit version is correct.
* Structures were compared with the Windows headers (GCC).
* Translating with euc (GCC) was checked with one of the test programs.

* Printing to PDF files checked: printerlines, BitmapPrint, PrintRichText,
  GENERIC. Note: getClientRect(Printer) always returns the dimensions of the
  default setting, even in landscape format (as in the original); the
  dimensions of the selected format are returned by getRect(Printer).

Not checked: printing on paper, drag & drop, the find/replace dialog, and
operating the individual demos by hand. The folder Docs still describes the
32-bit original.
