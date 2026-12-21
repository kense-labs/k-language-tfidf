namespace language_tfidf;

import std;
import math;
import .internal.language_tfidf_core;

struct TfidfVal {
    ok:     bool = false,
    rc:     i64  = 0,
    idf:    f64  = 0.0,
    weight: f64  = 0.0,
}

inline fn tfidf_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid tf (>=0) or df not in 1..total_docs";
}

inline fn term_weights(tf: i64, df: i64, total_docs: i64) -> TfidfVal {
    if total_docs < 1 || df < 1 || df > total_docs || tf < 0 {
        return TfidfVal { ok: false, rc: 1, .. };
    }
    let idf = language_tfidf_core::smooth_idf(df, total_docs);
    return TfidfVal { ok: true, rc: 0, idf: idf, weight: (tf * 1.0) * idf };
}
