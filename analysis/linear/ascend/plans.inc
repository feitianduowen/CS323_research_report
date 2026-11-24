case 0:
    product_only<<<32, nullptr, stream>>>(x,w,b,t,y,k);
    post<<<32, nullptr, stream>>>(x,w,b,t,y,k);
    break;
case 1:
    fused_y<<<32, nullptr, stream>>>(x,w,b,t,y,k);
    break;
case 2:
    product_only<<<32, nullptr, stream>>>(x,w,b,t,y,k);
    post<<<32, nullptr, stream>>>(x,w,b,t,y,k);
    break;
case 3:
    fused_ty<<<32, nullptr, stream>>>(x,w,b,t,y,k);
    break;
