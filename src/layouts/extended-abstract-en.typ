#let extended-abstract-en(
  title-en: "A Thesis/Dissertation Template written in Typst for National Cheng Kung University",
  institute: "Placeholder",
  student-en: "Placeholder",
  advisor-en: "Placeholder",
  summary: none,
  keywords: (),
  doc,
) = {
  import "../style.typ": thesis-style
  let style = thesis-style.extended-abstract

  // show thesis/dissertation title
  set text(size: style.title-size)
  set align(center)
  strong(title-en)
  v(0.15cm)
  // student and advisor names
  set text(size: style.text-size)
  student-en
  linebreak()
  advisor-en
  v(0.25em)
  institute
  v(0.5cm)

  set align(left)
  [= 英文延伸摘要 <invisible>]
  set heading(outlined: false)
  show heading.where(level: 1): it => {
    set text(size: style.summary-heading-size)
    set align(center)
    smallcaps(it)
    v(0.5em)
  }

  rect(inset: 1em)[
    = SUMMARY

    #summary

    *Keyword*: #keywords.join(", ")
  ]

  doc
}
