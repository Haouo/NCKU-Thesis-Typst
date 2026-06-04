/*
 * The template wraps only the summary in a rectangle, so the summary and body
 * are exported separately.
 */

#let extended-abstract-summary = [
  #lorem(100)

  #lorem(100)
]

#let extended-abstract-keywords = ("key1", "key2")

#let extended-abstract-body = [
  = INTRODUCTION

  #lorem(50)

  = MATERIALS AND METHODS

  #lorem(50)

  #pagebreak()
]
