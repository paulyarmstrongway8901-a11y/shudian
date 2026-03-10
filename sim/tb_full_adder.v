`timescale 1ns / 1ps

module tb_full_adder;
    reg  a;
    reg  b;
    reg  cin;
    wire sum;
    wire cout;

    full_adder_struct dut (
        .a   (a),
        .b   (b),
        .cin (cin),
        .sum (sum),
        .cout(cout)
    );

    integer i;
    reg [2:0] vec;

    initial begin
        $dumpfile("tb_full_adder.vcd");
        $dumpvars(0, tb_full_adder);

        for (i = 0; i < 8; i = i + 1) begin
            vec = i[2:0];
            {cin, b, a} = vec;
            #10;
            $display("a=%0d b=%0d cin=%0d => sum=%0d cout=%0d", a, b, cin, sum, cout);
        end

        #10;
        $finish;
    end
endmodule
