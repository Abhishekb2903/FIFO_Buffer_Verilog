module fifo(

input clk,
input reset,
input write_enable,
input read_enable,
input [7:0] data_in,

output reg [7:0] data_out,
output full,
output empty

);

reg [7:0] memory [7:0];

reg [2:0] write_ptr = 0;
reg [2:0] read_ptr = 0;

reg [3:0] count = 0;


always @(posedge clk or posedge reset)
begin

if(reset)
begin
write_ptr <= 0;
read_ptr <= 0;
count <= 0;
end

else
begin

if(write_enable && !full)
begin
memory[write_ptr] <= data_in;
write_ptr <= write_ptr + 1;
count <= count + 1;
end


if(read_enable && !empty)
begin
data_out <= memory[read_ptr];
read_ptr <= read_ptr + 1;
count <= count - 1;
end

end

end


assign full = (count == 8);

assign empty = (count == 0);

endmodule