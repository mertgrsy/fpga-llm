// Bu devre bir mac devresidir. 32 bitlik bir Multiply–accumulate islemi olarak calisir. clk sinyali ile tetiklenir ve rst sinyali ile resetlenir. 

module mac (                // Counter adinda bir devre tanimladim 
    input wire      clk,        // Bunlarin her biri disariya acilan birer kapi olarak tanimlandi
    input wire      rst,
    input wire      valid,
    input wire signed [7:0] w,
    input wire signed [7:0] x,
    output reg signed [31:0] acc          // 32 bitlik bir cikis tanimladik q[3] MSB q[0] LSB olacak sekilde 
);
    always  @(posedge clk) begin // Sensivity listesi tanimladik burada bu blogu neyin tetikleyecegini belirttik posedge demek 0 -> 1 yukselen clk kenarinda tetiklenmesi demektir.
        if (rst) acc <= 0;         // edge aninda rst 1 ise acc'i resetledik Simulasyonda acc icin ilk degere ihtiyacimiz bu olmasaydi unknown kalirdi
        else if (valid) acc <= acc + (w * x);         // acc'i bir arttirdik
    end
endmodule

