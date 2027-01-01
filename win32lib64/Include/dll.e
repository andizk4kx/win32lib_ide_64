-- dll.e  (win32lib64)
--
-- 64-bit replacement for the legacy Euphoria 3 "dll.e".
-- The dll.e shipped with OpenEuphoria for old programs still declares
-- C_POINTER as a 32-bit value, which cuts off addresses and handles in a
-- 64-bit process. The routines are the same, only the type codes differ.
--
-- C_LONG stays a 32-bit type, because LONG has 32 bits in Win64 too.

ifdef not BITS64 then
    puts(2, "win32lib64 needs a 64-bit OpenEuphoria. Use the original win32lib for 32-bit programs.\n")
    abort(1)
end ifdef

-- C types for .dll arguments and return value:
global constant
     C_CHAR    = #01000001,
     C_UCHAR   = #02000001,
     C_SHORT   = #01000002,
     C_USHORT  = #02000002,
     C_INT     = #01000004,
     C_UINT    = #02000004,
     C_LONG    = C_INT,
     C_ULONG   = C_UINT,
     C_LONGLONG= #03000002,   -- signed 64 bits
     -- Pointers and handles are passed as signed 64-bit values. This way every
     -- handle is an exact integer, and it compares equal to the wParam/lParam
     -- a call_back() receives, even if Windows sign-extended it.
     C_POINTER = C_LONGLONG,
     C_HANDLE  = C_POINTER,
     C_WPARAM  = C_POINTER,
     C_LPARAM  = C_POINTER,
     C_LRESULT = C_POINTER,
     C_LONG_PTR= C_POINTER,
     C_SIZE_T  = C_POINTER,
     C_FLOAT   = #03000004,
     C_DOUBLE  = #03000008

-- Euphoria types for .dll arguments and return value:
global constant
     E_INTEGER = #06000004,
     E_ATOM    = #07000004,
     E_SEQUENCE= #08000004,
     E_OBJECT  = #09000004

global constant NULL = 0 -- NULL pointer

constant M_OPEN_DLL  = 50,
     M_DEFINE_C  = 51,
     M_CALL_BACK = 52,
     M_FREE_CONSOLE = 54,
     M_DEFINE_VAR = 56

global function open_dll(sequence file_name)
-- Open a .DLL file
    return machine_func(M_OPEN_DLL, file_name)
end function

global function define_c_var(atom lib, sequence variable_name)
-- get the memory address where a global C variable is stored
    return machine_func(M_DEFINE_VAR, {lib, variable_name})
end function

global function define_c_proc(object lib, object routine_name,
                  sequence arg_types)
-- Define a C function with VOID return type, or where the
-- return value will always be ignored.
-- Alternatively, define a machine-code routine at a given address.
    return machine_func(M_DEFINE_C, {lib, routine_name, arg_types, 0})
end function

global function define_c_func(object lib, object routine_name,
                  sequence arg_types, atom return_type)
-- define a C function (or machine code routine)
    return machine_func(M_DEFINE_C, {lib, routine_name, arg_types, return_type})
end function

global function call_back(object id)
-- return a call-back address for a Euphoria routine
-- id can be of the form:
--     routine_id
-- or
--     {'+', routine_id}   - for cdecl calls
    return machine_func(M_CALL_BACK, id)
end function

global procedure free_console()
-- Delete the console text-window (if one currently exists).
    machine_proc(M_FREE_CONSOLE, 0)
end procedure
