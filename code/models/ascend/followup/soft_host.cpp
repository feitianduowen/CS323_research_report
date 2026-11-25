#include "../op_kernel/cs_soft_tiling.h"
#include "register/op_def_registry.h"
namespace optiling {
static ge::graphStatus Tile(gert::TilingContext* ctx) {
    auto width=ctx->GetAttrs()->GetAttrPointer<int64_t>(0);
    auto policy=ctx->GetAttrs()->GetAttrPointer<int64_t>(1);
    const auto& shape=ctx->GetInputShape(0)->GetStorageShape();
    if(!width||!policy||*width<1||*width>256||*policy<0||*policy>2||
       shape.GetDimNum()!=2||shape.GetDim(1)!=256||shape.GetDim(0)!=256)return ge::GRAPH_FAILED;
    int key=0;
    if(*policy>=1 && *width==256)key=1;
    if(*policy==2 && *width==128)key=2;
    if(*policy==2 && *width==255)key=3;
    ctx->SetBlockDim(256);ctx->SetTilingKey(key);
    ctx->GetTilingData<CsSoftTilingData>()->width = static_cast<uint32_t>(*width);
    ctx->GetWorkspaceSizes(1)[0]=0;
    return ge::GRAPH_SUCCESS;
}
}
namespace ops {
class CsSoft:public OpDef {
public:
    explicit CsSoft(const char* name):OpDef(name) {
        this->Input("x").ParamType(REQUIRED).DataType({ge::DT_FLOAT}).Format({ge::FORMAT_ND}).UnknownShapeFormat({ge::FORMAT_ND});
        this->Output("y").ParamType(REQUIRED).DataType({ge::DT_FLOAT}).Format({ge::FORMAT_ND}).UnknownShapeFormat({ge::FORMAT_ND});
        this->Attr("width").AttrType(REQUIRED).Int();
        this->Attr("policy").AttrType(REQUIRED).Int();
        this->SetInferShape([](gert::InferShapeContext* c){*c->GetOutputShape(0)=*c->GetInputShape(0);return ge::GRAPH_SUCCESS;});
        this->SetInferDataType([](gert::InferDataTypeContext* c){c->SetOutputDataType(0,c->GetInputDataType(0));return ge::GRAPH_SUCCESS;});
        this->AICore().SetTiling(optiling::Tile);
        this->AICore().AddConfig("ascend910b");
    }
};
OP_ADD(CsSoft);
}

