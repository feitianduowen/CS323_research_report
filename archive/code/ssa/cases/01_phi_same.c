unsigned example(unsigned x, unsigned flag, unsigned *p, unsigned *q) {
    unsigned a = 3, b;
    if (flag) b = a + 4;
    else b = 7;
    return b * 2;
}
