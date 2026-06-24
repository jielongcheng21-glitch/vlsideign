/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : O-2018.06-SP1
// Date      : Tue Apr  7 15:57:10 2026
/////////////////////////////////////////////////////////////


module alu_DW01_add_0 ( A, B, CI, SUM, CO );
  input [7:0] A;
  input [7:0] B;
  output [7:0] SUM;
  input CI;
  output CO;

  wire   [7:1] carry;

  FAX1 U1_7 ( .A(A[7]), .B(B[7]), .C(carry[7]), .YS(SUM[7]) );
  FAX1 U1_6 ( .A(A[6]), .B(B[6]), .C(carry[6]), .YC(carry[7]), .YS(SUM[6]) );
  FAX1 U1_5 ( .A(A[5]), .B(B[5]), .C(carry[5]), .YC(carry[6]), .YS(SUM[5]) );
  FAX1 U1_4 ( .A(A[4]), .B(B[4]), .C(carry[4]), .YC(carry[5]), .YS(SUM[4]) );
  FAX1 U1_3 ( .A(A[3]), .B(B[3]), .C(carry[3]), .YC(carry[4]), .YS(SUM[3]) );
  FAX1 U1_2 ( .A(A[2]), .B(B[2]), .C(carry[2]), .YC(carry[3]), .YS(SUM[2]) );
  FAX1 U1_1 ( .A(A[1]), .B(B[1]), .C(carry[1]), .YC(carry[2]), .YS(SUM[1]) );
  FAX1 U1_0 ( .A(A[0]), .B(B[0]), .C(CI), .YC(carry[1]), .YS(SUM[0]) );
endmodule


