class <lambda>(torch.nn.Module):
    def forward(self, arg0_1: "f32[256, 512]", arg1_1: "f32[512, 512]", arg2_1: "f32[512]"):
        # No stacktrace found for following nodes
        addmm_default: "f32[256, 512]" = torch.ops.aten.addmm.default(arg2_1, arg0_1, arg1_1);  arg2_1 = arg0_1 = arg1_1 = None
        
         # File: run.py:15 in layer, code: y = (t + bias).relu()
        relu: "f32[256, 512]" = torch.ops.aten.relu.default(addmm_default);  addmm_default = None
        return (relu,)
        