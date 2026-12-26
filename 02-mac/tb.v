module tb;                  // Portu yok cunku bu top module yani testbench module'u
    reg clk = 0;            // clk sinyali icin bir register tanimladik ve ilk degerini 0 verdik
    reg rst = 1;            // rst sinyali icin bir register tanimladik ve ilk degerini 1 verdik reset acik baslattik
    reg valid = 0;          // valid sinyali icin bir register tanimladik ve ilk degerini 0 verdik
    reg signed [7:0] w;     // w sinyali icin bir register tanimladik ve ilk degerini 0 verdik
    reg signed [7:0] x;     // x sinyali icin bir register tanimladik ve ilk degerini 0 verdik
    wire signed [31:0] acc; // acc sinyali icin bir wire tanimladik

    mac dut (.clk(clk), .rst(rst), .valid(valid), .w(w), .x(x), .acc(acc)); // dut = device under test yani test edecegimiz devreyi tanimladik clk rst valid w x sinyallerini mac module'u ile bagladik

    always #5 clk = ~clk;   // 5 birim zaman bekle ve clk sinyalimni ters cevir yani 0 ise 1 yap 1 ise 0 yap (bitwise NOT)

    initial begin           // 0 aninda baslayacak olan bir blok tanimladik
        $monitor("t=%0d valid=%b w=%d x=%d acc=%d", $time, valid, w, x, acc);
        $dumpfile("dump.vcd"); // dumpfile ile waveformlarin kaydedilecegi dosya adini belirledik
        $dumpvars;          // kaydedilecek sinyalleri belirledik
        #12 rst = 0;        // 12 birim zaman bekle rst birak ilk rising edge 5'te gelecek falling edge 10'da gelecek
        @(negedge clk) valid = 1; w = 3; x = 4;
        @(negedge clk) w = -2; x = 5;
        @(negedge clk) w = 10; x = -1;
        @(negedge clk) valid = 0;

        #20 $finish;            // 20 birim zaman bekle ve simulasyonu bitir
    end
endmodule
