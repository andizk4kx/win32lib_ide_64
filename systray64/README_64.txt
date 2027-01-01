systray - port to OpenEuphoria 4.x, 64-bit
==========================================
MODIFIED version (original by Thomas Parslow in ..\systray).
Requires win32lib64; systray.ew is also in win32lib64\Include.

To run:  ..\win32lib64\oe64.bat example.exw

Changes
- NOTIFYICONDATA and ICONINFO use the 64-bit layout, handles are 64-bit.
- systray_Bitmap2Icon accepts a pixmap id as well as a bitmap handle.
- example.exw uses setHandler. With onOpen[]/onClose[] it no longer ran under
  Euphoria 3 with win32lib 0.70 either.

systray_onevent.ew has been converted, but does not work with win32lib 0.70,
because onEvent[] no longer exists there (under Euphoria 3 as well). Use
systray.ew instead.

As in the original: with systray_Bitmap2Icon the transparent area is not really
transparent but shows up in colour. An .ico file is the better choice.
