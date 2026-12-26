// Bu devre bir counter devresidir. 4 bitlik bir sayac olarak calisir. clk sinyali ile tetiklenir ve rst sinyali ile resetlenir. 

module counter (                // Counter adinda bir devre tanimladim 
    input wire      clk,        // Bunlarin her biri disariya acilan birer kapi olarak tanimlandi
    input wire      rst,
    output reg [3:0] q          // 4 bitlik bir cikis tanimladik q[3] MSB q[0] LSB olacak sekilde 
);
    always  @(posedge clk) begin // Sensivity listesi tanimladik burada bu blogu neyin tetikleyecegini belirttik posedge demek 0 -> 1 yukselen clk kenarinda tetiklenmesi demektir.
        if (rst) q <= 0;         // edge aninda rst 1 ise q'i resetledik Simulasyonda q icin ilk degere ihtiyacimiz bu olmasaydi unknown kalirdi
        else q <= q + 1;         // q'i bir arttirdik
    end
endmodule

