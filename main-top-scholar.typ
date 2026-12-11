#import "resume.typ": resume, gaps, entry-inset, tex-pt
#import "@preview/fontawesome:0.6.2": fa-icon

#set page(
  paper: "a4",
  margin: (top: 28pt, bottom: 38pt, left: 36pt, right: 36pt),
  footer-descent: 12pt,
  footer: context {
    let cur = counter(page).get().first()
    let total = counter(page).final().first()
    set text(size: 8.5 * tex-pt, fill: luma(100))
    if cur > 1 [
      Harry Y. H. Li #h(1fr) Page #cur of #total
    ] else [
      #h(1fr) Page #cur of #total
    ]
  },
)

#show: resume
#set document(title: "Harry Y. H. Li - Curriculum Vitae", author: "Harry Y. H. Li")

// Clean one-award-per-entry row with full-width detail line and right-aligned years.
#let award(title, issuer, detail, years, gap: 4.5pt) = block(breakable: false, below: gap)[
  #set par(leading: gaps.line, spacing: 1.8pt)
  *#title* · #issuer #h(1fr) _#years _

  #text(size: 9.5 * tex-pt, fill: luma(35))[#detail]
]

// Clean full-width coursework table row preserving complete official course titles and terms.
#let course-row(code, title, term, grade, top: false) = (
  text(size: 9.5 * tex-pt, weight: "bold")[#code],
  text(size: 9.5 * tex-pt)[#title],
  text(size: 9.2 * tex-pt, style: "italic", fill: luma(60))[#term],
  if top {
    text(size: 9.5 * tex-pt, fill: color.navy, weight: "bold")[#grade]
  } else {
    text(size: 9.5 * tex-pt, weight: "bold")[#grade]
  },
)

#align(center)[
  #set par(spacing: gaps.line)
  #text(size: 24.88 * tex-pt, weight: "bold")[Harry Y. H. Li]

  #fa-icon("phone", solid: true, size: 0.8em) #link("tel:+85284030974")[+852 8403 0974] | #fa-icon("envelope", solid: true, size: 0.8em) #link("mailto:yhliaf@connect.ust.hk")[yhliaf\@connect.ust.hk] | #fa-icon("github", size: 0.8em) #link("https://github.com/flandia")[github.com/flandia] | #fa-icon("globe", solid: true, size: 0.8em) #link("https://flandia.dev")[flandia.dev]
]
#v(gaps.section)

= Education

#block(breakable: false, inset: entry-inset)[
  == Hong Kong University of Science and Technology #h(1fr) #text(weight: "regular")[Hong Kong SAR]
  _Bachelor of Engineering in Computer Science #h(1fr) Sep. 2023 – May 2027 (expected completion)_

  - CGA: *4.218/4.300* (*4.300* term GPA every HKUST term since Fall 2024; Dean’s List all 5 eligible regular terms).
  - Class Rank: *2/170* (ranked *1/170* in Spring 2026). *A+* in all Computer Science courses, ranking *1st in 9 of 14* graded CS classes (64%; see Selected Coursework).
  - Honors Thesis (COMP 4981H): *Flow-Based Program Optimization*. Advisor: #link("https://cse.hkust.edu.hk/~parreaux/author/lionel-parreaux/")[Prof. Lionel Parreaux].
]
#v(gaps.entry)
#block(breakable: false, inset: entry-inset)[
  == University of Pennsylvania #h(1fr) #text(weight: "regular")[Philadelphia, PA, USA]
  _Exchange Program, School of Engineering and Applied Science #h(1fr) Jan. 2026 – May 2026_

  - Nominated by HKUST School of Engineering for outbound exchange; GPA: *4.00/4.00* across 6 Computer and Information Science courses, including graduate-level CIS 5450 and CIS 4480/5480 (*A+* in CIS 3990).
]

= Publications & Preprints

#block(breakable: false, inset: entry-inset)[
  #set par(spacing: gaps.row)
  *When Everything Flows Together: A Unified Polyvariant Analysis Framework for Optimizing Impure Higher-Order Programs*

  Yijia Chen, *Harry Y. H. Li*, and Lionel Parreaux

  _Submitted to ECOOP 2027 (under review) · Work conducted at HKUST_
]
#v(gaps.entry)
#block(breakable: false, inset: entry-inset)[
  #set par(spacing: gaps.row)
  *PopPy: Opportunistically Exploiting Parallelism in Python Agentic Workflows*

  Stephen Mell, David Mell, *Harry Y. H. Li*, Zhihao Jia, Konstantinos Kallas, Steve Zdancewic, and Osbert Bastani

  _arXiv preprint (#link("https://arxiv.org/abs/2605.18697")[arxiv.org/abs/2605.18697]) and submitted to ASPLOS 2027 (under review)_
]

