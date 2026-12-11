// One style template for ordinary Typst headings, paragraphs, and lists.
#let tex-pt = 72 / 72.27 * 1pt
#let body-size = 10 * tex-pt
#let gaps = (line: 2pt, row: 3pt, manuscript: 4pt, entry: 8pt, section: 8pt)
#let gaps-zh = (..gaps, line: 3.5pt, row: 4.5pt, manuscript: 6pt, entry: 6pt, section: 8pt, heading: 8pt, contact: 8pt)
#let entry-inset = (left: 10.8pt, right: 5.4pt)

#let resume(body, spacing: gaps) = context {
  let gaps = spacing
  set document(title: "Harry Y. H. Li - Resume", author: "Harry Y. H. Li")
  // Preserve A4 defaults; wrappers may set margins and a smaller body size.
  set page(margin: if page.margin == auto {
    (top: 28pt, bottom: 32pt, left: 36pt, right: 36pt)
  } else { page.margin })
  set text(font: "TeX Gyre Pagella", size: calc.min(body-size, text.size), fill: black, lang: "en", region: "US", ligatures: false,
    top-edge: "ascender", bottom-edge: "descender")
  set par(justify: false, leading: gaps.line, spacing: gaps.row)
  set block(above: 0pt, below: 0pt)
  set heading(numbering: none)
  set list(marker: [·], indent: 0pt, body-indent: 4.6pt,
    tight: false, spacing: gaps.row)
  show emph: it => text(style: "italic", it.body)
  show link: it => {
    let plain(body) = {
      if body.has("text") { body.text }
      else if body.has("children") { body.children.map(plain).join() }
      else if body.has("body") { plain(body.body) }
      else { "" }
    }
    let label = plain(it.body)
    let target = if type(it.dest) == str { it.dest } else { "" }
    // Visible addresses may omit their scheme or group phone digits with spaces.
    let address = target.replace(regex("^(https?://|mailto:|tel:)"), "")
    let explicit = target != "" and (
      label == target or label == address or
      (target.starts-with("tel:") and label.replace(" ", "") == address)
    )
    let styled = text(style: "normal", underline(it))
    if explicit { text(fill: color.navy, styled) } else { styled }
  }
  show heading.where(level: 1): it => block(above: gaps.section, below: 0pt, sticky: true)[
    #set par(spacing: 0pt)
    #text(size: 12 * tex-pt, weight: "regular", fill: color.navy, smallcaps(it.body))
    #block(height: gaps.section, above: 0pt, below: 0pt)[
      #place(top, dy: gaps.line / 2, line(length: 100%, stroke: (paint: color.navy, thickness: 0.398pt)))
    ]
  ]
  show heading.where(level: 2): it => block(above: 0pt, below: gaps.row, sticky: true)[
    #text(size: 10.95 * tex-pt, weight: "bold", it.body)
  ]
  show list: set block(above: gaps.row, below: 0pt)
  body
}

// Chinese edition: matching institution/role sizes and upright Chinese text.
#let resume-zh(body) = {
  let gaps = gaps-zh
  show: resume.with(spacing: gaps)
  set document(title: "Harry Y. H. Li - 中文简历")
  set text(font: "Source Han Serif", lang: "zh", region: "CN", size: body-size)
  show emph: it => text(style: "normal", it.body)
  show heading.where(level: 2): it => block(above: 0pt, below: gaps.row, sticky: true)[
    #text(size: body-size, weight: "bold", it.body)
  ]
  show heading.where(level: 1): it => block(above: gaps.section, below: 0pt, sticky: true)[
    #set par(spacing: 0pt)
    #text(size: 12 * tex-pt, weight: 600, fill: color.navy, it.body)
    #block(height: gaps.heading, above: 0pt, below: 0pt)[
      #place(top, dy: gaps.line / 2, line(length: 100%, stroke: (paint: color.navy, thickness: 0.398pt)))
    ]
  ]
  body
}
