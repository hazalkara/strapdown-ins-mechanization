function G=gravity(Llh)
global e R0 W_ie f Rp u
gL=(9.7803253359)*(1+(0.001931853*(sin(Llh(1))^2)))/(sqrt((1-((e^2)*(sin(Llh(1))^2)))))  ;
%Gn=(-8.08)*(10e-9)*Llh(3)*2*sin(Llh(1))*cos(Llh(1));
Gd=gL*(1-((2/R0)*(1+(f*(1-(2*(sin(Llh(1))^2)))+(((W_ie^2)*(R0^2)*(Rp))/u)))*Llh(3)+(3/R0^2)*(Llh(3)^2)));
G=[0;0;Gd];
end
