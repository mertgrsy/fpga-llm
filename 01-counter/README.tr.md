[English](README.md) | [Türkçe](README.tr.md)

# 01: 4-bit counter

Her rising clock edge'inde 1 artan, reset 1 olunca 0'a dönen bir counter.

## Port'lar

| İsim | Yön | Genişlik | Açıklama |
|------|-----|----------|----------|
| `clk` | input | 1 | Clock, rising edge |
| `rst` | input | 1 | Synchronous reset, active high |
| `q` | output | 4 | Anlık sayı, 0-15 arası |

## Dosyalar

- `counter.v`: design
- `tb.v`: testbench. Clock'u üretir, t = 12'de reset'i bırakır, t = 62'de `q`'yu yazdırır.

## Çalıştırma

```
iverilog -Wall -g2012 -o sim counter.v tb.v && vvp sim
surfer dump.vcd
```

Beklenen çıktı:

```
q =  5
```

<!-- waveform.png adıyla ekran görüntüsü ekle, sonra alttaki satırı yorumdan çıkar -->
<!-- ![Waveform](waveform.png) -->

## Ne öğrendim

- **X state:** `q`, t = 5'teki ilk rising edge'e kadar `x` (unknown). Reset synchronous olduğu için `rst = 1` tek başına yetmiyor, clock edge'i de gerekiyor.
- **`reg` ve `wire`:** `always` veya `initial` içinde değer atanan sinyal `reg`, başka bir modülün çıkışının sürdüğü sinyal `wire` oluyor.
- **Simülasyon akışı:** `iverilog` derliyor, `vvp` simülasyonu çalıştırıyor, Surfer kaydedilen waveform'u gösteriyor.

## Deney: daha uzun simülasyon

Testbench'te `#50`'yi `#200` yaptım.

- Tahminim: TODO
- Sonuç: TODO
- Neden: TODO
