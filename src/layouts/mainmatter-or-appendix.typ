#let is-chapter-start-page() = {
  /* Helper function: check whether the current heading is lavel-1 heading */
  // find chapter headings on the current page.
  let all-level-one-heading = query(heading.where(level: 1))
  let current-page = here().page()
  return (
    all-level-one-heading
      .filter(it => {
        it.location().page() == current-page
      })
      .len()
      > 0
  )
}

#let body-page-header(prefix: "") = context {
  if not is-chapter-start-page() {
    let level-1-heading-so-far = query(
      heading.where(level: 1).before(here()),
    )

    // display chapter info on the left
    // (skipped on pages before the first chapter heading)
    if level-1-heading-so-far.len() > 0 {
      let current-chapter-heading = level-1-heading-so-far.last()
      if current-chapter-heading.numbering == none {
        smallcaps(current-chapter-heading.body)
      } else {
        let number = counter(heading).display(
          current-chapter-heading.numbering,
          at: current-chapter-heading.location(),
        )
        smallcaps[#prefix #number. #current-chapter-heading.body]
      }
    }
    // display page number on the right
    h(1fr)
    counter(page).display() // page number
  }
}

#let body-page-footer() = context {
  if is-chapter-start-page() {
    h(1fr)
    counter(page).display() // page number
  }
}

/*
 * NOTE: this should be applied to the mainmatter of the thesis/dissertation which excludes the appendix part
 */
#let mainmatter-or-appendix(mode: "mainmatter", doc) = {
  assert(
    mode == "mainmatter" or mode == "appendix",
    message: "mode must be either \"mainmatter\" or \"appendix\"",
  )

  import "../style.typ": ncku-page, thesis-style

  let is-appendix = mode == "appendix"
  let prefix = if is-appendix { "Appendix" } else { "Chapter" }

  // reset heading counter
  counter(heading).update(0)

  // Although we use custom headers and footers to display the page numbers in
  // the body part, this is still required to show arabic numerals in outlines.
  set page(
    margin: ncku-page.inner-margin,
    numbering: "1",
    header: body-page-header(prefix: prefix),
    footer: body-page-footer(),
  )

  set par(
    leading: thesis-style.prose.leading,
    first-line-indent: thesis-style.prose.first-line-indent,
    linebreaks: "optimized",
  )

  set heading(numbering: if is-appendix { "A.1.1" } else { "1.1.1" })
  show heading.where(level: 1): set heading(supplement: prefix)

  show heading: it => {
    set par(justify: false)

    if it.level > 1 {
      set text(size: thesis-style.section.title-size)
      set block(above: thesis-style.section.above, below: thesis-style.section.below)
      it
    } else {
      pagebreak(weak: true)

      if it.numbering == none {
        set text(size: thesis-style.chapter.unnumbered-title-size)
        block(width: 100%, below: thesis-style.chapter.unnumbered-title-below)[#it.body]
      } else {
        set text(size: thesis-style.chapter.title-size)
        align(center, block(width: 100%, below: thesis-style.chapter.title-below)[
          #prefix #counter(heading).display(it.numbering, at: it.location())
          #linebreak()
          #it.body
        ])
      }
    }
  }

  // display contents
  doc
}
