`timescale 1ns / 1ps

module full_adder_struct(
    input  wire a,
    input  wire b,
    input  wire cin,
    output wire sum,
    output wire cout
);
    wire sum1;
    wire c1;
    wire c2;

    // 两个半加器 + 一个或门构成全加器（层次化设计）
    half_adder u_ha0 (
        .a    (a),
        .b    (b),
        .sum  (sum1),
        .carry(c1)
    );

    half_adder u_ha1 (
        .a    (sum1),
        .b    (cin),
        .sum  (sum),
        .carry(c2)
    );

    or2 u_or0 (
        .in1(c1),
        .in2(c2),
        .out(cout)
    );
endmodule
