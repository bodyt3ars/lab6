
`timescale 1ns / 1ps

module test_sum; // Top Level Testbench
    wire cm, cr;
    wire [6:0] res_my, res_ref;
    
    reg [6:0] Ain_r, Bin_r;
    reg Ci_r;
    
    my_sum my_block (Ain_r, Bin_r, Ci_r, res_my, cm);
    ref_sum ref_block (Ain_r, Bin_r, Ci_r, res_ref, cr);
    
    initial begin
        $display("\t\t Time Ain     Bin     Ci res_my  cm res_ref cr");
        $monitor("%0t\t %b %b %b  %b %b  %b %b", $time, Ain_r, Bin_r, Ci_r, res_my, cm, res_ref, cr);
    end
    
    initial begin
        // ??????? ??????? ??? 7-????????? ????? (??????????? ???????? 1111111, ????? 127)
        Ain_r = 7'b0000001; Bin_r = 7'b0000010; Ci_r = 0; #50; // 1 + 2 = 3
        Ain_r = 7'b0111111; Bin_r = 7'b0000001; Ci_r = 0; #50; // 63 + 1 = 64
        Ain_r = 7'b1111111; Bin_r = 7'b0000001; Ci_r = 1; #50; // 127 + 1 + 1 = 129 (???? ????????????)
        Ain_r = 7'b1010101; Bin_r = 7'b0101010; Ci_r = 1; #50; // 85 + 42 + 1 = 128 (???? ????????????)
        
        #50 $finish;
    end
endmodule