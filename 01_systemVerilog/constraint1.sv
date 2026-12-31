//set membership
class test;
rand bit[3:0]a;
randc bit[3:0]b;
constraint name{a inside{10,2,3,[11:15]}; b inside{10,13,[1:9]};}
endclass
module tb;
test t1;
initial
begin
t1=new;
//int success;
repeat(20)
begin
t1.randomize();
$display("a=%0d,b=%0d",t1.a,t1.b);
end
end
endmodule

