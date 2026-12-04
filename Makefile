
CC = gcc
CFLAGS = -Wall -Wextra -std=c99 -Iinclude
LDFLAGS = -lm

TARGET = placer
SRC = $(wildcard src/*.c)

.PHONY: all run report clean clean-output

# Compile
all: $(TARGET)

$(TARGET): $(SRC)
	$(CC) $(CFLAGS) $(SRC) $(LDFLAGS) -o $(TARGET)

# Run program
run: all
	mkdir -p output
	./$(TARGET)

# Run and display report
report: run
	@echo ""
	@echo "========== REPORT =========="
	@cat output/report.txt

# Remove executable
clean:
	rm -f $(TARGET)

# Remove generated reports
clean-output:
	rm -f output/report.txt output/placement_result.csv
