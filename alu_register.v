module alu_register #(
    parameter WIDTH = 8
)   (
    input  wire             clk_i,
    input  wire             arstn_i,
    input  wire             valid_i,
    input  wire [WIDTH-1:0] first_i,
    input  wire [WIDTH-1:0] second_i,
    input  wire [1:0]       opcode_i,
    output reg              valid_o,
    output reg  [WIDTH-1:0] result_o
);

    reg [WIDTH-1:0] alu_result;

    // ALU

    always @(*) begin
        case (opcode_i)
            2'b00: begin
                alu_result = first_i + second_i;
            end
            2'b01: begin
                alu_result = ~(first_i & second_i);
            end
            2'b10: begin
                alu_result = $signed(second_i) <<< first_i;
            end
            2'b11: begin
                if (second_i != first_i)
                    alu_result = {{WIDTH-1{1'b0}}, 1'b1}; 
                else
                    alu_result = {WIDTH{1'b0}};           
            end
            default: begin
                alu_result = {WIDTH{1'b0}};
            end
        endcase
    end

    always @(posedge clk_i or negedge arstn_i) begin
        if (!arstn_i) begin
            valid_o <= 1'b0;
        end else begin
            valid_o <= valid_i;
        end
    end

    always @(posedge clk_i) begin
        if (valid_i) begin
            result_o <= alu_result;
        end
    end

endmodule