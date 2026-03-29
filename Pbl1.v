module Pbl1(
	//entradas
    input a,b,c,d,e,
	 //saida dos caracteres
    output seg0,seg1,seg2,seg3,seg4,seg5,seg6,
	 output s0,s1,s2,s3,s4,s5,s6,
	 output hex0,hex1,hex2,hex3,hex4,hex5,hex6,
	 output led0,led1,led2,led3,led4,led5,led6,led7,led8,led9
);
	 
	//modulo dos caracteres
	caracteres carc(.a(a),.b(b),.c(c),.d(d),.e(e)
	,.seg0(seg0),.seg1(seg1),.seg2(seg2),.seg3(seg3),.seg4(seg4),.seg5(seg5),.seg6(seg6));
    
	 //modulo do hexa mais significativos
	 hexa1 hexamais(.a(a),.b(b),.c(c),.d(d),.e(e),
	 .s0(s0),.s1(s1),.s2(s2),.s3(s3),.s4(s4),.s5(s5),.s6(s6));
	 
	 //modulo do hexa menos significativos
	 hexa2 hexamenos(.a(a),.b(b),.c(c),.d(d),.e(e),
	 .hex0(hex0),.hex1(hex1),.hex2(hex2),.hex3(hex3),.hex4(hex4),.hex5(hex5),.hex6(hex6));
	 
	 //modulo do binario
	 binario bina(.a(a),.b(b),.c(c),.d(d),.e(e),.led0(led0),.led1(led1),
	 .led2(led2),.led3(led3),.led4(led4),.led5(led5),.led6(led6),.led7(led7),
	 .led8(led8),.led9(led9));
	 
endmodule