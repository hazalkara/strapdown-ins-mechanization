function Rn_Lb=RnLb(Llh)
global e R0
Rn_Lb=(R0*(1-(e^2)))/(1-((e^2)*((sin(Llh(1)))^2)))^(3/2);
end