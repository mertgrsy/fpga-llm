[English](README.md) | [Türkçe](README.tr.md)

# 02: Signed MAC unit

MAC (multiply-accumulate) unit. `valid` 1 iken gelen her rising clock edge'inde `acc = acc + w * x` hesaplar. Bir LLM zamanının çoğunu bu işlemde geçirir: `w` modelin ağırlığı, `x` o anki veri.

## Port'lar

| İsim | Yön | Genişlik | Açıklama |
|------|-----|----------|----------|
| `clk` | input | 1 | Clock, rising edge |
| `rst` | input | 1 | Synchronous reset, active high |
| `valid` | input | 1 | Sadece 1 iken toplar |
| `w` | input | 8, signed | Ağırlık, -128 ile 127 arası |
| `x` | input | 8, signed | Veri, -128 ile 127 arası |
| `acc` | output | 32, signed | Birikmiş toplam |

## Çalıştırma

```
iverilog -Wall -g2012 -o sim mac.v tb.v && vvp sim
surfer dump.vcd
```

## Sonuç

| Rising edge | `valid` | `w` | `x` | `w * x` | Edge'den sonra `acc` |
|-------------|---------|-----|-----|---------|----------------------|
| t = 25 | 1 | 3 | 4 | 12 | 12 |
| t = 35 | 1 | -2 | 5 | -10 | 2 |
| t = 45 | 1 | 10 | -1 | -10 | -8 |
| t = 55, 65 | 0 | 10 | -1 | eklenmez | -8 (korunur) |

![Waveform](waveform.png)

## Tam olarak ne simüle ediliyor?

Devrenin register seviyesindeki (RTL) davranışı: hangi sinyal hangi anda hangi değerde. Simülatör belirli bir FPGA çipini, onun kapılarını ya da kablo gecikmelerini modellemiyor.

Simülatör event-driven çalışır, yani bir sinyal değişiminden diğerine atlar. t = 25 anında:

1. Testbench `clk`'yi 0'dan 1'e çeker.
2. Bu, `always @(posedge clk)` bloğunu uyandırır.
3. Sağ taraf eski değerlerle hesaplanır: `0 + 3 * 4 = 12`.
4. Ardından nonblocking assignment (`<=`) `acc`'yi 12 yapar.
5. t = 30'daki sonraki event'e kadar başka bir şey olmaz.

Gerçek bir FPGA'de synthesis aracı aynı kodu bir multiplier, bir adder ve 32 flip-flop'a çevirir.

## Ne öğrendim

- **`signed`:** `11111110` bitleri unsigned okunursa 254, signed okunursa -2 eder. İşlemdeki sayılardan biri unsigned ise Verilog bütün ifadeyi unsigned sayar.
- **Hex'te two's complement:** waveform'daki `fffffff8`, -8 demek.
- **`valid`:** 0 iken hiçbir atama çalışmaz, flip-flop'lar değerini korur.
- **Girişleri `negedge`'de vermek:** sonraki `posedge` okuduğunda girişler çoktan oturmuş olur.

## `acc` kaç bit olmalı?

- `w * x`'in mutlak değerce en büyük sonucu: TODO
- 172 toplamadan sonra en kötü durum: TODO
- Gereken en az bit sayısı: TODO