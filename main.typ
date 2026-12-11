#import "resume.typ": body, contact, dt, gaps, header, loc, manuscript, resume, role

#let LP = link("https://cse.hkust.edu.hk/~parreaux/author/lionel-parreaux/")[Prof. Lionel Parreaux]
#let OB = link("https://obastani.github.io/")[Prof. Osbert Bastani]
#let SM = link("https://mell.ac/")[Dr. Stephen Mell]
#let DT = link("https://www.cse.ust.hk/~desmond/")[Prof. Desmond Tsoi]
#let CL = link("https://cse.hkust.edu.hk/~lixin/")[Prof. Cindy Li]

#set page(
  paper: "a4",
  margin: (top: 24pt, bottom: 32pt, x: 32pt),
  footer-descent: 12pt,
  footer: context {
    let current = counter(page).get().first()
    let total = counter(page).final().first()
    set text(size: 8.5pt, fill: luma(100))
    if current > 1 [Harry Y. H. Li]
    h(1fr)
    [Page #current of #total]
  },
)
#show: resume
#set document(title: "Harry Y. H. Li - Curriculum Vitae")

#let award(title, issuer, years) = grid(
  columns: (1fr, auto),
  column-gutter: gaps.block,
  [#title #text(weight: "regular")[·~#issuer]],
  text(weight: "regular", style: "italic", years),
)

#show table: set block(spacing: gaps.paragraph)
#let coursework = table.with(
  columns: (auto, 1fr, auto, auto),
  align: (left, left, right, right),
  stroke: none,
  inset: 0pt,
  column-gutter: gaps.block,
  row-gutter: gaps.paragraph,
)
#let course-row(code, title, term, grade, top: false) = (
  strong(code),
  title,
  emph(term),
  text(weight: "bold", fill: if top { color.navy } else { black }, grade),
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

= Education

== The Hong Kong University of Science and Technology #loc[Hong Kong SAR]
#role[Bachelor of Engineering in Computer Science]
#dt[Sep. 2023 – May 2027 (expected completion)]

- CGA: *4.218/4.300* (*4.300* term GPA every HKUST term since Fall 2024; Dean’s List all 5 eligible regular terms).
- Class Rank: *2/170* (ranked *1/170* in Spring 2026). *A+* in all Computer Science courses, ranking *1st in 9 of 14* graded CS classes (64%; see Selected Coursework).
- Honors Thesis (COMP 4981H): *Flow-Based Program Optimization*. Advisor: #LP.

== University of Pennsylvania #loc[Philadelphia, PA, USA]
#role[Exchange Program, School of Engineering and Applied Science]
#dt[Jan. 2026 – May 2026]

- Nominated by HKUST School of Engineering for outbound exchange; GPA: *4.00/4.00* across 6 Computer and Information Science courses, including graduate-level CIS 5450 and CIS 4480/5480 (*A+* in CIS 3990).

= Publications & Preprints

#manuscript[
  *When Everything Flows Together: A Unified Polyvariant Analysis Framework \
  for Optimizing Impure Higher-Order Programs*

  Yijia Chen, *Harry Y. H. Li*, and Lionel Parreaux

  _Submitted to ECOOP 2027 (under review) · Work conducted at HKUST_
]

#manuscript[
  *PopPy: Opportunistically Exploiting Parallelism in Python Agentic Workflows*

  Stephen Mell, David Mell, *Harry Y. H. Li*, Zhihao Jia, Konstantinos Kallas, Steve Zdancewic, and Osbert Bastani

  _arXiv preprint (#link("https://arxiv.org/abs/2605.18697")[arxiv.org/abs/2605.18697]) and submitted to ASPLOS 2027 (under review)_
]

= Honors & Awards

== #award("IET Prize 2025", "IET Hong Kong", "2025–26")

Academic excellence, leadership, and service (*sole recipient university-wide at HKUST*).

== #award("Best Undergraduate Teaching Assistant Award", "Dept. of CSE, HKUST", "2024–25")

Recognized for exceptional teaching, dedication, and impact on student learning (*1 of 2 main awardees*).

== #award("Mr & Mrs Poon Kuen Seng Memorial Scholarships", "Dept. of CSE, HKUST", "2024–25, 2025–26, 2026–27")

