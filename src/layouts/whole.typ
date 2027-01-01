#let whole(
  main-lang: "en",
  doc,
) = {
  /*
   * NOTE: this is the global settings which applys to the whole documents
   * NOTE: includes cover, abstract, acknowledge, mainmatter, reference and appendix
   *
   * @param main-lang: the main language to writting the thesis/dissertation,
   *                   either "en" or "zh-tw" (validated by normalize-metadata)
   * @param doc: contents of the following documents which the show rule apply to
   */

  import "../style.typ": ncku-page
  set page(paper: ncku-page.paper)

  // set the fonts of whole document
  set text(
    // NOTE: "Times New Roman" as main english font
    // NOTE: "TW-MOE-Std-Kai" as main zh-tw font
    font: ("Times New Roman", "TW-MOE-Std-Kai"),
    lang: if main-lang == "zh-tw" { "zh" } else { "en" },
    region: if main-lang == "zh-tw" { "tw" } else { none },
  )

  // make objects with "invisible" label be hidden
  show label("invisible"): it => {}

  // display the content
  doc
}
