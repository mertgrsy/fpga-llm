[English](README.md) | [Türkçe](README.tr.md)

# Sıfırdan FPGA üzerinde LLM

Küçük bir dil modelini çalıştırmak için gereken donanım bloklarını adım adım kurarak Verilog öğreniyorum. Her şey simülasyonda çalışıyor, FPGA kartı gerekmiyor.

## Neden counter ile başladım?

Bir LLM'in yaptığı işin büyük kısmı tek bir işlemin tekrarı: `sum = sum + w * x`. Counter ise her clock edge'inde `q = q + 1` yapıyor. `1` yerine `w * x` koyunca MAC (multiply-accumulate) unit elde ediliyor, yani bir LLM hızlandırıcısının çekirdeği.

## İlerleme

| Adım | Konu | Ne öğrendim | Durum |
|------|------|-------------|-------|
| [01](01-counter/README.tr.md) | 4-bit counter | posedge, synchronous reset, X state | ✅ |
| 02 | MAC unit | | 🔨 |
| 03 | Dot product (FSM) | | ⏳ |
| 04 | Matrix-vector multiply (BRAM) | | ⏳ |
| 05 | INT8 quantization | | ⏳ |
| 06 | Küçük bir LLM çalıştırmak | | ⏳ |

✅ bitti · 🔨 devam ediyor · ⏳ sırada

## Araçlar

- [Icarus Verilog](https://github.com/steveicarus/iverilog): simülasyon
- [Surfer](https://surfer-project.org): waveform görüntüleyici

macOS için: `brew install icarus-verilog surfer`

## Çalıştırma

```
cd 01-counter
iverilog -Wall -g2012 -o sim counter.v tb.v && vvp sim
surfer dump.vcd
```
