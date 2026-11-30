package shared_pkg;

    localparam int unsigned OPCODE_W = 4;
    localparam int unsigned OPERAND_W = 8;
    localparam int unsigned INSTRUCTION_W = 20;
    localparam int unsigned MEMORY_DEPTH = 8;
    localparam int unsigned CLOCK_PERIOD = 10; // 10 ns

    typedef enum logic [3:0] {
        NUL = 4'b0000,
        ADD = 4'b0001,
        SUB = 4'b0010,
        MUL = 4'b0011
    } opcode_t;
    
    typedef enum logic [2:0] {
        IDLE,
        DECODE,
        STORE_OPERANDS,
        STORE_OPERATOR,
        EXECUTE,
        STORE_RESULT,
        PUSH_BACK
    } top_state_t;

endpackage