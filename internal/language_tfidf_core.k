namespace language_tfidf_core;

import std;
import math;

inline fn smooth_idf(df: i64, total_docs: i64) -> f64 {
    return log(((total_docs + 1) * 1.0) / ((df + 1) * 1.0)) + 1.0;
}
