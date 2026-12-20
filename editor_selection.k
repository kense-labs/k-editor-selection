namespace editor_selection;

import std;
import .internal.editor_selection_core;

struct SelectionResult {
    ok:          bool = false,
    rc:          i64  = 0,
    merged:      bool = false,
    count:       i64  = 0,
    total_chars: i64  = 0,
}

fn selection_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "selection_out_of_document"; }
    return "unknown_error";
}

fn select_range(doc_len: i64, s1: i64, e1: i64, s2: i64, e2: i64) -> SelectionResult {
    if doc_len < 0 || s1 < 0 || e1 < 0 || s2 < 0 || e2 < 0 || s1 > doc_len || e1 > doc_len || s2 > doc_len || e2 > doc_len {
        return SelectionResult { ok: false, rc: 1, .. };
    }
    let a0 = editor_selection_core::min_i64(s1, e1);
    let a1 = editor_selection_core::max_i64(s1, e1);
    let b0 = editor_selection_core::min_i64(s2, e2);
    let b1 = editor_selection_core::max_i64(s2, e2);
    let a_lo = if a0 <= b0 { a0 } else { b0 };
    let a_hi = if a0 <= b0 { a1 } else { b1 };
    let b_lo = if a0 <= b0 { b0 } else { a0 };
    let b_hi = if a0 <= b0 { b1 } else { a1 };
    if b_lo <= a_hi {
        let hi = editor_selection_core::max_i64(a_hi, b_hi);
        return SelectionResult { ok: true, rc: 0, merged: true, count: 1, total_chars: hi - a_lo };
    }
    return SelectionResult { ok: true, rc: 0, merged: false, count: 2, total_chars: (a_hi - a_lo) + (b_hi - b_lo) };
}
