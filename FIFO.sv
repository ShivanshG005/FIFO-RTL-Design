module fifo #(
    parameter WIDTH = 8,
    parameter DEPTH = 16
)(
    input  logic              clk,
    input  logic              rst,
    input  logic              wr_en,
    input  logic              rd_en,
    input  logic [WIDTH-1:0]  din,
    output logic [WIDTH-1:0]  dout,
    output logic              full,
    output logic              empty
);

    // Address width required for DEPTH locations
    localparam ADDR_WIDTH = $clog2(DEPTH);

    // FIFO memory
    logic [WIDTH-1:0] mem [0:DEPTH-1];

    // Read and write pointers
    logic [ADDR_WIDTH-1:0] wr_ptr;
    logic [ADDR_WIDTH-1:0] rd_ptr;

    // Number of data elements currently stored
    logic [ADDR_WIDTH:0] count;

    // Status flags
    assign full  = (count == DEPTH);
    assign empty = (count == 0);

    always_ff @(posedge clk) begin
        if (rst) begin
            // Reset FIFO
            wr_ptr <= '0;
            rd_ptr <= '0;
            count  <= '0;
            dout   <= '0;
        end
        else begin
            case ({wr_en && !full, rd_en && !empty})

                // Write only
                2'b10: begin
                    mem[wr_ptr] <= din;
                    wr_ptr <= wr_ptr + 1;
                    count  <= count + 1;
                end

                // Read only
                2'b01: begin
                    dout <= mem[rd_ptr];
                    rd_ptr <= rd_ptr + 1;
                    count <= count - 1;
                end

                // Simultaneous read and write
                2'b11: begin
                    mem[wr_ptr] <= din;
                    dout <= mem[rd_ptr];
                    wr_ptr <= wr_ptr + 1;
                    rd_ptr <= rd_ptr + 1;
                end

                // No operation
                default: begin
                end

            endcase
        end
    end

endmodule