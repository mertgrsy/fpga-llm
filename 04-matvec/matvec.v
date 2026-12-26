module matvec (
    input wire clk,
    input wire rst,
    input wire start,
    output wire done
);
    localparam IDLE = 2'd0, RUN = 2'd1, STORE = 2'd2, DONE = 2'd3;

    reg [1:0] state;
    reg [1:0] row;
    reg [1:0] col;

    reg signed [7:0] w_mem [0:11]; // 3x4 weight matrix
    reg signed [7:0] x_mem [0:3];  // 4x1 input vector
    reg signed [31:0] y_mem [0:2]; // one result for each row

    initial begin
        // Initialize weight matrix (3x4)
        w_mem[0] = 1; w_mem[1] = 2; w_mem[2] = 3; w_mem[3] = 4;
        w_mem[4] = 2; w_mem[5] = 0; w_mem[6] = -1; w_mem[7] = 3;
        w_mem[8] = 0; w_mem[9] = 1; w_mem[10] = 1; w_mem[11] = -2;

        // Initialize input vector (4x1)
        x_mem[0] = 5; x_mem[1] = -6; x_mem[2] = 7; x_mem[3] = 8;
    end

    wire signed [31:0] acc;
    wire [3:0] w_addr = row * 4 + col; // Calculate the address for the weight matrix

    wire mac_valid = (state == RUN);
    wire mac_rst = rst | (state == IDLE && start) | (state == STORE);
    assign done = (state == DONE);

    mac u_mac (
        .clk(clk),
        .rst(mac_rst),
        .valid(mac_valid),
        .w(w_mem[w_addr]),
        .x(x_mem[col]),
        .acc(acc)
    );

    always @(posedge clk) begin
        if (rst) begin
            state <= IDLE;
            row <= 0;
            col <= 0;
        end else case (state)
            IDLE: if (start) begin
                state <= RUN;
                row <= 0;
                col <= 0;
            end
            RUN: begin
                col <= col + 1;
                if (col == 3) state <= STORE; // Finished processing all columns for the current row
            end
            STORE: begin
                y_mem[row] <= acc; // Store the accumulated result for the current row
                col <= 0; // Reset column index for the next row
                if (row == 2) state <= DONE; // Finished processing all rows
                else begin
                    row <= row + 1; // Move to the next row
                    state <= RUN; // Go back to RUN state for the next row
                end
            end
            DONE: state <= IDLE; // After DONE, go back to IDLE
        endcase
    end 
endmodule