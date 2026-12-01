#import "Logger";
#import "Array";
#import "Iterators";
#import "Io";
#import "Hash_Table";


fn solution(ids: [..]i64) {
    f : Table(i64, i64);
    for id: ids { *f.entry(id, 0) += 1; }

    entries := f.to_array();
    by_count := sort_with(entries, fn(a: Entry(i64, i64), b: Entry(i64, i64)) -> bool { return a.value > b.value; });
    sorted := map(by_count, fn(e: Entry(i64, i64)) -> i64 { return e.key; });
    top := take(sorted, 3);
    flipped := rev(sorted);
    bottom := take(flipped, 3);
    println("part 1: {}", product(top));
    println("part 2: {}", product(bottom));
}

pub fn main(args: []string) -> i32 {
    input, ok := read_input(args);
    if !ok then return 1;
    lines := split(input, '\n');
    ids := filter_map(lines, parse_int);
    solution(ids);
    return 0;
}