Merit scholarship for top academic achievement in CSE (*2 new recipients per cohort*; renewed 3 consecutive years).

== #award("HKUST Alumni Endowment Fund High Flyers Program Scholarship", "HKUST", "2023–24")

Recognizing high-achieving undergraduates in Computer Science and AI (*4 recipients university-wide*).

== #award("AEON Credit Service (Asia) Scholarships", "HKUST", "2024–25, 2025–26")

Merit scholarship for outstanding academic performance (*15 in 2024–25; 20 in 2025–26 university-wide*).

== #award("Fung Scholarships", "Victor and William Fung Foundation", "2025–26")

Competitive scholarship supporting overseas exchange at UPenn and global leadership (*33 recipients university-wide*).

== #award("University’s Scholarship Scheme for Continuing Undergraduate Students", "HKUST", "2024–25, 2025–26, 2026–27")

Top-tier institutional merit scholarship awarded to the *top 2%* of continuing undergraduates university-wide.

== #award("Talent Development Scholarship", "HKSAR Government Scholarship Fund", "2025–26")

Government scholarship recognizing demonstrated talent and achievement beyond academics.

== #award("Reaching Out Award", "HKSAR Government Scholarship Fund", "2025–26")

Government award supporting meritorious outreaching and international learning experiences.

== #award("Best Undergraduate Teaching Assistant Award — Honorable Mention", "Dept. of CSE, HKUST", "2023–24")

Departmental recognition for strong undergraduate teaching support in introductory programming courses.

== #award("University Admissions Scholarship", "HKUST", "2023–24")

Merit entrance scholarship awarded to top incoming undergraduates.

== #award("Dean’s List", "School of Engineering, HKUST", "2023–26")

Awarded in all 5 eligible regular HKUST terms (2023–24 Fall & Spring, 2024–25 Fall & Spring, 2025–26 Fall).

= Research Experience

== The Hong Kong University of Science and Technology #loc[Hong Kong SAR]
#role[Undergraduate Thesis Researcher (COMP 4981H), Flow-Based Program Optimization]
#dt[2026 – 2027 (Ongoing)]

Advisor: #LP

- Investigating how reusable flow analysis—grouping related producers and consumers (such as functions and their call sites) into flow webs—can enable behavior-preserving compiler optimizations in MLscript, TACO Lab’s experimental programming language.
- Built and integrated an interprocedural *effect-analysis prototype* into MLscript’s eta-expansion optimization, propagating side effects across recursive and imported calls to avoid transformations that move observable effects or state mutations; contributed to the *ECOOP 2027* submission.
- Exploring further flow-based optimization directions, including caching reusable analysis results in symbols, extending flow webs to constructors and destructors, and generalizing dead-code transformations.

== University of Pennsylvania #loc[Philadelphia, PA, USA]
#role[Research Collaborator & Summer Research Intern, Program Analysis and Compilation]
#dt[Jan. 2026 – Present]

Advisors: #OB and #SM

- Extended PopPy, a compiler for automatically parallelizing Python agentic workflows, with *control transfer statements* (early _return_, _break_, and _continue_) and a general _for/while_ loop construct in its intermediate language Bezoar; formalized the extension’s syntax, semantics, and lowering to core Bezoar.
- Contributed to control-flow transformations, iterator sequencing, memory scheduling, and adaptation of agent-workflow evaluation benchmarks for the *ASPLOS 2027* manuscript.
- Designing a *unified effect system* to broaden PopPy’s support for side effects such as object mutation and I/O, connecting directly with my HKUST honors thesis on flow-based program optimization.

== The Hong Kong University of Science and Technology #loc[Hong Kong SAR]
#role[Undergraduate Researcher (UROP), Programming Language Design and Implementation]
#dt[Sep. 2024 – Dec. 2025]

Advisor: #LP

- Completed four UROP terms (including UROP 3200 with mini-conference experience), investigating how to support ad hoc polymorphism in MLscript while keeping compilation independent of full type inference.
- Developed a post-elaboration *resolution pass* (resolving forward references, chained member accesses, and overloaded definitions) and a minimal *module-system* approach for operator overloading, type classes, contextual parameters, multiple parameter lists, and eta expansion; investigated a type-theoretic formalization of the module system.
- Explored control-flow analysis to lift the module system’s restrictions and found simple *0-CFA* sufficient for MLscript’s ad hoc-polymorphism use cases, establishing the foundation for my honors thesis.

