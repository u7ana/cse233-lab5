# Makefile for CSE233 Lab 5 - Process Management, Linker and Loader
# Usage: make help

CC      = gcc
CFLAGS  = -Wall -Wextra

PROGRAMS = process_creation output_program simple_program

.PHONY: all run run-all shell-demo linker-steps linker-error linker-modify ldd help clean

all: $(PROGRAMS)

# Exercise 1: fork()
process_creation: process_creation.c
	$(CC) $(CFLAGS) process_creation.c -o process_creation

# Exercise 5: compile and link two files together
output_program: file1.c file2.c
	$(CC) $(CFLAGS) file1.c file2.c -o output_program

# Exercise 6: simple program for ldd
simple_program: simple_program.c
	$(CC) $(CFLAGS) simple_program.c -o simple_program

# ---- run targets ----------------------------------------------------------

run: all
	@echo "=== Exercise 1: fork() ==="
	./process_creation
	@echo
	@echo "=== Exercise 5: linker ==="
	./output_program
	@echo
	@echo "=== Exercise 6: loader ==="
	./simple_program
	@echo
	@echo "=== ldd simple_program ==="
	ldd simple_program

run-all: run shell-demo linker-steps linker-error linker-modify

# Exercises 2-4
shell-demo:
	bash exercises_2_to_4.sh

# Exercise 5, in separate steps: compile each file to an object file, then link.
linker-steps:
	@echo "=== Step 1: compile only (no linking) ==="
	$(CC) $(CFLAGS) -c file1.c -o file1.o
	$(CC) $(CFLAGS) -c file2.c -o file2.o
	@echo
	@echo "=== Symbols: file2.o only has an UNDEFINED reference (U) to hello ==="
	nm file2.o
	@echo "=== Symbols: file1.o DEFINES hello (T) ==="
	nm file1.o
	@echo
	@echo "=== Step 2: link the object files into one executable ==="
	$(CC) file1.o file2.o -o output_program
	./output_program

# Linker task: leave out file1.c and see the linker fail
linker-error:
	@echo "=== Linking file2.c without file1.c (expected to fail) ==="
	-$(CC) file2.c -o broken_program
	@echo "(the failure above is the expected result: undefined reference to hello)"

# Linker task: modify one file, recompile and relink
linker-modify:
	@echo "=== Modify file1.c, then rebuild ==="
	cp file1.c file1.c.bak
	sed -i 's/Hello from file1!/Hello from the MODIFIED file1!/' file1.c
	$(CC) $(CFLAGS) file1.c file2.c -o output_program
	./output_program
	mv file1.c.bak file1.c
	@echo "(file1.c restored to its original content)"
	$(CC) $(CFLAGS) file1.c file2.c -o output_program

# Exercise 6
ldd: simple_program
	ldd simple_program

help:
	@echo "make              build all programs"
	@echo "make run          build and run Exercises 1, 5, 6 (+ ldd)"
	@echo "make shell-demo   run Exercises 2-4 (background, kill, STOP/CONT)"
	@echo "make linker-steps compile to .o files, inspect symbols, then link"
	@echo "make linker-error show the linker failing without file1.c"
	@echo "make linker-modify modify file1.c, rebuild, run, restore"
	@echo "make ldd          list shared libraries of simple_program"
	@echo "make run-all      everything above"
	@echo "make clean        remove build output"

clean:
	rm -f $(PROGRAMS) broken_program *.o file1.c.bak
