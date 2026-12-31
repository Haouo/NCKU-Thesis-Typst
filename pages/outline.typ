#let make-outline() = {
  // text size except for outline title
  set text(size: 12pt)

  // set leading of outline (spaceing between lines)
  set par(leading: 1.2em)

  // outline heading style
  show outline: it => {
    // change the title style of outline
    show heading: it => {
      set text(size: 21pt)
      set align(center)
      it
      v(0.8cm)
    }
    set heading(outlined: true)
    it
  }

  // Table of Contents
  {
    show outline.entry.where(level: 1): it => {
      let target = it.element
      if target.func() != heading or target.numbering == none {
        return it
      }
      let supplement = target.supplement
      if supplement not in ([Chapter], [Appendix]) {
        return it
      }

      let destination = target.location()
      link(destination, it.indented([#supplement #it.prefix()], it.inner()))
    }

    outline(title: [Table of Contents], indent: auto)
  }
  pagebreak()

  // List of Tables
  outline(
    indent: auto,
    title: [List of Tables],
    target: figure.where(kind: table),
  )
  pagebreak()

  // List of Figures
  outline(
    indent: auto,
    title: [List of Figures],
    target: figure.where(kind: image),
  )
  pagebreak()
}
