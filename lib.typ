#import "src/layouts/whole.typ": whole
#import "src/layouts/mainmatter-or-appendix.typ": mainmatter-or-appendix
#import "src/layouts/extended-abstract-en.typ": extended-abstract-en
#import "src/pages/cover.typ": *
// #import "src/pages/approved-by.typ": *
#import "src/pages/abstract.typ": *
#import "src/pages/acknowledge.typ": make-acknowledge-en, make-acknowledge-zh-tw
#import "src/pages/outline.typ": make-outline
#import "src/pages/ref.typ": make-ref
#import "src/utils/page-numb.typ": begin-of-arabic-page-num, begin-of-roman-page-num
#import "src/utils/metadata.typ": normalize-metadata

#let thesis(
  metadata: (:),
  abstract-zh-tw: none,
  abstract-en: none,
  extended-abstract: none,
  acknowledgement-zh-tw: none,
  acknowledgement-en: none,
  references: none,
  appendix: none,
  doc,
) = {
  let metadata = normalize-metadata(metadata)

  whole(main-lang: metadata.main-lang)[
    #make-cover(
      degree: metadata.degree,
      institute: metadata.institute,
      title: metadata.title,
      student: metadata.student,
      advisor: metadata.advisor,
      coadvisor: metadata.coadvisor,
      date: metadata.date,
    )

    #show: begin-of-roman-page-num

    #if abstract-zh-tw != none {
      assert(
        "body" in abstract-zh-tw,
        message: "abstract-zh-tw must contain a \"body\" field",
      )
      make-abstract-zh-tw(
        keywords: abstract-zh-tw.at("keywords", default: ()),
        abstract-zh-tw.body,
      )
    }

    #if abstract-en != none {
      assert(
        "body" in abstract-en,
        message: "abstract-en must contain a \"body\" field",
      )
      make-abstract-en(
        keywords: abstract-en.at("keywords", default: ()),
        abstract-en.body,
      )
    }

    #if extended-abstract != none {
      assert(
        "body" in extended-abstract,
        message: "extended-abstract must contain a \"body\" field",
      )
      extended-abstract-en(
        title-en: metadata.title.en,
        institute: metadata.institute,
        student-en: metadata.student.en,
        advisor-en: metadata.advisor.en,
        summary: extended-abstract.at("summary", default: []),
        keywords: extended-abstract.at("keywords", default: ()),
        extended-abstract.body,
      )
    }

    #if acknowledgement-zh-tw != none {
      make-acknowledge-zh-tw(acknowledgement-zh-tw)
    }

    #if acknowledgement-en != none {
      make-acknowledge-en(acknowledgement-en)
    }

    #make-outline()

    #show: begin-of-arabic-page-num

    #[
      #show: mainmatter-or-appendix.with(mode: "mainmatter")
      #doc
    ]

    #if references != none {
      make-ref(references)
    }

    #if appendix != none {
      [
        #show: mainmatter-or-appendix.with(mode: "appendix")
        #appendix
      ]
    }
  ]
}
