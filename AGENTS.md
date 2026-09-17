# CV context

- Personal, ATS-conscious Typst résumé for Yu Hong Harry Li. Maintain one combined CV that connects programming-language research, sustained software delivery, and technical leadership. Keep it clear, direct, and consistent. The current main CV fits one A4 page with 28pt top, 32pt bottom, and 36pt side margins, and 3pt rows. Preserve it when changing layout; do not reintroduce omitted details solely from older narrative notes.
- Retain the Quant ordering: Education → Research Experience → Technical Experience (UST Rankings first, then USThing and Undergraduate Teaching Assistant) → Honors & Awards. Keep the order literal, without a runtime ordering switch.
- Chosen font: **TeX Gyre Pagella**. Current design is single-column with black body text and navy blue (`color.navy`) section headings and rules; links are upright and underlined, based on Jake's Resume. Displayed destination addresses use navy; named links inherit their existing text color (black in the body).
- Use the same two-line entry header throughout: bold institution/project and regular location on the first line; italic degree/role and dates on the second. Project URLs follow the role, upright, underlined, and navy. Advisor names link to verified profile pages and stay black. The shared rule treats omitted URL/contact schemes and spaces in phone numbers as equivalent visible addresses.
- Spacing follows shared rules in `resume.typ`, expressed directly in pt: wrapped lines 2pt; entry header lines, advisor lines, separate bullets, and manuscript paragraphs share a 3pt row gap; research bullets-to-manuscript 4pt; heading-to-content, entries, and sections 8pt. The contact gap uses `#v(1fr)` plus a strong `#v(gaps.section)` to retain an 8pt minimum. Markers inherit the body font size and baseline. The earlier custom unit and marker baseline correction have been removed.
- `main.typ` holds the literal CV content in ordinary headings, paragraphs, and lists. `resume.typ` is the shared template using Typst set and show rules. Keep this structure without content dictionaries or custom entry functions. Read `CONTEXT.md` when tailoring for recruiting goals, `README.md` for structure and build instructions, and `output/story-review.md` when revisiting the combined narrative, and `output/hr-review-2026-09-16.md` when revisiting proofreading or application readiness.

## Content agreements

- Use US English throughout the CV; preserve official names and manuscript titles. Do not invent accomplishments, metrics, finance experience, or graduation changes. Confirm substantive factual updates.
- Keep the short claim `A+ in all Computer Science courses`. Use the literal label `Coursework:`; the current HKUST list spans two lines and the Penn GPA/coursework bullet spans one. Use recognizable shortened titles that preserve the subject. HKUST courses come from the transcript; Penn course names are also documented on the personal website. Current courses may appear without implying completion; retain the agreed omission of progress labels.
- Preserve official role titles. UST Rankings uses `Webmaster · Full-Stack and Data Engineering`, covering both frontend/backend development and data work.
- Explain PopPy, Bezoar, and MLscript at first mention. The completed Penn contribution is the design and formalization of extended Bezoar with `control transfer statements` and its lowering to core Bezoar. Later passes in the existing pipeline lower to Opal; the user did not extend the Opal calculus.
- The ongoing PopPy work designs a unified effect system, initially focused on mutation, to broaden Python side-effect support. Explain its connection to related flow analyses in the thesis without claiming completed general effect support or identical implemented analyses.
- Introduce MLscript as the lab's experimental programming language. Distinguish the developed resolution pass, implemented minimal module system for ad hoc polymorphism such as type classes, and exploratory control-flow analysis intended to replace the limited module-based implementation. The module system's type-theoretic formalization was investigated. Latest user corrections supersede older CV and website descriptions. Use accurate verbs and selective bold emphasis.
- Show the manuscript title directly, without a `Manuscript` label. Include the full author list in its original order and keep submission status as `Submitted to ASPLOS 2027 (under review)`. Use `gaps.row` between the title, author list, and status.
- UST Rankings connects community reviews and official Student Feedback Questionnaire results to inform academic planning, with in-browser SQL queries. Describe the continuous collection, cleaning, and analysis pipeline separately: community reviews, official feedback, and course context; per-criterion standardization, confidence weighting, time decay, and empirical-Bayes adjustment. Source evidence is in `output/rankings-evidence.md`. Keep usage in a third bullet using a relative four-week window rather than exact calendar dates.
- USThing uses three bullets: technical leadership of the dormant student-built app revival through the summer 2024 rewrite; ongoing app maintenance and leadership of the backend and app teams; then usage. The technical feature inventory was removed at the user's request. Usage shows reach without establishing that a particular change caused it.
- Use two Undergraduate Teaching Assistant bullets: teaching Python tutorials and preparing materials as a main TA for COMP 1023; helping prepare materials and assisting students in C++, OOP, and Data Structures courses. Only the first uses a role label.
- May 2027 is the expected Spring program-completion month, not an established degree-conferral date. Label it `expected completion`; sources are recorded in `output/story-review.md`.
- Active local fonts: Pagella and Font Awesome Free 7.3.0. Typst package `@preview/fontawesome:0.6.2` is available; contact icons are used in the CV header. The contact bar includes phone, email, GitHub, and website; ORCID is omitted.

## Build and verification

- Build: `typst compile --font-path fonts main.typ output/pdf/harry-li.pdf`.
- After layout changes, inspect the rendered PDF and check page count, text extraction, and font embedding. Keep entry and awards blocks together. The current 28pt-top/32pt-bottom-margin layout fits one page. Earlier comparison PDFs and their distinct settings are recorded in `output/layout-comparison.json`. Record current checks in `output/cv-verification.json`. Debug text backgrounds can help measure gaps; remove them before delivery.
- Keep the workspace tidy. Preserve `output/pdf/harry-li-quant.pdf` as the pre-refactor baseline and `output/pdf/harry-li-engineering.pdf` and `output/pdf/harry-li-research.pdf` as prior comparisons. Preserve `output/refactor-verification.json` as historical refactor evidence. These comparisons are not active build targets.

## Installed skills

The Matt Pocock skills in `.agents/skills/` are a reduced set.
Before `ask-matt` or another skill recommends or calls a skill, check that
its folder and `SKILL.md` are present. Skip unavailable handoffs and perform
the relevant work directly using this repo's editing and verification rules.
Do not assume the full upstream collection is installed or reinstall missing
skills unless requested.
