void A(int m, int k, int n, const float *restrict x,
    const float *restrict w, const float *restrict b, float *restrict t,
    float *restrict u, float *restrict y) {
    for (int i=0; i<m; ++i) for (int col=0; col<n; ++col) {
        float v=0.0f;
        for (int r=0; r<k; ++r) v += x[i*k+r]*w[r*n+col];
        int o=i*n+col; t[o] = v;
    }
    for (int i=0; i<m; ++i) for (int j=0; j<n; ++j)
        u[i*n+j] = t[i*n+j] + b[j];
    for (int o=0; o<m*n; ++o) y[o] = u[o] > 0.0f ? u[o] : 0.0f;
}
