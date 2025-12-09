package main

import c "core:c/libc"
import "core:fmt"
import g "core:math/linalg/glsl"
import "core:strings"

ARBITRARY_SCALER :: 60

// 16:9 aspect ration
WIDTH :: 16 * ARBITRARY_SCALER
HEIGHT :: 9 * ARBITRARY_SCALER

main :: proc() {
	fmt.println("Sans Graphics API")
	fmt.println("-----------------")

	sb := strings.builder_make(0, 256)

	for i in 0 ..< 60 {
		fmt.sbprintf(&sb, "output/output-%02d.ppm", i)
		output_path := strings.to_cstring(&sb)
		defer strings.builder_reset(&sb)

		f := c.fopen(output_path, "wb")
		defer c.fclose(f)

		c.fprintf(f, "P6\n")
		c.fprintf(f, "%d %d\n", WIDTH, HEIGHT)
		c.fprintf(f, "255\n")

		r := g.vec2{f32(WIDTH), f32(HEIGHT)}
		t := f32(i) / 60

		for y in 0 ..< HEIGHT {
			for x in 0 ..< WIDTH {
				o: g.vec4
				FC := g.vec2{f32(x), f32(HEIGHT - y - 1)}
				p := (FC.xy * 2.0 - r) / r.y
				l, i: g.vec2
				l += 4.0 - 4.0 * g.abs(0.7 - g.dot(p, p))
				v := p * l
				for i.y < 8.0 {
					i.y += 1.0
					v += g.cos(v.yx * i.y + i + t) / i.y + 0.7
					o += (g.sin(v.xyyx) + 1.0) * g.abs(v.x - v.y)
				}
				o = g.tanh(f32(5.0) * g.exp(l.x - 4.0 - p.y * g.vec4{-1, 1, 2, 0}) / o)
				c.fputc(i32(o.x * 255), f)
				c.fputc(i32(o.y * 255), f)
				c.fputc(i32(o.z * 255), f)
			}
		}

		fmt.printfln("Generated %s", output_path)
	}
}
