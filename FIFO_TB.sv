`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.07.2026 21:04:48
// Design Name: 
// Module Name: FIFO_TB
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


`timescale 1ns/1ps

module tb;

    parameter WIDTH = 8;
    parameter DEPTH = 16;

    logic clk;
    logic rst;
    logic wr_en;
    logic rd_en;
    logic [WIDTH-1:0] din;
    logic [WIDTH-1:0] dout;
    logic full;
    logic empty;

    fifo #(WIDTH, DEPTH) dut (
        .clk(clk),
        .rst(rst),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .din(din),
        .dout(dout),
        .full(full),
        .empty(empty)
    );

    // Reference Queue (Golden Model)
    logic [WIDTH-1:0] exp_q[$];
    logic [WIDTH-1:0] exp_data;

    // Clock Generation
    always #5 clk = ~clk;

    // Write Task
    task write(input logic [WIDTH-1:0] data);
    begin
        @(posedge clk);

        wr_en = !full;
        rd_en = 0;
        din   = data;

        @(posedge clk);

        if(!full) begin
            exp_q.push_back(data);
            $display("[%0t] WRITE : %0d", $time, data);
        end
        else
            $display("[%0t] WRITE BLOCKED (FULL)", $time);

        wr_en = 0;
    end
    endtask


    // Read Task
    task read();
    begin
        @(posedge clk);

        wr_en = 0;
        rd_en = !empty;

        @(posedge clk);

        if(!empty) begin
            exp_data = exp_q.pop_front();

            if(dout == exp_data)
                $display("[%0t] PASS Data = %0d", $time, dout);
            else
                $display("[%0t] FAIL Expected = %0d Received = %0d",
                         $time, exp_data, dout);
        end
        else
            $display("[%0t] READ BLOCKED (EMPTY)", $time);

        rd_en = 0;
    end
    endtask
        // Simultaneous Read & Write Task
    task read_write(input logic [WIDTH-1:0] data);
    begin
        @(posedge clk);

        wr_en = !full;
        rd_en = !empty;
        din   = data;

        @(posedge clk);

        if(!full && !empty) begin
            exp_data = exp_q.pop_front();
            exp_q.push_back(data);

            if(dout == exp_data)
                $display("[%0t] PASS RD/WR  Read=%0d Write=%0d",
                         $time, dout, data);
            else
                $display("[%0t] FAIL RD/WR  Expected=%0d Received=%0d",
                         $time, exp_data, dout);
        end
        else if(empty && !full) begin
            exp_q.push_back(data);
            $display("[%0t] FIFO EMPTY -> Only WRITE (%0d)",
                     $time, data);
        end
        else if(full && !empty) begin
            exp_data = exp_q.pop_front();

            if(dout == exp_data)
                $display("[%0t] FIFO FULL -> Only READ (%0d)",
                         $time, dout);
            else
                $display("[%0t] FAIL Expected=%0d Received=%0d",
                         $time, exp_data, dout);
        end

        wr_en = 0;
        rd_en = 0;
    end
    endtask


    initial begin

        clk   = 0;
        rst   = 1;
        wr_en = 0;
        rd_en = 0;
        din   = 0;

        #10;
        rst = 0;

        // -------------------------
        // Directed Tests
        // -------------------------
        write(10);
        write(20);
        write(30);

        read();
        read();

        write(40);
        write(50);

        read();
        read();
        read();

        // -------------------------
        // Fill FIFO
        // -------------------------
        repeat(DEPTH)
            write($urandom);

        // Overflow Test
        write($urandom);

        // Empty FIFO
        repeat(DEPTH)
            read();

        // Underflow Test
        read();
        
                // -------------------------
        // Simultaneous Read/Write
        // -------------------------
        repeat(10)
            read_write($urandom);

        // -------------------------
        // Randomized Testing
        // -------------------------
        repeat(100) begin
            case($urandom_range(0,2))

                0: write($urandom);

                1: read();

                2: read_write($urandom);

            endcase
        end

        #20;
        $display("\n=================================");
        $display(" FIFO TEST COMPLETED ");
        $display("=================================\n");

        $finish;
    end

endmodule
