module tb;                  // Portu yok cunku bu top module yani testbench module'u
    reg clk = 0;            // clk sinyali icin bir register tanimladik ve ilk degerini 0 verdik
    reg rst = 1;            // rst sinyali icin bir register tanimladik ve ilk degerini 1 verdik reset acik baslattik
    reg start = 0;          // start sinyali icin bir register tanimladik ve ilk degerini 0 verdik

    // devreden gelen ve sadece incelenecek olan sinyaller icin wire tanimladik
    wire done;
    wire signed [31:0] result;

    dot dut (.clk(clk), .rst(rst), .start(start), .done(done), .result(result)); // dut = device under test yani test edecegimiz devreyi tanimladik clk rst start done result sinyallerini dot module'u ile bagladik

    always #5 clk = ~clk;   // 5 birim zaman bekle ve clk sinyalimni ters cevir yani 0 ise 1 yap 1 ise 0 yap (bitwise NOT)

    initial begin           // 0 aninda baslayacak olan bir blok tanimladik
        $dumpfile("dump.vcd"); // dumpfile ile waveformlarin kaydedilecegi dosya adini belirledik
        $dumpvars;          // kaydedilecek sinyalleri belirledik
        $monitor("t=%0d state=%b idx=%0d done=%b result=%0d", $time, dut.state, dut.idx, done, result);

        #12 rst = 0;        // 12 birim zaman bekle rst birak ilk rising edge 5'te gelecek falling edge 10'da gelecek

        repeat (2) begin
            @(negedge clk) start = 1; // 2 kez clk sinyalinin negedge'inde start sinyalini 1 yap
            @(negedge clk) start = 0; // 1 clk sonra geri çek
            wait (done);              // done sinyali 1 olana kadar bekle
            @(negedge clk);           // IDLE olamasını bekle
        end

        #20 $finish;            // simulasyonu bitir
    end
endmodule
