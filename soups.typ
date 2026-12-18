/*
SOUPS Typst Template

History:
  v2026.12.17     initial version by Nathan Malkin

Exports:
  appendix        use to switch headings to lettered numbering for appendix
  noindent        suppress first-line indent on the next paragraph
  paragraph       bold paragraph heading
  soups           the SOUPS paper template

Parameters of soups:
  title           paper title
  authors         array of (name:, affiliation:) dictionaries, or arbitrary content
  plain-author    author string (or array of strings) for PDF metadata
  page-numbers    show page numbers; set to false for camera-ready (default: true)
  anonymous       hide authors, including PDF metadata, for submission (default: true)
*/

#let _suppress-indent = state("suppress-indent", false)

#let noindent = _suppress-indent.update(true)

#let appendix(body) = {
  set heading(numbering: "A.1")
  counter(heading).update(0)
  body
}

#let paragraph(title, above: 9.5pt, suffix: "", gap: 1em) = {
  parbreak()
  block(height: 0pt, above: above, below: 0pt)[]
  _suppress-indent.update(true)
  text(weight: "bold")[#title#suffix]
  h(gap)
}

#let soups(
  title: none,
  authors: (),
  plain-author: none,
  page-numbers: true,
  anonymous: true,
  body,
) = {
  let copyright = [
    Copyright is held by the author/owner. Permission to make digital or hard copies of all or part of this work for personal or classroom use is granted without fee.\
    _USENIX Symposium on Usable Privacy and Security (SOUPS)_ 2027.\
    August~8--10,~2027, Denver,~CO,~United~States.
  ]
  let url-blue = rgb(0, 0, 179)
  let cite-red = rgb(179, 0, 0)
  let ref-green = rgb(0, 204, 0)

  let serif-fonts = (
    "Times New Roman",
    "Nimbus Roman",
    "TeX Gyre Termes",
    "Liberation Serif",
  )
  let math-fonts = (
    "STIX Two Math",
    "Cambria Math",
    "TeX Gyre Termes Math",
    "New Computer Modern Math",
  )
  let mono-fonts = (
    "Courier New",
    "Courier",
    "Nimbus Mono PS",
    "TeX Gyre Cursor",
    "Liberation Mono",
  )
  let mono-condense = 85%
  let page-center = 4.25in
  let no-indent-internal = (amount: 0pt, all: false)

  let condensed-token(s, fill: black) = box(
    scale(x: mono-condense, reflow: true, text(
      font: mono-fonts,
      ligatures: false,
      fill: fill,
      s,
    )),
  )

  let first-column-footnotes() = query(footnote).filter(fn => {
    let loc = fn.location()
    loc.page() == 1 and loc.position().x < page-center
  })

  let copyright-block = box(width: 100%, height: 90pt)[
    #align(bottom)[
      #box(width: 240pt)[
        #set text(size: 8pt)
        #set par(
          leading: 1.46pt,
          justify: false,
          first-line-indent: no-indent-internal,
        )
        #copyright
      ]
    ]
  ]

  set document(
    title: title,
    author: if anonymous or plain-author == none { () } else { plain-author },
  )

  set page(
    paper: "us-letter",
    margin: (x: 0.75in, y: 1in),
    columns: 2,
    footer-descent: 23pt,
    footer: if page-numbers {
      align(center, context counter(page).display())
    } else {
      none
    },
  )
  set columns(gutter: 0.33in)

  set text(
    font: serif-fonts,
    size: 10pt,
    top-edge: 0.7em,
    bottom-edge: -0.3em,
    costs: (hyphenation: 80%),
  )
  show math.equation: set text(font: math-fonts)
  set math.equation(numbering: "(1)")
  show math.equation.where(block: true): it => {
    _suppress-indent.update(false)
    it
  }

  let condensed-mono(s) = s
    .split(" ")
    .map(p => if p.len() > 0 { condensed-token(p) })
    .join([ ])

  set raw(theme: none)
  show raw: set text(font: mono-fonts, size: 10pt, ligatures: false)
  show raw.where(block: false): it => condensed-mono(it.text)
  show raw.where(block: true): it => {
    _suppress-indent.update(false)
    block(
      above: 11.5pt,
      below: 11.5pt,
      scale(x: mono-condense, reflow: true)[
        #set par(leading: 2pt)
        #it
      ],
    )
  }

  set par(
    justify: true,
    first-line-indent: (amount: 1em, all: true),
    leading: 1.96pt,
    spacing: 1.96pt,
    justification-limits: (
      spacing: (min: 70%, max: 130%),
      tracking: (min: -0.015em, max: 0.015em),
    ),
  )
  show par: it => {
    if not it.first-line-indent.all {
      it
    } else if it.first-line-indent.amount == 0pt {
      it
      _suppress-indent.update(false)
    } else {
      context {
        if _suppress-indent.get() {
          par(first-line-indent: no-indent-internal, it.body)
          _suppress-indent.update(false)
        } else {
          it
        }
      }
    }
  }
  show quote.where(block: true): it => {
    _suppress-indent.update(false)
    set par(first-line-indent: 0pt, spacing: 5.8pt)
    block(above: 11pt, below: 11pt, inset: (x: 2em), it.body)
  }

  show link: it => {
    if type(it.dest) == str {
      set text(fill: url-blue)
      it
    } else {
      it
    }
  }
  show cite: it => {
    show regex("\\d+"): set text(fill: cite-red)
    it
  }
  show ref: it => {
    if it.element != none {
      show regex("\\d+(\\.\\d+)*"): set text(fill: ref-green)
      it
    } else {
      it
    }
  }
  show footnote: it => {
    show super: set text(fill: ref-green)
    it
  }

  set footnote.entry(
    separator: line(length: 40%, stroke: 0.4pt),
    clearance: 9pt,
    gap: 3pt,
    indent: 1em,
  )
  show footnote.entry: it => {
    let styled-fn = {
      set text(size: 8pt)
      set par(leading: 1.5pt, first-line-indent: no-indent-internal)
      it
    }
    context {
      let col1-fns = first-column-footnotes()
      if (
        col1-fns.len() > 0 and it.note.location() == col1-fns.last().location()
      ) {
        block[
          #styled-fn
          #copyright-block
        ]
      } else {
        styled-fn
      }
    }
  }

  let block-heading(it, above, below, size: none) = block(
    above: above,
    below: below,
    sticky: true,
    {
      set text(size: size) if size != none
      if it.numbering != none {
        counter(heading).display(it.numbering)
        h(1em)
      }
      it.body
      _suppress-indent.update(true)
    },
  )

  set heading(numbering: "1.1")
  show heading.where(level: 1, body: [Abstract]): set heading(numbering: none)
  show heading: it => {
    set par(justify: false, first-line-indent: no-indent-internal)
    if it.level == 1 and it.body == [Abstract] {
      block(above: 0pt, below: 4.5pt, sticky: true, width: 100%, {
        align(center, text(size: 12pt, weight: "bold", it.body))
        _suppress-indent.update(true)
      })
    } else if it.level == 1 {
      block-heading(it, 18pt, 11.7pt, size: 12pt)
    } else if it.level == 2 {
      block-heading(it, 17pt, 8.1pt, size: 12pt)
    } else if it.level == 3 {
      block-heading(it, 14pt, 9.7pt)
    } else {
      paragraph(it.body, suffix: ".")
    }
  }

  set place(clearance: 18pt)
  set figure(gap: 14pt, placement: auto)
  set figure.caption(separator: [: ])
  show figure.where(placement: none): it => {
    _suppress-indent.update(false)
    block(above: 11pt, below: 11pt, it)
  }
  show figure.where(kind: table): set figure(gap: 10pt)
  show figure.where(kind: table): set figure.caption(position: top)
  set table(inset: (x: 6pt, y: 1.5pt))
  show table: set par(first-line-indent: no-indent-internal)
  show figure.caption: it => {
    set par(leading: 2pt, first-line-indent: no-indent-internal)
    layout(size => {
      if measure(it).width <= size.width {
        align(center, it)
      } else {
        align(left, it)
      }
    })
  }

  let list-marker(m) = box(width: 1.5em, align(right, m))

  set list(
    body-indent: 0.5em,
    spacing: 0.85em,
    marker: (list-marker[•], list-marker[–], list-marker[\*]),
  )
  set enum(
    body-indent: 0.5em,
    spacing: 0.85em,
    numbering: n => list-marker[#n.],
  )
  set terms(
    hanging-indent: 20pt,
    separator: h(0.5em),
    spacing: 8pt,
    tight: false,
  )
  show selector.or(list, enum, terms): it => {
    _suppress-indent.update(false)
    set par(first-line-indent: 0pt)
    block(above: 1em, below: 1em, it)
  }

  // Condensed blue URL, joined with zero-width spaces to allow breaks after delimiters
  let condensed-url(u) = {
    let chunks = u.matches(regex("[^/._?&-]+[/._?&-]*|/")).map(m => m.text)
    chunks.map(c => condensed-token(c, fill: url-blue)).join([\u{200b}])
  }

  set bibliography(style: "usenix_plain.csl", title: "References")
  show bibliography: it => {
    set par(
      leading: 0.2em,
      spacing: 0.95em,
      first-line-indent: no-indent-internal,
    )
    show link: l => {
      if type(l.dest) == str {
        set text(font: mono-fonts, ligatures: false)
        l
      } else {
        l
      }
    }
    // Bare URLs
    show regex("https?://[^\\s}]+"): m => {
      let t = m.text
      if t.ends-with(".") or t.ends-with(",") {
        let u = t.slice(0, -1)
        let p = t.slice(-1)
        [#link(u, condensed-url(u))#p]
      } else {
        link(t, condensed-url(t))
      }
    }

    // BibTeX/Hayagriva workarounds
    // Literal \url{...} in note fields
    show regex("\\\\url\\{[^}]+\\}"): m => {
      let u = m.text.slice(5, -1)
      link(u, condensed-url(u))
    }
    // Literal \relax tokens in author names
    show regex("\\\\relax\\s*"): ""
    // LaTeX ~ -> NBSP, except in /~user URL paths
    show regex("[^/]~"): m => m.text.clusters().slice(0, -1).join() + "\u{00a0}"
    // Quote characters
    show "``": "\u{201c}"
    show "''": "\u{201d}"
    show "'": "\u{2019}"
    // Duplicate punctuation
    show "?.": "?"
    show "!.": "!"

    it
  }

  let title-block = box(width: 100%, height: 2.5in)[
    #v(1fr)
    #v(8pt)
    #align(center)[
      #if title != none {
        block(below: 28.2pt)[
          #set par(
            leading: 3.6pt,
            justify: false,
            first-line-indent: no-indent-internal,
          )
          #text(size: 14.4pt, weight: "bold", title)
        ]
      }
      #if anonymous {
        text(size: 12pt, style: "italic")[Anonymous author(s)]
      } else if type(authors) == array and authors.len() > 0 {
        let author-boxes = authors.map(a => {
          let entry = [
            #set text(size: 12pt)
            #set par(
              leading: 2pt,
              justify: false,
              first-line-indent: no-indent-internal,
            )
            #a.name\
            #text(style: "italic", a.affiliation)
          ]
          box(inset: (x: 6pt), entry)
        })
        layout(size => {
          let rows = ()
          let cur-row = ()
          let cur-w = 0pt
          for b in author-boxes {
            let w = measure(b).width
            if cur-row.len() > 0 and cur-w + 12pt + w > size.width {
              rows.push(cur-row)
              cur-row = (b,)
              cur-w = w
            } else {
              if cur-row.len() > 0 { cur-w += 12pt }
              cur-row.push(b)
              cur-w += w
            }
          }
          if cur-row.len() > 0 { rows.push(cur-row) }
          stack(
            spacing: 8pt,
            ..rows.map(row => block(width: 100%, above: 0pt, below: 0pt)[
              #h(1fr)#row.join([#h(12pt)#h(0.17fr)])#h(1fr)
            ]),
          )
        })
      } else if authors != none and authors != () {
        set text(size: 12pt)
        authors
      }
    ]
    #v(1fr)
  ]

  place(top, scope: "parent", float: true, clearance: 0pt, title-block)

  context {
    if first-column-footnotes().len() == 0 {
      place(bottom, float: true, clearance: 0pt, copyright-block)
    }
  }

  body
}
