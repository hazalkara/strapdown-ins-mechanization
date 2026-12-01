function C_bn=C_bn(RPY)
C_bn=[cos(RPY(2))*cos(RPY(3)), (-cos(RPY(1))*sin(RPY(3)))+(sin(RPY(1))*(sin(RPY(2))*cos(RPY(3)))), (sin(RPY(1))*sin(RPY(3)))+(cos(RPY(1))*sin(RPY(2))*cos(RPY(3))); 
      cos(RPY(2))*sin(RPY(3)), (cos(RPY(1))*cos(RPY(3)))+(sin(RPY(1))*sin(RPY(2))*sin(RPY(3))), (-sin(RPY(1))*cos(RPY(3)))+(cos(RPY(1))*sin(RPY(2))*sin(RPY(3)));
      -sin(RPY(2)), sin(RPY(1))*cos(RPY(2)), cos(RPY(1))*cos(RPY(2))];
  
end