== University of Oregon #loc[Eugene, OR, USA]
#role[Participant, #link("https://www.cs.uoregon.edu/research/summerschool/summer26/")[Oregon Programming Languages Summer School (OPLSS 2026)]]
#dt[Summer 2026]

- Attended the intensive two-week international summer school on programming language theory (_Types, Proofs, and Program Logics_).

= Industry & Applied Engineering Experience

== Jane Street #loc[Hong Kong SAR]
#role[Incoming Software Engineering Intern]
#dt[Summer 2027]

- Selected to join Jane Street’s Hong Kong office as a Software Engineering Intern in Summer 2027.

== GREAT Smart Cities Institute, HKUST #loc[Hong Kong SAR]
#role[Student Intern]
#dt[Summer 2024 – Fall 2025]

- Built computer-vision tooling to automate urban traffic-data processing and analysis for HKUST’s interdisciplinary Smart Cities institute.
- Integrated processed traffic outputs with GIS software for spatial visualization and traffic-pattern analysis, improving the research team’s data workflows.

= Campus Leadership & Community Impact

== USThing Team, Student Society #loc[Hong Kong SAR]
#role[Executive Committee, Core Member, Head of Backend & App Team Leader · #link("https://usthing.xyz")[usthing.xyz]]
#dt[Fall 2023 – Present]

- Led the revival of HKUST’s dormant flagship student-run campus app through an intensive Summer 2024 rebuild, restoring essential daily campus services for the university community.
- Lead engineering teams across a *26-member* student society, mentoring fellow developers and sustaining reliable operations through peak campus periods such as course enrollment.
- Served *17,000+ active users* over 90 days, with peak daily usage exceeding *9,000+ users*, making USThing a cornerstone of everyday campus life at HKUST.

== UST Rankings #loc[Hong Kong SAR]
#role[Webmaster · #link("https://ust-rankings.com")[ust-rankings.com]]
#dt[Jan. 2024 – Present]

- Created and maintain an independent HKUST course and instructor analytics platform uniting community reviews, official Student Feedback Questionnaire results, and course schedules to promote teaching transparency and informed academic planning.
- Designed a continuously updated data curation and statistical adjustment process to provide fair, balanced course comparisons across terms despite uneven student feedback volume.
- Recorded approximately *20,000 active users* during a four-week course-selection period, serving as a widely relied-upon planning resource across HKUST.

= Teaching & Educational Initiatives

== Department of Computer Science and Engineering, HKUST #loc[Hong Kong SAR]
#role[Undergraduate Teaching Assistant & Main TA]
#dt[Spring 2024 – Present]