= Honors & Awards

#block(breakable: false, inset: entry-inset)[
  #award("IET Prize 2025", "IET Hong Kong", [Academic excellence, leadership, and service (*sole recipient university-wide at HKUST*).], "2025–26")
  #award("Best Undergraduate Teaching Assistant Award", "Dept. of CSE, HKUST", [Recognized for exceptional teaching, dedication, and impact on student learning (*1 of 2 main awardees*).], "2024–25")
  #award("Mr & Mrs Poon Kuen Seng Memorial Scholarships", "Dept. of CSE, HKUST", [Merit scholarship for top academic achievement in CSE (*2 new recipients per cohort*; renewed 3 consecutive years).], "2024–25, 2025–26, 2026–27")
  #award("HKUST Alumni Endowment Fund High Flyers Program Scholarship", "HKUST", [Recognizing high-achieving undergraduates in Computer Science and AI (*4 recipients university-wide*).], "2023–24")
  #award("AEON Credit Service (Asia) Scholarships", "HKUST", [Merit scholarship for outstanding academic performance (*15 in 2024–25; 20 in 2025–26 university-wide*).], "2024–25, 2025–26")
  #award("Fung Scholarships", "Victor and William Fung Foundation", [Competitive scholarship supporting overseas exchange at UPenn and global leadership (*33 recipients university-wide*).], "2025–26")
  #award("University’s Scholarship Scheme for Continuing Undergraduate Students", "HKUST", [Top-tier institutional merit scholarship awarded to the *top 2%* of continuing undergraduates university-wide.], "2024–25, 2025–26, 2026–27")
  #award("Talent Development Scholarship", "HKSAR Government Scholarship Fund", [Government scholarship recognizing demonstrated talent and achievement beyond academics.], "2025–26")
  #award("Reaching Out Award", "HKSAR Government Scholarship Fund", [Government award supporting meritorious outreaching and international learning experiences.], "2025–26")
  #award("Best Undergraduate Teaching Assistant Award — Honorable Mention", "Dept. of CSE, HKUST", [Departmental recognition for strong undergraduate teaching support in introductory programming courses.], "2023–24")
  #award("University Admissions Scholarship", "HKUST", [Merit entrance scholarship awarded to top incoming undergraduates.], "2023–24")
  #award("Dean’s List", "School of Engineering, HKUST", [Awarded in all 5 eligible regular HKUST terms (2023–24 Fall & Spring, 2024–25 Fall & Spring, 2025–26 Fall).], "2023–26", gap: 0pt)
]

= Research Experience

