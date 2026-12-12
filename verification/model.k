import std;
import text_utf8 from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 512 { var b: u8[2] = [(i % 256) as! u8, 128]; let n = 1 + i / 256;
        var d = text_utf8::Decoder { .. }; let ok = text_utf8::feed(d, b[..n]) && text_utf8::finish(d);
        let want = if n == 1 { i < 128 } else { i >= 450 && i <= 479 };
        law(i, want, ok, if ok { text_utf8::offset(d) == n } else { !text_utf8::feed(d, "x") }); }
}
