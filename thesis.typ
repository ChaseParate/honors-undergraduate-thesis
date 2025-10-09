#set page(paper: "us-letter", margin: (left: 1.5in, right: 1in, top: 1in, bottom: 1in))
#set text(font: "Times New Roman", size: 12pt)

#show heading: it => [
  #set align(center)
  #set text(12pt, weight: "regular")
  #block(upper(it.body))
]

// Set starting page numbering.
#set page(
  footer: context {
    if counter(page).get().first() > 1 {
      align(center)[#counter(page).display("i")]
    }
  },
)

#let thesis_title = "TradeTracker" // TODO: Update this.
#let author_name = "Chase Harkcom"
#let submission_date = datetime(year: 2025, month: 12, day: 5)

#align(center)[
  #upper(thesis_title)

  \

  by

  \

  #author_name

  \

  A Senior Honors Thesis Submitted to the Faculty of \
  The University of Utah \
  In Partial Fulfillment of the Requirements for the

  \

  Honors Degree in Bachelor of Science

  In

  Computer Science
]

\
\

#let cover_page_approvers = (
  (name: "John Davison de St. Germain", role: "Faculty Thesis Mentor"),
  (name: "[Your Department Chair Name]", role: "Chair, Department of [XXXX]"), // TODO: Update this.
  (name: "Pratik Soni", role: "Departmental Honors Liaison"),
  (name: "Monisha Pasupathi, PhD", role: "Dean, Honors College"),
)

#let cover_page_approver_signature(name, role) = [
  #line(length: 100%)
  #name
  \
  #role
]

Approved:

\
\

#grid(
  columns: 2,
  row-gutter: 48pt,
  column-gutter: 48pt,
  ..cover_page_approvers.map(approver => cover_page_approver_signature(approver.name, approver.role))
)

\

#align(center)[
  #submission_date.display("[month repr:long] [year]")
  \
  Copyright #sym.copyright #submission_date.display("[year]")
  \
  All Rights Reserved
]

#pagebreak(weak: true)

// Set Double Spacing
#set text(top-edge: 0.7em, bottom-edge: -0.3em)
#set par(leading: 1em)

= Abstract

#lorem(100)

#pagebreak(weak: true)

= Table of Contents

// #outline()
#lorem(100)

#pagebreak(weak: true)

// Set content page numbering.
#counter(page).update(1)
#set page(
  header: context {
    if counter(page).get().first() < counter(page).final().first() {
      align(right)[#counter(page).display("1")]
    }
  },
  footer: none,
)

= Introduction
#lorem(500)

#pagebreak(weak: true)

#align(center + horizon)[
  Name of Candidate: #author_name

  \

  Date of Submission: #submission_date.display("[month repr:long] [day padding:none], [year]")
]
