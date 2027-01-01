#let make-acknowledge-en(it) = [
  #import "../style.typ": thesis-style

  #set text(size: thesis-style.frontmatter.text-size)
  #set par(
    leading: thesis-style.prose.leading,
    first-line-indent: thesis-style.prose.first-line-indent,
    linebreaks: "optimized",
  )
  #show heading.where(level: 1): set text(size: thesis-style.frontmatter.title-size)

  #align(center)[
    #heading(
      level: 1,
      numbering: none,
      outlined: true,
    )[Acknowledgements]]

  #v(thesis-style.acknowledgement.title-below)
  #h(thesis-style.prose.first-line-indent) // first-line-indent for first par.
  #it
  #pagebreak()
]

#let make-acknowledge-zh-tw(keywords: (), it) = [
  #import "../style.typ": thesis-style

  #set text(size: thesis-style.frontmatter.text-size)
  #set par(
    leading: thesis-style.prose.leading,
    first-line-indent: thesis-style.prose.first-line-indent,
    linebreaks: "optimized",
  )
  #show heading.where(level: 1): set text(size: thesis-style.frontmatter.title-size)

  #align(center)[#heading(level: 1, numbering: none, outlined: true)[致謝]]

  #v(thesis-style.acknowledgement.title-below)
  #h(thesis-style.prose.first-line-indent) // first-line-indent for first par.
  #it
  #pagebreak()
]
