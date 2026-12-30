
//function with input,output  arguments and return type
module tb();
int a=0; 
int b=0;
      function integer mult(int a,b);
          if(a==0||b==0)
                begin
//$display("its multi");
                    return 'hx;
                       $display("results 0");
                 end
           else 
                 begin
                      mult=a*b;
                          $display("multi=%0d",mult);
                   end
      endfunction
             initial begin
	        mult(a,b);
                end
endmodule

//function with input and output arguments
module tb();
int sum,result;
int a=2;
int b=3;
function int addition(int a,int b);
addition=a*b;
$display("sum=%0d",addition);
endfunction
initial
begin
sum=addition(a,b);
$display("final=%0d",sum);
end
endmodule

//function with input and output arguments and return type
module tb();
int sum,result;
function int addition(input int a, b,output int j);
addition= a*b;
j=addition*b;
endfunction
function void anding();
//return a*b;
$display("sum=%0d,result=%0d",sum,result);
endfunction
initial
begin
sum=addition(2,3,result);
anding();
end
endmodule


//task with input and output arguments
module tb();
int result;
task addition( input int a,b,output int d);
d=a*b;
endtask
initial
begin
addition(2,3,result);
$display("multiply=%0d",result);
end
endmodule


//task with input and output arguments
module tb();
int result;
task mult(input int a,b,output int j);
  j=a*b;
$display("multifly=%0d",j);
endtask
initial
begin
#10 mult(5,6,result);
$display($time,"total value=%d",result);
end
endmodule
//task examples
module tb();
int result;
task add(int a,b,output int j);
if(a==0||b==0)
begin
$display("its a value");
return ;
$display("hiii");
end
else
begin
j=a*b;
$display("value=%0d",j);
end
endtask
initial
begin
add(0,6,result);
$display("final result=%0d",result);
end
endmodule
//task with input and output arguments
module tb();
int result;
task double(input int a,output int b);
   #5;
    b=a*a;
   $display($time,"multiply=%0d ,%0d",a,b);
endtask
initial
begin
fork
begin
     #1 double(2,result);
end
begin
    #2  double(2,result);
end
join
end
endmodule


//default values
module tb();
task add(int j=0, int k,int data);
//data=j*k;
$display("i=%0b,j=%0b,data=%0b",j,k,data);
endtask
initial
begin
int val=21;
add(1,val,);
#10 add( ,5,7);
read();
end
endmodule

//pass by value
module tb();
int a;
int b;
int c;
function int add(int a,int b,int c);
a=a*a;
$display("inside a function :a=%0d,b=%0d,c=%0d",a,b,c);
endfunction
initial
begin
add(2,3,4);
$display("outside function:a=%0d,b=%0d,c=%0d",a,b,c);
end
endmodule


//pass by reference
module tb();
byte  packet1[1:1000];
function int crc(byte  packet[1:1000]);
crc=0;
      for(int j=1;j<=1000;j++)
       begin
          crc=crc+packet[j];

          $display("location=%0d,value=%0d",j,crc);
       end
endfunction
initial
begin
      int k;
foreach(packet1[i])
begin
packet1[i]=2;
$display("loaction[%0d],value=%0d",i,packet1[i]);
end
      crc(packet1);
//$display("loaction[%0d],value=%0d"=%0p",i,);
end
endmodule 


//automatic task
module tb();
int a,b,c;
task addition(int a,int b=1,int c=1);
a=a*b;
$display("inside module ;a=%0d,b=%0d,c=%0d",a,b,c);
endtask
initial
begin
a=30;
b=40;
c=10;
addition(.a(1),.c(4));
$display("outside function:a=%0d,b=%0d,c=%0d",a,b,c);
end
endmodule

//automatic task it  creates a seperate memory
module tb();
int a;
int b;
int c;
int j;
function automatic add(int b);
c=a*a;
//j++;
b=a*2;
$display($time,"inside function:a=%0d,b=%0d,c=%0d",a,b,c,j);//1//4,8,9//2//4,8,9
endfunction
initial
begin
a=3;
b=4;
begin
#1 add(2);
$display($time,"outside function:a=%0d,b=%0d,c=%0d",a,b,c);//3,8,9
end
begin
#2 add(1);
$display($time,"outside function:a=%0d,b=%0d,c=%0d",a,b,c);//3,8,9
end
end
endmodule

//automatic function
module tb();
        int ma=20;
function  automatic pass_by_value(input int ma);
        ma=ma*2;
         $display("inside a function=%0d",ma);
endfunction
function automatic pass_by_ref(ref int ma);
         ma=2*ma;
          $display("inside a fucion=%0d",ma);
endfunction
initial
    begin
          pass_by_value(ma);
           $display("outside function =%0d",ma);
        pass_by_ref(ma);
         $display("outside function =%0d",ma);

     end
endmodule


        







