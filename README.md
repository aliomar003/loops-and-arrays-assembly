# Loops and Arrays in Assembly Language

## Objective

The objective of this activity was to learn how to implement loops and arrays using NASM Assembly language. The programs were assembled and executed on a Linux platform using GitHub Codespaces. GDB was used to examine registers, variables, loops, and array elements.

---

## Programs

This repository contains the following programs:

1. `counter.asm` – Generates a counter using the EBX register.
2. `fibonacci.asm` – Calculates the final value of the first 10 Fibonacci numbers starting from 0.
3. `largest.asm` – Finds the largest value in an integer array of length 3.

---

## Task 1: Counter Using EBX

The counter program initializes the EBX register to zero using the following instruction:

```nasm
xor ebx, ebx
```

The program then uses a loop to increase EBX until its value reaches 10. The final value is stored in the `result` variable.

### Findings

While debugging the program, EBX began at 0 and increased by one during each iteration. The `CMP` instruction compared EBX with 10. The `JL` instruction repeated the loop while EBX was less than 10. When EBX reached 10, execution left the loop and stored the final value.

**Expected Result**

```text
10
```

---

## Task 2: Fibonacci Sequence

The Fibonacci program begins with the values 0 and 1. Each new value is produced by adding the previous two values.

Sequence:

```text
0, 1, 1, 2, 3, 5, 8, 13, 21, 34, 55
```

The final calculated value is stored in the `result` variable.

**Expected Result**

```text
55
```

---

## Task 3: Largest Array Element

The program defines an integer array containing three values:

```text
25, 80, 42
```

The first element is assumed to be the largest. A loop compares each remaining element with the current largest value. If a larger value is found, it replaces the previous largest value.

The final largest value is stored in the uninitialized variable named `largest`.

**Expected Result**

```text
80
```

---

## Debugging

The programs were tested using GDB.

Useful commands:

```gdb
layout asm
layout regs
break _start
run
stepi
```

Watch the result variable:

```gdb
watch (int) result
```

Watch the largest variable:

```gdb
watch (int) largest
```

Display the array:

```gdb
x/3dw &numbers
```

Verify the largest value:

```gdb
print (int) largest
```

---

## Challenges Encountered

One challenge was managing multiple registers during each program. Each register had to maintain a specific purpose so values were not accidentally overwritten during calculations.

Another challenge was accessing array elements correctly. Since each integer occupies four bytes, the memory pointer had to move forward four bytes after each comparison.

Debugging also required stepping through the program one instruction at a time using GDB. Watching the register values and memory locations made it easier to verify that each loop executed the correct number of times and that the expected results were stored correctly.

---

## Compilation Instructions

### Counter

```bash
nasm -f elf32 -g -F dwarf counter.asm -o counter.o
ld -m elf_i386 counter.o -o counter
./counter
```

### Fibonacci

```bash
nasm -f elf32 -g -F dwarf fibonacci.asm -o fibonacci.o
ld -m elf_i386 fibonacci.o -o fibonacci
./fibonacci
```

### Largest Array Element

```bash
nasm -f elf32 -g -F dwarf largest.asm -o largest.o
ld -m elf_i386 largest.o -o largest
./largest
```

---

# Flowchart

```mermaid
flowchart TD
    A([Start])

    A --> B[Initialize EBX to 0]
    B --> C[Increment EBX]
    C --> D{EBX less than 10?}
    D -- Yes --> C
    D -- No --> E[Store Counter Result]

    E --> F[Initialize Fibonacci Values<br/>EAX = 0, EBX = 1, ECX = 10]
    F --> G[Add Previous Two Numbers]
    G --> H[Update Fibonacci Registers]
    H --> I{More Iterations?}
    I -- Yes --> G
    I -- No --> J[Store Fibonacci Result = 55]

    J --> K[Load First Array Element]
    K --> L[Compare Next Element]
    L --> M{Current Element > Largest?}
    M -- Yes --> N[Update Largest]
    M -- No --> O[Keep Largest]
    N --> P{More Elements?}
    O --> P
    P -- Yes --> L
    P -- No --> Q[Store Largest Value = 80]

    Q --> R([End])
```