//inside constraints with array of 10 elements with foreach
class simple;
rand bit[4:0] a[];//dynamic array
//constraint c1{a[i] inside{[2:20]};}
constraint c2{a.size()==10;}
constraint c3{foreach (a[i])
                 a[i]==i*3;

foreach(a[i])
a[i]inside{[0:30]};
             }
endclass
module tb;
    simple s1;
        initial
            begin
              s1=new();
                 assert(s1.randomize());
                  $display("randomised array=%0p",s1.a);
            end
endmodule