
;; Function example (example, funcdef_no=0, decl_uid=2147, cgraph_uid=1, symbol_order=0)

unsigned int example (unsigned int x, unsigned int flag, unsigned int * p, unsigned int * q)
{
  unsigned int i;
  unsigned int n;
  unsigned int sum;

  <bb 2> [local count: 118111600]:
  n_4 = x_3(D) & 15;
  if (n_4 != 0)
    goto <bb 3>; [89.00%]
  else
    goto <bb 4>; [11.00%]

  <bb 3> [local count: 955630225]:
  # sum_10 = PHI <sum_6(3), 0(2)>
  # i_12 = PHI <i_7(3), 0(2)>
  sum_6 = sum_10 + i_12;
  i_7 = i_12 + 1;
  if (n_4 > i_7)
    goto <bb 3>; [89.00%]
  else
    goto <bb 4>; [11.00%]

  <bb 4> [local count: 118111600]:
  # sum_11 = PHI <sum_6(3), 0(2)>
  return sum_11;

}


