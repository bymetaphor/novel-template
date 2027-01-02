#import "template.typ": book

#show: book.with(
  title: "Your Novel",
  subtitle: "A Novel",
  author: "Your Name",
  version: "draft",
  cover: (
    image: none,      // e.g. "assets/cover.jpg"
    layout: "below",  // "below" the title, or "full" page
    width: 100%,      // size of a "below" image
    opacity: 100%,    // lower fades into the page
    ink: none,        // title page text colour, e.g. white
  ),
  repo: "https://github.com/your-name/your-novel",
)

#include "chapters/01-first-chapter.typ"
#include "chapters/02-second-chapter.typ"
