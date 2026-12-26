module tb;                  // Portu yok cunku bu top module yani testbench module'u
    reg clk = 0;            // clk sinyali icin bir register tanimladik ve ilk degerini 0 verdik
    reg rst = 1;            // rst sinyali icin bir register tanimladik ve ilk degerini 1 verdik reset acik baslattik
    wire [3:0] q;           // q sinyalini testbanch degil counter module'u uretir biz sadece dinliyoruz bunun icin wire tanimladik

    counter dut (.clk(clk), .rst(rst), .q(q)); // dut = device under test yani test edecegimiz devreyi tanimladik clk rst q sinyallerini counter module'u ile bagladik 

    always #5 clk = ~clk;   // 5 birim zaman bekle ve clk sinyalimni ters cevir yani 0 ise 1 yap 1 ise 0 yap (bitwise NOT)

    initial begin           // 0 aninda baslayacak olan bir blok tanimladik
        $dumpfile("dump.vcd"); // dumpfile ile waveformlarin kaydedilecegi dosya adini belirledik
        $dumpvars;          // kaydedilecek sinyalleri belirledik
        #12 rst = 0;        // 12 birim zaman bekle rst birak ilk rising edge 5'te gelecek falling edge 10'da gelecek
        #50 $display("q = %d", q); // 50 birim daha bekle 12 + 50 = 62 birim zaman sonra q sinyalinin degerini yazdir (%d) decimal formatinda yazdir (%b) binary formatinda yazdir
        $finish;            // simulasyonu bitir
    end
endmodule
