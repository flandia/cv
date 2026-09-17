# Harry Li's CV

An A4 résumé written in Typst, combining programming-language research,
software delivery, and technical leadership. It uses TeX Gyre Pagella and a
single-column layout with black body text, navy blue headings, and navy displayed-address links and black named links, inspired by Jake's Resume.

The current CV fits one A4 page with 28pt top, 32pt bottom, and 36pt side
margins. It retains 3pt row spacing and body-size bullet markers.

## Build

Install Typst, then run from the repository root:

```powershell
New-Item -ItemType Directory -Force output/pdf | Out-Null
typst compile --font-path fonts main.typ output/pdf/harry-li.pdf
```

The bundled fonts are loaded directly; system font installation is optional.

## Files

- `main.typ`: the active CV, with literal content in ordinary Typst headings, paragraphs, and lists.
- `resume.typ`: the shared template using Typst set and show rules for typography and spacing.
- `CONTEXT.md`: recruiting goals and tailoring context.
- `AGENTS.md`: editing and verification rules for agents.
- `fonts/`: fonts grouped by family, with their licenses.
- `output/pdf/harry-li.pdf`: the current combined CV.
- `output/cv-verification.json`: verification record for the combined CV.
- `output/story-review.md`: narrative decisions and contribution boundaries.
- `output/hr-review-2026-09-16.md`: fresh HR perspectives, proofreading decisions, and link validation.
- `output/rankings-evidence.md`: verified upstream sources for the Rankings analytics description.

All links remain upright and underlined. Displayed URLs and contact addresses
use navy; named advisor links retain black body text.

Edit content directly in `main.typ` and keep layout rules in `resume.typ`.
The document has no content dictionary, custom entry function layer, or runtime
ordering switch.

## Layout and verification

Sections appear in this order: Education, Research Experience,
Technical Experience, and Honors & Awards. Technical Experience lists
UST Rankings, USThing, then Undergraduate Teaching Assistant.
Spacing is controlled centrally in `resume.typ` using literal point values:
2pt between wrapped lines, 3pt between rows, and 8pt between entries and
sections; 4pt before the manuscript. Bullet markers inherit the body font size
and baseline. The contact-to-Education gap has an 8pt minimum plus fractional
space, so it expands to align the final content with the bottom margin when
the CV fits one page.

After changing the layout, inspect the rendered PDF and check the page
count, text extraction, and font embedding. Record the current verification
in `output/cv-verification.json`.

## Preserved comparisons

These PDFs are historical comparisons, separate from the active build:

- `output/pdf/harry-li-quant.pdf`: the pre-refactor baseline.
- `output/pdf/harry-li-engineering.pdf`: the previous engineering variant.
- `output/pdf/harry-li-research.pdf`: the previous research variant.

Preserve `output/refactor-verification.json` with the baseline. It records the
layout-preserving refactor before content tailoring: zero differing pixels
at 144, 288, and 600 DPI, with identical text spans and links. That record
is historical evidence; it does not verify the current combined CV.

## Layout comparison

Three PDFs show identical wording, body-size bullets, and 3pt row spacing:

- `output/pdf/harry-li.pdf`: 3pt rows, 8pt entry/section gaps, 4pt manuscript gap, and 28pt top, 32pt bottom, and 36pt side margins; one page.
- `output/pdf/harry-li-gaps.pdf`: 6pt below section headings and between entries,
  retaining 8pt between sections and 36pt margins; one page.
- `output/pdf/harry-li-margins.pdf`: 28pt top/bottom margins and 8pt gaps; one page.

The alternatives are comparison snapshots with the earlier 8pt manuscript gap,
awaiting the user's choice. A now fits one page with 28pt top and 32pt bottom margins.
Their settings, source hashes, and checks are in `output/layout-comparison.json`.
