"""Validate the compiled PDFs after test.ps1 or test.sh (requires pypdf)."""
import re
from pathlib import Path

from pypdf import PdfReader


BUILD = Path(__file__).resolve().parents[1] / "build"


def document(stem):
    return PdfReader(BUILD / f"{stem}.pdf")


def compact(page):
    return "".join(page.extract_text().split())


def spans(page):
    result = []

    def visit(text, cm, tm, font, size):
        if text.strip():
            result.append((text.strip(), (font or {}).get("/BaseFont", ""), size))

    page.extract_text(visitor_text=visit)
    return result


def check_references():
    doc = document("references")
    text = "".join(map(compact, doc.pages))
    assert "提前参见引理2.1和定理A.1" in text, text
    assert "再次参见引理2.1和定义1.1" in text, text
    assert "附录参见定理A.1" in text, text
    assert doc.metadata.author == "示例作者", doc.metadata
    assert doc.metadata["/Keywords"] == "分类, 文献", doc.metadata


def check_table():
    pages = list(map(compact, document("long-table").pages))
    rows = [re.findall(r"R(\d+)Z", text) for text in pages]
    assert [int(n) for page in rows for n in page] == list(range(1, 90)), rows
    # All 89 rows can be extracted even when the figure is piled up at the bottom.
    assert len(rows) >= 3 and all(0 < len(row) < 45 for row in rows), rows
    assert all("标号内容" in page for page in pages)
    assert "表尾注释表1数据清单参见表1" in pages[-1], pages[-1]


def check_layout():
    pages = document("handout-layout").pages
    first = spans(pages[0])
    assert compact(pages[0]).startswith("写作练习跨学科阅读"), first
    assert any("跨学科" in s and size == 23 for s, _, size in first), first
    assert any("进阶" in s and size == 14 for s, _, size in first), first
    assert any("注记标题这一行与标题同页" in compact(page) for page in pages)
    for profile in ("paper", "working-paper", "book", "handout", "manual"):
        doc = document(f"density-{profile}-default")
        fonts = {s: font for page in doc.pages for s, font, _ in spans(page)}
        for label in ("甲", "常数"):
            assert "NotoSerifSC" in fonts.get(label, ""), (profile, label, fonts.get(label))
    # The only stroked paths on these otherwise identical pages are underlines.
    pages = document("link-style").pages
    assert len(pages) == 2 and all("链接样式" not in compact(page) for page in pages)
    strokes = [any(op == b"S" for _, op in p.get_contents().operations) for p in pages]
    assert strokes == [True, False], strokes


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O to enable PDF assertions.")
    check_references()
    check_table()
    check_layout()
    print("PDF content and layout checks passed.")
