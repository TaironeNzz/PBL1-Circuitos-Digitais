module hexa2(
	//entradas
	input a,b,c,d,e,
	//saidas
	output hex0,hex1,hex2,hex3,hex4,hex5,hex6
	);
	wire anot,bnot,cnot,dnot,enot;
	not not1(anot,a);
	not not2(bnot,b);
	not not3(cnot,c);
	not not4(dnot,d);
	not not5(enot,e);
	
	//segmento0
	wire a1,a2,a3,a4,a5,a6;
	or or_out1(a1,enot,c,b);
	and and_out1(a2,a1,a);
	
	and and_out2(a3,anot,cnot,e);
	and and_out3(a4,c,enot);
	or or_out2(a5,a3,a4);
	and and_out4(a6,a5,bnot,dnot);
	or or_out3(hex0,a2,a6);
	
	//segmento1
	wire b1,b2,b3,b4,b5,b6,b7,b8,b9;
	or or_out4(b1,e,b);
	and and_out5(b2,b1,dnot);
	and and_out6(b3,bnot,d,enot);
	or or_out5(b4,b2,b3,a);
	and and_out7(b5,b4,c);
	
	and and_out8(b6,cnot,d,e);
	or or_out6(b7,b6,a);
	and and_out9(b8,b7,b);
	
	and and_out10(b9,a,dnot,e);
	or or_out7(hex1,b5,b8,b9);
	
	//segmento2
	wire c1,c2,c3,c4,c5,c6;
	or or_out8(c1,dnot,enot);
	and and_out11(c2,c1,c);
	or or_out9(c3,c2,a);
	and and_out12(c4,c3,b);
	
	and and_out13(c5,anot,bnot,cnot,d,enot);
	
	and and_out14(c6,a,c);
	or or_out10(hex2,c4,c5,c6);
	
	//segmento3
	wire d1,d2,d3,d4,d5,d6,d7,d8,d9,d10;
	and and_out15(d1,dnot,enot);
	and and_out16(d2,d,e);
	or or_out11(d3,d1,d2);
	and and_out17(d4,d3,bnot);
	and and_out18(d5,b,dnot,e);
	or or_out12(d6,d4,d5,a);
	and and_out19(d7,d6,c);
	
	or or_out13(d8,enot,b);
	and and_out20(d9,d8,a);
	
	and and_out21(d10,anot,bnot,cnot,dnot,e);
	or or_out14(hex3,d7,d9,d10);
	
	//segmento4
	wire e1,e2,e3,e4,e5,e6,e7,e8,e9,e10;
	and and_out22(e1,bnot,c);
	and and_out23(e2,cnot,e);
	or or_out15(e3,e1,e2,a);
	and and_out24(e4,e3,dnot);
	
	and and_out25(e5,b,cnot);
	and and_out26(e6,c,e);
	or or_out16(e7,e5,e6);
	and and_out27(e8,e7,d);
	
	and and_out28(e9,a,enot);
	
	and and_out29(e10,anot,bnot,e);
	or or_out17(hex4,e4,e8,e9,e10);
	
	//segmento5
	wire f1,f2,f3,f4,f5,f6,f7,f8,f9,f10;
	and and_out88(f1,bnot,e);
	and and_out89(f2,bnot,d);
	or or_out68(f3,f1,f2);
	and and_out90(f4,f3,cnot);
	and and_out91(f5,bnot,d,e);
	or or_out69(f6,f4,f5);
	and and_out92(f7,f6,anot);
	
	or or_out70(f8,d1,c,b);
	and and_out93(f9,f8,a);
	
	and and_out94(f10,b,d,enot);
	or or_out71(hex5,f7,f9,f10);
	
	//segmento6
	wire g1,g2,g3,g4,g5,g6,g7,g8;
	and and_out37(g1,cnot,dnot);
	and and_out38(g2,c,d,e);
	or or_out22(g3,g1,g2);
	and and_out39(g4,g3,bnot);
	and and_out40(g5,b,c,dnot,enot);
	or or_out23(g6,g4,g5);
	and and_out41(g7,g6,anot);
	
	and and_out42(g8,bnot,cnot,dnot,enot);
	or or_out24(hex6,g7,g8);
	
endmodule
