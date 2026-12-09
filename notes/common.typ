#let notes(day, name, body) = {
  set page(paper: "a4", margin: (x: 27mm, y: 25mm), numbering: "1")
  set text(font: "Libertinus Serif", size: 11pt, lang: "pl", region: "PL")
  set par(justify: true, leading: 0.65em)
  set heading(numbering: "1.")
  set math.equation(numbering: "(1)")
  set document(title: "Dzień " + str(day) + ": " + name, author: "Antoni Marzec (@marzeq)")
  align(center)[
    #text(size: 10pt, tracking: 1pt)[ADVENT OF CODE 2026]
    #v(5pt)
    #text(size: 21pt, weight: "bold")[Dzień #day: #name]
    #v(4pt)
    Antoni Marzec (#link("https://github.com/marzeq")[\@marzeq])
    #v(4pt)
    Notatki matematyczne
  ]
  v(12pt)
  body
}
#let statement(kind, name, body) = block(above: 1em, below: 1em)[
  #strong[#kind (#name).] #body
]
#let lemma(name, body) = statement("Lemat", name, body)
#let proposition(name, body) = statement("Twierdzenie", name, body)
#let proof(body) = block[ #emph[Dowód.] #body #h(0.5em) $square$ ]
