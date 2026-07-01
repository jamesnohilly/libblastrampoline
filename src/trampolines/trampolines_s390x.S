#include "common.h"
#include "../exported_funcs.inc"

#define SEP ;

#define XX(name, idx) \
.global MANGLE(UNDERSCORE(name)) SEP \
.type MANGLE(UNDERSCORE(name))##, @function SEP \
MANGLE(UNDERSCORE(name))##: SEP \
.cfi_startproc SEP \
    lghi %r0, SYMBOL_IDX(idx) SEP \
    larl %r1, NAMEADDR(name) SEP \
    lg   %r1, 0(%r1) SEP \
    br   %r1 SEP \
.cfi_endproc SEP \
.size MANGLE(UNDERSCORE(name))##,.-MANGLE(UNDERSCORE(name))## SEP \

// Generate both `dgemm_` and `dgemm_64_`
#include "ilp64_doubling.h"
#undef XX
