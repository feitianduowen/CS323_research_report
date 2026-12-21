unsigned example(unsigned x, unsigned flag, unsigned *p, unsigned *q) {
    unsigned a = x + 3;
    unsigned b = a * 7;
    unsigned c = b ^ flag;
    return c;
}
