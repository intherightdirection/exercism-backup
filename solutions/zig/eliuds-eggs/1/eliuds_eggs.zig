pub fn eggCount(number: usize) usize {
    var egg_count: usize = 0;
    var shrink: usize = number;
    while (shrink > 0) : (shrink /= 2) {
        egg_count += shrink & 1;
    }
    return egg_count;
}
