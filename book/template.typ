// Fills in the cover settings. A plain file name means a small image below the title.
#let cover-options(cover) = {
  if type(cover) == str { cover = (image: cover) }
  if cover == none or cover.at("image", default: none) == none { return none }
  let options = (layout: "below", width: 100%, opacity: 100%, ink: none) + cover
  assert(options.layout in ("below", "full"), message: "cover layout must be \"below\" or \"full\"")
  options
}

// The address GitHub Pages gives a repository.
#let site-url(repo) = {
  let parts = repo.trim("/", at: end).split("/")
  let (owner, name) = (lower(parts.at(-2)), parts.at(-1))
  "https://" + owner + ".github.io/" + if lower(name) != owner + ".github.io" { name + "/" }
}

// The website. style.css decides how it looks.
#let web(info, body) = {
  let tag(name, body, ..attrs) = html.elem(name, attrs: attrs.named(), body)
  let download = tag("a", href: "book.pdf", download: "", "Download PDF")

  show heading: it => tag("h2", {
    tag("small", [Chapter #counter(heading).display()])
    it.body
  })

  let cover = info.cover
  let full = cover != none and cover.layout == "full"
  let header-attrs = (:)
  if cover != none {
    let style = "--cover-width:" + repr(cover.width) + ";--cover-opacity:" + repr(cover.opacity)
    if cover.ink != none { style += ";--cover-ink:" + cover.ink.to-hex() }
    header-attrs.style = style
    header-attrs.class = "cover-" + cover.layout + if cover.ink != none { " cover-ink" } else { "" }
  }
  // `image` embeds the file, so it also shows in the `typst watch` preview.
  let picture = if cover != none {
    tag("div", class: "cover", image(cover.image, alt: "Cover of " + info.title))
  }
  let meta(..attrs) = tag("meta", none, ..attrs)

  // The head is written by hand so that shared links show a preview.
  html.html(lang: "en", {
    html.head({
      meta(charset: "utf-8")
      meta(name: "viewport", content: "width=device-width, initial-scale=1")
      tag("title", info.title)
      meta(name: "description", content: info.subtitle)
      meta(name: "author", content: info.author)
      meta(property: "og:type", content: "book")
      meta(property: "og:title", content: info.title)
      meta(property: "og:description", content: info.subtitle)
      meta(property: "og:url", content: site-url(info.repo))
      // Rendered from the title page by the workflows, see card.typ.
      meta(property: "og:image", content: site-url(info.repo) + "preview.png")
      meta(property: "og:image:width", content: "1200")
      meta(property: "og:image:height", content: "630")
      meta(property: "og:image:alt", content: "Cover of " + info.title)
      meta(name: "twitter:card", content: "summary_large_image")
      tag("style", read("style.css"))
    })
    html.body({
      tag("header", ..header-attrs, {
        if full { picture }
        tag("h1", info.title)
        tag("p", info.subtitle)
        if not full { picture }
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
    })
  })
}

// The PDF.
#let pdf(info, body) = {
  let caps(body) = text(size: 9pt, tracking: 0.14em, upper(body))

  set page(width: 5.5in, height: 8.5in, margin: 0.8in)
  set text(size: 11pt)
  set par(justify: true, leading: 0.68em, spacing: 0.68em, first-line-indent: 1.4em)

  // Title page
  let cover = info.cover
  let full = cover != none and cover.layout == "full"
  // Opacity is a sheet of white laid over the image.
  let picture(fit) = {
    image(cover.image, width: 100%, height: 100%, fit: fit)
    place(top + left, rect(width: 100%, height: 100%, fill: white.transparentize(cover.opacity)))
  }
  page(background: if full { picture("cover") }, align(center, {
    set text(fill: cover.ink) if cover != none and cover.ink != none
    v(1.6in)
    text(size: 30pt, info.title)
    v(0.5em)
    line(length: 1.2in, stroke: 0.5pt + if cover != none and cover.ink != none { cover.ink } else { black })
    v(0.5em)
    caps(info.subtitle)
    if cover == none or full { v(1fr) } else {
      // The image takes whatever height is left on the page.
      block(height: 1fr, width: 100%, inset: (y: 1.5em),
        align(center, box(width: cover.width, height: 100%, picture("contain"))))
    }
    caps(info.author)
    v(0.6em)
    text(size: 9pt)[Version #info.version]
  }))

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
#let book(title: "", subtitle: "", author: "", version: "", repo: "", cover: none, body) = {
  set document(title: title, author: author)
  set text(lang: "en")
  set heading(numbering: "1")

  let info = (title: title, subtitle: subtitle, author: author, version: version, repo: repo,
    cover: cover-options(cover))
  context if target() == "html" { web(info, body) } else { pdf(info, body) }
}
