# 📓 Le Livre Violet

*Le Livre Violet de Grammaire et de Ponctuation* ("The Purple Book of Grammar and Punctuation") is my personal French grammar and punctuation reference, written in [Typst](https://typst.app). It collects into one place the rules, exceptions and cases that are scattered across several books.

Explanations are in English; examples and grammar terms are in French. I'm still learning, so the book grows as I do and may contain mistakes. Boxes marked **To do** haven't been checked yet.

## 🗂️ Layout

| Path | What |
|---|---|
| `main.typ` | The book itself: title and list of chapters |
| `chapters/` | One file per chapter |
| `template.typ` | The look of the book and the blocks topics are built from |
| `sources.yml` | The books and sites it's based on |

## 🔨 Build

In VS Code, install the [Tinymist](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist) extension, then open `main.typ` to preview it or export a PDF.

Or use the [Typst CLI](https://github.com/typst/typst#installation), which writes `main.pdf`:

```powershell
typst compile main.typ
```

## 📜 License

[CC BY 4.0](LICENSE): you can share and adapt the book, as long as you credit Irene Adler ([@Aluerie](https://github.com/Aluerie)).
