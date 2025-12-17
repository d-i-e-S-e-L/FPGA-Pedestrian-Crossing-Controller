module mytestbenchmodule();
	
reg CLK;
initial CLK  <= 0;
always #50  CLK <= ~CLK;

wire roadYellow;
wire roadRed;
wire roadGreen;
wire pedestrianGreen;
wire pedestrianRed;
reg pedestrianButton;
reg roadDetect;
	
reg RST;
initial begin
	RST <= 0;
	pedestrianButton <= 0;
	roadDetect <= 0;
	#100;
	RST <= 1;
	#400;
	RST <= 0;
end



initial begin
	#1000;
	RST <= 1;
	#50;
	RST <= 0;
	#50;
	pedestrianButton <= 1;
	#200;
	pedestrianButton <= 0;
	#5500;
	roadDetect 		<= 1;
	#200;
	roadDetect 		<= 0;
	#5500;
	pedestrianButton <= 1;
	#200;
	pedestrianButton <= 0;
end	  

top test
( 
.I_CLK(CLK),
.I_nRST(RST),

.PButton(pedestrianButton), 
.RDetect(roadDetect),
 
.PGreen(pedestrianGreen),
.PRed(pedestrianRed),
.RGreen(roadGreen),
.RYellow(roadYellow),
.RRed(roadRed)
);				  

endmodule
