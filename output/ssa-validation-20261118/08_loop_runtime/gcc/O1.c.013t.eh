
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int i;
  unsigned int n;
  unsigned int sum;
  unsigned int D.2157;

  sum = 0;
  n = x & 15;
  i = 0;
  goto <D.2155>;
  <D.2154>:
  sum = sum + i;
  i = i + 1;
  <D.2155>:
  if (i < n) goto <D.2154>; else goto <D.2152>;
  <D.2152>:
  D.2157 = sum;
  goto <D.2158>;
  <D.2158>:
  return D.2157;
}


