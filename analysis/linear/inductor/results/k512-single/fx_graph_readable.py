class <lambda>(torch.nn.Module):
    def forward(self, arg0_1: "f32[256, 512]", arg1_1: "f32[512, 512]", arg2_1: "f32[512]"):
         # File: run.py:14 in layer, code: t = x @ w
        mm: "f32[256, 512]" = torch.ops.aten.mm.default(arg0_1, arg1_1);  arg0_1 = arg1_1 = None
        
         # File: run.py:15 in layer, code: y = (t + bias).relu()
        add: "f32[256, 512]" = torch.ops.aten.add.Tensor(mm, arg2_1);  mm = arg2_1 = None
        relu: "f32[256, 512]" = torch.ops.aten.relu.default(add);  add = None
        return (relu,)
        