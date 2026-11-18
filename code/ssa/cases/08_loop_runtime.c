unsigned example(unsigned x, unsigned flag, unsigned *p, unsigned *q) {
    unsigned sum = 0, n = x & 15u;
    for (unsigned i = 0; i < n; ++i) sum += i;
    return sum;
}
