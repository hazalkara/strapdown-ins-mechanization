%% Referans çözüm ile mekanizasyon çıktısının karşılaştırılması
% Maincode.m çalıştırıldıktan sonra (F_cikis, Rn_Lb, Re_Lb çalışma alanındayken) çağrılır.

Referansveri = load('referans_output.txt');
n = min(size(Referansveri,1), size(F_cikis,1));
R = Referansveri(1:n,:);  F = F_cikis(1:n,:);
t = (1:n)' * Ti;

% Konum farkları [m]
Kuzey_fark = (R(:,1) - F(:,1)) .* (Rn_Lb(1:n) + F(:,3));
Dogu_fark  = (R(:,2) - F(:,2)) .* (Re_Lb(1:n) + F(:,3)) .* cos(F(:,1));
Yuk_fark   =  R(:,3) - F(:,3);

figure; grid on; hold on;
plot(t, Kuzey_fark); plot(t, Dogu_fark); plot(t, Yuk_fark);
legend('Kuzey', 'Doğu', 'Yükseklik'); xlabel('zaman [s]'); ylabel('metre');
title('Konum farkı (referans - INS)');

% Hız farkları [m/s]
figure; grid on; hold on;
plot(t, R(:,4:6) - F(:,4:6));
legend('V_N', 'V_E', 'V_D'); xlabel('zaman [s]'); ylabel('m/s');
title('Hız farkı (referans - INS)');

% Yönelim farkları [derece]
d = R(:,7:9) - F(:,7:9);
d_aci = rad2deg(atan2(sin(d), cos(d)));
figure; grid on; hold on;
plot(t, d_aci);
legend('Roll', 'Pitch', 'Yaw'); xlabel('zaman [s]'); ylabel('derece');
title('Yönelim farkı (referans - INS)');

% Referans ve INS çıktılarının üst üste çizimi
basliklar = {'Enlem [rad]','Boylam [rad]','Yükseklik [m]','V_N [m/s]','V_E [m/s]','V_D [m/s]','Roll [rad]','Pitch [rad]','Yaw [rad]'};
figure;
for k = 1:9
    subplot(3,3,k); hold on; grid on;
    plot(t, R(:,k)); plot(t, F(:,k), '--');
    title(basliklar{k});
end
legend('Referans', 'INS');
