module dot (
    input wire                clk,
    input wire                rst,
    input wire                start,
    output wire               done,
    output wire signed [31:0] result
);
    // state isimlerini tanimladik IDLE RUN DONE
    localparam IDLE = 2'd0, RUN = 2'd1, DONE = 2'd2;  // <bit sayısı>'<taban><değer> değerleri ile state machine için 3 durum tanımladık IDLE RUN DONE
    reg [1:0] state;                    // Şu an hangi aşamada olduğumuzu tutacak bir register tanımladık 2 bitlik çünkü 3 durum var
    reg [1:0] idx;                      // hangi çiftteyiz

    // 4'er elemanlı iki memory tanımladık w_mem ve x_mem
    reg signed [7:0] w_mem [0:3];
    reg signed [7:0] x_mem [0:3];
    initial begin                       // Başlangıçta w_mem ve x_mem değerlerini atadık
        w_mem[0] = 1; w_mem[1] = 2; w_mem[2] = 3; w_mem[3] = 4;
        x_mem[0] = 5; x_mem[1] = -6; x_mem[2] = 7; x_mem[3] = 8;
    end

    // --- Combinational: state'e bakıp anında karar verir ---
    // MAC sadece çift verdiğimiz state'te toplamalı
    wire mac_valid = (state == RUN);

    // iki durumda sıfırla: genel reset veya yeni bir dot product başlatıldığında
    wire mac_rst = rst | (state == IDLE && start);

    // hangi stateysek done = 1 olmalı
    assign done = (state == DONE);

    // Onceki adımdaki MAC'i içeri alıyoruz
    // w ve x: memorylerin idx'inci elemanı
    mac u_mac (
        .clk(clk),
        .rst(mac_rst),
        .valid(mac_valid),
        .w(w_mem[idx]),
        .x(x_mem[idx]),
        .acc(result)
    );

    // --- Sequential: state machine ---
    always @(posedge clk) begin
        if (rst) begin          // reset: en başa dön
            state <= IDLE;
            idx <= 0;
        end else case (state)
            IDLE: if (start) begin  // start gelene kadar bekle
                state <= RUN;
                idx <= 0;
            end
            RUN: begin
                idx <= idx + 1;  // bir sonraki çifte geç
                // son çift veriliyorsa sonraki state geç
                if (idx == 3) state <= DONE;
            end
            DONE: state <= IDLE;  // DONE'dan sonra tekrar IDLE'a dön
            default: state <= IDLE;  // default: IDLE
        endcase
    end
endmodule