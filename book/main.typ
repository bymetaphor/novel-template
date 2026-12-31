#import "template.typ": book

#show: book.with(
  title: "Who am I?",
  subtitle: "A Philsophical Inquiry",
  author: "Ramana Maharshi",
  version: "draft",
  repo: "https://github.com/your-name/your-novel",
)

#include "chapters/01-first-chapter.typ"
#include "chapters/02-second-chapter.typ"
