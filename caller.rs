#![no_main]

extern "C" {
    pub fn sum(a: i32, b: i32) -> i32;
}

fn main() {
    for x in 0..=3 {
        for y in 0..=3 {
            println!("sum({x}, {y}): {}", unsafe { sum(x, y) });
        }
    }
}

#[unsafe(no_mangle)]
fn _start() {
    main();

    std::process::exit(0);
}
