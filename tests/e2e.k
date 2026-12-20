import std;
import editor_selection from "..";

fn main() {
    let r = editor_selection::select_range(20, 2, 8, 6, 12);
    assert(r.ok && r.merged && r.count == 1 && r.total_chars == 10);

    let oob = editor_selection::select_range(10, 0, 12, 1, 2);
    assert(!oob.ok && oob.rc == 1);
    assert(editor_selection::selection_diagnostic(oob.rc) == "selection_out_of_document");

    let sep = editor_selection::select_range(20, 2, 5, 10, 14);
    assert(sep.ok && !sep.merged && sep.count == 2 && sep.total_chars == 7);
    assert(editor_selection::selection_diagnostic(0) == "ok");
    assert(editor_selection::selection_diagnostic(1) == "selection_out_of_document");
    assert(editor_selection::selection_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
