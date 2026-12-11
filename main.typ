#import "resume.typ": body, contact, dt, header, loc, manuscript, resume, role

#let LP = link("https://cse.hkust.edu.hk/~parreaux/author/lionel-parreaux/")[Prof. Lionel Parreaux]
#let OB = link("https://obastani.github.io/")[Prof. Osbert Bastani]
#let SM = link("https://mell.ac/")[Dr. Stephen Mell]

#set page(margin: (top: 24pt, bottom: 32pt, x: 32pt))
#show: resume

#header[Harry Y. H. Li](
  contact(
    "tel:+85284030974",
    icon: "phone",
  )[
    +852 8403 0974
  ],
  contact(
    "mailto:yhliaf@connect.ust.hk",
    icon: "envelope",
  )[
    yhliaf\@connect.ust.hk
  ],
  contact(
    "https://github.com/flandia",
    icon: "github",
    solid: false,
  )[
    github.com/flandia
  ],
  contact(
    "https://flandia.dev",
    icon: "globe",
  )[
    flandia.dev
  ],
)

#show: body

= Education

== The Hong Kong University of Science and Technology #loc[Hong Kong SAR]
#role[Bachelor of Engineering in Computer Science]
#dt[Sep. 2023 – May 2027 (expected completion)]

- GPA: *4.218/4.300*. Class Rank: *1/170*. *A+* in all Computer Science courses
- Thesis: Flow-Based Program Optimization. Advisor: #LP
- Coursework: Linear & Abstract Algebra, Applied Statistics, Discrete Mathematics, Algorithms, Principles of Programming Languages, Theory of Computation, Compiler Construction, Operating Systems

== University of Pennsylvania #loc[Philadelphia, PA, USA]
#role[Exchange Program, School of Engineering and Applied Science]
#dt[Jan. 2026 – May 2026]

- GPA: *4.00/4.00*. Coursework: OS Design & Impl., Data Analytics, Rust, Haskell, NP-Hard Problems in Practice

= Research Experience

== University of Pennsylvania #loc[Philadelphia, PA, USA]
#role[Research Collaborator, Program Analysis and Compilation]
#dt[Jan. 2026 – Present]

Advisors: #OB and #SM

- Extended PopPy, a compiler for parallelizing Python agentic programs, with *control transfer statements* and a general _for/while_ loop construct; formalized the extension’s syntax, semantics, and lowering to the core language.
- Designing a *unified effect system* to broaden PopPy’s support for effects such as object mutation and I/O.

#manuscript[
  *Ocelot: Opportunistically Exploiting Parallelism in Python Agentic Workflows*

  Stephen Mell, David Mell, *Harry Y. H. Li*, Zhihao Jia, Konstantinos Kallas, Steve Zdancewic, and Osbert Bastani

  _Submitted to OSDI 2027 (under review); PopPy is named Ocelot in the manuscript_
]

== The Hong Kong University of Science and Technology #loc[Hong Kong SAR]
#role[Undergraduate Researcher, Programming Language Design and Implementation]
#dt[Sep. 2024 – Present]

Advisor: #LP

- Built a *program analysis* pass for MLscript to resolve symbols, members, and calls without type checking.
- Built *module-based* ad hoc polymorphism, then replaced it with lightweight *0-CFA* (basis of my thesis).

#manuscript[
  *When Everything Flows Together: A Unified Polyvariant Analysis Framework \
  for Optimizing Impure Higher-Order Programs*

  Yijia Chen, *Harry Y. H. Li*, and Lionel Parreaux

  _Submitted to ECOOP 2027 (under review)_
]

= Technical Experience

== Jane Street #loc[Hong Kong SAR]
#role[Incoming Software Engineering Intern]
#dt[Summer 2027]

== UST Rankings #loc[Hong Kong SAR]
#role[Webmaster · Full-Stack and Data Engineering · #link("https://ust-rankings.com")[ust-rankings.com]]
#dt[Jan. 2024 – Present]

- Built a course analytics platform (*20,000+ active users* in 4 weeks) combining community reviews and official Student Feedback Questionnaire results with *in-browser SQL queries*.
- Built an automated ingestion and ranking pipeline using course context, per-criterion standardization, confidence weighting, time decay, and empirical-Bayes adjustment to handle uneven feedback.

== USThing Team, Student Society #loc[Hong Kong SAR]
#role[Executive Committee, Core Member, Head of Backend · #link("https://usthing.xyz")[usthing.xyz]]
#dt[May 2024 – Present]

- Led the technical revival of USThing, a dormant campus app, through a rewrite during the 2024 summer break.
- Lead backend and app teams within a 26-member organization; redesigned architecture and used analytics to tune caches and queues, supporting observed peak traffic of *1,700+ requests/min* on a *2-core, 4 GB RAM server*.
- The app recorded *17,000+ active users* over 90 days, with peak daily usage of *9,000+ users*.

== The Hong Kong University of Science and Technology #loc[Hong Kong SAR]
#role[Undergraduate Teaching Assistant]
#dt[2024 – Present (term appointments)]

- Main TA for COMP 1023 in Fall 2025 and Fall 2026, teaching Python tutorials and preparing materials.
- Helped prepare materials and assisted students in C++, OOP, and Data Structures courses.

= Honors & Awards

*IET Prize* (2025; sole HKUST recipient); *Fung Scholarships* (Spring 2026); *Best Undergraduate Teaching Assistant Award* (2024–25); *Mr & Mrs Poon Kuen Seng Memorial Scholarships* (2024–25, 2025–26, 2026–27; 2 recipients per cohort); *HKUST Alumni Endowment Fund High Flyers Program Scholarship* (2023–24).
