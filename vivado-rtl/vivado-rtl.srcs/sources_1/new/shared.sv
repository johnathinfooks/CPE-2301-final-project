package shared_pkg;

    typedef enum logic [3:0] {
        NUL = 4'b0000,
        ADD = 4'b0001,
        SUB = 4'b0010,
        MUL = 4'b0011
    } opcode_t;

    typedef struct { 
        opcode_t    opcode;
        logic [7:0] num1;
        logic [7:0] num2;
    } instr_t;

endpackage