module tb;
    reg clk = 0;
    reg rst = 1;
    reg start = 0;
    wire done;
    integer i;

    matvec dut (.clk(clk), .rst(rst), .start(start), .done(done));

    always #5 clk = ~clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);
        $monitor("t=%0d state=%0d row=%0d col=%0d acc=%0d",
                 $time, dut.state, dut.row, dut.col, dut.acc);
        #12 rst = 0;
        @(negedge clk) start = 1;
        @(negedge clk) start = 0;
        wait (done);
        @(negedge clk);
        for (i = 0; i < 3; i = i + 1)
            $display("y[%0d] = %0d", i, dut.y_mem[i]);
        #20 $finish;
    end
endmodule