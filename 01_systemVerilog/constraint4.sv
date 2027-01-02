a only between 20 to 50 and checked with rand and randc
class simple;
randc bit[5:0]a;
constraint c1{a inside {[20:50]};}
endclass

module tb;
    simple s1;
        initial
            begin
              s1=new();
repeat(31)
begin
                 assert(s1.randomize());
                  $display("randomised array=%0d",s1.a);
            end
end
endmodule


class simple;
randc bit[4:0]a;
constraint c1{a inside {2,4,8,16};}
endclass

module tb;
    simple s1;
        initial
            begin
              s1=new();
repeat(13)
begin
                 assert(s1.randomize());
                  $display("randomised array=%0p",s1.a);
            end
end
endmodule

//using not
class simple;
rand bit[5:0]a;
constraint c1{!(a inside {[10:20]});}//we can this also {a<10||a>20}
constraint c3{a<10||a>20;}//both gives same output only
endclass

module tb;
    simple s1;
        initial
            begin
              s1=new();
repeat(10)
begin
                 assert(s1.randomize());
                  $display("randomised array=%0d",s1.a);
            end
end
endmodule



class simple;
randc bit[7:0]a;
constraint c1{a inside {[100:200]};} 
constraint c3{a inside{1,3,5,7};}
constraint c8{a inside{[20:50],a!=25};}//!(a inside{25});}
constraint c4{a inside{[10:20],[40:50]};}//(a>=10&&a<=20)||(a>=40&&a<=50);

endclass

module tb;
    simple s1;
        initial
            begin
              s1=new();
repeat(10)
begin
                 assert(s1.randomize());
                  $display("randomised array=%0d",s1.a);
            end
end
endmodule


