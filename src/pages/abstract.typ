#let make-abstract-en(keywords: (), it) = [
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
    )[Abstract]]


  #v(thesis-style.abstract.title-below)

  #h(thesis-style.prose.first-line-indent) // first-line-indent for first par.
  #it

  #v(thesis-style.abstract.keywords-above)
  #h(-thesis-style.prose.first-line-indent)
  Keywords: #keywords.join(", ")

  #pagebreak()
]

#let make-abstract-zh-tw(keywords: (), it) = [
  #import "../style.typ": thesis-style

  #set text(size: thesis-style.frontmatter.text-size)
  #set par(
    leading: thesis-style.prose.leading,
    first-line-indent: thesis-style.prose.first-line-indent,
    linebreaks: "optimized",
  )
  #show heading.where(level: 1): set text(size: thesis-style.frontmatter.title-size)

  #align(center)[#heading(level: 1, numbering: none, outlined: true)[摘要]]

  #v(thesis-style.abstract.title-below)
  #h(thesis-style.prose.first-line-indent) // first-line-indent for first par.
  #it

  #v(thesis-style.abstract.keywords-above)
  #h(-thesis-style.prose.first-line-indent)
  關鍵字：#keywords.join("、")

  #pagebreak()
]
