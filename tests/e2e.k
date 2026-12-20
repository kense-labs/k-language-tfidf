import std;
import math;
import language_tfidf from "..";

fn main() {
    let rare = language_tfidf::term_weights(2, 1, 10);
    let common = language_tfidf::term_weights(2, 10, 10);
    assert(rare.ok && common.ok && rare.weight > common.weight && abs(common.idf - 1.0) < 1.0e-12);

    let bad = language_tfidf::term_weights(1, 11, 10);
    assert(!bad.ok && bad.rc == 1);
    assert(language_tfidf::tfidf_diagnostic(bad.rc) == "invalid tf (>=0) or df not in 1..total_docs");
    print("E2E OK");
}
