// NCKU Guidelines for the Format of Theses and Dissertations (2021-01-06),
// §§1, 2 (portrait cover), 6: https://thesis.lib.ncku.edu.tw/help/aboutedit/
#let ncku-page = (
  paper: "a4",
  cover-margin: (top: 23mm, bottom: 30mm, left: 20mm, right: 20mm),
  inner-margin: (top: 23mm, bottom: 35mm, left: 30mm, right: 25mm),
)

#let thesis-style = (
  prose: (leading: 1.2em, first-line-indent: 1em),
  frontmatter: (text-size: 12pt, title-size: 21pt),
  abstract: (title-below: 0.5cm, keywords-above: 0.5cm),
  acknowledgement: (title-below: 0.5cm),
  extended-abstract: (title-size: 14pt, text-size: 12pt, summary-heading-size: 12pt),
  outline: (entry-leading: 1.2em, title-below: 0.8cm),
  references: (title-size: 21pt, title-below: 1cm),
  section: (title-size: 14pt, above: 0.75cm, below: 1em),
  chapter: (
    title-size: 21pt,
    title-below: 1.2cm,
    unnumbered-title-size: 24pt,
    unnumbered-title-below: 1em,
  ),
  cover: (
    institution-size: 25pt,
    institution-gap: 1cm,
    title-size: 17pt,
    bilingual-title-gap: 1.5em,
    author-info-size: 17pt,
    student-advisor-gap: 1cm,
    advisor-coadvisor-gap: 0.75cm,
    date-size: 17pt,
    date-above: 5em,
  ),
)
