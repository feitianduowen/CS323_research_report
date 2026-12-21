void B(int m, int k, int n, const float *restrict x,
    const float *restrict w, const float *restrict b, float *restrict t,
    float *restrict u, float *restrict y) {
    for (int i=0; i<m; ++i) for (int col=0; col<n; ++col) {
        float v=0.0f;
        for (int r=0; r<k; ++r) v += x[i*k+r]*w[r*n+col];
        int o=i*n+col; float z = v + b[col]; y[o] = z > 0.0f ? z : 0.0f;
    }
}
