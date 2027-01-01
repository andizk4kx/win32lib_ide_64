EuGrid 1.3.4 - port to OpenEuphoria 4.x, 64-bit
===============================================
MODIFIED version of eugrid.ew (original by Phil Russell in ..\eugrid).
Requires win32lib64; the same file is also in win32lib64\Include.

To run:  ..\win32lib64\oe64.bat simple.exw

Changes in eugrid.ew
- DRAWITEMSTRUCT and the module's own DLL calls use 64-bit handles.
- Handles are tested with != 0 instead of > 0 (they can be negative).
  Otherwise individual pictures were missing at random.
- WM_PRINTCLIENT is intercepted. With the modern controls (Common Controls 6)
  an active combo box would otherwise redraw itself endlessly.

nat_sort.e is a small replacement for the missing natsort.e by Andy Serpa, so
that style.exw runs (without this file style.exw does not start under
Euphoria 3 either). xctest.exw needs xControls.ew (now in win32lib64\Include).