#block(breakable: false, inset: entry-inset)[
  == Hong Kong University of Science and Technology #h(1fr) #text(weight: "regular")[Hong Kong SAR]
  _Undergraduate Thesis Researcher (COMP 4981H), Flow-Based Program Optimization #h(1fr) 2026 – 2027 (Ongoing)_

  Advisor: #link("https://cse.hkust.edu.hk/~parreaux/author/lionel-parreaux/")[Prof. Lionel Parreaux]

  - Investigating how reusable flow analysis—grouping related producers and consumers (such as functions and their call sites) into flow webs—can enable behavior-preserving compiler optimizations in MLscript, TACO Lab’s experimental programming language.
  - Built and integrated an interprocedural *effect-analysis prototype* into MLscript’s eta-expansion optimization, propagating side effects across recursive and imported calls to avoid transformations that move observable effects or state mutations; contributed to the *ECOOP 2027* submission.
  - Exploring further flow-based optimization directions, including caching reusable analysis results in symbols, extending flow webs to constructors and destructors, and generalizing dead-code transformations.
]
#v(gaps.entry)
#block(breakable: false, inset: entry-inset)[
  == University of Pennsylvania #h(1fr) #text(weight: "regular")[Philadelphia, PA, USA]
  _Research Collaborator & Summer Research Intern, Program Analysis and Compilation #h(1fr) Jan. 2026 – Present_

  Advisors: #link("https://obastani.github.io/")[Prof. Osbert Bastani] and #link("https://mell.ac/")[Dr. Stephen Mell]

  - Extended PopPy, a compiler for automatically parallelizing Python agentic workflows, with *control transfer statements* (early _return_, _break_, and _continue_) and a general _for/while_ loop construct in its intermediate language Bezoar; formalized the extension’s syntax, semantics, and lowering to core Bezoar.
  - Contributed to control-flow transformations, iterator sequencing, memory scheduling, and adaptation of agent-workflow evaluation benchmarks for the *ASPLOS 2027* manuscript.
  - Designing a *unified effect system* to broaden PopPy’s support for side effects such as object mutation and I/O, connecting directly with my HKUST honors thesis on flow-based program optimization.
]
#v(gaps.entry)
#block(breakable: false, inset: entry-inset)[
  == Hong Kong University of Science and Technology #h(1fr) #text(weight: "regular")[Hong Kong SAR]
  _Undergraduate Researcher (UROP), Programming Language Design and Implementation #h(1fr) Sep. 2024 – Dec. 2025_

  Advisor: #link("https://cse.hkust.edu.hk/~parreaux/author/lionel-parreaux/")[Prof. Lionel Parreaux]

  - Completed four UROP terms (including UROP 3200 with mini-conference experience), investigating how to support ad hoc polymorphism in MLscript while keeping compilation independent of full type inference.
  - Developed a post-elaboration *resolution pass* (resolving forward references, chained member accesses, and overloaded definitions) and a minimal *module-system* approach for operator overloading, type classes, contextual parameters, multiple parameter lists, and eta expansion; investigated a type-theoretic formalization of the module system.
  - Explored control-flow analysis to lift the module system’s restrictions and found simple *0-CFA* sufficient for MLscript’s ad hoc-polymorphism use cases, establishing the foundation for my honors thesis.
]
#v(gaps.entry)
#block(breakable: false, inset: entry-inset)[
  == University of Oregon #h(1fr) #text(weight: "regular")[Eugene, OR, USA]
  _Participant, #link("https://www.cs.uoregon.edu/research/summerschool/summer26/")[Oregon Programming Languages Summer School (OPLSS 2026)] #h(1fr) Summer 2026_

  - Attended the intensive two-week international summer school on programming language theory (_Types, Proofs, and Program Logics_).
]

= Industry & Applied Engineering Experience

#block(breakable: false, inset: entry-inset)[
  == Jane Street #h(1fr) #text(weight: "regular")[Hong Kong SAR]
  _Incoming Software Engineering Intern #h(1fr) Summer 2027_

  - Selected to join Jane Street’s Hong Kong office as a Software Engineering Intern in Summer 2027.
]
#v(gaps.entry)
#block(breakable: false, inset: entry-inset)[
  == GREAT Smart Cities Institute, HKUST #h(1fr) #text(weight: "regular")[Hong Kong SAR]
  _Student Intern #h(1fr) Summer 2024 – Fall 2025_

  - Built computer-vision tooling to automate urban traffic-data processing and analysis for HKUST’s interdisciplinary Smart Cities institute.
  - Integrated processed traffic outputs with GIS software for spatial visualization and traffic-pattern analysis, improving the research team’s data workflows.
]

