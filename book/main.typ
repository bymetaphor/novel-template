#import "template.typ": book

#show: book.with(
  title: "Your Novel",
  subtitle: "A Novel",
  author: "Your Name",
  version: "draft",
  repo: "https://github.com/your-name/your-novel",
)

#include "chapters/01-first-chapter.typ"
#include "chapters/02-second-chapter.typ"
