module hexa1(
	//entradas
	input wire a,b,c,d,e,
	//saidas
	output wire s0,s1,s2,s3,s4,s5,s6
);
	wire nota,notb,notc,notd,note;
	not not1(nota,a);
	not not2(notb,b);
	not not3(notc,c);
	not not4(notd,d);
	not not5(note,e);
	
	//segmento0
	wire a1,a2,a3,a4,a5;
	and and_ou1(a1,notc,d,e);
	and and_out2(a2,c,notd,note);
	or or_out1(a3,a1,a2,a);
	and and_out3(a4,a3,b);
	
	and and_out4(a5,a,c);
	or or_out2(s0,a4,a5);
	
	//segmento1
	wire b1,b2,b3,b4,b5,b6;
	and and_out5(b1,notc,d,note);
	and and_out6(b2,c,notd,e);
	or or_out3(b3,b1,b2,a);
	and and_out7(b4,b3,b);
	
	or or_out4(b5,d,c);
	and and_out8(b6,b5,a);
	or or_out5(s1,b4,b6);
	
	//segmento2
	wire c1,c2;
	or or_out6(c1,c,b);
	and and_out9(c2,c1,a);
	or or_out7(s2,c2);
	
	//segmento3
	wire d1,d2,d3,d4,d5,d6;
	and and_out10(d1,d,e);
	and and_out11(d2,c,note);
	or or_out8(d3,d1,d2,a);
	and and_out12(d4,d3,b);
	
	or or_out9(d5,c,notd);
	and and_out13(d6,d5,a);
	or or_out10(s3,d4,d6);
	
	//segmento4
	wire e1,e2,e3,e4,e5,e6,e7;
	and and_out14(e1,e,notc);
	or or_out11(e2,e1,notb);
	and and_out15(e3,e2,nota);
	
	or or_out12(e4,notb,note);
	and and_out16(e5,e4,notd);
	
	and and_out17(e6,a,b);
	
	and and_out18(e7,c,d);
	or or_out13(s4,e3,e5,e6,e7);
	
	//segmento5
	wire f1,f2,f3;
	or or_out14(f1,nota,notd);
	and and_out19(f2,f1,notb);
	
	and and_out20(f3,notc,notd);
	or or_out15(s5,f2,f3,e7,e6);
	
	//segmento6
	wire g1,g2;
	and and_out21(g1,nota,b,c,d);
	
	and and_out22(g2,a,notb,notc,notd);
	or or_out16(s6,g1,g2);
endmodule