= Campus Leadership & Community Impact

#block(breakable: false, inset: entry-inset)[
  == USThing Team, Student Society #h(1fr) #text(weight: "regular")[Hong Kong SAR]
  _Executive Committee, Core Member, Head of Backend & App Team Leader · #link("https://usthing.xyz")[usthing.xyz] #h(1fr) Fall 2023 – Present_

  - Led the revival of HKUST’s dormant flagship student-run campus app through an intensive Summer 2024 rebuild, restoring essential daily campus services for the university community.
  - Lead engineering teams across a *26-member* student society, mentoring fellow developers and sustaining reliable operations through peak campus periods such as course enrollment.
  - Served *17,000+ active users* over 90 days, with peak daily usage exceeding *9,000+ users*, making USThing a cornerstone of everyday campus life at HKUST.
]
#v(gaps.entry)
#block(breakable: false, inset: entry-inset)[
  == UST Rankings #h(1fr) #text(weight: "regular")[Hong Kong SAR]
  _Webmaster · #link("https://ust-rankings.com")[ust-rankings.com] #h(1fr) Jan. 2024 – Present_

  - Created and maintain an independent HKUST course and instructor analytics platform uniting community reviews, official Student Feedback Questionnaire results, and course schedules to promote teaching transparency and informed academic planning.
  - Designed a continuously updated data curation and statistical adjustment process to provide fair, balanced course comparisons across terms despite uneven student feedback volume.
  - Recorded approximately *20,000 active users* during a four-week course-selection period, serving as a widely relied-upon planning resource across HKUST.
]

= Teaching & Educational Initiatives

#block(breakable: false, inset: entry-inset)[
  == Department of Computer Science and Engineering, HKUST #h(1fr) #text(weight: "regular")[Hong Kong SAR]
  _Undergraduate Teaching Assistant & Main TA #h(1fr) Spring 2024 – Present_

  - *Main TA* for COMP 1023 (_Introduction to Python Programming_, Fall 2025 & Fall 2026; coordinator: #link("https://www.cse.ust.hk/~desmond/")[Prof. Desmond Tsoi]), independently teaching weekly tutorial sections and preparing assignments, tutorial guides, lecture notes, and self-tests.
  - Served across *9 term appointments* supporting COMP 1023 (Python), COMP 2011 (C++), and COMP 2012 (Object-Oriented Programming and Data Structures; coordinator: #link("https://cse.hkust.edu.hk/faculty/mak/")[Prof. Brian Mak]) across regular, winter, and summer terms.
  - Recognized with the *Best UGTA Award (2024–25)* and *Honorable Mention (2023–24)*.
]
#v(gaps.entry)
#block(breakable: false, inset: entry-inset)[
  == CSE Request System (CRS) #h(1fr) #text(weight: "regular")[HKUST Independent Work Project]
  _Lead Developer · #link("https://crs.cse.ust.hk")[crs.cse.ust.hk] #h(1fr) Fall & Winter 2025–26_

  Advisor: #link("https://www.cse.ust.hk/~desmond/")[Prof. Desmond Tsoi]

  - Built a unified administrative platform streamlining class swaps, absence reporting, and assignment deadline extensions for students and instructors across *4 core CSE courses* (COMP 1023, COMP 2011, COMP 2012, COMP 2211), serving *2,000+ active users*.
  - Mentored subsequent student developers to support smooth handover, sustained departmental adoption, and ongoing development.
]
#v(gaps.entry)
#block(breakable: false, inset: entry-inset)[
  == Intelligent Feedback and Style Coach for Programmers #h(1fr) #text(weight: "regular")[HKUST Independent Work Project]
  _Developer · #link("https://fsc.flandia.dev")[fsc.flandia.dev] #h(1fr) Fall 2026–27_

  Advisor: #link("https://www.cse.ust.hk/~desmond/")[Prof. Desmond Tsoi]

  - Created an interactive editor and web coaching tool providing novice Python learners with code-local feedback on correctness, clarity, and efficiency alongside clear explanations and student-controlled edit previews.
  - Evaluated feedback quality on a *450-case* course-derived and multi-issue benchmark with paired controls.
]
#v(gaps.entry)
#block(breakable: false, inset: entry-inset)[
  == AI Agents as Dynamic, Adaptive Language Assessors #h(1fr) #text(weight: "regular")[Cross-University Independent Work Project]
  _Developer #h(1fr) Spring 2024–25 & Fall 2025–26_

  Co-Advisors: #link("https://www.cse.ust.hk/~desmond/")[Prof. Desmond Tsoi] (HKUST) and Prof. Mei Yi Angel Lin (The Education University of Hong Kong)

  - Developed a cross-university multimodal AI learning application enabling Mandarin- and Cantonese-speaking learners to practice conversational English with adaptive skill assessment and contextual translation assistance.
]

