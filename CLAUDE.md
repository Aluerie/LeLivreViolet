# 📓 Le Livre Violet

My own French grammar and punctuation reference, written in Typst. It collects into one place the rules, exceptions and cases that are scattered across several books. It grows as I learn; it is not a textbook to finish.

## ✍️ Writing

- Explanations are in English. Examples and grammar terms (*subjonctif*, *COD*) are in French.
- Organise by topic, not by source book.
- Each topic has the same shape: rule, examples, exceptions, common mistakes, sources. Skip parts that don't apply.
- Build topics from the blocks in `template.typ`. Wrap French text in `#fr[...]`; `#example` already does it.
- Sources live in `sources.yml` and are cited with a page, e.g. `#sources[@mybook[p. 42]]`. Never invent a source or page number.
- When books disagree, say so in the topic and cite both.

## 🤝 Claude's role

- Writing a topic is how I study it, so don't write topics for me unless I ask. Correct my French, point out missing cases and wrong rules, and ask questions instead.
- If I ask you to draft a topic, mark it with `#todo[...]` until I've checked it against a book.
- Say when you're unsure about a rule.

## 🩺 Habits to check

1. **Write on demand.** Topics come from something I studied, got wrong, or saw books disagree on, not from working through a table of contents.
2. **My own words.** No copied or closely paraphrased chapters.
3. **Content over layout.** Most work goes into `chapters/`, not `template.typ`.
4. **Sourced.** Finished topics cite at least one source, and `#todo` boxes don't pile up.
5. **Practice comes first.** The book supports reading, listening, speaking and exercises; it doesn't replace them.

When I ask how I'm doing, check all five: use `git log --stat` and the chapters for 1 to 4, and ask me about 5. Give specific examples, including what's going well.

Otherwise, check in on your own only when a habit is clearly slipping, such as several layout-only commits in a row. Keep it to one or two sentences at the end of a reply, at most once per conversation, then do what I asked.

## 🔨 Build

Tinymist (the VS Code extension) previews and exports `main.typ`. The `typst` CLI may not be installed; if so, use the `tinymist.exe` in the extension's `out` folder: `tinymist compile main.typ`. Compile after changing any `.typ` file. PDFs are not committed.
