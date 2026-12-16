#import "resume.typ": body, contact, dt, gaps, header, loc, manuscript, resume, role

#let LP = link("https://cse.hkust.edu.hk/~parreaux/author/lionel-parreaux/")[Prof.~Lionel Parreaux]
#let OB = link("https://obastani.github.io/")[Prof.~Osbert Bastani]
#let SM = link("https://mell.ac/")[Dr.~Stephen Mell]
#let DT = link("https://www.cse.ust.hk/~desmond/")[Prof.~Desmond Tsoi]
#let HX = link("https://huiruxiao.github.io/")[Dr.~Huiru Xiao]
#let BM = link("https://cse.hkust.edu.hk/faculty/mak/")[Prof.~Brian Mak]
#let HL = link("https://cehklo.people.ust.hk/")[Prof.~Hong K. Lo]
#let KN = link("https://scholar.google.com/citations?user=1obAYEUAAAAJ")[Dr.~Ka Fai Ng]
#let AL = link("https://www.eduhk.hk/en/experts/professor-lin-mei-yi-angel")[Prof.~Mei Yi Angel Lin]
#let MLS = link("https://github.com/hkust-taco/mlscript")[MLscript]

#set page(
  paper: "a4",
  margin: (top: 24pt, bottom: 32pt, x: 32pt),
  footer-descent: 12pt,
  footer: context {
    let current = counter(page).get().first()
    let total = counter(page).final().first()
    set text(size: 8.5pt, fill: luma(100))
    h(1fr)
    [#current/#total]
  },
)
#show: resume
#set document(title: "Harry Y. H. Li - Curriculum Vitae")

#let awards-list(..items) = stack(dir: ttb, spacing: gaps.block, ..items.pos())
#let award-entry(title, issuer, years, desc) = stack(
  dir: ttb,
  spacing: gaps.line,
  grid(
    columns: (1fr, auto),
    column-gutter: gaps.block,
    [*#title* | #issuer], emph(years),
  ),
  desc,
)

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

= Profile

I am a graduating Computer Science undergraduate at HKUST and an incoming Software Engineering Intern at Jane Street. I work across programming languages and software engineering, designing compositional abstractions that make software easier to reason about and maintain. I also devote much of my time  to teaching programming, developing educational resources, and building practical systems that address everyday needs in my community.

= Education

== The Hong Kong University of Science and Technology #loc[Hong Kong SAR]
#role[Bachelor of Engineering in Computer Science]
#dt[Sep. 2023 -- Jul. 2027]

- CGA: *4.218/4.300* (*4.300/4.300* TGA since 2024--25 Fall). Class Rank: *1/170* (as of 2025--26 Spring). \
- Coursework (*A+* in all Computer Science courses):  Compilers, Programming Languages, Software Engineering (Honors), Computer Organization, Operating Systems, Discrete Math, Algorithms, Theory of Computation.

== University of Pennsylvania #loc[Philadelphia, PA, USA]
#role[Exchange Program, School of Engineering and Applied Science]
#dt[Jan. 2026 -- May 2026]

- Nominated by HKUST's School of Engineering for outbound exchange. GPA: *4.00/4.00*.
- Coursework: Big Data Analytics (Graduate), Operating Systems, Hard Problems in Practice, Rust, Haskell.

== University of Oregon #loc[Eugene, OR, USA]
#role[Participant, #link("https://www.cs.uoregon.edu/research/summerschool/summer26/")[Oregon Programming Languages Summer School 2026] (Types, Proofs, and Program Logics)]
#dt[Summer 2026]

= Publications & Preprints

#manuscript()[
  *When Everything Flows Together: A Unified Polyvariant Analysis Framework \ for Optimizing Impure Higher-Order Programs*

  Yijia Chen, *Harry Y. H. Li*, and Lionel Parreaux

  _Submitted to ECOOP 2027 (under peer review)_
]

