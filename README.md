# Strapdown INS Mekanizasyonu (NED Çerçevesi)

100 Hz IMU artım verisinden (açı ve hız farkları) yönelim, hız ve konumu hesaplayan, yerel seviye **NED (Kuzey-Doğu-Aşağı)** çerçevesinde çalışan strapdown ataletsel navigasyon sistemi (INS) mekanizasyonu. Hesaplanan çözüm, aynı veri için üretilmiş referans navigasyon çözümüyle karşılaştırılmıştır.

## Yöntem

Her adımda ($`\tau = 0{,}01`$ s) IMU artımlarından açısal hız $`\boldsymbol{\omega}_{ib}^{b}`$ ve özgül kuvvet $`\mathbf{f}_{ib}^{b}`$ elde edilir; Dünya modeli olarak WGS-84 kullanılır. $`\boldsymbol{\Omega}`$ ilgili açısal hız vektörünün ters simetrik matrisidir.

**1. Yönelim güncellemesi** — gövde dönüşü, Dünya dönüşü ve taşıma hızı (transport rate) etkisiyle:

```math
\mathbf{C}_b^n(+) \approx \mathbf{C}_b^n(-)\left(\mathbf{I}_3 + \boldsymbol{\Omega}_{ib}^{b}\,\tau\right) - \left(\boldsymbol{\Omega}_{ie}^{n} + \boldsymbol{\Omega}_{en}^{n}\right)\mathbf{C}_b^n(-)\,\tau \qquad\qquad (1)
```

**2. Özgül kuvvetin NED çerçevesine dönüşümü:**

```math
\mathbf{f}_{ib}^{n} = \tfrac{1}{2}\left[\mathbf{C}_b^n(-) + \mathbf{C}_b^n(+)\right]\mathbf{f}_{ib}^{b} \qquad\qquad (2)
```

**3. Hız güncellemesi** — yerçekimi ve Coriolis terimleriyle:

```math
\mathbf{v}_{eb}^{n}(+) = \mathbf{v}_{eb}^{n}(-) + \left[\mathbf{f}_{ib}^{n} + \mathbf{g}_{b}^{n} - \left(\boldsymbol{\Omega}_{en}^{n} + 2\boldsymbol{\Omega}_{ie}^{n}\right)\mathbf{v}_{eb}^{n}(-)\right]\tau \qquad\qquad (3)
```

**4. Konum güncellemesi** — yükseklik, enlem ve boylam trapez kuralıyla:

```math
\begin{aligned}
h(+) &= h(-) - \tfrac{\tau}{2}\left[v_D(-) + v_D(+)\right] \\
L(+) &= L(-) + \tfrac{\tau}{2}\left[\frac{v_N(-)}{R_N(L_-) + h(-)} + \frac{v_N(+)}{R_N(L_-) + h(+)}\right] \\
\lambda(+) &= \lambda(-) + \tfrac{\tau}{2}\left[\frac{v_E(-)}{\left(R_E(L_-) + h(-)\right)\cos L(-)} + \frac{v_E(+)}{\left(R_E(L_+) + h(+)\right)\cos L(+)}\right]
\end{aligned} \qquad\qquad (4)
```

Burada meridyen ve transvers eğrilik yarıçapları $`R_N = \dfrac{R_0(1-e^2)}{(1-e^2\sin^2 L)^{3/2}}`$, $`R_E = \dfrac{R_0}{\sqrt{1-e^2\sin^2 L}}`$; yerçekimi, Somigliana modeli ve yükseklik düzeltmesiyle hesaplanır. Yönelim açıları (roll, pitch, yaw) güncellenen $`\mathbf{C}_b^n`$ matrisinden çıkarılır.

## Sonuçlar

117,8 s süren, yaklaşık 22 km'lik ve 2500 m'den 1000 m'ye alçalan bir yörüngede INS çözümü referansla örtüşmektedir:

<p align="center">
  <img src="docs/images/yorunge.png" width="90%" alt="Referans ve INS yörüngeleri">
</p>

| Büyüklük | Son andaki fark (referans − INS) |
|---|---|
| Konum (Kuzey / Doğu / Yükseklik) | −2,84 m / −4,75 m / −5,79 m |
| Hız ($`V_N`$ / $`V_E`$ / $`V_D`$) | −0,13 / −0,13 / 0,06 m/s |
| Yönelim (roll / pitch / yaw) | −0,012° / 0,011° / −0,0001° |

Yatay konum farkı, kat edilen mesafenin yaklaşık **%0,025**'i düzeyindedir.

<p align="center">
  <img src="docs/images/hata_analizi.png" width="100%" alt="Konum, hız ve yönelim farkları">
</p>

## Dosyalar

| Dosya | İçerik |
|---|---|
| `src/Maincode.m` | Ana döngü: verileri okur, mekanizasyonu adım adım çalıştırır |
| `src/Analiz.m` | Referans çözümle karşılaştırma grafikleri |
| `src/C_bn.m`, `src/R_P_Y.m` | Euler açıları ↔ yönelim matrisi |
| `src/Cbn_out.m`, `src/FibN.m`, `src/Vebn_out.m`, `src/L_l_h.m` | Yönelim, özgül kuvvet, hız ve konum güncellemeleri |
| `src/W_ibb.m`, `src/Fibb.m`, `src/Ribb.m` | IMU artımlarından açısal hız ve özgül kuvvet |
| `src/Rie_n.m`, `src/Ren_n.m` | Dünya dönüşü ve taşıma hızı matrisleri |
| `src/ReLb.m`, `src/RnLb.m`, `src/gravity.m` | Eğrilik yarıçapları ve yerçekimi modeli |

**Veri biçimi** (`src/` klasörüne konur):

- `aob_veri.txt`: 100 Hz, gövde ekseni. Sütunlar: açı farkı x, y, z [rad]; hız farkı x, y, z [m/s].
- `ilk_degerler.txt`: enlem, boylam [rad], yükseklik [m], $`V_N, V_E, V_D`$ [m/s], roll, pitch, yaw [rad].
- `referans_output.txt` (isteğe bağlı): ilk değerlerle aynı sütunlarda, 100 Hz referans çözüm.

---

**[Hazal Kara](https://github.com/hazalkara)**
