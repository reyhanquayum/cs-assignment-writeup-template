#import "@local/gt-p-assignment:1.0.0": *
#import "@preview/big-todo:0.2.0": *

#show: setup-assignment.with(
  your_name: "Joe Doe",
  your_email: "joedoe@fakemail.com",
  assignment_number: "#",
  assignment_title: "Assignment Title",
  course_number: "CS1337",
  due_date: "Sun Aug 31, 2025 11:59pm",
)

#question("1")[
  // usually put the question in comments like this
  #lorem(50) @Kant_1998

  #cite(<Kant_1998>, form: "prose") also claimed #lorem(20)
]

#question("2")[
  #lorem(50)
]
#lorem(20)
#question("3")[
  #lorem(50)

  #lorem(20)
]

#question("4")[
  #lorem(50)

  #lorem(20)
]
// Use bibtex for references
#bibliography("references.bib", style: "apa", title: "References")

#appendices-section(
  appendix("Lorem Ipsum")[
    #lorem(20)
  ],
)
