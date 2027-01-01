//constraint mode off and and on
class test;
rand bit[3:0]a;
constraint name{a>3;}
endclass
module tb;
test t1;
initial
begin
t1=new;
t1.a.rand_mode(1);
repeat(16)
begin
t1.randomize();
$display("a=%0d ",t1.a);
 t1.name.constraint_mode(0);
t1.randomize()with{a>10;};
#10 $display("a=%0d ",t1.a);
t1.name.constraint_mode(1);
t1.randomize();
#10 $display("a=%0d ",t1.a);
end
end
endmodule

//set memebership from an array
/*class transaction;
   randc bit[3:0]addr;
   bit[3:0]addr_address[]={1,2,4,7,8,9,10,11,12,14};
   constraint name{addr inside {addr_address};}
endclass
module tb;
transaction t1=new;
initial
begin
repeat(11)
begin
t1.randomize() with{addr>4;}
$display("address=%0d",t1.addr);
end
endmodule*/


