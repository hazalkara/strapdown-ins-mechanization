function Cbn_out=Cbn_out(Cbn,Ribb,Rien,Renn)
    global Ti
    I=[1 0 0;
       0 1 0;
       0 0 1];
    Cbn_out=(Cbn)*(I+(Ribb*Ti))- (Rien+Renn)*Cbn*Ti;
end
    