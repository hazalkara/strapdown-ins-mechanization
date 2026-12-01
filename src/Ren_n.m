function Ren_n=Ren_n(V,Re_Lb,Rn_Lb,Llh)

Wen_n=[(V(2,1)/(Re_Lb+Llh(3))); (-V(1,1)/(Rn_Lb+Llh(3))); (-V(2,1)*tan(Llh(1))/(Re_Lb+Llh(3)))];
Ren_n=[0, -Wen_n(3,1), Wen_n(2,1); Wen_n(3,1), 0,  -Wen_n(1,1);  -Wen_n(2,1), Wen_n(1,1), 0];
end