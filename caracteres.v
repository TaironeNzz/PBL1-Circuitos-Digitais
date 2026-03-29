module caracteres(
	input wire a,b,c,d,e,
   output wire seg0,seg1,seg2,seg3,seg4,seg5,seg6
);

    wire not_a, not_b, not_c, not_d, not_e;
    not not_1(not_a, a);
    not not_2(not_b, b);
    not not_3(not_c, c);
    not not_4(not_d, d);
    not not_5(not_e, e);
    
    // Segmento 0
    wire s,ss,ssj,ssgod,sssuper,ssrose,ssblue,goku,gokusuperior;
	 and and_out70(s,d,not_e);
	 or or_out70(ss,s,c,a);
	 and and_out71(ssj,ss,b);
	 
	 and and_out72(ssgod,not_b,not_c,e);
	 and and_out73(sssuper,c,not_e);
	 or or_out71(ssrose,ssgod,sssuper);
	 and and_out74(ssblue,ssrose,not_d);
	 
	 or or_out72(goku,d,e);
	 and and_out75(gokusuperior,goku,a);
	 or or_out73(seg0,ssj,ssblue,gokusuperior);
    
    // Segmento 1
    wire e_ou_b, not_deb, dee, deea, cbda, ccd, cda, bcda, ae;
    or or_out4(e_ou_b, e, b);
    and and_out6(not_deb, e_ou_b, not_d);
    and and_out7(dee, d, not_e);
    or or_out5(deea, not_deb, dee, a);
    and and_out8(cbda, deea, c);
    
    and and_out9(ccd, not_c, d);
    or or_out6(cda, ccd, a);
    and and_out10(bcda, cda, b);
    
    and and_out11(ae, a, e);
    or or_out7(seg1, cbda, bcda, ae);
    
    // Segmento 2
    wire cddd, cee, ceed, bcdca, not_acde, ac2;
    and and_out12(cddd, not_c, d);
    and and_out13(cee, c, not_e);
    or or_out8(ceed, cddd, cee, a);
    and and_out14(bcdca, ceed, b);
    
    and and_out15(not_acde, not_a, not_c, d, not_e);
    and and_out16(ac2, a, c);
    
    or or_out9(seg2, bcdca, not_acde, ac2);
    
    // Segmento 3
    wire and1, and2, dede, bdede, and3, cbdede, final1, dedeb, final2, final3;
    and and_out17(and1, not_d, not_e);
    and and_out18(and2, d, e);
    or or_out10(dede, and1, and2);
    and and_out19(bdede, dede, not_b);
    and and_out20(and3, b, d, not_e);
    or or_out11(cbdede, bdede, and3, a);
    and and_out21(final1, cbdede, c);
    
    or or_out12(dedeb, dede, b);
    and and_out22(final2, dedeb, a);
    
    and and_out23(final3, not_a, not_b, not_c, not_d, e);
    or or_out13(seg3, final1, final2, final3);
    
    // Segmento 4
    wire aa, aa1, aa2, aa3, aa4, aa5, aa6, aa7, aa8;
    and and_out24(aa, not_c, not_d);
    or or_out14(aa1, aa, not_b);
    and and_out25(aa2, aa1, not_a);
    and and_out26(aa3, c, d);
    or or_out15(aa4, aa2, aa3);
    and and_out27(aa5, aa4, e);
    
    or or_out16(aa6, and1, c, b);
    and and_out28(aa7, aa6, a);
    
    and and_out29(aa8, not_b, c, not_d);
    or or_out17(seg4, aa5, aa7, aa8);
    
    // Segmento 5
    wire bb, bb1, bb2, bb3, bb4, bb5, bb6, bb7, bb8, bb9, bb10, bb11, bb12;
    or or_out18(bb, not_c, d);
    and and_out30(bb1, bb, not_a);
    and and_out31(bb2, not_c, not_d);
    or or_out19(bb3, bb1, bb2);
    and and_out32(bb4, bb3, not_b);
    and and_out33(bb5, b, c, not_d);
    or or_out20(bb6, bb4, bb5);
    and and_out44(bb7, bb6, e);
    
    and and_out34(bb8, d, not_e);
    or or_out21(bb9, bb8, a);
    and and_out35(bb10, bb9, b);
    
    and and_out36(bb11, a, c);
    and and_out37(bb12, not_c, d, not_e);
    or or_out22(seg5, bb7, bb10, bb11, bb12);
    
    // Segmento 6
    wire cc1, cc2, cc3, cc4, cc5, cc6, cc7, cc8;
    and and_out38(cc1, not_c, not_d);
    and and_out39(cc2, c, d, e);
    or or_out23(cc3, cc1, cc2);
    and and_out40(cc4, cc3, not_b);
    and and_out41(cc5, b, c, not_d, not_e);
    or or_out24(cc6, cc4, cc5);
    and and_out42(cc7, cc6, not_a);
    
    and and_out43(cc8, not_b, not_c, not_d, e);
    or or_out25(seg6, cc7, cc8);
    
endmodule