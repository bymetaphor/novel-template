# Novel Template

Write a novel in [Typst](https://typst.app/docs). Every push updates a clean website and a PDF, free on GitHub Pages. See [a finished one](https://bymetaphor.github.io/see-you-later/).

## Quick start

1. Click **Use this template** and create a public repository.
2. In its **Settings → Pages**, set **Source** to **GitHub Actions**.
3. Put your title, name and repository link in [`book/main.typ`](book/main.typ), and commit.

A minute or two later, your novel is at `https://your-name.github.io/your-novel/`. The very first Publish run fails if it starts before step 2; ignore it.

## Write

Each chapter is a file in [`book/chapters`](book/chapters), listed in `book/main.typ`:

```typst
= Chapter Title

Leave an empty line between paragraphs.

"Straight quotes are fine," she said. _This is italic._
```

Stick to text and italics; layout commands don't work on the website.

**Cover:** put an image in `book/assets` and name it in the `cover` settings in [`book/main.typ`](book/main.typ), such as `image: "assets/cover.jpg"`. PNG and JPEG work; convert others first (`ffmpeg -i in.webp -q:v 2 book/assets/cover.jpg`). Link previews show the PDF title page, rendered by the workflows with [`book/card.typ`](book/card.typ).

**Preview** with Typst 0.15.1:

```sh
typst watch --features html --format html book/main.typ
```

**Release** a numbered PDF by changing `version` in `book/main.typ` from `"draft"` to `"1"`, then `"2"`, and so on.

**Restyle** the website in `book/style.css` and the PDF in `book/template.typ`.
