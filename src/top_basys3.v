`timescale 1ns / 1ps

module top_basys3(
    input  wire [2:0] sw,   // sw[0]=a, sw[1]=b, sw[2]=cin
    output wire [1:0] led   // led[0]=sum, led[1]=cout
);
    full_adder_struct u_fa (
        .a   (sw[0]),
        .b   (sw[1]),
        .cin (sw[2]),
        .sum (led[0]),
        .cout(led[1])
    );
endmodule
