#include <limits.h>
#include <stdio.h>
#include <stdint.h>

_Static_assert(UINT_MAX == 4294967295u, "Tests require 32-bit unsigned");
unsigned example(unsigned, unsigned, unsigned *, unsigned *);

/* Independent expectations; unsigned arithmetic is modulo 2^32.
   Pointer effects are verified as well as return values. */
static unsigned expected(unsigned x, unsigned flag, int alias) {
    switch (CASE_ID) {
    case 1: return 14;
    case 2: return flag ? 14 : 18;
    case 3: return 12;
    case 4: return flag ? 12 : x + 1u;
    case 5: return x;
    case 6: return ((x + 3u) * 7u) ^ flag;
    case 7: return 6;
    case 8: { unsigned n = x & 15u; return n ? n * (n - 1u) / 2u : 0; }
    case 9: return alias ? 7 : 3;
    case 10: return 3;
    case 11: return 0;
    default: return 0;
    }
}
static int check(unsigned x, unsigned flag, int alias) {
    unsigned p = 101, q = 202;
    unsigned got = example(x, flag, &p, alias ? &p : &q);
    unsigned want = expected(x, flag, alias);
    unsigned wp = (CASE_ID == 9 || CASE_ID == 10) ? (alias ? 7 : 3) : 101;
    unsigned wq = (CASE_ID == 9 || CASE_ID == 10) && !alias ? 7 : 202;
    if (got != want || p != wp || q != wq) {
        fprintf(stderr, "FAIL case=%d x=%u flag=%u alias=%d got=%u want=%u p=%u q=%u\n",
                CASE_ID, x, flag, alias, got, want, p, q);
        return 1;
    }
    return 0;
}
int main(void) {
    unsigned edges[] = {0, 1, 2, 3, 4, 15, 16, 255, 0x7fffffffu, 0x80000000u, UINT_MAX};
    unsigned state = 123456789u, checks = 0;
    for (unsigned i = 0; i < sizeof edges / sizeof edges[0]; ++i)
        for (unsigned f = 0; f < 3; ++f) {
            if (check(edges[i], f, 0)) return 1;
            ++checks;
            if (CASE_ID == 9) { if (check(edges[i], f, 1)) return 1; ++checks; }
        }
    for (unsigned i = 0; i < 500; ++i) {
        state = state * 1664525u + 1013904223u;
        if (check(state, i & 1u, 0)) return 1;
        ++checks;
        /* Never invoke the restrict variant with overlapping pointers. */
        if (CASE_ID == 9) { if (check(state, i & 1u, 1)) return 1; ++checks; }
    }
    printf("PASS case=%d checks=%u\n", CASE_ID, checks);
    return 0;
}
