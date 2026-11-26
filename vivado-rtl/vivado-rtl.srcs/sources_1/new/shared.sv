package shared_pkg;

    localparam int unsigned OPCODE_W = 4;
    localparam int unsigned OPERAND_W = 8;
    localparam int unsigned INSTRUCTION_W = 32;
    localparam int unsigned MEMORY_DEPTH = 8;
    localparam int unsigned CLOCK_PERIOD = 10; // 10 ns

    typedef enum logic [3:0] {
        NUL = 4'b0000,
        ADD = 4'b0001,
        SUB = 4'b0010,
        MUL = 4'b0011
    } opcode_t;
    
    typedef enum logic [1:0] {
        IDLE    = 2'b00,
        FETCH   = 2'b01,
        DECODE  = 2'b10,
        EXECUTE = 2'b11
    } top_state_t;

endpackage