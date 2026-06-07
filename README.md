*This activity has been created as part of the 42 curriculum by basaad.*

# ft_printf

> A custom implementation of the standard C `printf()` function.

---

# Overview

`ft_printf` is a foundational systems programming project from the 42 curriculum.  
The goal of this project is to recreate the behavior of the standard `printf()` function from libc while learning how variadic functions work internally in C.

This project introduces several important low-level programming concepts, including:

- Variadic arguments
- Formatted output parsing
- Base conversion
- Recursive number printing
- Memory-safe output handling
- Modular code architecture

The project focuses on reproducing the core behavior of `printf()` while building a clean, extensible, and reusable implementation.

---

# Project Goals

The main objectives of this project are:

- Understand how variadic functions work in C
- Learn to use `va_list`, `va_start`, `va_arg`, and `va_end`
- Recreate formatted output behavior
- Improve parsing and dispatching logic
- Build modular and maintainable C code
- Strengthen understanding of data representation
- Practice low-level output management using `write()`

---

# Function Prototype

```c
int ft_printf(const char *format, ...);
```

Like the original `printf()`, the function:
- prints formatted output to the standard output
- accepts a variable number of arguments
- returns the total number of printed characters

---

# Supported Conversions

The implementation handles the following format specifiers:

| Specifier | Description |
|-----------|-------------|
| `%c` | Prints a single character |
| `%s` | Prints a string |
| `%p` | Prints a pointer address in hexadecimal |
| `%d` | Prints a signed decimal integer |
| `%i` | Prints an integer in base 10 |
| `%u` | Prints an unsigned integer |
| `%x` | Prints a hexadecimal number in lowercase |
| `%X` | Prints a hexadecimal number in uppercase |
| `%%` | Prints a percent sign |

---

# How ft_printf Works

The program scans the format string character by character.

## 1. Regular Characters

If the current character is not `%`, it is written directly to the output.

Example:

```c
ft_printf("Hello");
```

prints:

```bash
Hello
```

---

## 2. Format Specifiers

When `%` is encountered, the next character determines the conversion type.

Example:

```c
ft_printf("Value: %d", 42);
```

The parser:
- detects `%`
- reads `d`
- extracts the next argument from the variadic list
- converts it into text
- prints it

---

# Variadic Functions

One of the most important concepts in this project is variadic functions.

A variadic function accepts an unknown number of arguments.

`ft_printf` uses:

```c
va_list
va_start
va_arg
va_end
```

These macros allow sequential access to the additional arguments passed to the function.

Example:

```c
va_list args;
va_start(args, format);
value = va_arg(args, int);
va_end(args);
```

This mechanism is the foundation of how `printf()` works internally.

---

# Project Architecture

The project is divided into multiple small modules to improve readability and maintainability.

## Example Structure

```bash
ft_printf/
├── Makefile
├── ft_printf.h
├── ft_printf.c
├── ft_dispatcher.c
├── ft_print_char.c
├── ft_print_str.c
├── ft_print_nbr.c
├── ft_print_hex.c
├── ft_print_ptr.c
└── libft/
```

---

# Core Components

## ft_printf.c

The main parsing engine.

Responsibilities:
- iterate through the format string
- detect format specifiers
- initialize variadic arguments
- count printed characters

---

## Dispatcher

The dispatcher decides which printing function should be called depending on the conversion type.

Example:

```text
%d → print integer
%x → print hexadecimal
%s → print string
```

This modular design makes the project easier to extend and debug.

---

## Printing Functions

Each conversion type is handled independently.

Examples:
- character printing
- string printing
- decimal conversion
- hexadecimal conversion
- pointer formatting

This separation improves code organization and maintainability.

---

# Number Conversion Logic

One of the key challenges in this project is converting numbers into strings manually.

## Decimal Conversion

Integers are recursively divided by 10 until individual digits can be printed.

Example:

```text
1234
↓
1 2 3 4
```

---

## Hexadecimal Conversion

Hexadecimal printing converts numbers using base 16.

Example:

```text
255 → ff
255 → FF
```

depending on lowercase or uppercase formatting.

---

# Pointer Formatting

Pointers are printed in hexadecimal form with the `0x` prefix.

Example:

```c
ft_printf("%p", ptr);
```

Output:

```bash
0x7ffeefbff5c8
```

This introduces low-level memory address representation concepts.

---

# Character Counting

The real `printf()` returns the total number of printed characters.

Example:

```c
int len = ft_printf("Hello");
```

`len` becomes:

```c
5
```

To reproduce this behavior, every print function contributes to a global printed character count.

---

# Compilation

## Build the library

```bash
make
```

This generates:

```bash
libftprintf.a
```

---

## Clean object files

```bash
make clean
```

---

## Remove all generated files

```bash
make fclean
```

---

## Rebuild the project

```bash
make re
```

---

# Usage

Include the header:

```c
#include "ft_printf.h"
```

Compile your project with:

```bash
cc main.c libftprintf.a -o program
```

---

# Example

```c
#include "ft_printf.h"

int main(void)
{
    ft_printf("Hello %s!\n", "42");
    ft_printf("Number: %d\n", 42);
    ft_printf("Hex: %x\n", 255);
}
```

Output:

```bash
Hello 42!
Number: 42
Hex: ff
```

---

# Allowed Functions

According to the project subject, the following functions/macros are allowed:

- `malloc`
- `free`
- `write`
- `va_start`
- `va_arg`
- `va_copy`
- `va_end`

---

# Technical Concepts Learned

This project significantly improved understanding of:

## Variadic Arguments

Understanding how functions can process dynamic numbers of arguments at runtime.

---

## Parsing Systems

Learning how formatted strings are analyzed and interpreted.

---

## Base Conversion

Implementing manual decimal and hexadecimal conversion algorithms.

---

## Modular Design

Separating responsibilities into independent components.

---

## Low-Level Output

Using the `write()` system call directly instead of higher-level standard library functions.

---

# Challenges

Some of the main challenges in this project include:

- handling multiple conversion types cleanly
- reproducing original `printf()` behavior
- managing recursive number printing
- printing NULL strings safely
- handling edge cases correctly
- keeping accurate printed character counts
- designing extensible dispatcher logic

---

# Compilation Rules

The project follows the strict 42 coding standards:

- Language: C
- Flags:
  ```bash
  -Wall -Wextra -Werror
  ```
- No memory leaks
- Norm compliant
- No forbidden functions
- Static library compilation using `ar`

---

# Resources

## Documentation

- C Standard Library documentation
- Linux man pages
- Variadic arguments documentation
- `printf()` behavior references

Useful references:
- https://man7.org/linux/man-pages/man3/printf.3.html
- https://man7.org/linux/man-pages/man3/stdarg.3.html

---

# AI Usage

AI tools were used as learning support for:
- improving documentation structure
- understanding variadic function concepts
- refining README formatting
- reviewing technical explanations

All implementation logic, debugging, testing, and coding decisions were completed manually as part of the learning process.

---

# What I Learned

Through this project, I gained a much deeper understanding of:

- how formatted output systems work internally
- variadic function mechanisms in C
- manual number conversion algorithms
- parser and dispatcher architecture
- low-level systems programming
- modular software design
- debugging complex edge cases

`ft_printf` became one of the most important foundational projects for understanding how real system-level libraries operate internally.
