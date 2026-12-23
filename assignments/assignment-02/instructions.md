# Assignment N2

## Assignment proposal

A certain system has four input switches (D, C, B and A) and three outputs (X, Y and Z). The switches must be identified by the codes:

| Input switches | Priority encoder<br>X Y Z |
| :---: | :---: |
| Switch sw3 - D | 0 0 1 |
| Switch sw2 - C | 1 1 0 |
| Switch sw1 - B | 0 1 1 |
| Switch sw0 - A | 1 0 1 |

Using Karnaugh maps, design the circuit that shows which switch was activated (the switch code is indicated on a 7-segment display; for example, switch 3 must appear as 3 on the display). The circuit must consider priority when more than one switch is activated.

The priority must follow the order D, C, B and A. For example, when switch D is pressed, regardless of the other switches (suppose switches 3 and 2 are activated together, or even all 4 switches), the circuit must output the code 001, or show the number 3 on the display. If no switch is pressed, the 7-segment display must stay off.

Note that the decoder in this exercise must be designed to meet the requirements discussed. This decoder is different from the BCD or hexadecimal to 7-segment decoder.

## Grading

- The exercise must be presented individually to the professor, at a time to be arranged, by December 7.
- The assignment involves the theoretical development of the circuit solutions, the development of the Verilog code needed to implement and test the circuits, and proof of operation by simulating every block and the final circuit. During the presentation, the professor may evaluate any circuit and/or simulation with the student. The operation must also be proven on the DE10-Lite board and demonstrated to the professor.
- Correct operation on the board and/or the programming procedure will be evaluated.
- From November 16 on, the professor will be in the LSE laboratory during each group's class time, to give access to the development environment and to provide the DE10-Lite board.
