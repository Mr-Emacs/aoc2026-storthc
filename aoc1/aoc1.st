#import "Io";
#import "Logger";
#import "Array";

pub fn main(args: []string) -> i32 {
    if args.len < 2 {
        eprintln("usage: {} <input>", args[0]);
        return 1;
    }
    content, ok := fs.read(args[1]);
    if !ok then return 1;

    xs : [..]i64;
    defer array_reset(&xs);
    cs : [3]i64;
    vs : [3]i64;
    cl : [3]i64 = {
        1000000000000, 1000000000000, 1000000000000
    };
    vl : [3]i64;

    top := fn(c: i64, v: i64) |&cs, &vs| {   
        for k: 0..3 {
            if c > cs[k] {
                tc := cs[k];
                tv := vs[k];
                cs[k] = c;
                vs[k] = v;
                c = tc;
                v = tv;
            }
        }
    };
    bot := fn(c: i64, v: i64) |&cl, &vl| {  
        for k: 0..3 {
            if c < cl[k] {
                tc := cl[k];
                tv := vl[k];
                cl[k] = c;
                vl[k] = v;
                c = tc;
                v = tv;
            }
        }
    };

    cur : i64 = 0;
    in_num := false;
    for ch: content.to_string() {
        if ch >= '0' and ch <= '9' {
            cur = cur * 10 + (cast(i64) ch - 48);
            in_num = true;
        }
        else if in_num {
            array_add(&xs, cur);
            cur = 0;
            in_num = false;
        }
    }
    if in_num then array_add(&xs, cur);

    n := xs.count;
    gap := n / 2;
    while gap > 0 {                        
        for i: gap..n {
            t := xs.items[i];
            j := i;
            while j >= gap and xs.items[j - gap] > t {
                xs.items[j] = xs.items[j - gap];
                j -= gap;
            }
            xs.items[j] = t;
        }
        gap /= 2;
    }

    i : i64 = 0;
    while i < n {                         
        j := i;
        while j < n and xs.items[j] == xs.items[i] {
            j += 1;
        }
        top(j - i, xs.items[i]);
        bot(j - i, xs.items[i]);
        i = j;
    }
    println("part 1: {}", vs[0] * vs[1] * vs[2]);
    println("part 2: {}", vl[0] * vl[1] * vl[2]);
    return 0;
}
