/* Lab 01: Módulo */

module atv01 (
  input a,
  input b,
  input cin,
  output s,
  output co
);
  // pontos de interconexao
  wire n1, n2, n3, n4;

  // utilizando módulos
  xor I1(n1, a, b);
  and I2(n2, a, b);
  xor I3(s, n1, cin);
  and I4(n3, a, cin);
  and I5(n4, b, cin);
  or  I6(co, n2, n3, n4);

endmodule
