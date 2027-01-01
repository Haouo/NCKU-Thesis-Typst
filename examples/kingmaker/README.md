# Kingmaker layout stress test

This example re-typesets an undergraduate thesis using the NCKU template from this checkout. It is not an NCKU thesis or a submission-ready PDF. It is not part of the Typst Universe package or the default student example.

## Build

From the repository root, run `task compile-kingmaker`. The output is `build/kingmaker.pdf`. Without Task, run `mkdir -p build` and then:

```sh
typst compile --root . --font-path assets/fonts examples/kingmaker/main.typ build/kingmaker.pdf
```

For Typst Web, preserve the repository directory structure when uploading: the entry point `examples/kingmaker/main.typ` imports the root `lib.typ`, not the published `@preview/ncku-later` package. Select that file for preview/export and ensure Times New Roman and TW-MOE-Std-Kai are available, uploading project fonts you are permitted to use if needed. The example uses public Typst Universe dependencies (Theorion and Fletcher); it does not need a Git submodule. The PDF has been tested with Typst CLI, not Typst Web.

## Source and licenses

*Kingmaker: A Simulation Analysis of Strategic Voting* © 2025 Chance Addis, [upstream snapshot `68702d7`](https://github.com/pure-chance/kingmaker-thesis/tree/68702d7e9425ce65476443213ab332e046c9c691), is available under [CC BY 4.0](LICENSE). The root repository's MIT license does not replace this license. The [Kingmaker software](https://github.com/pure-chance/kingmaker), examples of which appear in the text, is available under MIT or Apache-2.0; see the [MIT notice](assets/code/LICENSE-kingmaker-MIT).

The port retains the five chapters, diagrams, tables, cross-references, bibliography records, and code appendix. It substitutes the NCKU layout for the upstream template, adds a Traditional Chinese title and abstract and bilingual keywords, and uses placeholder cover metadata. The five used simulation plots were rendered from the upstream SVGs to 216 dpi PNGs for a smaller fixture; the uncited and commented-out fourth *Across Methods* plot was not copied. The Stanford Encyclopedia quotation was replaced with a citation and third-party abstracts were removed from the bibliography data.

## Findings from the initial port

With Typst 0.15.1 and the repository fonts, the example compiles to 50 pages. The following are PDF page positions, not printed page numbers:

- Page 9 renders a chapter reference as `Section Chapter 2.`; page 13 renders an appendix reference as `Section Appendix A..`.
- The code subsection heading is stranded on page 48. The Rust and R listings wrapped in `figure` on pages 49–50 extend past the bottom of the page. In a temporary copy, allowing raw figures to break across pages removed the overflow. The fixture intentionally does not apply that rule, so it can still reproduce the issue.

Do not use the current output as a golden visual baseline for these defects.
