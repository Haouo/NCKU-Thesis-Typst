#let make-outline() = {
  import "../style.typ": thesis-style

  set text(size: thesis-style.frontmatter.text-size)
  set par(leading: thesis-style.outline.entry-leading)

  // outline heading style
  show outline: it => {
    // change the title style of outline
    show heading: it => {
      set text(size: thesis-style.frontmatter.title-size)
      set align(center)
      it
      v(thesis-style.outline.title-below)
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
