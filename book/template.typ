// The website. style.css decides how it looks.
#let web(info, body) = {
  let tag(name, body, ..attrs) = html.elem(name, attrs: attrs.named(), body)
  let download = tag("a", href: "book.pdf", download: "", "Download PDF")

  show heading: it => tag("h2", {
    tag("small", [Chapter #counter(heading).display()])
    it.body
  })

  tag("style", read("style.css"))
  tag("header", {
    tag("h1", info.title)
    tag("p", info.subtitle)
    tag("p", class: "author", info.author)
    download
  })
  outline(title: none)
  tag("main", body)
  tag("footer", {
    tag("a", href: info.repo + "/releases", [Version #info.version])
    download
    tag("a", href: info.repo, "Edit on GitHub")
  })
}

// The PDF.
#let pdf(info, body) = {
  let caps(body) = text(size: 9pt, tracking: 0.14em, upper(body))

  set page(width: 5.5in, height: 8.5in, margin: 0.8in)
  set text(size: 11pt)
  set par(justify: true, leading: 0.68em, spacing: 0.68em, first-line-indent: 1.4em)

  // Title page
  align(center, {
    v(1.6in)
    text(size: 30pt, info.title)
    v(0.5em)
    line(length: 1.2in, stroke: 0.5pt)
    v(0.5em)
    caps(info.subtitle)
    v(1fr)
    caps(info.author)
    v(0.6em)
    text(size: 9pt)[Version #info.version]
  })
  pagebreak()

  // Contents
  v(0.9in)
  align(center, caps[Contents])
  v(2em)
  show outline.entry: set block(below: 1.1em)
  outline(title: none)

  // Chapters
  show heading: it => {
    pagebreak(weak: true)
    v(0.9in)
    set text(weight: "regular")
    block(width: 100%, below: 2.6em, align(center, {
      caps[Chapter #counter(heading).display()]
      v(0.2em)
      text(size: 21pt, it.body)
    }))
  }
  set page(numbering: "1")
  body
}

// Picks one of the two, depending on what is being built.
#let book(title: "", subtitle: "", author: "", version: "", repo: "", body) = {
  set document(title: title, author: author)
  set text(lang: "en")
  set heading(numbering: "1")

  let info = (title: title, subtitle: subtitle, author: author, version: version, repo: repo)
  context if target() == "html" { web(info, body) } else { pdf(info, body) }
}