- *Main TA* for COMP 1023 (_Introduction to Python Programming_, Fall 2025 & Fall 2026; coordinator: #DT), independently teaching weekly tutorial sections and preparing assignments, tutorial guides, lecture notes, and self-tests.
- Served across *9 term appointments* supporting COMP 1023 (Python), COMP 2011 (C++), and COMP 2012 (Object-Oriented Programming and Data Structures; coordinator: #link("https://cse.hkust.edu.hk/faculty/mak/")[Prof. Brian Mak]) across regular, winter, and summer terms.
- Recognized with the *Best UGTA Award (2024–25)* and *Honorable Mention (2023–24)*.

== CSE Request System (CRS) #loc[HKUST Independent Work Project]
#role[Lead Developer · #link("https://crs.cse.ust.hk")[crs.cse.ust.hk]]
#dt[Fall & Winter 2025–26]

Advisor: #DT

- Built a unified administrative platform streamlining class swaps, absence reporting, and assignment deadline extensions for students and instructors across *4 core CSE courses* (COMP 1023, COMP 2011, COMP 2012, COMP 2211), serving *2,000+ active users*.
- Mentored subsequent student developers to support smooth handover, sustained departmental adoption, and ongoing development.

== Intelligent Feedback and Style Coach for Programmers #loc[HKUST Independent Work Project]
#role[Developer · #link("https://fsc.flandia.dev")[fsc.flandia.dev]]
#dt[Fall 2026–27]

Advisor: #DT

- Created an interactive editor and web coaching tool providing novice Python learners with code-local feedback on correctness, clarity, and efficiency alongside clear explanations and student-controlled edit previews.
- Evaluated feedback quality on a *450-case* course-derived and multi-issue benchmark with paired controls.

== AI Agents as Dynamic, Adaptive Language Assessors #loc[Cross-University Independent Work Project]
#role[Developer]
#dt[Spring 2024–25 & Fall 2025–26]

Co-Advisors: #DT (HKUST) and Prof. Mei Yi Angel Lin (The Education University of Hong Kong)

- Developed a cross-university multimodal AI learning application enabling Mandarin- and Cantonese-speaking learners to practice conversational English with adaptive skill assessment and contextual translation assistance.

= University Governance & Academic Service

== Hall Affairs and Operations Committee (HAOC), HKUST #loc[Hong Kong SAR]
#role[Student Representative]
#dt[2026–27 Residential Year]

- Nominated by #CL to serve on HKUST’s #link("https://shrl.hkust.edu.hk/about/governance/hall-affairs-and-operations-committee")[Hall Affairs and Operations Committee], contributing a student perspective on university-level hall-residence appeal reviews and the interpretation of hall policies.

== AI Literacy Initiative Workshops, Hall X, HKUST #loc[Hong Kong SAR]
#role[Co-Developer (In Preparation)]
#dt[2026–27]

- Collaborating with #CL and fellow students to build AI literacy among Hall X residents, including non-technical first-year students, through two beginner-friendly 90-minute hands-on workshops:
- _Introduction to AI and Agents: A Practical Starter Kit_ — structured practice in specifying tasks, supplying context, and verifying outputs with reusable prompting templates and checklists.
- _Everyday Agentic Workflows: From Chatting to Getting Things Done_ — guided multi-step student workflows covering information gathering, document preparation, privacy protection, and review of consequential actions without requiring programming background.

== ICFP 2026 (International Conference on Functional Programming) #loc[ACM SIGPLAN]
#role[Artifact Evaluation Committee Member]
#dt[2026]

- Served on the #link("https://icfp26.sigplan.org/committee/icfp-2026-artifact-evaluation-organization-committee")[ICFP 2026 Artifact Evaluation Committee] (co-chaired by Son Ho and #LP), evaluating research artifacts submitted to a premier international programming languages conference.

== APLAS / ATVA 2026 #loc[Hosted at HKUST]
#role[Student Volunteer]
#dt[Dec. 1–4, 2026]

- Serving as a student volunteer supporting #link("https://conf.researchr.org/home/aplas-atva-2026")[APLAS / ATVA 2026], two international programming languages and formal verification conferences hosted on campus at HKUST.

== Student-Staff Liaison Committee (SSLC), Dept. of CSE, HKUST #loc[Hong Kong SAR]
#role[Undergraduate Student Representative]
#dt[May 2025]

- Represented CSE undergraduates at the 32nd SSLC meeting to convey student perspectives on curriculum and teaching support to departmental faculty.

= Selected Coursework

== The Hong Kong University of Science and Technology
#role[A+ in all 14 graded CS classes · *1st in 9 of 14* (64%)]

#coursework(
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

_Fall 2026–27:_ MATH 2131 Honors Linear & Abstract Algebra I, MATH 2411 Applied Statistics, COMP 4981H Honors Thesis.

== University of Pennsylvania
#role[Spring 2026 Exchange · GPA 4.00/4.00]

#coursework(
  ..course-row("CIS 5450", "Big Data Analytics (Graduate)", "2025–26 Spring", "A"),
  ..course-row("CIS 4480/5480", "Operating Systems Design and Implementation", "2025–26 Spring", "A"),
  ..course-row("CIS 3990", "Intermediate Computer Systems", "2025–26 Spring", "A+", top: true),
  ..course-row("CIS 1921", "Solving Hard Problems in Practice", "2025–26 Spring", "A"),
  ..course-row("CIS 1905", "Rust Programming", "2025–26 Spring", "A"),
  ..course-row("CIS 1904", "Introduction to Haskell Programming", "2025–26 Spring", "A"),
)
