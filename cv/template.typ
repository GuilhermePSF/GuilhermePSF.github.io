// Clean, reusable Typst resume template (Typst 0.14+)

#let accent-color = rgb("#111111")
#let muted-color = rgb("#4a4a4a")
#let rule-color = rgb("#222222")
#let link-color = rgb("#1a1a1a")

#let setup-page(body) = {
  set page(
    paper: "a4",
    fill: white,
    margin: (x: 0.45in, top: 0.4in, bottom: 0.42in),
  )

  set text(
    font: "Atkinson Hyperlegible Next",
    size: 8.9pt,
    fill: accent-color,
    lang: "en",
    region: "us",
  )

  show raw.where(block: false): set text(size: 0.88em, fill: rgb("#222222"))

  set par(
    leading: 0.64em,
    spacing: 0.68em,
    justify: false,
  )

  set list(
    marker: text(fill: muted-color)[•],
    indent: 0.45em,
    body-indent: 0.45em,
    spacing: 0.68em,
  )

  show heading.where(level: 2): it => block(
    width: 100%,
    above: 0pt,
    below: 0.68em,
    breakable: false,
  )[
    #stack(
      dir: ttb,
      spacing: 0.26em,
      text(size: 9.4pt, weight: "bold", tracking: 0.065em, fill: accent-color)[#upper(it.body)],
      line(length: 100%, stroke: 0.75pt + rule-color),
    )
  ]

  body
}

#let cv-header(profile) = {
  stack(
    dir: ttb,
    spacing: 0.65em,
    box(width: 100%)[
      #text(size: 20.5pt, weight: "bold", tracking: 0.015em, fill: accent-color, top-edge: "cap-height", bottom-edge: "baseline")[#upper(profile.name)]
      #h(1fr)
      #text(size: 9.1pt, weight: "bold", tracking: 0.055em, fill: muted-color, top-edge: "cap-height", bottom-edge: "baseline")[#upper(profile.location)]
    ],
    {
      set text(size: 8.2pt, fill: muted-color)
      let sep = [#h(1fr)#text(fill: rgb("#bbbbbb"))[|]#h(1fr)]
      box(width: 100%)[
        #profile.phone#sep#link("mailto:" + profile.email)[#profile.email]#sep#link(profile.linkedin-url)[#profile.linkedin-label]#sep#link(profile.github-url)[#profile.github-label]#sep#link(profile.portfolio-url)[#profile.portfolio-label]
      ]
    },
  )
  v(0.25em)
}

#let experience-entry(item) = {
  let header = stack(
    dir: ttb,
    spacing: 0.38em,
    grid(
      columns: (1fr, auto),
      column-gutter: 0.8em,
      align: (left + horizon, right + horizon),
      text(size: 9.5pt, weight: "bold", fill: accent-color)[#item.role],
      text(size: 8.2pt, fill: muted-color)[#item.date],
    ),
    grid(
      columns: (1fr, auto),
      column-gutter: 0.8em,
      align: (left + horizon, right + horizon),
      text(size: 8.7pt, style: "italic", fill: rgb("#333333"))[#item.org],
      text(size: 8.1pt, fill: muted-color)[#item.at("meta", default: "")],
    ),
  )
  block(width: 100%, breakable: false, below: 1.1em)[
    #if item.bullets.len() > 0 {
      stack(dir: ttb, spacing: 0.72em, header, list(..item.bullets))
    } else {
      header
    }
  ]
}

#let education-entry(item) = {
  block(width: 100%, breakable: false, below: 0.5em)[
    #stack(
      dir: ttb,
      spacing: 0.32em,
      grid(
        columns: (1fr, auto),
        column-gutter: 0.8em,
        align: (left + horizon, right + horizon),
        text(size: 9.5pt, weight: "bold", fill: accent-color)[#item.degree],
        text(size: 8.2pt, fill: muted-color)[#item.date],
      ),
      text(size: 8.7pt, style: "italic", fill: rgb("#333333"))[#item.institution],
    )
  ]
}

#let project-entry(item) = {
  block(width: 100%, breakable: false, below: 1.1em)[
    #stack(
      dir: ttb,
      spacing: 0.72em,
      grid(
        columns: (1fr, auto),
        column-gutter: 0.8em,
        align: (left + horizon, right + horizon),
        [
          #text(size: 9.3pt, weight: "bold", fill: accent-color)[#item.title]
          #if item.at("badge", default: none) != none {
            [ ]
            text(size: 8.1pt, weight: "bold", fill: muted-color)[(#item.badge)]
          }
          #text(size: 8pt, fill: muted-color)[ #h(0.35em)|#h(0.35em) #item.stack]
        ],
        if item.at("private", default: false) or item.at("url", default: none) == none {
          text(size: 8pt, style: "italic", fill: muted-color)[Private]
        } else {
          link(item.url)[#underline(offset: 2pt, stroke: 0.5pt + muted-color)[#text(size: 8pt, fill: link-color)[GitHub]]]
        },
      ),
      list(..item.bullets),
    )
  ]
}

#let skills-block(skills) = {
  block(width: 100%, breakable: false)[
    #grid(
      columns: (auto, 1fr),
      column-gutter: 0.8em,
      row-gutter: 0.5em,
      align: (left + top, left + top),
      ..skills.pairs().map(((label, value)) => (
        text(size: 8.6pt, weight: "bold", fill: accent-color)[#label:],
        text(size: 8.6pt, fill: accent-color)[#value],
      )).flatten(),
    )
  ]
}
