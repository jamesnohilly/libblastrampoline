#include "common.h"
#include "../exported_funcs.inc"

#define XX(name, idx) \
.global MANGLE(UNDERSCORE(name)); \
.type MANGLE(UNDERSCORE(name))##, @function; \
MANGLE(UNDERSCORE(name))##:; \
.cfi_startproc; \
.p2align 4; \
    lghi %r0, SYMBOL_IDX(idx); \           /* r0 = symbol index (scratch reg)      */ \
    larl %r1, NAMEADDR(name); \            /* r1 = &nameaddr table entry (PC-rel)  */ \
    lg   %r1, 0(%r1); \                    /* r1 = *r1  (load the function pointer) */ \
    br   %r1; \                            /* tail-call branch, no LR update        */ \
.cfi_endproc; \

// Generate both `dgemm_` and `dgemm_64_`
#include "ilp64_doubling.h"
#undef XX
