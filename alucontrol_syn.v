/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : O-2018.06-SP1
// Date      : Tue Apr  7 16:01:51 2026
/////////////////////////////////////////////////////////////


module alucontrol ( aluop, funct, alucont );
  input [1:0] aluop;
  input [5:0] funct;
  output [2:0] alucont;
  wire   n1, n2, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18,
         n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31;

  AND2X2 U3 ( .A(n2), .B(n21), .Y(n10) );
  INVX2 U4 ( .A(n7), .Y(n1) );
  INVX2 U5 ( .A(aluop[0]), .Y(n2) );
  OAI21X1 U9 ( .A(n31), .B(n2), .C(n6), .Y(alucont[2]) );
  NAND3X1 U10 ( .A(n31), .B(n1), .C(n29), .Y(n6) );
  OAI21X1 U11 ( .A(n8), .B(n7), .C(n31), .Y(alucont[1]) );
  NAND3X1 U12 ( .A(n9), .B(n22), .C(n10), .Y(n7) );
  NOR2X1 U13 ( .A(n19), .B(n25), .Y(n9) );
  NOR2X1 U14 ( .A(n29), .B(n26), .Y(n8) );
  NOR2X1 U15 ( .A(n11), .B(n12), .Y(alucont[0]) );
  NAND2X1 U16 ( .A(n31), .B(n21), .Y(n12) );
  NAND3X1 U17 ( .A(n2), .B(n18), .C(n13), .Y(n11) );
  OAI21X1 U18 ( .A(n14), .B(n15), .C(n16), .Y(n13) );
  NAND3X1 U19 ( .A(n25), .B(n23), .C(n17), .Y(n16) );
  NOR2X1 U20 ( .A(n27), .B(n29), .Y(n17) );
  NAND2X1 U21 ( .A(n27), .B(n29), .Y(n15) );
  OR2X1 U22 ( .A(n23), .B(n25), .Y(n14) );
  INVX2 U23 ( .A(funct[4]), .Y(n18) );
  INVX2 U24 ( .A(n18), .Y(n19) );
  INVX2 U25 ( .A(funct[5]), .Y(n20) );
  INVX2 U26 ( .A(n20), .Y(n21) );
  INVX2 U27 ( .A(funct[0]), .Y(n22) );
  INVX2 U28 ( .A(n22), .Y(n23) );
  INVX2 U29 ( .A(funct[2]), .Y(n24) );
  INVX2 U30 ( .A(n24), .Y(n25) );
  INVX2 U31 ( .A(funct[3]), .Y(n26) );
  INVX2 U32 ( .A(n26), .Y(n27) );
  INVX2 U33 ( .A(funct[1]), .Y(n28) );
  INVX2 U34 ( .A(n28), .Y(n29) );
  INVX2 U35 ( .A(aluop[1]), .Y(n30) );
  INVX2 U36 ( .A(n30), .Y(n31) );
endmodule

