// =======================================================
// MODULE 1: 4-to-1 Multiplexer
// =======================================================
// module mux4to1 (
//     input A, B, C, D, S0, S1,
//     output reg Y
// );
//     always @(*) begin
//         case ({S1, S0})
//             2'b00: Y = A;
//             2'b01: Y = B;
//             2'b10: Y = C;
//             2'b11: Y = D;
//             default: Y = 1'bx;
//         endcase
//     end
// endmodule


/* // =======================================================
// MODULE 2: 2-bit Comparator 
// =======================================================
module comparator2bit (
    input [1:0] A, B,
    output GT, EQ, LT
);
    assign GT = (A > B);
    assign EQ = (A == B);
    assign LT = (A < B);
endmodule
*/



// =======================================================
// MODULE 3: 4-bit Ripple Carry Adder 
// =======================================================
// // 1-Bit Full Adder (Building Block)
// module full_adder (
//     input a, b, cin,
//     output sum, cout
// );
//     assign {cout, sum} = a + b + cin;
// endmodule

// // 4-Bit Ripple Carry Adder
// module ripple_carry_adder_4bit (
//     input [3:0] A, B,
//     input Cin,
//     output [3:0] Sum,
//     output Cout
// );
//     wire c1, c2, c3; // Internal carry wires

//     full_adder fa0 (A[0], B[0], Cin, Sum[0], c1);
//     full_adder fa1 (A[1], B[1], c1,  Sum[1], c2);
//     full_adder fa2 (A[2], B[2], c2,  Sum[2], c3);
//     full_adder fa3 (A[3], B[3], c3,  Sum[3], Cout);
// endmodule




// =======================================================
// MODULE 4: 4-bit Up Counter 
// =======================================================
// module counter_4bit (
//     input clk, reset,
//     output reg [3:0] count
// );
//     always @(posedge clk or posedge reset) begin
//         if (reset)
//             count <= 4'b0000;
//         else
//             count <= count + 1;
//     end
// endmodule




// =======================================================
// MODULE 5: Traffic Light Controller 
// =======================================================
module traffic_light (
    input clk, reset,
    output reg [1:0] light 
);
    parameter GREEN  = 2'b00;
    parameter YELLOW = 2'b01;
    parameter RED    = 2'b10;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            light <= RED; 
        end else begin
            case (light)
                GREEN:  light <= YELLOW; 
                YELLOW: light <= RED;    
                RED:    light <= GREEN;  
                default: light <= RED;
            endcase
        end
    end
endmodule
