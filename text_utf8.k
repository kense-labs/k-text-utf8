namespace text_utf8;

import std;

struct Decoder { seen: i64 = 0, start: i64 = 0, left: i64 = 0, low: u8 = 128, high: u8 = 191, failed: bool = false }
simd fn ascii_prefix(s: const u8[:]) -> i64 {
    var i = 0;
    while i + 64 <= s.len {
        let lo = i; let hi = lo + 64;
        var acc: u8 = 0;
        if lo >= 0 && lo <= hi && hi <= s.len {
            let blk = s[lo..hi];
            for j in blk.len { acc |= blk[j]; }
        }
        if (acc & 128) != 0 { break; }
        i = hi;
    }
    while i + 16 <= s.len {
        let lo = i; let hi = lo + 16;
        var acc: u8 = 0;
        if lo >= 0 && lo <= hi && hi <= s.len {
            let blk = s[lo..hi];
            for j in blk.len { acc |= blk[j]; }
        }
        if (acc & 128) != 0 { break; }
        i = hi;
    }
    return i;
}
inline fn offset(d: Decoder&) -> i64 { return if d.failed || d.left > 0 { d.start } else { d.seen }; }
inline fn feed(d: Decoder&, s: const u8[:]) -> bool {
    if d.failed { return false; }
    var pos = 0;
    if d.left == 0 && s.len >= 16 {
        pos = ascii_prefix(s);
        d.seen += pos;
    }
    let p0 = pos;
    if p0 >= 0 && p0 <= s.len {
        for c in s[p0..] {
            if d.left == 0 {
                d.start = d.seen;
                if c <= 127 {}
                    else if c >= 194 && c <= 223 { d.left = 1; }
                    else if c >= 224 && c <= 239 { d.left = 2; if c == 224 { d.low = 160; } if c == 237 { d.high = 159; } }
                    else if c >= 240 && c <= 244 { d.left = 3; if c == 240 { d.low = 144; } if c == 244 { d.high = 143; } }
                    else { d.failed = true; return false; }
            } else {
                if c < d.low || c > d.high { d.failed = true; return false; }
                d.left -= 1; d.low = 128; d.high = 191;
            }
            d.seen += 1;
        }
    }
    return true;
}
inline fn finish(d: Decoder&) -> bool { if d.left != 0 { d.failed = true; } return !d.failed; }
inline fn valid(s: const u8[:]) -> bool { var d = Decoder { .. }; return feed(d, s) && finish(d); }