= University Governance & Academic Service

#block(breakable: false, inset: entry-inset)[
  == Hall Affairs and Operations Committee (HAOC), HKUST #h(1fr) #text(weight: "regular")[Hong Kong SAR]
  _Student Representative #h(1fr) 2026–27 Residential Year_

  - Nominated by #link("https://cse.hkust.edu.hk/~lixin/")[Prof. Cindy Li] to serve on HKUST’s #link("https://shrl.hkust.edu.hk/about/governance/hall-affairs-and-operations-committee")[Hall Affairs and Operations Committee], contributing a student perspective on university-level hall-residence appeal reviews and the interpretation of hall policies.
]
#v(gaps.entry)
#block(breakable: false, inset: entry-inset)[
  == AI Literacy Initiative Workshops, Hall X, HKUST #h(1fr) #text(weight: "regular")[Hong Kong SAR]
  _Co-Developer (In Preparation) #h(1fr) 2026–27_

  - Collaborating with #link("https://cse.hkust.edu.hk/~lixin/")[Prof. Cindy Li] and fellow students to build AI literacy among Hall X residents, including non-technical first-year students, through two beginner-friendly 90-minute hands-on workshops:
  - _Introduction to AI and Agents: A Practical Starter Kit_ — structured practice in specifying tasks, supplying context, and verifying outputs with reusable prompting templates and checklists.
  - _Everyday Agentic Workflows: From Chatting to Getting Things Done_ — guided multi-step student workflows covering information gathering, document preparation, privacy protection, and review of consequential actions without requiring programming background.
]
#v(gaps.entry)
#block(breakable: false, inset: entry-inset)[
  == ICFP 2026 (International Conference on Functional Programming) #h(1fr) #text(weight: "regular")[ACM SIGPLAN]
  _Artifact Evaluation Committee Member #h(1fr) 2026_

  - Served on the #link("https://icfp26.sigplan.org/committee/icfp-2026-artifact-evaluation-organization-committee")[ICFP 2026 Artifact Evaluation Committee] (co-chaired by Son Ho and #link("https://cse.hkust.edu.hk/~parreaux/author/lionel-parreaux/")[Prof. Lionel Parreaux]), evaluating research artifacts submitted to a premier international programming languages conference.
]
#v(gaps.entry)
#block(breakable: false, inset: entry-inset)[
  == APLAS / ATVA 2026 #h(1fr) #text(weight: "regular")[Hosted at HKUST]
  _Student Volunteer #h(1fr) Dec. 1–4, 2026_

  - Serving as a student volunteer supporting #link("https://conf.researchr.org/home/aplas-atva-2026")[APLAS / ATVA 2026], two international programming languages and formal verification conferences hosted on campus at HKUST.
]
#v(gaps.entry)
#block(breakable: false, inset: entry-inset)[
  == Student-Staff Liaison Committee (SSLC), Dept. of CSE, HKUST #h(1fr) #text(weight: "regular")[Hong Kong SAR]
  _Undergraduate Student Representative #h(1fr) May 2025_

  - Represented CSE undergraduates at the 32nd SSLC meeting to convey student perspectives on curriculum and teaching support to departmental faculty.
]

