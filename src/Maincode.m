%% Strapdown INS mekanizasyonu (NED çerçevesi)
% Girdi : aob_veri.txt      -> 100 Hz IMU artımları (açı farkı [rad], hız farkı [m/s]), gövde ekseni
%         ilk_degerler.txt  -> başlangıç enlem, boylam, yükseklik, NED hızları, roll, pitch, yaw
%         referans_output.txt -> karşılaştırma için referans navigasyon çözümü (isteğe bağlı)
% Çıktı : F_cikis -> [enlem boylam yükseklik Vn Ve Vd roll pitch yaw] (her adım için)

clc; close all; clear;

ilk_degerler = load('ilk_degerler.txt');
aob_veri     = load('aob_veri.txt');

global e R0 W_ie Ti Rp f u
e    = 0.0818191908425;     % WGS-84 eksantrisite
R0   = 6378137;             % ekvator yarıçapı [m]
W_ie = 7.292115e-05;        % Dünya dönüş hızı [rad/s]
Ti   = 0.01;                % örnekleme periyodu [s] (100 Hz)
f    = 1/298.257223563;     % basıklık
Rp   = 6356752.3142;        % kutup yarıçapı [m]
u    = 3.986004418e+14;     % yerçekimi sabiti [m^3/s^2]

Llh = ilk_degerler(1:3);        % enlem, boylam [rad], yükseklik [m]
V   = ilk_degerler(4:6)';       % Vn, Ve, Vd [m/s]
RPY = ilk_degerler(7:9);        % roll, pitch, yaw [rad]

satir   = size(aob_veri, 1);
F_cikis = zeros(satir, 9);
Re_Lb   = zeros(satir, 1);
Rn_Lb   = zeros(satir, 1);

for i = 1:satir
    G          = gravity(Llh);                          % yerel yerçekimi vektörü
    Re_Lb(i,1) = ReLb(Llh);                             % doğu-batı (transvers) eğrilik yarıçapı
    Rn_Lb(i,1) = RnLb(Llh);                             % kuzey-güney (meridyen) eğrilik yarıçapı
    Rien       = Rie_n(Llh);                            % Dünya dönüşü (NED'de, ters simetrik)
    Renn       = Ren_n(V, Re_Lb(i,1), Rn_Lb(i,1), Llh); % taşıma hızı (transport rate)
    Wib_b      = W_ibb(aob_veri, i);                    % açısal hız [rad/s]
    Fib_b      = Fibb(aob_veri, i);                     % özgül kuvvet [m/s^2]
    Rib_b      = Ribb(Wib_b);
    Cbn        = C_bn(RPY);

    Cbnout  = Cbn_out(Cbn, Rib_b, Rien, Renn);          % 1) yönelim güncellemesi
    Fib_N   = FibN(Cbn, Cbnout, Fib_b);                 % 2) özgül kuvvetin NED'e dönüşümü
    Vebnout = Vebn_out(V, Fib_N, G, Renn, Rien);        % 3) hız güncellemesi
    Llh     = L_l_h(V, Vebnout, Rn_Lb(i,1), Re_Lb(i,1), Llh); % 4) konum güncellemesi
    RPY     = R_P_Y(Cbnout);
    V       = Vebnout;

    F_cikis(i,:) = [Llh(1) Llh(2) Llh(3) Vebnout(1) Vebnout(2) Vebnout(3) RPY(1) RPY(2) RPY(3)];
end
disp('Mekanizasyon tamamlandı.');

%% Referans çözümle karşılaştırma (dosya varsa)
if isfile('referans_output.txt')
    Analiz;
end
