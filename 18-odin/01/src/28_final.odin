package main

import "core:fmt"
import "core:os"
import "core:strconv"
import "core:strings"

main :: proc() {
	os.exit(run())
}

run :: proc() -> int {
	data, err := os.read_entire_file(
		"numbers.txt", context.allocator)
	if err != nil {
		fmt.eprintln("cannot read numbers.txt:",
			os.error_string(err))
		return 1
	}
	defer delete(data)

	sum: i128
	count, passed := 0, 0
	text := string(data)
	for line in strings.split_lines_iterator(&text) {
		n := parse_number(
			strings.trim_space(line)) or_continue
		sum += i128(n)
		count += 1
		if n >= 60 do passed += 1
	}
	if count == 0 {
		fmt.eprintln("numbers.txt: no valid numbers")
		return 1
	}
	average := f64(sum) / f64(count)
	report := fmt.tprintf(
		"Average: %.2f\nPassed: %d of %d\n",
		average, passed, count)
	err = os.write_entire_file(
		"result.txt", report)
	if err != nil {
		fmt.eprintln("cannot write result.txt:",
			os.error_string(err))
		return 1
	}
	return 0
}

// Одна строка содержит десятичное целое со знаком или без него.
parse_number :: proc(line: string) -> (i64, bool) {
	if len(line) == 0 do return 0, false
	digits := line
	negative := line[0] == '-'
	if negative || line[0] == '+' do digits = line[1:]
	if len(digits) == 0 do return 0, false
	digits = strings.trim_left(digits, "0")
	if len(digits) == 0 do return 0, true
	if len(digits) > 19 || strings.contains_any(digits, "+-_") {
		return 0, false
	}

	value, ok := strconv.parse_i128_of_base(digits, 10)
	if !ok do return 0, false
	if negative do value = -value
	if value < -(1 << 63) || value >= (1 << 63) do return 0, false
	return i64(value), true
}
