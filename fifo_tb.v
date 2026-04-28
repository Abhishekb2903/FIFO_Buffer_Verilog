module fifo_tb;

reg clk = 0;
reg reset;
reg write_enable;
reg read_enable;

reg [7:0] data_in;

wire [7:0] data_out;
wire full;
wire empty;


fifo uut(

.clk(clk),
.reset(reset),
.write_enable(write_enable),
.read_enable(read_enable),
.data_in(data_in),

.data_out(data_out),
.full(full),
.empty(empty)

);


always #5 clk = ~clk;


initial
begin

reset = 1;
write_enable = 0;
read_enable = 0;

#10 reset = 0;


#10 write_enable = 1;
data_in = 8'hAA;

#10 data_in = 8'hBB;

#10 data_in = 8'hCC;

#10 write_enable = 0;


#10 read_enable = 1;

#30 read_enable = 0;


#50 $finish;

end

endmodule