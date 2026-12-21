import std;
import text_utf8 from "..";

fn main() {
    let s = "K界"; for i in 0..s.len + 1 { var d = text_utf8::Decoder { .. }; assert(text_utf8::feed(d, s[..i]) && text_utf8::feed(d, s[i..]) && text_utf8::finish(d)); }
    var t = text_utf8::Decoder { .. }; assert(text_utf8::feed(t, s[..3]) && !text_utf8::finish(t) && text_utf8::offset(t) == 1);
    let illegal: u8[3] = [237, 160, 128]; assert(!text_utf8::valid(illegal[..]));
    assert(text_utf8::valid("😀") && !text_utf8::valid("\xf0\x80\x80\x80") && !text_utf8::valid("\xf4\x90\x80\x80"));
    assert(text_utf8::valid("0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef"));
    assert(text_utf8::valid("0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef界"));
    assert(text_utf8::valid("0123456789abcdef界0123456789abcdef0123456789abcdef0123456789abcdef"));
    print("E2E OK");
}
