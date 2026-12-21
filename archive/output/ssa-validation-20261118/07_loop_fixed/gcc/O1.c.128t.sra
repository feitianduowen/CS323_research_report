
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int i;
  unsigned int sum;

  <bb 2> [local count: 214748368]:

  <bb 3> [local count: 858993457]:
  # sum_8 = PHI <sum_4(3), 0(2)>
  # i_10 = PHI <i_5(3), 0(2)>
  sum_4 = sum_8 + i_10;
  i_5 = i_10 + 1;
  if (i_5 <= 3)
    goto <bb 3>; [80.00%]
  else
    goto <bb 4>; [20.00%]

  <bb 4> [local count: 214748368]:
  # sum_9 = PHI <sum_4(3)>
  return sum_9;

}


