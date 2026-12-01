    function Llh=L_l_h(V,Vebn_out,Rn_Lb,Re_Lb,Llh)
    global Ti e R0
    H_out=Llh(3)-Ti/2*(V(3,1)+Vebn_out(3,1));
    
    Lat_out=Llh(1)+Ti/2*((V(1,1)/(Rn_Lb+Llh(3)))+(Vebn_out(1,1)/(Rn_Lb+H_out)));
    
    Relbyeni=(R0)/(sqrt(1-((e^2)*((sin(Lat_out))^2))));
    
    Long_out=Llh(2)+Ti/2*  ( (V(2,1)/((Re_Lb+Llh(3))*cos(Llh(1))))   +  (Vebn_out(2,1)/((Relbyeni+H_out)*cos(Lat_out))) );
    
    Llh=[Lat_out Long_out H_out];
    end
    
    