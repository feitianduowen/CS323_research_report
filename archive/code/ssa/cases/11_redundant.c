unsigned example(unsigned x, unsigned flag, unsigned *p, unsigned *q) {
    unsigned a = x + flag;
    unsigned b = x + flag;
    return a ^ b;
}
