    function RPY=R_P_Y(Cbnout)
    Roll=atan2(Cbnout(3,2),Cbnout(3,3));
    Pitch=-asin(Cbnout(3,1));
    Yaw=atan2(Cbnout(2,1),Cbnout(1,1));
    
   
    RPY=[Roll Pitch Yaw];
    end
  