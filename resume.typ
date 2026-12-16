#import "@preview/fontawesome:0.6.2": fa-icon

#let gaps = (
  line: 2pt,
  paragraph: 4pt,
  manuscript: 4pt,
  block: 8pt,
  section: 8pt,
)
#let rule-stroke = 0.35pt + color.navy

#let contact(target, label, icon: none, solid: true) = {
  if type(label) == content and label.func() == [].func() {
    let parts = label.children
    if parts.at(0, default: none) == [ ] { parts = parts.slice(1) }
    if parts.at(-1, default: none) == [ ] { parts = parts.slice(0, -1) }
    label = parts.sum(default: [])
  }
  if icon != none { [#fa-icon(icon, solid: solid, size: 0.8em) ] }
  link(target, label)
}


#let loc(name) = [#h(1fr) #text(weight: "regular", name)]
#let role(body) = [#emph(body)<cv-role>]
#let dt(date) = [#emph([#h(1fr) #date])<cv-date>]

#let manuscript(body) = context {
  let bullet-indent = measure(list([])).width
  block(
    above: gaps.manuscript,
    below: gaps.manuscript,
    stroke: (left: rule-stroke),
    inset: (left: bullet-indent),
    body,
  )
}

#let is-address-link(it) = {
  if type(it.dest) != str or it.dest == "" { return false }
  let plain(body) = {
    if body.has("text") { body.text }
    else if body.has("children") { body.children.map(plain).join() }
    else if body.has("body") { plain(body.body) }
    else { "" }
  }
  let label = plain(it.body)
  let address = it.dest.replace(regex("^(https?://|mailto:|tel:)"), "")
  label == it.dest or label == address or (
    it.dest.starts-with("tel:") and label.replace(" ", "") == address
  )
}

#let cv-section(it) = block(spacing: gaps.section, sticky: true)[
  #text(size: 12pt, weight: "regular", fill: color.navy)[#smallcaps(it.body)]
  #place(dy: gaps.line / 2, line(length: 100%, stroke: rule-stroke))
]

#let cv-block(it) = {
  set block(above: 0pt, below: gaps.paragraph)
  set text(size: 12pt)
  it
}

// * The main CV rule. Use `show: resume` to apply.
#let resume(body) = {
  set document(title: "Harry Y. H. Li - CV", author: "Harry Y. H. Li")
  set text(
    font: "TeX Gyre Pagella",
    size: 10pt,
    lang: "en",
    region: "US",
    top-edge: "ascender",
    bottom-edge: "descender",
  )
  set block(spacing: 0pt)
  set par(leading: gaps.line, spacing: gaps.paragraph)
  set list(spacing: gaps.paragraph, marker: [·])
  set enum(spacing: gaps.paragraph)

  show selector(list).or(enum): set block(spacing: gaps.paragraph)

  show link: it => {
    set text(fill: color.navy) if is-address-link(it)
    underline(it)
  }

  show heading.where(level: 1): cv-section
  show heading.where(level: 2): cv-block

  body
}

#let header(name) = (..contacts) => [
  #align(center)[
    #set par(spacing: gaps.line)
    #text(size: 24pt, weight: "bold", name)

    #contacts.pos().join([ | ])
  ]

  #context {
    v(1fr)
  }
]


#let body(body) = {
  let wrapper = block.with(breakable: false, inset: (x: 6pt), below: gaps.block)
  let nodes = if body.func() == [].func() { body.children } else { (body,) }
  let group = ()
  for node in nodes {
    let level = if node.func() == heading {
      let explicit = node.at("level", default: auto)
      if explicit == auto { node.at("depth", default: 1) } else { explicit }
    }
    if level in (1, 2) {
      if group != () { wrapper(group.join()) }
      group = ()
      if level == 1 {
        node
        continue
      }
    }
    if node.at("label", default: none) == <cv-date> {
      let index = if group.at(-1, default: none) == [ ] { -2 } else { -1 }
      let previous = group.at(index, default: [])
      if previous.at("label", default: none) == <cv-role> {
        group = group.slice(0, index)
        group.push(emph([#previous.body #node.body]))
        continue
      }
    }
    if group != () or node not in ([ ], parbreak()) { group.push(node) }
  }
  if group != () { wrapper(group.join()) }
}
