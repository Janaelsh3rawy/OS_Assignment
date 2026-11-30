CC     = gcc
CFLAGS = -Wall -Wextra

all: process_creation output_program simple_program

process_creation: process_creation.c
	$(CC) $(CFLAGS) process_creation.c -o process_creation

# Exercise 5: two source files compiled and then linked together
output_program: file1.c file2.c
	$(CC) $(CFLAGS) file1.c file2.c -o output_program

simple_program: simple_program.c
	$(CC) $(CFLAGS) simple_program.c -o simple_program

run: all
	@echo "== Exercise 1: fork() =="
	./process_creation
	@echo "== Exercise 5: linker =="
	./output_program
	@echo "== Exercise 6: loader =="
	./simple_program
	ldd simple_program

# Exercises 2-4
processes:
	./background_demo.sh

# Exercise 5 extra: show the separate compile and link steps
linker-steps:
	$(CC) -c file1.c -o file1.o
	$(CC) -c file2.c -o file2.o
	$(CC) file1.o file2.o -o output_program
	./output_program

clean:
	rm -f process_creation output_program simple_program *.o

.PHONY: all run processes linker-steps clean
