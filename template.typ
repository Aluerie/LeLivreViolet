// The look of the book, and the blocks every topic is built from.

#let violet = rgb("#6b3fa0")

// Page setup, title page and table of contents.
#let book(title: "", subtitle: "", body) = {
  set document(title: title)
  set page(paper: "a5", margin: 1.8cm)
  set text(size: 10pt, lang: "en")
  set par(justify: true)
  set heading(numbering: "1.1")
  show heading: set text(fill: violet)
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    it
    v(0.5em)
  }
  show link: set text(fill: violet)
  show ref: set text(fill: violet)

  align(center + horizon)[
    #text(size: 28pt, weight: "bold", fill: violet, title)

    #text(size: 14pt, style: "italic", lang: "fr", subtitle)
  ]
  pagebreak()
  outline()
  set page(numbering: "1")
  body
}

// French text: French hyphenation and quotes, and a non-breaking space
// before ? ! ; : so you can type a normal space there.
#let fr(body) = {
  show regex(" [?!;:]"): it => sym.space.nobreak.narrow + it.text.trim()
  text(lang: "fr", body)
}

// A French example with its English translation.
#let example(french, english) = block(
  inset: (left: 1em),
  spacing: 0.9em,
  breakable: false,
)[
  #text(fill: violet, style: "italic", fr(french)) \
  #text(size: 0.9em, fill: luma(90), english)
]

// Shared shape of the coloured boxes below.
#let callout(label, color, body) = block(
  width: 100%,
  inset: 0.8em,
  stroke: (left: 2pt + color),
  fill: color.lighten(92%),
)[
  #text(weight: "bold", fill: color, label) \
  #body
]

#let exception(body) = callout("Exception", rgb("#b35c00"), body)
#let mistake(body) = callout("Common mistake", rgb("#b3261e"), body)
#let todo(body) = callout("To do", rgb("#00696b"), body)

// Where the topic comes from, e.g. #sources[@mybook[p. 42]]
#let sources(body) = text(size: 0.85em, fill: luma(90))[*Sources:* #body]