= Selected Coursework

#block(breakable: false, inset: entry-inset)[
  == Hong Kong University of Science and Technology #h(1fr) #text(weight: "regular", size: 9.5 * tex-pt)[_A+ in all 14 graded CS classes · *1st in 9 of 14* (64%)_]
  #v(3pt)
  #grid(
    columns: (auto, 1fr, auto, auto),
    column-gutter: (10pt, 12pt, 14pt),
    row-gutter: 3.5pt,
    align: (left, left, right, right),
    ..course-row("COMP 4431", "Multimedia Computing", "2024–25 Spring", "A+ · 1st", top: true),
    ..course-row("COMP 4121", "Modern Compiler Construction", "2024–25 Spring", "A+ · 1st", top: true),
    ..course-row("COMP 4021", "Internet Computing", "2025–26 Fall", "A+ · 1st", top: true),
    ..course-row("COMP 3721", "Theory of Computation", "2025–26 Fall", "A+"),
    ..course-row("COMP 3711", "Design and Analysis of Algorithms", "2024–25 Spring", "A+"),
    ..course-row("COMP 3511", "Operating Systems", "2024–25 Fall", "A+ · 1st", top: true),
    ..course-row("COMP 3111H", "Honors Software Engineering", "2025–26 Fall", "A+ · 1st", top: true),
    ..course-row("COMP 3031", "Principles of Programming Languages", "2024–25 Fall", "A+ · 1st", top: true),
    ..course-row("COMP 3021", "Java Programming", "2024–25 Fall", "A+"),
    ..course-row("COMP 2711", "Discrete Mathematical Tools for Computer Science", "2024–25 Fall", "A+"),
    ..course-row("COMP 2611", "Computer Organization", "2023–24 Spring", "A+ · 1st", top: true),
    ..course-row("COMP 2211", "Exploring Artificial Intelligence", "2023–24 Fall", "A+ · 1st", top: true),
    ..course-row("COMP 2012", "Object-Oriented Programming and Data Structures", "2023–24 Spring", "A+"),
    ..course-row("COMP 2011", "Programming with C++", "2023–24 Fall", "A+ · 1st", top: true),
  )
  #v(5pt)
  #text(size: 9.2 * tex-pt)[_Fall 2026–27:_ MATH 2131 Honors Linear & Abstract Algebra I, MATH 2411 Applied Statistics, COMP 4981H Honors Thesis.]
]
#v(gaps.entry)
#block(breakable: false, inset: entry-inset)[
  == University of Pennsylvania #h(1fr) #text(weight: "regular", size: 9.5 * tex-pt)[_Spring 2026 Exchange · GPA 4.00/4.00_]
  #v(3pt)
  #grid(
    columns: (auto, 1fr, auto, auto),
    column-gutter: (10pt, 12pt, 14pt),
    row-gutter: 3.5pt,
    align: (left, left, right, right),
    ..course-row("CIS 5450", "Big Data Analytics (Graduate)", "2025–26 Spring", "A"),
    ..course-row("CIS 4480/5480", "Operating Systems Design and Implementation", "2025–26 Spring", "A"),
    ..course-row("CIS 3990", "Intermediate Computer Systems", "2025–26 Spring", "A+", top: true),
    ..course-row("CIS 1921", "Solving Hard Problems in Practice", "2025–26 Spring", "A"),
    ..course-row("CIS 1905", "Rust Programming", "2025–26 Spring", "A"),
    ..course-row("CIS 1904", "Introduction to Haskell Programming", "2025–26 Spring", "A"),
  )
]
