module binario(
	input a,b,c,d,e,
	output led0,led1,led2,led3,led4,led5,led6,led7,led8,led9
	);
	
	wire nota,notb,notc,notd,note;
	not not_out1(nota,a);
	not not_out2(notb,b);
	not not_out3(notc,c);
	not not_out4(notd,d);
	not not_out5(note,e);
	
	//led0
	wire a1,a2,a3,a4;
	or or_out1(a1,d,c);
	and and_out1(a2,a1,b);
	and and_out2(a3,a2,nota);
	
	and and_out3(a4,a,notb,notc);
	or or_out2(led0,a3,a4);
	
	//led1
	wire b1,b2,b3,b4,b5,b6;
	and and_out4(b1,d,note);
	and and_out5(b2,c,e);
	or or_out3(b3,b1,b2);
	and and_out6(b4,b3,b);
	and and_out7(b5,b4,nota);
	
	and and_out8(b6,a,notb,notc);
	or or_out4(led1,b5,b6);
	
	//led2
	wire c1,c2;
	and and_out9(c1,nota,b,c,d);
	and and_out10(c2,a,notb,notc,notd);
	or or_out5(led2,c1,c2);
	
	//led3
	wire d1,d2,d3,d4,d5;
	and and_out11(d1,b,notd);
	and and_out12(d2,b,c,e);
	or or_out6(d3,d1,d2);
	and and_out13(d4,d3,nota);
	
	and and_out14(d5,a,notb,notc,d,e);
	or or_out7(led3,d4,d5);
	
	//led4
	wire e1,e2,e3,e4,e5,e6,e7;
	or or_out8(e1,notb,notd);
	and and_out15(e2,e1,c);
	and and_out16(e3,b,notc,d,e);
	or or_out9(e4,e2,e3);
	and and_out17(e5,e4,nota);
	
	and and_out18(e6,a,notb,notc,notd,e);
	
	and and_out19(e7,a,notb,notc,d,note);
	or or_out10(led4,e5,e6,e7);
	
	//led5
	wire f1,f2,f3,f4,f5;
	and and_out20(f1,nota,notb);
	and and_out21(f2,nota,note);
	or or_out11(f3,f1,f2);
	and and_out22(f4,f3,d);
	
	and and_out23(f5,nota,b,c,notd,e);
	or or_out12(led5,f4,f5);
	
	//led6
	wire g1,g2,g3,g4;
	and and_out24(g1,b,notc,d);
	or or_out13(g2,g1,e);
	and and_out25(g3,g2,nota);
	
	and and_out26(g4,a,notb,notc,notd);
	or or_out14(led6,g3,g4);
	
	//led7
	wire fio_terra;
	and and_out27(fio_terra,0,0);
	and and_out28(led7,fio_terra,0);
	
	//led8
	and and_out29(led8,fio_terra,0);
	
	//led9
	and and_out30(led9,fio_terra,0);
	
endmodule
	