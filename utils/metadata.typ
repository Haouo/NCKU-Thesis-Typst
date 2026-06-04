#let normalize-degree(degree) = {
  assert(
    degree == "master" or degree == "doctor",
    message: "degree must be either \"master\" or \"doctor\"",
  )

  (
    master: degree == "master",
    doctor: degree == "doctor",
  )
}

#let normalize-main-lang(main-lang) = {
  assert(
    main-lang == "en" or main-lang == "zh-tw",
    message: "main-lang must be either \"en\" or \"zh-tw\"",
  )

  (
    en: main-lang == "en",
    zh-tw: main-lang == "zh-tw",
  )
}

#let normalize-metadata(metadata) = {
  let coadvisor = metadata.at("coadvisor", default: ())
  let date = metadata.at("date", default: none)

  assert(metadata.institute != "", message: "institute must not be empty")
  assert(
    metadata.student.en != "" and metadata.student.zh-tw != "",
    message: "student names must not be empty",
  )
  assert(
    metadata.advisor.en != "" and metadata.advisor.zh-tw != "",
    message: "advisor names must not be empty",
  )
  assert(
    metadata.title.en != "" and metadata.title.zh-tw != "",
    message: "title must not be empty",
  )

  (
    degree: normalize-degree(metadata.degree),
    institute: metadata.institute,
    title: metadata.title,
    student: metadata.student,
    advisor: metadata.advisor,
    coadvisor: coadvisor,
    main-lang: normalize-main-lang(metadata.at("main-lang")),
    date: date,
  )
}
