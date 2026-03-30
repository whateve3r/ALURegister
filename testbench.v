`timescale 1ns / 1ps

module tb_alu_register();
    parameter WIDTH = 8;

    reg clk_i;
    reg arstn_i;
    reg valid_i;
    reg [WIDTH-1:0] first_i;
    reg [WIDTH-1:0] second_i;
    reg [1:0] opcode_i;

    wire valid_o;
    wire [WIDTH-1:0] result_o;

    alu_register #(
        .WIDTH(WIDTH)
    ) dut (
        .clk_i(clk_i),
        .arstn_i(arstn_i),
        .valid_i(valid_i),
        .first_i(first_i),
        .second_i(second_i),
        .opcode_i(opcode_i),
        .valid_o(valid_o),
        .result_o(result_o)
    );

    always #5 clk_i = ~clk_i;

    initial begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, tb_alu_register);

        clk_i = 0;
        arstn_i = 0;
        valid_i = 0;
        first_i = 0;
        second_i = 0;
        opcode_i = 0;

        #15;
        arstn_i = 1;
        #10;

        @(posedge clk_i);
        first_i = 8'd15;
        second_i = 8'd10;
        opcode_i = 2'b00;
        valid_i = 1'b1;
        @(posedge clk_i);
        valid_i = 1'b0;
        #20;

        @(posedge clk_i);
        first_i = 8'd240;
        second_i = 8'd170;
        opcode_i = 2'b01;
        valid_i = 1'b1;
        @(posedge clk_i);
        valid_i = 1'b0;
        #20;

        @(posedge clk_i);
        first_i = 8'd2;
        second_i = 8'd255;
        opcode_i = 2'b10;
        valid_i = 1'b1;
        @(posedge clk_i);
        valid_i = 1'b0;
        #20;

        @(posedge clk_i);
        first_i = 8'd42;
        second_i = 8'd24;
        opcode_i = 2'b11;
        valid_i = 1'b1;
        @(posedge clk_i);
        valid_i = 1'b0;
        #20;

        @(posedge clk_i);
        first_i = 8'd77;
        second_i = 8'd77;
        opcode_i = 2'b11;
        valid_i = 1'b1;
        @(posedge clk_i);
        valid_i = 1'b0;
        #20;


        @(posedge clk_i);
        first_i = 8'd100;
        second_i = 8'd50;
        opcode_i = 2'b00; 
        valid_i = 1'b1;
        
        @(posedge clk_i);
        valid_i = 1'b0;
        
        #5; 
        
        arstn_i = 0;
        
        #15; 
        
        arstn_i = 1;
        #20;

        $finish;
    end
endmodule