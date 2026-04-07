`timescale 1ns / 1ps

// =======================================================
// TESTBENCH 1: 4-to-1 Multiplexer 
// =======================================================
// module tb_mux;
//     reg A, B, C, D, S0, S1;
//     wire Y;

//     mux4to1 uut (.A(A), .B(B), .C(C), .D(D), .S0(S0), .S1(S1), .Y(Y));

//     initial begin
//         $monitor("Time=%0t ns | S1=%b S0=%b | A=%b B=%b C=%b D=%b | Output Y=%b", $time, S1, S0, A, B, C, D, Y);
        
//         // Setup inputs
//         A=1; B=0; C=1; D=0;
        
//         // Test all selector combinations
//         S1=0; S0=0; #10; // Route A (1)
//         S1=0; S0=1; #10; // Route B (0)
//         S1=1; S0=0; #10; // Route C (1)
//         S1=1; S0=1; #10; // Route D (0)
        
//         $finish;
//     end
// endmodule


/* // =======================================================
// TESTBENCH 2: 2-bit Comparator
// =======================================================
module tb_comparator;
    reg [1:0] A, B;
    wire GT, EQ, LT;

    comparator2bit uut (.A(A), .B(B), .GT(GT), .EQ(EQ), .LT(LT));

    initial begin
        $monitor("Time=%0t ns | A=%b, B=%b | GT=%b, EQ=%b, LT=%b", $time, A, B, GT, EQ, LT);

        A = 2'b10; B = 2'b01; #10; // 2 > 1
        A = 2'b11; B = 2'b11; #10; // 3 == 3
        A = 2'b00; B = 2'b10; #10; // 0 < 2

        $finish;
    end
endmodule
*/



// =======================================================
// TESTBENCH 3: 4-bit Ripple Carry Adder 
// =======================================================
// module tb_adder;
//     reg [3:0] A, B;
//     reg Cin;
//     wire [3:0] Sum;
//     wire Cout;

//     ripple_carry_adder_4bit uut (.A(A), .B(B), .Cin(Cin), .Sum(Sum), .Cout(Cout));

//     initial begin
//         // Displaying numbers in decimal (%d) to make it easier to read the math
//         $monitor("Time=%0t ns | A=%d, B=%d, Cin=%b | Sum=%d, Cout=%b", $time, A, B, Cin, Sum, Cout);

//         A=4'd5;  B=4'd3; Cin=0; #10; // 5 + 3 = 8
//         A=4'd15; B=4'd1; Cin=0; #10; // 15 + 1 = 16 (Sum=0, Cout=1)
//         A=4'd7;  B=4'd7; Cin=1; #10; // 7 + 7 + 1 = 15

//         $finish;
//     end
// endmodule


// =======================================================
// TESTBENCH 4: 4-bit Up Counter 
// =======================================================
// module tb_counter;
//     reg clk, reset;
//     wire [3:0] count;

//     counter_4bit uut (.clk(clk), .reset(reset), .count(count));

//     // This creates a clock signal that toggles every 5ns (10ns period)
//     always #5 clk = ~clk;

//     initial begin
//         $monitor("Time=%0t ns | Reset=%b | Count=%d", $time, reset, count);
        
//         // Start with clock at 0 and trigger the reset
//         clk = 0; 
//         reset = 1; #10; 
        
//         // Release reset and let it count up for 5 clock cycles (50ns)
//         reset = 0; #50; 
        
//         $finish;
//     end
// endmodule




// =======================================================
// TESTBENCH 5: Traffic Light Controller 
// =======================================================
module tb_traffic;
    reg clk, reset;
    wire [1:0] light;

    traffic_light uut (.clk(clk), .reset(reset), .light(light));

    // This creates a clock signal that toggles every 5ns
    always #5 clk = ~clk;

    initial begin
        // 00=Green, 01=Yellow, 10=Red
        $monitor("Time=%0t ns | Reset=%b | Light Status=%b", $time, reset, light);
        
        // Start with clock at 0 and trigger the reset
        clk = 0; 
        reset = 1; #10; 
        
        // Release reset and let it cycle through the lights
        reset = 0; #40; 
        
        $finish;
    end
endmodule


// iverilog -o sim.vvp comparator2bit.v tb_comparator.v
// vvp sim.vvp
// gtkwave waves.vcd