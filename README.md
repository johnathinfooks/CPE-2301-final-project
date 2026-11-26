# Instruction Based Calculator with Memory

## Brief

Input an instruction containing two 8 bit unsigned integer operands, `operand_a` and `operand_b` as well as an opcode. Each component is decoded and stored in its corresponding register. Each register is an array of current and past values. For example, `operand_a_reg[0]` is the value to be used in current arithmetic, and `operand_a_reg[1]` is the value of the last arithmetic, and so on. This allows for interesting recursive calculation, such as the Fibbonacci Sequence.

## Instruction Design

Both `operand_a` and `operand_b` are each 8 bits representing unsigned integers. `opcode` is a 4 bit enumeration representing different operations. This sums to a 20 bit instruction.
<br>`MSB [ operand_a | operand_b | opcode ] LSB`

## Opcodes

- NUL
- ADD
- SUB
- MUL

## Modules

### Decoder

The decoder takes a 32 bit instruction, and decodes the opcode, and distributes the operand values to the registers.

### Registers

The registers are arrays 8 deep that hold the zeroth through eighth past values from the instructions.
