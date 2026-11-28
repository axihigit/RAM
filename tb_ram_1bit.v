`timescale 1ns / 1ps

module tb_ram_1bit;

    // Testbench signals
    reg  clk;
    reg  cs;
    reg  we;
    reg  din;
    wire dout;

    // Instantiate the 1-bit RAM (Unit Under Test)
    ram_1bit uut (
        .clk(clk),
        .cs(cs),
        .we(we),
        .din(din),
        .dout(dout)
    );

    // Generate a 10ns period clock (100 MHz)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Stimulus sequence
    initial begin
        // Dump waveforms for GTKWave
        $dumpfile("ram_1bit.vcd");
        $dumpvars(0, tb_ram_1bit);

        // 1. Initialize inputs (Chip disabled)
        cs = 0; we = 0; din = 0;
        #12;

        // 2. Write '1' into RAM
        cs = 1; we = 1; din = 1;
        #10; // Wait one clock cycle

        // 3. Read back from RAM (should see dout = 1)
        we = 0; din = 0; // Notice din changes, but stored bit stays 1!
        #10;

        // 4. Write '0' into RAM
        we = 1; din = 0;
        #10;

        // 5. Read back from RAM (should see dout = 0)
        we = 0;
        #10;

        // 6. Disable Chip Select (dout should go to 'z')
        cs = 0;
        #10;

        $finish;
    end

    // Print results in terminal
    initial begin
        $monitor("Time=%0t | cs=%b we=%b din=%b | mem_bit=%b dout=%b",
                 $time, cs, we, din, uut.mem_bit, dout);
    end

endmodule
