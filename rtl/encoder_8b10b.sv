module encoder_8b10b(
    input logic clk, rst_n,
    input logic k_in,
    input logic [7:0] parallel_in,
    output logic [9:0] parallel_out,
    output logic rd_out
);

    logic rd; // 0 = -1, 1 = +1
    logic rd_mid; // 0 = -1, 1 = +1
    logic [4:0] d_5b;
    logic [2:0] d_3b;

    logic [5:0] d_6b;
    logic [3:0] d_4b;
    logic [5:0] k_6b;
    logic [3:0] k_4b;

    assign d_5b = parallel_in[4:0];
    assign d_3b = parallel_in[7:5];

    logic rd_next;
    logic neutral4b;

    logic neutral6b;

    always_comb begin
        unique case(d_5b)
            5'd0: begin d_6b = rd ? 6'b011000 : 6'b100111; neutral6b = 1'b0; end
            5'd1: begin d_6b = rd ? 6'b100010 : 6'b011101; neutral6b = 1'b0; end
            5'd2: begin d_6b = rd ? 6'b010010 : 6'b101101; neutral6b = 1'b0; end
            5'd3: begin d_6b = 6'b110001; neutral6b = 1'b1; end
            5'd4: begin d_6b = rd ? 6'b001010 : 6'b110101; neutral6b = 1'b0; end
            5'd5: begin d_6b = 6'b101001; neutral6b = 1'b1; end
            5'd6: begin d_6b = 6'b011001; neutral6b = 1'b1; end
            5'd7: begin d_6b = rd ? 6'b000111 : 6'b111000; neutral6b = 1'b0; end
            5'd8: begin d_6b = rd ? 6'b000110 : 6'b111001; neutral6b = 1'b0; end
            5'd9: begin d_6b = 6'b100101; neutral6b = 1'b1; end
            5'd10: begin d_6b = 6'b010101; neutral6b = 1'b1; end
            5'd11: begin d_6b = 6'b110100; neutral6b = 1'b1; end
            5'd12: begin d_6b = 6'b001101; neutral6b = 1'b1; end
            5'd13: begin d_6b = 6'b101100; neutral6b = 1'b1; end
            5'd14: begin d_6b = 6'b011100; neutral6b = 1'b1; end
            5'd15: begin d_6b = rd ? 6'b101000 : 6'b010111; neutral6b = 1'b0; end
            5'd16: begin d_6b = rd ? 6'b100100 : 6'b011011; neutral6b = 1'b0; end
            5'd17: begin d_6b = 6'b100011; neutral6b = 1'b1; end
            5'd18: begin d_6b = 6'b010011; neutral6b = 1'b1; end
            5'd19: begin d_6b = 6'b110010; neutral6b = 1'b1; end
            5'd20: begin d_6b = 6'b001011; neutral6b = 1'b1; end
            5'd21: begin d_6b = 6'b101010; neutral6b = 1'b1; end
            5'd22: begin d_6b = 6'b011010; neutral6b = 1'b1; end
            5'd23: begin d_6b = rd ? 6'b000101 : 6'b111010; neutral6b = 1'b0; end
            5'd24: begin d_6b = rd ? 6'b001100 : 6'b110011; neutral6b = 1'b0; end
            5'd25: begin d_6b = 6'b100110; neutral6b = 1'b1; end
            5'd26: begin d_6b = 6'b010110; neutral6b = 1'b1; end
            5'd27: begin d_6b = rd ? 6'b001001 : 6'b110110; neutral6b = 1'b0; end
            5'd28: begin d_6b = 6'b001110; neutral6b = 1'b1; end
            5'd29: begin d_6b = rd ? 6'b010001 : 6'b101110; neutral6b = 1'b0; end
            5'd30: begin d_6b = rd ? 6'b100001 : 6'b011110; neutral6b = 1'b0; end
            5'd31: begin d_6b = rd ? 6'b010100 : 6'b101011; neutral6b = 1'b0; end
            default: begin d_6b = 6'bxxxxxx; neutral6b = 1'bx; end
        endcase

        rd_mid = neutral6b ? rd : ~rd;

        unique case(d_3b)
            3'b000: d_4b = rd_mid ? 4'b0100 : 4'b1011;
            3'b001: d_4b = 4'b1001;
            3'b010: d_4b = 4'b0101;
            3'b011: d_4b = rd_mid ? 4'b0011 : 4'b1100;
            3'b100: d_4b = rd_mid ? 4'b0010 : 4'b1101;
            3'b101: d_4b = 4'b1010;
            3'b110: d_4b = 4'b0110;
            3'b111:
                begin
                    if (d_5b == 5'd11 || d_5b == 5'd13 || d_5b == 5'd14 ||
                        d_5b == 5'd17 || d_5b == 5'd18 || d_5b == 5'd20)
                        d_4b = rd_mid ? 4'b1000 : 4'b0111;
                    else d_4b = rd_mid ? 4'b0001 : 4'b1110; 
                end
            default: d_4b = 4'bxxxx;
        endcase

        unique case({d_3b, d_5b})
            {3'b000, 5'd28}: begin k_6b = rd ? 6'b110000 : 6'b001111; k_4b = rd ? 4'b1011 : 4'b0100; end // K.28.0
            {3'b001, 5'd28}: begin k_6b = rd ? 6'b110000 : 6'b001111; k_4b = rd ? 4'b0110 : 4'b1001; end // K.28.1
            {3'b010, 5'd28}: begin k_6b = rd ? 6'b110000 : 6'b001111; k_4b = rd ? 4'b1010 : 4'b0101; end // K.28.2
            {3'b011, 5'd28}: begin k_6b = rd ? 6'b110000 : 6'b001111; k_4b = rd ? 4'b1100 : 4'b0011; end // K.28.3
            {3'b100, 5'd28}: begin k_6b = rd ? 6'b110000 : 6'b001111; k_4b = rd ? 4'b1101 : 4'b0010; end // K.28.4
            {3'b101, 5'd28}: begin k_6b = rd ? 6'b110000 : 6'b001111; k_4b = rd ? 4'b0101 : 4'b1010; end // K.28.5
            {3'b110, 5'd28}: begin k_6b = rd ? 6'b110000 : 6'b001111; k_4b = rd ? 4'b1001 : 4'b0110; end // K.28.6
            {3'b111, 5'd28}: begin k_6b = rd ? 6'b110000 : 6'b001111; k_4b = rd ? 4'b0111 : 4'b1000; end // K.28.7
            {3'b111, 5'd23}: begin k_6b = rd ? 6'b000101 : 6'b111010; k_4b = rd ? 4'b1000 : 4'b0111; end // K.23.7
            {3'b111, 5'd27}: begin k_6b = rd ? 6'b001001 : 6'b110110; k_4b = rd ? 4'b1000 : 4'b0111; end // K.27.7
            {3'b111, 5'd29}: begin k_6b = rd ? 6'b010001 : 6'b101110; k_4b = rd ? 4'b1000 : 4'b0111; end // K.29.7
            {3'b111, 5'd30}: begin k_6b = rd ? 6'b100001 : 6'b011110; k_4b = rd ? 4'b1000 : 4'b0111; end // K.30.7
            default: begin k_6b = 6'bxxxxxx; k_4b = 4'bxxxx; end
        endcase
        if (k_in) begin
            neutral4b = 1'b0;
        end else begin
            unique case(d_3b)
                3'b000: neutral4b = 1'b0;
                3'b001: neutral4b = 1'b1;
                3'b010: neutral4b = 1'b1;
                3'b011: neutral4b = 1'b0;
                3'b100: neutral4b = 1'b0;
                3'b101: neutral4b = 1'b1;
                3'b110: neutral4b = 1'b1;
                3'b111: neutral4b = 1'b0;
                default: neutral4b = 1'bx;
            endcase
        end
        rd_next = neutral4b ? rd_mid : ~rd_mid;
    end

    assign parallel_out = k_in ? {k_6b, k_4b} : {d_6b, d_4b};
    assign rd_out = rd_next;
    always_ff @(posedge clk)begin
        if(!rst_n) begin
            rd <= 0;
        end
        else begin
            rd <= rd_next;
        end
    end


endmodule