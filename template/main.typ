#import "@preview/ncku-later:0.1.0": thesis
#import "contents/abstract.typ": *
#import "contents/acknowledgement.typ": *
#import "contents/extended-abstract-en.typ": *

#show: thesis.with(
  metadata: (
    degree: "doctor",
    institute: "Department of Electrical Engineering",
    title: (
      en: "A Thesis/Dissertation Template written in Typst for National Cheng Kung University",
      zh-tw: "以 Typst 撰寫之國立成功大學碩博士論文模板論文模板",
    ),
    student: (en: "Chun-Hao Chang", zh-tw: "張峻豪"),
    advisor: (en: "Dr. Placeholder", zh-tw: "某某某 博士"),
    coadvisor: (
      (en: "Dr. Placeholder", zh-tw: "某某某 博士"),
    ),
    main-lang: "en",
  ),
  abstract-zh-tw: (
    keywords: abstract-zh-tw-keywords,
    body: abstract-zh-tw,
  ),
  abstract-en: (
    keywords: abstract-en-keywords,
    body: abstract-en,
  ),
  extended-abstract: (
    summary: extended-abstract-summary,
    keywords: extended-abstract-keywords,
    body: extended-abstract-body,
  ),
  acknowledgement-zh-tw: acknowledgement-zh-tw,
  acknowledgement-en: acknowledgement-en,
  references: bibliography(title: "Reference", full: true, "ref.bib"),
  appendix: [
    #include "contents/appendix.typ"
  ],
)

#include "contents/mainmatter.typ"
