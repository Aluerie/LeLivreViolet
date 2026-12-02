#import "template.typ": book

#show: book.with(
  title: "Le Livre Violet",
  subtitle: "de Grammaire et de Ponctuation",
)

// One file per chapter. Add a chapter when its first topic needs it.
#include "chapters/pronouns.typ"

// Add your books to sources.yml, then uncomment this line.
// #bibliography("sources.yml", title: "Sources", full: true)
