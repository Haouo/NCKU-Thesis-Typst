#let make-cover(
  degree: "master",
  institute: "Department of Computer Science and Informantion Engineering",
  title: (
    en: "A Thesis/Dissertation Template written in Typst for National Cheng Kung University",
    zh-tw: "以 Typst 撰寫之國立成功大學碩博士論文模板論文模板",
  ),
  student: (en: "Chun-Hao Chang", zh-tw: "張峻豪"),
  advisor: (en: "Dr. Chia-Chi Tsai", zh-tw: "蔡家齊 博士"),
  coadvisor: (
    (en: "Dr. Ha Ha Lin", zh-tw: "林哈哈 博士"),
    (en: "Dr. Ha Ha Wang", zh-tw: "王哈哈 博士"),
  ),
  date: datetime.today().display(),
) = {
  import "../style.typ": ncku-page, thesis-style
  let style = thesis-style.cover

  set page(
    numbering: none,
    margin: ncku-page.cover-margin,
    background: image("../../assets/watermark-20160509_v2-a4.svg"),
  )

  // top of the cover
  align(
    top + center,
    stack(
      text(size: style.institution-size)[National Cheng Kung University],
      v(style.institution-gap),
      text(size: style.institution-size)[#institute],
      v(style.institution-gap),
      text(size: style.institution-size)[
        #if degree == "master" {
          [Master Thesis]
        } else {
          [Doctoral Dissertation]
        }
      ],
    ),
  )

  // title of the cover
  place(
    center + horizon,
    stack(
      text(size: style.title-size)[#title.zh-tw],
      v(style.bilingual-title-gap),
      text(size: style.title-size)[#title.en],
    ),
  )

  // author info and date
  // check whether there is any co-advisor
  let has_coadvisor = (coadvisor.len() > 0)
  let coadvisor_en = ()
  let coadvisor_zh-tw = ()
  if has_coadvisor {
    for element in coadvisor {
      coadvisor_en.push(element.en)
      coadvisor_zh-tw.push(element.zh-tw)
    }
  }
  align(bottom + center)[
    // author (2 columns, zh-tw and en)
    // first column: zh-tw ver.
    #grid(
      columns: (50%, 50%),
      align: (top, top),
      stack(
        grid(
          columns: (45%, 10%, 45%),
          align: (right, center, left),
          text(size: style.author-info-size)[學生],
          text(size: style.author-info-size)[:],
          text(size: style.author-info-size)[#student.zh-tw],
        ),
        v(style.student-advisor-gap),
        grid(
          columns: (45%, 10%, 45%),
          align: (right, center, left),
          text(size: style.author-info-size)[指導教授],
          text(size: style.author-info-size)[:],
          text(size: style.author-info-size)[#advisor.zh-tw],
        ),
        if has_coadvisor { v(style.advisor-coadvisor-gap) } else { none },
        if has_coadvisor {
          grid(
            columns: (45%, 10%, 45%),
            align: (right, center, left),
            text(size: style.author-info-size)[共同指導教授],
            text(size: style.author-info-size)[:],
            text(size: style.author-info-size)[#coadvisor_zh-tw.join("\n")],
          )
        } else { none },
      ),
      // second column: english ver.
      stack(
        grid(
          columns: (35%, 10%, 55%),
          align: (right, center, left),
          text(size: style.author-info-size)[Student],
          text(size: style.author-info-size)[:],
          text(size: style.author-info-size)[#student.en],
        ),
        v(style.student-advisor-gap),
        grid(
          columns: (35%, 10%, 55%),
          align: (right, center, left),
          text(size: style.author-info-size)[Advisor],
          text(size: style.author-info-size)[:],
          text(size: style.author-info-size)[#advisor.en],
        ),
        if has_coadvisor { v(style.advisor-coadvisor-gap) } else { none },
        if has_coadvisor {
          grid(
            columns: (35%, 10%, 55%),
            align: (right, center, left),
            text(size: style.author-info-size)[Co-Advisor],
            text(size: style.author-info-size)[:],
            text(size: style.author-info-size)[#coadvisor_en.join("\n")],
          )
        } else { none },
      ),
    )
    // intentionally left vertical space
    #v(style.date-above)
    // date (already resolved by normalize-metadata; the parameter default
    // covers standalone usage)
    #text(size: style.date-size)[#date]
  ]

  // ensure page-break
  pagebreak()
}
