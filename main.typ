#import "resume.typ": resume, gaps, entry-inset, tex-pt
#import "@preview/fontawesome:0.6.2": fa-icon
#show: resume

#align(center)[
  #set par(spacing: gaps.line)
  #text(size: 24.88 * tex-pt, weight: "bold")[Harry Y. H. Li]

  #fa-icon("phone", solid: true, size: 0.8em) #link("tel:+85284030974")[+852 8403 0974] | #fa-icon("envelope", solid: true, size: 0.8em) #link("mailto:yhliaf@connect.ust.hk")[yhliaf\@connect.ust.hk] | #fa-icon("github", size: 0.8em) #link("https://github.com/flandia")[github.com/flandia] | #fa-icon("globe", solid: true, size: 0.8em) #link("https://flandia.dev")[flandia.dev]
]
// Fill spare page height while keeping the 8pt minimum.
#v(1fr)
#v(gaps.section)

= Education

#block(breakable: false, inset: entry-inset)[
  == Hong Kong University of Science and Technology #h(1fr) #text(weight: "regular")[Hong Kong SAR]
  _Bachelor of Engineering in Computer Science #h(1fr) Sep. 2023 – May 2027 (expected completion)_

  - GPA: *4.215/4.300*. Class Rank: *1/170*. *A+* in all Computer Science courses
  - Thesis: Flow-Based Program Optimization. Advisor: #link("https://cse.hkust.edu.hk/~parreaux/author/lionel-parreaux/")[Prof. Lionel Parreaux]
  - Coursework: Linear & Abstract Algebra, Applied Statistics, Discrete Mathematics, Algorithms, Principles of Programming Languages, Theory of Computation, Compiler Construction, Operating Systems
]
#v(gaps.entry)
#block(breakable: false, inset: entry-inset)[
  == University of Pennsylvania #h(1fr) #text(weight: "regular")[Philadelphia, PA, USA]
  _Exchange Program, School of Engineering and Applied Science #h(1fr) Jan. 2026 – May 2026_

  - GPA: *4.00/4.00*. Coursework: OS Design & Impl., Data Analytics, Rust, Haskell, NP-Hard Problems in Practice
]

= Research Experience

#block(breakable: false, inset: entry-inset)[
  == University of Pennsylvania #h(1fr) #text(weight: "regular")[Philadelphia, PA, USA]
  _Research Collaborator, Program Analysis and Compilation #h(1fr) Jan. 2026 – Present_

  Advisors: #link("https://obastani.github.io/")[Prof. Osbert Bastani] and #link("https://mell.ac/")[Dr. Stephen Mell]

  - Extended PopPy, a compiler for parallelizing Python agentic programs, with *control transfer statements* and a general loop construct supporting _for_ and _while_ statements; formalized the extension’s syntax and semantics.
  - Designing a *unified effect system* to broaden PopPy’s support for effects such as object mutation and I/O. 

  #block(above: gaps.manuscript)[
    #set par(spacing: gaps.row)
    *Ocelot: Opportunistically Exploiting Parallelism in Python Agentic Workflows*

    Stephen Mell, David Mell, *Harry Y. H. Li*, Zhihao Jia, Konstantinos Kallas, Steve Zdancewic, and Osbert Bastani

    _Submitted to ASPLOS 2027 (under review); PopPy is named Ocelot in the manuscript_
  ]
]
#v(gaps.entry)
#block(breakable: false, inset: entry-inset)[
  == Hong Kong University of Science and Technology #h(1fr) #text(weight: "regular")[Hong Kong SAR]
  _Undergraduate Researcher, Programming Language Design and Implementation #h(1fr) Sep. 2024 – Dec. 2025_

  Advisor: #link("https://cse.hkust.edu.hk/~parreaux/author/lionel-parreaux/")[Prof. Lionel Parreaux]

  - Developed a *program analysis* pass for MLscript, our lab’s experimental programming language, to resolve references, selections, and applications without type checking.
  - Developed a *module-system*-based approach to support ad hoc polymorphism, such as operator overloading and type classes; investigated a type-theoretic formalization of the module system.
  - Explored control-flow analysis to replace the module-based approach; found simple *0-CFA* sufficient for the intended ad hoc-polymorphism use cases in MLscript, leading to my undergraduate thesis.
]

= Technical Experience

#block(breakable: false, inset: entry-inset)[
  == UST Rankings
  _Webmaster · Full-Stack and Data Engineering · #link("https://ust-rankings.com")[ust-rankings.com] #h(1fr) Jan. 2024 – Present_

  - Built an instructor and course analytics platform to inform academic planning, integrating community reviews and official Student Feedback Questionnaire results with *in-browser SQL queries using DuckDB-Wasm*.
  - Developed a continuous data collection, cleaning, and analysis pipeline; used course context, per-criterion standardization, confidence weighting, time decay, and empirical-Bayes adjustment to handle uneven feedback.
  - The platform recorded about *20,000 active users* during a four-week course selection period.
]
#v(gaps.entry)
#block(breakable: false, inset: entry-inset)[
  == USThing Team, Student Society #h(1fr) #text(weight: "regular")[Hong Kong SAR]
  _Executive Committee, Core Member, Head of Backend · #link("https://usthing.xyz")[usthing.xyz] #h(1fr) May 2024 – Present_

  - Led the technical revival of USThing, a dormant campus app, through a rewrite during the 2024 summer break.
  - Lead backend and app teams within a 26-member organization; redesigned architecture and used analytics to tune caches and queues, supporting observed peak traffic of *1,700+ requests/min* on a *2-core, 4 GB RAM server*.
  - The app recorded *17,000+ active users* over 90 days, with peak daily usage of *9,000+ users*.
]
#v(gaps.entry)
#block(breakable: false, inset: entry-inset)[
  == Hong Kong University of Science and Technology #h(1fr) #text(weight: "regular")[Hong Kong SAR]
  _Undergraduate Teaching Assistant #h(1fr) 2024 – Present (term appointments)_

  - Main TA for COMP 1023 in Fall 2025 and Fall 2026, teaching Python tutorials and preparing materials.
  - Helped prepare materials and assisted students in C++, OOP, and Data Structures courses.
]

= Honors & Awards

#block(breakable: false, inset: entry-inset)[
  *IET Prize* (1 recipient per department), IET Hong Kong #h(1fr) _2025_

  *Fung Scholarships*, Victor and William Fung Foundation #h(1fr) _Spring 2026_

  *Best Undergraduate Teaching Assistant Award*, HKUST CSE #h(1fr) _2024–25_

  *Mr & Mrs Poon Kuen Seng Memorial Scholarships* (2 recipients per cohort), HKUST #h(1fr) _2024–25, 2025–26, 2026–27_
]
