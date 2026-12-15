package main

import "core:fmt"

main :: proc() {
	i: int = 7
	f := f64(i) / 2     // 3.5: 2 получает тип f64
	g := cast(f64)i     // 7: явное преобразование
	d := 9.99
	n := int(d)         // 9: дробная часть отбрасывается

	literal: int = 1.0  // 1.0 представимо как int
	// h: f64 = i       // ошибка: i уже имеет тип int
	// b: u8 = 256      // ошибка: 256 вне диапазона u8

	bits := transmute(u32)f32(1.0)  // те же биты
	fmt.println(f, g, n, literal, bits) // 3.5 7 9 1 1065353216
}
