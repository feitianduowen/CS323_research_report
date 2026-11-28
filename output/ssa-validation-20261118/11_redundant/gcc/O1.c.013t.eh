
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int b;
  unsigned int a;
  unsigned int D.2152;

  a = x + flag;
  b = x + flag;
  D.2152 = a ^ b;
  goto <D.2153>;
  <D.2153>:
  return D.2152;
}


