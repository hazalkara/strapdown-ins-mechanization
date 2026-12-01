function Rie_n=Rie_n(Llh)
global W_ie
M=[0, sin(Llh(1)), 0; -sin(Llh(1)), 0 , -cos(Llh(1)); 0, cos(Llh(1)), 0];
Rie_n= W_ie*(M);
% wien=[W_ie*cos(Llh(1));0;-W_ie*sin(Llh(1))];
% Rie_n=[0,-wien(3,1),wien(2,1);wien(3,1),0,-wien(1,1);-wien(2,1),wien(1,1),0];

end