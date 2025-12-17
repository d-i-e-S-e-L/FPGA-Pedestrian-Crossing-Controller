module top(
  input wire I_CLK,
  input wire I_RST,
  input wire PButton,
  input wire RDetect,

  output wire PGreen,
  output wire PRed,
  output wire RGreen,
  output wire RYellow,
  output wire RRed
);


// Timing parameters
parameter CAR_GREEN_TIME = 5;	//meant to run in a simulation hence low values
parameter PED_WAIT_TIME  = 4;
parameter PED_GREEN_TIME = 5;
parameter YELLOW_BLINK 	 = 2;

reg [28:0] counter;


// FSM state definitions
typedef enum reg [1:0] {
    IDLE 		= 2'b00,
    CAR_GREEN 	= 2'b01,
    PED_WAIT 	= 2'b10,
    PED_GREEN 	= 2'b11
} state_t;

state_t state, next_state;

// Output registers
reg r_red, r_yellow, r_green;
reg ped_green;

// State sequencer
always @(posedge I_CLK or posedge I_RST) begin
    if (I_RST) begin
        state <= IDLE;
        counter <= 0;
    end else begin
        state <= next_state;
        if (state != next_state)
            counter <= 0;         // Reset counter on state transition
        else
            counter <= counter + 1;
    end
end

// FSM Next state logic
always @(posedge I_CLK) begin
    next_state = state;	// Default: Hold State
    
    case (state)
        IDLE: begin
            if (RDetect)
                next_state = CAR_GREEN;
            else if (PButton)
                next_state = PED_WAIT;
        end

        CAR_GREEN: begin
            if (counter[CAR_GREEN_TIME])  // Transition after timer bit goes high
                next_state = IDLE;
        end
                                                                                   
        PED_WAIT: begin
            if (counter[PED_WAIT_TIME]) 
                next_state = PED_GREEN;
        end

        PED_GREEN: begin
            if (counter[PED_GREEN_TIME])
                next_state = IDLE;
        end
    endcase
end

// Output logic
always @(posedge I_CLK) begin
	// Defaults
	r_red     = 0;
    r_yellow  = 0;
    r_green   = 0;
    ped_green = 0;

    case (state)
        IDLE: begin
			// IDLE mode: red lights off, yellow blinks
            r_red     	= 0;
			r_yellow 	= counter[YELLOW_BLINK];
			r_green   	= 0;
    		ped_green 	= 0;
        end

        CAR_GREEN: begin
            r_red		= 0;
			r_yellow	= 0;
			r_green 	= 1;
			ped_green 	= 0;
        end

        PED_WAIT: begin
			// Safety State: all red before pedestrians walk
            r_red 		= 1;
			r_yellow 	= 0;
			r_green 	= 0;
			ped_green 	= 0;
        end

        PED_GREEN: begin
            ped_green 	= 1;
			r_red 		= 1;
			r_yellow 	= 0;
			r_green 	= 0;
        end
    endcase
end

// Port assignments
assign RRed    = r_red;
assign RYellow = r_yellow;
assign RGreen  = r_green;
assign PGreen  = ped_green;
assign PRed    = ~ped_green;

endmodule
