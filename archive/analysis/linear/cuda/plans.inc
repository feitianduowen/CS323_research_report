case 0:
    gemm<false, true><<<grid, block>>>(x, w, b, t, y, k);
    post<<<M * N / 256, 256>>>(t, b, y);
    break;
case 1:
    gemm<true, false><<<grid, block>>>(x, w, b, t, y, k);
    break;
case 2:
    gemm<false, true><<<grid, block>>>(x, w, b, t, y, k);
    post<<<M * N / 256, 256>>>(t, b, y);
    break;
case 3:
    gemm<true, true><<<grid, block>>>(x, w, b, t, y, k);
    break;
