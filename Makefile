CC=gcc
CFLAGS=-std=c11 -Wall -Wextra -pedantic -Iinclude
TARGET=tarsau
SRC=src/main.c src/tarsau.c

all: $(TARGET)

$(TARGET): $(SRC) include/tarsau.h
	$(CC) $(CFLAGS) $(SRC) -o $(TARGET)

clean:
	rm -f $(TARGET) *.o *.sau
	rm -rf output extracted tests/output

run-example: $(TARGET)
	./$(TARGET) -b examples/t1.txt examples/t2.txt examples/t3.txt -o examples/demo.sau
	./$(TARGET) -a examples/demo.sau examples/acilanlar

.PHONY: all clean run-example
