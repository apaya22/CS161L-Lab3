Part 1: 
Test1 tests the rtype AND instruction I will list out the rest of the test cases done here:

Test2 tests the rtype or instruction

Test3 tests the rtype add instruction but

Test4 tests the rtype sub instruction

Test5 tests the rtype slt instruction

Test6 tests the rtype nor instruction

Test7 tests the Itype addi  instruction

Test8 tests the Itype lw instruction

Test9 tests the Itype sw instruction

Test10 tests the Itype beq instruction

Part2: 
Both add and addi do addition, but the two instructions are different types, with add being r type and addi being and i type. This comes with differences in their control signals. To begin, the ALUSrC for add, it grabs their sources from two registers so ALUSrc would be zero, while addi uses one immediate val and one register, so ALUSrc is 1. Another difference would be in regdst where add sets regDst to 1 as the result is written into the destination register. Addi writes the result in the register that is set in rt, so then regDst is set to 0. For regWrite, since both write to a register. THeir opcodes are different however, with add being r type so 10 and addi being 00. 

![alt text](image.png)

![alt text](image-1.png)