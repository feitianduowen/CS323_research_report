unsigned example(unsigned x, unsigned flag, unsigned *p, unsigned *q) {
    unsigned a, b;
    if (flag) a = 3;
    else a = 4;
    if (a == 3) b = 11;
    else b = x;
    return b + 1;
}
