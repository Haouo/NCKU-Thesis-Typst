#let _validate-degree(degree) = {
  assert(
    degree == "master" or degree == "doctor",
    message: "The degree must be either \"master\" or \"doctor\"",
  )

  degree
}

#let _validate-main-lang(main-lang) = {
  assert(
    main-lang == "en" or main-lang == "zh-tw",
    message: "\"main-lang\" must be either \"en\" or \"zh-tw\"",
  )

  main-lang
}

#let normalize-metadata(metadata) = {
  // read every field defensively first, so that a missing key reaches the
  // friendly assertion below instead of a raw "dictionary does not contain
  // key" panic
  let institute = metadata.at("institute", default: "")
  let student = metadata.at("student", default: (:))
  let advisor = metadata.at("advisor", default: (:))
  let title = metadata.at("title", default: (:))
  let coadvisor = metadata.at("coadvisor", default: ())
  let date = metadata.at("date", default: none)

  assert(institute != "", message: "institute must not be empty")
  assert(
    student.at("en", default: "") != ""
      and student.at("zh-tw", default: "") != "",
    message: "student names (en and zh-tw) must not be empty",
  )
  assert(
    advisor.at("en", default: "") != ""
      and advisor.at("zh-tw", default: "") != "",
    message: "advisor names (en and zh-tw) must not be empty",
  )
  assert(
    title.at("en", default: "") != "" and title.at("zh-tw", default: "") != "",
    message: "title (en and zh-tw) must not be empty",
  )

  (
    degree: _validate-degree(metadata.at("degree", default: none)),
    institute: institute,
    title: title,
    student: student,
    advisor: advisor,
    coadvisor: coadvisor,
    main-lang: _validate-main-lang(metadata.at("main-lang", default: none)),
    // default to today's date when not provided
    date: if date == none { datetime.today().display() } else { date },
  )
}
