CC = clang
CFLAGS = -Wall
ASFLAGS =

PROGRAM = matrix_mult

# Build the ARM64 assembly version (works perfectly on macOS ARM64)
$(PROGRAM): matrix_mult.s
	$(CC) -o $(PROGRAM) matrix_mult.s

run: $(PROGRAM)
	./$(PROGRAM)

clean:
	rm -f $(PROGRAM) result.txt

.PHONY: run clean
