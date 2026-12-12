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


def check_editions():
    for edition in ("student", "teacher"):
        stem = "lesson-" + edition
        doc = document(stem)
        assert len(doc.pages) == 1, stem
        pdf = compact(doc.pages[0])
        html = (BUILD / (stem + ".html")).read_text("utf-8")
        assert "从图上找一条路" in html and "<svg" in html, stem
        for output in (pdf, html):
            for token in ("确定转折点", "改变两点的高度"):
                assert token in output, (stem, token)
            for token in ("课堂追问", "参考解答", "反射后得到"):
                assert (token in output) == (edition == "teacher"), (stem, token)
            assert ("自检" in output) == (edition == "student"), stem
        assert "作答区" not in pdf
    combined = "".join(map(compact, document("edition-scope").pages))
    html = (BUILD / "edition-scope.html").read_text("utf-8")
    for output in (combined, html):
        assert "错误分支" not in output
        assert "教师提示" in output and "独立练习" in output and "例题解答" in output


def check_reading():
    text = "".join(map(compact, document("reading-labels").pages))
    assert "提前参见定理5.3、引理1.2、注记1、注记2.1、注记2、式(7.1)和图1" in text, text
    assert "再次参见定理5.3和引理1.2" in text and "示意图来源" in text, text
    pages = list(map(compact, document("reading-breaks").pages))
    assert "短题题干" not in pages[0] and "短题题干写出步骤" in pages[1], pages[:2]
    for prefix in ("注记段落", "证明段落"):
        items = [re.findall(prefix + r"(\d+)。", p) for p in pages]
        assert sum(bool(part) for part in items) > 1, prefix
        assert [int(n) for part in items for n in part] == list(range(80)), items
    assert any("证明证明段落0" in p for p in pages)
    assert "<svg" in (BUILD / "reading-main.html").read_text("utf-8")
    example = document("reading-main")
    assert len(example.pages) == 1
    assert "式(3.7)与注记3.4.1" in compact(example.pages[0])
    typography = spans(document("typography").pages[0])
    assert any("脚注字号" in s and size == 8.5 for s, _, size in typography), typography


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O to enable PDF assertions.")
    check_references()
    check_table()
    check_layout()
    check_editions()
    check_reading()
    print("PDF content and layout checks passed.")
