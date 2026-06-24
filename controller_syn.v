/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : O-2018.06-SP1
// Date      : Tue Apr  7 16:07:48 2026
/////////////////////////////////////////////////////////////


module controller ( clk, reset, op, zero, memread, memwrite, alusrca, memtoreg, 
        iord, pcen, regwrite, regdst, pcsource, alusrcb, aluop, irwrite );
  input [5:0] op;
  output [1:0] pcsource;
  output [1:0] alusrcb;
  output [1:0] aluop;
  output [3:0] irwrite;
  input clk, reset, zero;
  output memread, memwrite, alusrca, memtoreg, iord, pcen, regwrite, regdst;
  wire   n4, n6, n8, n9, n10, n11, n13, n14, n17, n18, n19, n20, n21, n22, n23,
         n25, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42,
         n43, n44, n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56,
         n57, n58, n59, n60, n61, n62, n63, n64, n65, n66, n67, n68, n69, n70,
         n71, n72, n73, n74, n75, n76, n77, n78, n79, n80, n81, n82, n83, n84,
         n85, n86, n87, n88, n89;
  wire   [3:0] state;
  wire   [3:0] nextstate;

  DFFSR state_reg_0_ ( .D(nextstate[0]), .CLK(clk), .R(n4), .S(1'b1), .Q(
        state[0]) );
  DFFSR state_reg_2_ ( .D(nextstate[2]), .CLK(clk), .R(n4), .S(1'b1), .Q(
        state[2]) );
  DFFSR state_reg_3_ ( .D(nextstate[3]), .CLK(clk), .R(n4), .S(1'b1), .Q(
        state[3]) );
  DFFSR state_reg_1_ ( .D(nextstate[1]), .CLK(clk), .R(n4), .S(1'b1), .Q(
        state[1]) );
  INVX1 U6 ( .A(reset), .Y(n4) );
  INVX2 U8 ( .A(n34), .Y(pcsource[1]) );
  INVX2 U9 ( .A(n35), .Y(pcsource[0]) );
  AND2X2 U10 ( .A(n41), .B(n23), .Y(n40) );
  AND2X2 U11 ( .A(n37), .B(n10), .Y(n55) );
  INVX2 U12 ( .A(n69), .Y(memwrite) );
  INVX2 U13 ( .A(n30), .Y(memtoreg) );
  INVX2 U14 ( .A(n58), .Y(irwrite[1]) );
  INVX2 U15 ( .A(n47), .Y(irwrite[0]) );
  AND2X2 U16 ( .A(n56), .B(n62), .Y(irwrite[2]) );
  INVX2 U17 ( .A(n75), .Y(irwrite[3]) );
  INVX2 U18 ( .A(n77), .Y(aluop[1]) );
  INVX2 U19 ( .A(n53), .Y(n6) );
  INVX2 U21 ( .A(n66), .Y(n8) );
  INVX2 U22 ( .A(n63), .Y(n9) );
  INVX2 U23 ( .A(n67), .Y(n10) );
  INVX2 U24 ( .A(n32), .Y(n11) );
  INVX2 U26 ( .A(state[3]), .Y(n13) );
  INVX2 U27 ( .A(n73), .Y(n14) );
  INVX2 U30 ( .A(state[2]), .Y(n17) );
  INVX2 U31 ( .A(state[1]), .Y(n18) );
  INVX2 U32 ( .A(n56), .Y(n19) );
  INVX2 U33 ( .A(state[0]), .Y(n20) );
  INVX2 U34 ( .A(n49), .Y(n21) );
  INVX2 U35 ( .A(n68), .Y(n22) );
  INVX2 U36 ( .A(n45), .Y(n23) );
  INVX2 U38 ( .A(n50), .Y(n25) );
  OAI21X1 U43 ( .A(n11), .B(n18), .C(n30), .Y(regwrite) );
  NOR2X1 U44 ( .A(n18), .B(n31), .Y(regdst) );
  NAND2X1 U45 ( .A(n32), .B(n17), .Y(n31) );
  NAND2X1 U46 ( .A(n33), .B(n14), .Y(pcen) );
  AOI21X1 U47 ( .A(zero), .B(aluop[0]), .C(pcsource[1]), .Y(n33) );
  NAND3X1 U48 ( .A(n32), .B(n18), .C(state[2]), .Y(n34) );
  NAND3X1 U49 ( .A(n36), .B(n37), .C(n38), .Y(nextstate[3]) );
  AOI22X1 U50 ( .A(n39), .B(n25), .C(n40), .D(n83), .Y(n38) );
  NOR2X1 U51 ( .A(n89), .B(n8), .Y(n39) );
  NOR2X1 U52 ( .A(aluop[1]), .B(n42), .Y(n36) );
  OR2X1 U53 ( .A(n43), .B(n44), .Y(nextstate[2]) );
  OAI21X1 U54 ( .A(n9), .B(n45), .C(n6), .Y(n44) );
  OAI21X1 U55 ( .A(n46), .B(n8), .C(n47), .Y(n43) );
  AOI21X1 U56 ( .A(n48), .B(n81), .C(n21), .Y(n46) );
  NOR2X1 U57 ( .A(n89), .B(n50), .Y(n48) );
  OR2X1 U58 ( .A(n51), .B(n52), .Y(nextstate[1]) );
  OAI21X1 U59 ( .A(state[2]), .B(n19), .C(n6), .Y(n52) );
  OAI21X1 U60 ( .A(n45), .B(n54), .C(n55), .Y(n53) );
  NAND3X1 U61 ( .A(state[2]), .B(state[3]), .C(n56), .Y(n37) );
  NAND2X1 U62 ( .A(n41), .B(n82), .Y(n54) );
  NOR2X1 U63 ( .A(n19), .B(n17), .Y(n41) );
  OAI21X1 U64 ( .A(n8), .B(n57), .C(n58), .Y(n51) );
  NAND3X1 U65 ( .A(n59), .B(n60), .C(n61), .Y(nextstate[0]) );
  AOI22X1 U66 ( .A(n62), .B(n20), .C(n23), .D(n63), .Y(n61) );
  NAND3X1 U67 ( .A(n64), .B(n80), .C(n65), .Y(n45) );
  NOR2X1 U68 ( .A(n79), .B(n88), .Y(n65) );
  NOR2X1 U69 ( .A(n87), .B(n85), .Y(n64) );
  NAND3X1 U70 ( .A(n66), .B(n80), .C(n25), .Y(n60) );
  NAND3X1 U71 ( .A(n86), .B(n82), .C(n84), .Y(n50) );
  NOR2X1 U72 ( .A(n42), .B(n67), .Y(n59) );
  AOI21X1 U73 ( .A(n49), .B(n57), .C(n8), .Y(n42) );
  NOR2X1 U74 ( .A(n9), .B(n79), .Y(n66) );
  NAND3X1 U75 ( .A(n22), .B(n86), .C(n85), .Y(n57) );
  NAND3X1 U76 ( .A(n22), .B(n84), .C(n87), .Y(n49) );
  NAND3X1 U77 ( .A(n82), .B(n88), .C(n80), .Y(n68) );
  NAND3X1 U78 ( .A(state[2]), .B(state[0]), .C(n70), .Y(n30) );
  NOR2X1 U79 ( .A(state[3]), .B(n18), .Y(n70) );
  NAND2X1 U80 ( .A(n14), .B(n10), .Y(memread) );
  NAND2X1 U81 ( .A(n69), .B(n10), .Y(iord) );
  NOR2X1 U82 ( .A(n71), .B(n18), .Y(n67) );
  NAND3X1 U83 ( .A(n18), .B(n17), .C(n32), .Y(n69) );
  NOR2X1 U84 ( .A(n17), .B(n72), .Y(alusrcb[1]) );
  NAND2X1 U85 ( .A(n11), .B(n18), .Y(n72) );
  NOR2X1 U86 ( .A(n13), .B(state[0]), .Y(n32) );
  NAND2X1 U87 ( .A(n14), .B(n9), .Y(alusrcb[0]) );
  NOR2X1 U88 ( .A(n71), .B(state[1]), .Y(n63) );
  NAND3X1 U89 ( .A(n20), .B(n13), .C(state[2]), .Y(n71) );
  NAND3X1 U90 ( .A(n47), .B(n58), .C(n74), .Y(n73) );
  NOR2X1 U91 ( .A(irwrite[3]), .B(irwrite[2]), .Y(n74) );
  NAND3X1 U92 ( .A(n20), .B(n18), .C(n62), .Y(n75) );
  NAND3X1 U93 ( .A(state[1]), .B(n20), .C(n62), .Y(n58) );
  NAND3X1 U94 ( .A(state[0]), .B(state[1]), .C(n62), .Y(n47) );
  OAI21X1 U95 ( .A(n62), .B(n19), .C(n35), .Y(alusrca) );
  NAND3X1 U96 ( .A(state[0]), .B(state[1]), .C(n76), .Y(n35) );
  NOR2X1 U97 ( .A(state[2]), .B(n13), .Y(n76) );
  NOR2X1 U98 ( .A(state[3]), .B(state[2]), .Y(n62) );
  NAND3X1 U99 ( .A(state[3]), .B(n17), .C(n56), .Y(n77) );
  NOR2X1 U100 ( .A(n20), .B(state[1]), .Y(n56) );
  INVX2 U101 ( .A(op[0]), .Y(n78) );
  INVX2 U102 ( .A(n78), .Y(n79) );
  INVX2 U103 ( .A(op[1]), .Y(n80) );
  INVX2 U104 ( .A(n80), .Y(n81) );
  INVX2 U105 ( .A(op[4]), .Y(n82) );
  INVX2 U106 ( .A(n82), .Y(n83) );
  INVX2 U107 ( .A(op[2]), .Y(n84) );
  INVX2 U108 ( .A(n84), .Y(n85) );
  INVX2 U109 ( .A(op[3]), .Y(n86) );
  INVX2 U110 ( .A(n86), .Y(n87) );
  INVX2 U111 ( .A(op[5]), .Y(n88) );
  INVX2 U112 ( .A(n88), .Y(n89) );
  INVX2 U113 ( .A(n35), .Y(aluop[0]) );
endmodule

