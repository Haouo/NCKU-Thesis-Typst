#let make-ref(ref) = {
  import "../style.typ": thesis-style

  show heading.where(level: 1): it => {
    set align(center)
    set text(size: thesis-style.references.title-size)
    it
    v(thesis-style.references.title-below)
  }
  ref
  pagebreak(weak: true)
}
