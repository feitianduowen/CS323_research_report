
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int b;
  unsigned int a;
  unsigned int D.2158;

  if (flag != 0) goto <D.2152>; else goto <D.2153>;
  <D.2152>:
  a = 3;
  goto <D.2154>;
  <D.2153>:
  a = 4;
  <D.2154>:
  if (a == 3) goto <D.2155>; else goto <D.2156>;
  <D.2155>:
  b = 11;
  goto <D.2157>;
  <D.2156>:
  b = x;
  <D.2157>:
  D.2158 = b + 1;
  goto <D.2159>;
  <D.2159>:
  return D.2158;
}


