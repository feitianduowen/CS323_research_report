unsigned example(unsigned x, unsigned flag,
                 unsigned *restrict p, unsigned *restrict q) {
    *p = 3;
    *q = 7;
    return *p;
}
