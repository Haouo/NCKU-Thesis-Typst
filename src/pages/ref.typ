#let make-ref(ref) = {
  show heading.where(level: 1): it => {
    set align(center)
    set text(size: 21pt)
    it
    v(1cm)
  }
  ref
  pagebreak(weak: true)
}
