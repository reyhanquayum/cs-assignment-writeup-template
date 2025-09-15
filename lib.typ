// Georgia Tech  Assignment Template for CS6675

#let setup-assignment(..args, body) = {
  let config = args.named()

  let assignment_number = config.at("assignment_number", default: "P1")
  let assignment_title = config.at(
    "assignment_title",
    default: "Assignment Title",
  )
  let your_name = config.at("your_name", default: "John Doe")
  let your_email = config.at("your_email", default: "johndoe@mail.com")
  let course_number = config.at("course_number", default: "CS6000")

  set page(
    paper: "us-letter",
    margin: (top: 1in, bottom: 1in, left: 1in, right: 1in),
    header: context {
      if counter(page).get().first() == 1 [
        #set text(size: 12pt)
        #grid(
          columns: (1fr, auto),
          align: (left, right),
          [#your_name \ #your_email], [Assignment #assignment_number],
        )
        #line(length: 100%)
      ]
    },
    numbering: "1",
  )

  set text(
    font: "New Computer Modern",
    size: 12pt,
  )

  set par(
    justify: true,
    leading: 0.65em,
    spacing: 1em,
    first-line-indent: 1em,
  )

  set heading(
    numbering: none,
  )

  show heading.where(level: 1): it => [
    #set text(size: 14pt, weight: "bold")
    #it
    #v(0.2em)
  ]

  show heading.where(level: 2): it => [
    #set text(size: 12pt, weight: "bold")
    #it
    #v(0.2em)
  ]

  show link: it => {
    set text(fill: blue)
    underline(it)
  }

  show cite: it => {
    set text(fill: blue)
    it
  }

  align(center)[
    #text(size: 14pt, weight: "bold")[
      #course_number: #assignment_title
    ]
  ]

  body
}

#let abstract(content) = [
  #v(1em)
  #align(center)[
    #set text(size: 12pt, weight: "bold")
    Abstract
  ]
  #v(0.5em)
  #set par(
    justify: false,
    leading: 0.65em,
    spacing: 0.65em,
    first-line-indent: 1em,
  )
  #content
  #v(1em)
]

#let question(number, content) = {
  heading(level: 1)[Question #number]
  set par(
    justify: true,
    leading: 0.65em,
    spacing: 1em,
    first-line-indent: 1em,
  )
  content
}

#let subquestion(number, content) = {
  heading(level: 2)[#number]
  set par(
    justify: true,
    leading: 0.65em,
    spacing: 1em,
    first-line-indent: 1em,
  )
  content
}
#let appendix-counter = counter("appendix")

// function to convert number to letter (1->A, 2->B) there's prolly a better way to do this in typst i just forget
#let number-to-letter(n) = {
  let letters = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
  letters.at(n - 1)
}

#let appendices-section(content) = [
  #pagebreak()
  #counter("appendix").update(0)
  = Appendices
  #content
]

#let appendix(title, content) = {
  appendix-counter.step()
  context {
    let current = appendix-counter.get().first()
    let letter = number-to-letter(current)
    [
      == Appendix #letter: #title
      #content
    ]
  }
}