#manuscript()[
  *Ocelot: Opportunistically Exploiting Parallelism in Python Agentic Workflows*

  Stephen Mell, David Mell, *Harry Y. H. Li*, Zhihao Jia, Konstantinos Kallas, Steve Zdancewic, and Osbert Bastani

  _Submitted to OSDI 2027 (under peer review); earlier version as PopPy, #link("https://arxiv.org/abs/2605.18697")[arXiv:2605.18697]._
]

= Research Experience

== The Hong Kong University of Science and Technology #loc[Hong Kong SAR]
#role[Undergraduate Thesis, Flow-Based Program Optimization]
#dt[2026--27 (ongoing)]

Advisor: #LP

- Co-designed a unified polyvariant dataflow analysis framework in #MLS compiling functional programs into compact, fast JavaScript, and led the analysis pipeline and polymorphic constraint-solver implementation.
- Built interprocedural effect analysis for semantics-preserving eta expansion; across 36 SML and Haskell nofib programs compiled to JavaScript, the framework achieves up to *1.85×* speedup and reduces minified, gzipped code size on *31/36* benchmarks by up to *32%* over an already-optimized, deforested baseline.

== University of Pennsylvania #loc[Philadelphia, PA, USA]
#role[Undergraduate Researcher & Summer Research Intern, Program Analysis and Compilation]
#dt[Jan. 2026 -- Present]

Advisors: #SM and #OB

- Extended #link("https://arxiv.org/abs/2605.18697")[Ocelot] (formerly PopPy), a compiler parallelizing sequential Python AI-agent workflows, with control transfer (_return_, _break_, _continue_) and general loops, formalizing semantics and IR lowering alongside CPS-based continuation-pushing and tail-merging optimizations.
- Adapted *12* of *17* human-written applications in Ocelot's 177-program suite, where parallelizing tool and model calls achieves a *4.3×* geometric-mean speedup across all 17 applications (up to *9.4×*) over sequential Python.
- Currently prototyping alias and effect tracking over mutable heap state to handle object mutations and side effects, broadening the compiler toward general imperative Python programs.

== The Hong Kong University of Science and Technology #loc[Hong Kong SAR]
#role[Undergraduate Researcher, Programming Language Design and Implementation]
#dt[2024--25 Fall -- 2025--26 Fall]

Advisor: #LP

- Designed and built a module system and contextual-resolution pipeline in #MLS supporting operator overloading, type classes, contextual parameters, multiple parameter lists, and eta expansion across compilation.
- Investigated control-flow analysis to lift module-system restrictions, showing lightweight 0-CFA resolves ad hoc polymorphism without full type inference and motivating flow-based program optimization.

= Campus Engineering Leadership & Impact

== USThing Team, Student Society #loc[Hong Kong SAR]
#role[Executive Committee, Head of Backend & App Team Leader | #link("https://usthing.xyz")[usthing.xyz]]
#dt[2023--24 Fall -- Present]

- *Led the revival of USThing*, HKUST's previously unmaintained campus app, with a full rewrite in Summer 2024. In Fall 2026, it reached *20,566 distinct users* over 90 days and peaked at *10,580 daily users*.
- Architected containerized microservices, CI/CD pipelines, and React Native/Expo clients with OpenAPI contracts, using request deduplication and rate-controlled caching to coalesce bursty traffic (*2,244 peak requests/min*) and shield rate-limited upstream university APIs on a 2-core, 4 GB host.
- Currently coordinate engineering across the Backend and App teams within a 34-member technical team.

== UST Rankings #loc[Hong Kong SAR]
#role[Creator & Lead Engineer | #link("https://ust-rankings.com")[ust-rankings.com]]
#dt[Jan. 2024 -- Present]

- Created and actively maintain an independent student academic-planning platform covering *4,123 courses* across historical course evaluations, schedules, and community feedback, executing SQL queries entirely in-browser to absorb add/drop traffic spikes without dedicated query servers.
- Designed cross-source entity resolution and a longitudinal statistical adjustment pipeline combining within-term standardization, confidence weighting, exponential time decay, and empirical-Bayes shrinkage to stabilize small-sample ratings across terms.

