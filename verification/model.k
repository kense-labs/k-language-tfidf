import std;
import language_tfidf from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for df in 0..5 {
        for tf in -1..3 {
            let res = language_tfidf::term_weights(tf, df, 3);
            let expected = df >= 1 && df <= 3 && tf >= 0;
            let post = if expected {
                res.rc == 0 && res.idf >= 1.0 - 1.0e-12 && res.weight >= 0.0
            } else {
                res.rc == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
