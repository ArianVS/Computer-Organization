# Configurable Logic Gate

**Objective**: Design a Verilog module that allows selection between different basic logic operations (AND, OR, XOR, NOT) using switches.

## Behavior Description

### Inputs:

- `SW[1:0]`: Binary inputs A and B
- `SW[3:2]`: Logic operation selector

### Output:

- `LED[0]`: Result of the logic operation

### Operation Selector:

- `00`: AND
- `01`: OR
- `10`: XOR
- `11`: NOT (only uses A, ignores B)