== CSE Request System (CRS) #loc[Hong Kong SAR]
#role[Independent Work Project Developer | #link("https://crs.cse.ust.hk")[crs.cse.ust.hk]]
#dt[2025--26 -- 2026--27 Fall]

Advisor: #DT

- Co-developed CSE's centralized workflow platform for section swaps, absence reporting, deadline extensions, and exam accommodations across *4 core courses* (*1,990* distinct enrolled students; *379* requests handled).
- Led post-launch project continuity by onboarding *4 successor student developers*, coordinating feature roadmaps, and overseeing production releases.

= Teaching & Educational Innovation

== Department of Computer Science and Engineering, HKUST #loc[Hong Kong SAR]
#role[Main / Undergraduate Teaching Assistant]
#dt[2023--24 Spring -- Present]

- Serve as *Main TA* for COMP 1023 (_Introduction to Python Programming_, 2025--26 Fall & 2026--27 Fall; supervised by #DT), teaching *113- and 124-student* sections and authoring assignments, guides, and lecture notes.
- Served *10 course-term appointments* (including concurrent and winter/summer terms) across COMP 1023 and COMP 2011 / 2012 (C++, OOP & Data Structures; supervised by #BM); recognized in every completed year of service with the *Best UGTA Award (2024--25)* and *Honorable Mentions (2023--24, 2025--26)*.

== Intelligent Feedback and Style Coach for Programmers #loc[Hong Kong SAR]
#role[Independent Work Project Developer | #link("https://fsc.flandia.dev")[fsc.flandia.dev]]
#dt[2026--27 Fall]

Advisor: #DT

- Developed a publicly accessible VS Code extension and browser-based Python coaching IDE delivering line-anchored correctness, clarity, and efficiency feedback with student-controlled edit previews, evaluated on a *450-case* COMP 1023 benchmark for upcoming deployment to introductory CS learners.

== AI Agents as Dynamic, Adaptive Language Assessors #loc[Hong Kong SAR]
#role[Independent Work Project Developer]
#dt[2024--25 Spring & 2025--26 Fall]

Co-Advisors: #DT and #HX (HKUST), and #AL (EdUHK)

- Co-developed a cross-institutional multimodal English-learning app with The Education University of Hong Kong enabling Cantonese- and Mandarin-speaking learners to practice spoken dialogue with adaptive assessment and translation, delivering a live faculty demo and a deployed reference system for the successor capstone team.

= Industry & Applied Engineering Experience

== Jane Street #loc[Hong Kong SAR]
#role[Incoming Software Engineering Intern]
#dt[Summer 2027]

== GREAT Smart Cities Institute, HKUST #loc[Hong Kong SAR]
#role[Student Intern]
#dt[2023--24 Summer -- 2025--26 Fall]

Supervisor: #KN | Director: #HL

- Built an automated OpenCV and GIS pipeline matching traffic-map observations against Hong Kong's reference road network (*35,200* road centerlines and *26,313* intersections).
- Estimated confidence-filtered directional vehicle queue lengths at signalized junctions and exported georeferenced QGIS layers and route tables for institute traffic research.

= Selected Honors & Awards

#awards-list(
  award-entry(
    [IET Prize 2025],
    [IET Hong Kong],
    [2025--26],
    [Awarded for outstanding academic excellence, leadership, and service (*sole recipient university-wide at HKUST*).],
  ),
  award-entry(
    [Mr & Mrs Poon Kuen Seng Memorial Scholarships],
    [CSE, HKUST],
    [2024--25, 2025--26, 2026--27],
    [Departmental merit scholarship for top academic standing (*2 new recipients per cohort; renewable annually*).],
  ),
  award-entry(
    [Best Undergraduate Teaching Assistant Award],
    [CSE, HKUST],
    [2024--25],
    [Departmental teaching honor recognizing dedication and impact on undergraduate learning (*1 of 2 main awardees*).],
  ),
  award-entry(
    [Best Undergraduate Teaching Assistant Award -- Honorable Mention],
    [CSE, HKUST],
    [2023--24, 2025--26],
    [Departmental teaching honor recognizing dedication and impact on undergraduate learning.],
  ),
  award-entry(
    [University's Scholarship Scheme for Continuing Undergraduate Students],
    [HKUST],
    [2024--25, 2025--26, 2026--27],
    [Institutional merit scholarship awarded to the *top 2%* of continuing undergraduates university-wide.],
  ),
  award-entry(
    [Fung Scholarships],
    [Victor and William Fung Foundation],
    [2025--26],
    [Competitive scholarship supporting outbound academic exchange at UPenn and global leadership (33 recipients).],
  ),
  award-entry(
    [HKUST Alumni Endowment Fund High Flyers Program Scholarship],
    [HKUST],
    [2023--24],
    [Merit scholarship recognizing high-achieving undergraduates in Computer Science and AI (4 recipients).],
  ),
  award-entry(
    [AEON Credit Service (Asia) Scholarships],
    [HKUST],
    [2024--25, 2025--26],
    [Merit scholarship recognizing sustained academic excellence (15 in 2024--25; 20 in 2025--26 university-wide).],
  ),
  award-entry(
    [Talent Development Scholarship],
    [HKSAR Government Scholarship Fund],
    [2025--26],
    [Government scholarship recognizing demonstrated innovation, leadership, and achievement beyond academics.],
  ),
  award-entry(
    [Reaching Out Award],
    [HKSAR Government Scholarship Fund],
    [2025--26],
    [Government award supporting meritorious international academic exchange and global learning experiences.],
  ),
  award-entry(
    [University Admissions Scholarship],
    [HKUST],
    [2023--24],
    [Merit entrance scholarship awarded to top incoming undergraduates upon admission to HKUST.],
  ),
)

= Academic Service & University Governance

== ICFP 2026 #loc[ACM SIGPLAN]
#role[Artifact Evaluation Committee Member]
#dt[2026]

- Evaluated research artifacts submitted to the ACM SIGPLAN International Conference on Functional Programming on the #link("https://icfp26.sigplan.org/committee/icfp-2026-artifact-evaluation-organization-committee")[ICFP 2026 Artifact Evaluation Committee] for reproducibility and software quality.

== Hall Affairs and Operations Committee (HAOC), HKUST #loc[Hong Kong SAR]
#role[Student Representative]
#dt[2026--27 (ongoing)]

- Serve on HKUST's university-level #link("https://shrl.hkust.edu.hk/about/governance/hall-affairs-and-operations-committee")[Hall Affairs and Operations Committee], contributing a student perspective on hall-residence appeal reviews and residential policy interpretation.

== AI Literacy Initiative Workshops, Hall X, HKUST #loc[Hong Kong SAR]
#role[Workshop Speaker & Developer]
#dt[2026--27 (ongoing)]

- Develop two hands-on AI literacy workshops for residents: _Introduction to AI and Agents_ (task specification and output verification) and _Everyday Agentic Workflows_ (privacy protection and action review).

== Campus Catering Hygiene Initiative, HKUST #loc[Hong Kong SAR]
#role[Student Representative]
#dt[2026--27 Fall]

- Initiated a meeting with the Campus Services Office and Council representatives to raise unresolved campus dining hygiene concerns and call for greater transparency and accountability.
- Conducted a university-wide survey (41 respondents and 19 incident reports with photographs) and submitted a formal report that prompted operator investigations and corrective follow-up.

== APLAS & ATVA 2026 #loc[Hong Kong SAR]
#role[Student Volunteer]
#dt[Dec. 1--4, 2026]

- Supported sessions for #link("https://conf.researchr.org/home/aplas-atva-2026")[APLAS & ATVA 2026], programming languages and verification symposia at HKUST.

== Student-Staff Liaison Committee (SSLC), CSE, HKUST #loc[Hong Kong SAR]
#role[Undergraduate Student Representative]
#dt[May 2025]

- Represented CSE undergraduates at the 32nd SSLC meeting to convey student feedback on curriculum structure and teaching support to departmental faculty.
