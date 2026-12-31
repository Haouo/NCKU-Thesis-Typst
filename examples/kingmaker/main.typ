#import "../../lib.typ": thesis
#import "abstracts.typ": chinese-abstract, english-abstract
#import "@preview/theorion:0.3.3": cosmos
#import cosmos.fancy: show-theorion

#show: thesis.with(
  metadata: (
    degree: "master",
    institute: "Layout Test (Not for Submission)",
    title: (
      en: "Kingmaker: A Simulation Analysis of Strategic Voting",
      zh-tw: "造王者：策略性投票的模擬分析",
    ),
    student: (en: "Chance Addis", zh-tw: "Chance Addis"),
    advisor: (en: "Placeholder", zh-tw: "佔位姓名"),
    main-lang: "en",
    date: "May 2025",
  ),
  abstract-zh-tw: chinese-abstract,
  abstract-en: english-abstract,
  acknowledgement-en: [
    _To my parents, for their ceaseless support._ — Chance Addis

    #emph[Layout test only. Not a thesis submitted to National Cheng Kung University.]
    Adapted from #link("https://github.com/pure-chance/kingmaker-thesis/tree/68702d7e9425ce65476443213ab332e046c9c691")[
      _Kingmaker: A Simulation Analysis of Strategic Voting_
    ] © 2025 by Chance Addis, licensed under
    #link("https://creativecommons.org/licenses/by/4.0/")[CC BY 4.0].
    The original is an undergraduate thesis. This edition applies a different
    template, adds a Traditional Chinese title and abstract and bilingual
    keywords, uses placeholder cover metadata, rasterizes the simulation plots,
    and omits a third-party quotation and abstracts in the reference data.
  ],
  references: bibliography("references.yml", title: [References], style: "ieee"),
  appendix: [
    #include "contents/backmatter/symbols_and_definitions.typ"
    #include "contents/backmatter/code.typ"
  ],
)

#show: show-theorion
#set math.equation(numbering: "(1)")

#include "contents/matter/introduction.typ"
#include "contents/matter/background.typ"
#include "contents/matter/methods.typ"
#include "contents/matter/results.typ"
#include "contents/matter/discussion.typ"
