/* Lab 05: somador 1 bit */

module somador_1b (
    input a,
    input b,
    input ci,
    output s,
    output co
);

  // conseguimos as saídas fazendo um mapa
  // de karnaugh para s e outro para co
  assign s  = (~a & ~b & ci) | (~a & b & ~ci) | (a & b & ci) | (a & ~b & ~ci);
  assign co = (a & b) | (a & ci) | (b & ci);

endmodule
