fn main() {
    let path = std::env::args().nth(1).expect("path");
    let mode = std::env::args().nth(2).unwrap_or_default();
    let bytes = std::fs::read(&path).expect("read");
    let t = std::time::Instant::now();
    let run = move || {
        tracedraw_cdr::set_open_ram(8 << 30);
        tracedraw_cdr::set_open_ram(8u64 << 30);
        match tracedraw_cdr::open_bytes(&bytes, "x") {
            Ok((doc, rep)) => println!("ok pages={} shapes={} skipped={} {:?}", doc.pages.len(), rep.shapes, rep.skipped_objects, t.elapsed()),
            Err(e) => println!("err {e} {:?}", t.elapsed()),
        }
    };
    if mode == "thread" {
        std::thread::Builder::new().stack_size(128 << 20).spawn(run).unwrap().join().unwrap();
    } else {
        run();
    }
}
