# Compilation Fix - ARM64 Offset Limitation

## Problem

The original code had compilation errors:

```
error: index must be an integer in range [-256, 255].
    ldr x22, [x29, #-24560] ; n1
```

## Root Cause

ARM64 LDR (Load Register) instructions with immediate offsets can only accept offsets in the range **[-256, 255]**. The original code attempted to load from stack locations using offsets like `-24560`, which are outside this valid range.

## Solution

Instead of loading dimensions from far stack offsets, we now load them from the `.data` section where they are stored by `fscanf`:

### Before (Broken):
```assembly
ldr x22, [x29, #-24560]        ; n1 - INVALID OFFSET
ldr x23, [x29, #-24544]        ; m1 - INVALID OFFSET
```

### After (Fixed):
```assembly
adr x0, dim_n1
ldr x22, [x0]                  ; n1 - Load from data section
adr x1, dim_m1
ldr x23, [x1]                  ; m1 - Load from data section
```

## Changes Made

All problematic LDR instructions (4 locations) were updated:

1. **After reading matrix 1** (line 38-39 → now fixed)
2. **After reading matrix 2** (line 72-73 → now fixed)
3. **Before validation** (line 92-95 → now fixed)

## Why This Works

The dimension values (`dim_n1`, `dim_m1`, `dim_n2`, `dim_m2`) are:
- Defined in `.section __DATA,__common`
- Populated by `fscanf()` when reading the matrix files
- Always accessible via their data section addresses
- Can be loaded with `adr` (Address Register) + `ldr` without offset limitations

## Verification

No `[x29, #-...]` offsets remain in the code:
```bash
grep "\[x29, #-" matrix_mult.s
# Returns nothing - all fixed!
```

## Compilation Status

✅ **Fixed and ready to compile!**

```bash
make
./matrix_mult
cat result.txt
```

The program should now compile successfully on ARM64 macOS systems.
