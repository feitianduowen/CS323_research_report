#pragma once
#include <cstdint>
struct TilingData { int32_t width; };
struct Selection { TilingData tiling; int32_t full; };
static_assert(sizeof(TilingData)==4);
Selection select_soft(bool specialize,int n);
void launch_soft(Selection,void*,uint8_t*,uint8_t*);
void launch_add(int,void*,uint8_t*,uint8_t*,uint8_t*,int);
