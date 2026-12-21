void C2(int m, int k, int n, const float *restrict x,
    const float *restrict w, const float *restrict b, float *restrict t,
    float *restrict u, float *restrict y) {
    for (int ii=0; ii<m; ii+=8) for (int jj=0; jj<n; jj+=32) {
        float acc[8][32] = {0};
        int h = m-ii < 8 ? m-ii : 8, width = n-jj < 32 ? n-jj : 32;
        for (int kk=0; kk<k; kk+=32)
            for (int i=0; i<h; ++i)
                for (int r=kk; r<k && r<kk+32; ++r)
                    for (int j=0; j<width; ++j)
                        acc[i][j] += x[(ii+i)*k+r] * w[r*n+jj+j];
        for (int i=0; i<h; ++i) for (int j=0; j<width; ++j) {
            int col=jj+j, o=(ii+i)*n+col;
            float v=acc[i][j]; t[o] = v;
        }
    }
    for (int i=0; i<m; ++i) for (int j=0; j<n; ++j)
        u[i*n+j] = t[i*n+j] + b[j];
    for (int o=0; o<m*n; ++o) y[o] = u[o] > 0.0f ? u[o] : 0.0f;
}
