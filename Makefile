CC = clang
CFLAGS = -Wall
ASFLAGS =

PROGRAM = matrix_mult

$(PROGRAM): matrix_mult.s
	$(CC) -o $(PROGRAM) matrix_mult.s

run: $(PROGRAM)
	./$(PROGRAM)

clean:
	rm -f $(PROGRAM) result.txt

.PHONY: run clean