module alu ( a, b, alucont, result );
  input [7:0] a;
  input [7:0] b;
  input [2:0] alucont;
  output [7:0] result;
  wire   n13, n14, n15, n16, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27,
         n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41,
         n42, n43, n44, n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55,
         n56, n57, n58, n59, n60, n61, n62, n63, n64, n65, n66, n67, n68, n69,
         n70, n71, n72, n73;
  wire   [7:0] b2;
  wire   [7:0] sum;

  AND2X2 U2 ( .A(n69), .B(sum[7]), .Y(n32) );
  OAI21X1 U13 ( .A(n49), .B(n13), .C(n14), .Y(result[7]) );
  AOI22X1 U14 ( .A(sum[7]), .B(n15), .C(n34), .D(n16), .Y(n14) );
  OR2X1 U15 ( .A(n68), .B(n50), .Y(n16) );
  NAND2X1 U16 ( .A(n68), .B(n73), .Y(n13) );
  OAI21X1 U17 ( .A(n72), .B(n61), .C(n18), .Y(result[6]) );
  AOI22X1 U18 ( .A(n48), .B(n19), .C(sum[6]), .D(n15), .Y(n18) );
  OAI21X1 U19 ( .A(n69), .B(n61), .C(n72), .Y(n19) );
  OAI21X1 U20 ( .A(n72), .B(n59), .C(n20), .Y(result[5]) );
  AOI22X1 U21 ( .A(n46), .B(n21), .C(sum[5]), .D(n15), .Y(n20) );
  OAI21X1 U22 ( .A(n69), .B(n59), .C(n72), .Y(n21) );
  OAI21X1 U23 ( .A(n72), .B(n57), .C(n22), .Y(result[4]) );
  AOI22X1 U24 ( .A(n44), .B(n23), .C(sum[4]), .D(n15), .Y(n22) );
  OAI21X1 U25 ( .A(n69), .B(n57), .C(n72), .Y(n23) );
  OAI21X1 U26 ( .A(n72), .B(n55), .C(n24), .Y(result[3]) );
  AOI22X1 U27 ( .A(n42), .B(n25), .C(sum[3]), .D(n15), .Y(n24) );
  OAI21X1 U28 ( .A(n69), .B(n55), .C(n72), .Y(n25) );
  OAI21X1 U29 ( .A(n72), .B(n53), .C(n26), .Y(result[2]) );
  AOI22X1 U30 ( .A(n40), .B(n27), .C(sum[2]), .D(n15), .Y(n26) );
  OAI21X1 U31 ( .A(n69), .B(n53), .C(n72), .Y(n27) );
  OAI21X1 U32 ( .A(n72), .B(n51), .C(n28), .Y(result[1]) );
  AOI22X1 U33 ( .A(n38), .B(n29), .C(sum[1]), .D(n15), .Y(n28) );
  OAI21X1 U34 ( .A(n69), .B(n51), .C(n72), .Y(n29) );
  NAND2X1 U35 ( .A(n30), .B(n31), .Y(result[0]) );
  AOI22X1 U36 ( .A(n32), .B(n64), .C(n36), .D(n33), .Y(n31) );
  OAI21X1 U37 ( .A(n69), .B(n65), .C(n72), .Y(n33) );
  AOI22X1 U38 ( .A(sum[0]), .B(n15), .C(n66), .D(n34), .Y(n30) );
  NOR2X1 U40 ( .A(n73), .B(n64), .Y(n15) );
  XNOR2X1 U41 ( .A(n49), .B(n71), .Y(b2[7]) );
  XOR2X1 U42 ( .A(n48), .B(n71), .Y(b2[6]) );
  XOR2X1 U43 ( .A(n46), .B(n71), .Y(b2[5]) );
  XOR2X1 U44 ( .A(n44), .B(n71), .Y(b2[4]) );
  XOR2X1 U45 ( .A(n42), .B(n71), .Y(b2[3]) );
  XOR2X1 U46 ( .A(n40), .B(n71), .Y(b2[2]) );
  XOR2X1 U47 ( .A(n38), .B(n71), .Y(b2[1]) );
  XOR2X1 U48 ( .A(n36), .B(n71), .Y(b2[0]) );
  alu_DW01_add_0 add_1_root_add_21_2 ( .A({n68, n62, n60, n58, n56, n54, n52, 
        n66}), .B(b2), .CI(n71), .SUM(sum) );
  AND2X2 U49 ( .A(n64), .B(n73), .Y(n34) );
  INVX2 U50 ( .A(b[0]), .Y(n35) );
  INVX2 U51 ( .A(n35), .Y(n36) );
  INVX2 U52 ( .A(b[1]), .Y(n37) );
  INVX2 U53 ( .A(n37), .Y(n38) );
  INVX2 U54 ( .A(b[2]), .Y(n39) );
  INVX2 U55 ( .A(n39), .Y(n40) );
  INVX2 U56 ( .A(b[3]), .Y(n41) );
  INVX2 U57 ( .A(n41), .Y(n42) );
  INVX2 U58 ( .A(b[4]), .Y(n43) );
  INVX2 U59 ( .A(n43), .Y(n44) );
  INVX2 U60 ( .A(b[5]), .Y(n45) );
  INVX2 U61 ( .A(n45), .Y(n46) );
  INVX2 U62 ( .A(b[6]), .Y(n47) );
  INVX2 U63 ( .A(n47), .Y(n48) );
  INVX2 U64 ( .A(b[7]), .Y(n49) );
  INVX2 U65 ( .A(n49), .Y(n50) );
  INVX2 U66 ( .A(a[1]), .Y(n51) );
  INVX2 U67 ( .A(n51), .Y(n52) );
  INVX2 U68 ( .A(a[2]), .Y(n53) );
  INVX2 U69 ( .A(n53), .Y(n54) );
  INVX2 U70 ( .A(a[3]), .Y(n55) );
  INVX2 U71 ( .A(n55), .Y(n56) );
  INVX2 U72 ( .A(a[4]), .Y(n57) );
  INVX2 U73 ( .A(n57), .Y(n58) );
  INVX2 U74 ( .A(a[5]), .Y(n59) );
  INVX2 U75 ( .A(n59), .Y(n60) );
  INVX2 U76 ( .A(a[6]), .Y(n61) );
  INVX2 U77 ( .A(n61), .Y(n62) );
  INVX2 U78 ( .A(alucont[0]), .Y(n63) );
  INVX2 U79 ( .A(n63), .Y(n64) );
  INVX2 U80 ( .A(a[0]), .Y(n65) );
  INVX2 U81 ( .A(n65), .Y(n66) );
  INVX2 U82 ( .A(a[7]), .Y(n67) );
  INVX2 U83 ( .A(n67), .Y(n68) );
  INVX2 U84 ( .A(n70), .Y(n71) );
  INVX2 U85 ( .A(alucont[2]), .Y(n70) );
  BUFX2 U86 ( .A(alucont[1]), .Y(n69) );
  INVX2 U87 ( .A(n34), .Y(n72) );
  INVX2 U88 ( .A(n69), .Y(n73) );
endmodule

