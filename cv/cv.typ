// Curriculum vitae, generated from _data/cv.yml (the same file the website uses).
// Build from the repository root:  sh cv/build.sh
// (equivalent to: typst compile --root . --font-path cv/fonts cv/cv.typ assets/cv/CV.pdf)

#let cv = yaml("/_data/cv.yml")
#let p = cv.profile

// Same palette and type as the website.
#let ink = rgb("#172036")
#let ink2 = rgb("#3a4356")
#let slate = rgb("#5b6578")
#let mist = rgb("#dfe3ea")

#let sans = ("IBM Plex Sans", "IBM Plex Sans KR")
#let sans-ko = ("IBM Plex Sans KR", "IBM Plex Sans")
// IBM's release files name Medium and SemiBold as separate families; list those
// first and fall back to the regular family for installs that group them.
#let sans-500 = ("IBM Plex Sans Medm", "IBM Plex Sans", "IBM Plex Sans KR")
#let sans-600 = ("IBM Plex Sans SmBld", "IBM Plex Sans", "IBM Plex Sans KR")
// Typst groups "Barlow Semi Condensed" under the family "Barlow" (stretch 87.5%).
#let sign = ("Barlow",)

#let gutter = 20mm   // hanging dates
#let gap = 5mm
// Vertical rhythm: lines inside an item < gap between items < gap before a section.
#let item-gap = 1.6em
#let section-gap = 2.2em

#set document(title: p.name + ", Curriculum Vitae", author: p.name)
#set page(
  paper: "a4",
  margin: (left: 16mm, right: 16mm, top: 15mm, bottom: 17mm),
  footer: context {
    set text(size: 7.4pt, fill: slate)
    grid(
      columns: (1fr, auto),
      [#p.name, curriculum vitae. Updated #datetime.today().display("[month repr:long] [year]").],
      counter(page).display("1 / 1", both: true),
    )
  },
)
#set text(font: sans, size: 9pt, fill: ink, lang: "en", number-type: "lining")
#set par(leading: 0.58em, spacing: 0.58em)
#show link: set text(fill: ink)

// ---------------------------------------------------------------- helpers

#let opt(d, key) = d.at(key, default: none)

#let range(s, e) = {
  let end = if e == "Present" { "present" } else { e }
  [#s \ – #end]
}

#let when(body) = text(size: 8pt, fill: slate, number-width: "tabular", body)

#let entry(date, body, below: item-gap) = block(
  breakable: false,
  below: below,
  grid(
    columns: (gutter, 1fr),
    column-gutter: gap,
    align(right, when(date)),
    body,
  ),
)

// Sections are separated by a hairline; the first one follows the header rule.
#let divider = rgb("#d5dbe3")
#let section(title, first: false) = block(
  above: section-gap,
  below: 1em,
  sticky: true,
  {
    if not first {
      line(length: 100%, stroke: 0.4pt + divider)
      v(1em)
    }
    grid(
      columns: (gutter, 1fr),
      column-gutter: gap,
      [],
      text(font: sign, stretch: 87.5%, weight: 600, size: 13pt, title),
    )
  },
)

#let ko(s) = text(font: sans-ko, size: 8.3pt, fill: slate, s)
#let meta(s) = text(size: 8.4pt, fill: slate, s)
#let soft(s) = text(fill: ink2, s)
#let strong(s) = text(font: sans-600, weight: 600, s)

#let authors(list) = list.map(a => if a.starts-with(p.name) { text(font: sans-600, weight: 600, fill: ink, a) } else { a }).join(", ")

#let kind(t) = if t == "Conference Workshop" { "Workshop" } else if t == "Conference - Oral" { "Conference (Oral)" } else { t }

// Publication type as a small outlined label.
#let badge(t) = box(stroke: 0.5pt + slate.lighten(35%), radius: 1.5pt, inset: (x: 2.5pt), outset: (y: 1.6pt), text(size: 7.2pt, fill: slate, t))

#let short-url(u) = u.replace("https://", "").replace("http://", "").replace("www.", "").trim("/", at: end)

// ---------------------------------------------------------------- header

#grid(
  columns: (1fr, auto),
  column-gutter: 8mm,
  align: (left + bottom, left + bottom),
  {
    text(font: sign, stretch: 87.5%, weight: 600, size: 30pt, p.name)
    v(1.5mm)
    text(font: sans-500, size: 10.5pt, weight: 500)[#p.role, #p.org]
    linebreak()
    text(size: 9.5pt, fill: slate)[#p.unit, #p.location]
  },
  {
    set text(size: 8.4pt)
    grid(
      columns: (auto, auto),
      column-gutter: 3mm,
      row-gutter: 1.5mm,
      meta[Email], link("mailto:" + p.email, p.email),
      meta[Website], link(p.website, short-url(p.website)),
      meta[Scholar], link(p.scholar, "Google Scholar profile"),
      meta[GitHub], link("https://github.com/" + p.github, "github.com/" + p.github),
      meta[LinkedIn], link(p.linkedin, short-url(p.linkedin)),
    )
  },
)
#v(3mm)
#line(length: 100%, stroke: 0.6pt + ink)
#v(1.5mm)
#par(justify: false, leading: 0.68em, soft(p.bio))

// ---------------------------------------------------------------- body

#section(first: true)[Career & Education]
#for e in cv.experience {
  entry(range(e.start, e.end))[
    #strong(e.title), #e.org \
    #for d in e.at("details", default: ()) [#soft(d) \ ]
    #meta(e.location)
    #if opt(e, "dissertation") != none or opt(e, "gpa") != none {
      v(0.25em)
      set text(size: 8.4pt)
      grid(
        columns: (auto, 1fr),
        column-gutter: 3mm,
        row-gutter: 0.45em,
        ..if opt(e, "dissertation") != none { (meta[Dissertation], soft(e.dissertation)) },
        ..if opt(e, "advisor") != none { (meta[Advisor], soft(e.advisor)) },
        ..if opt(e, "gpa") != none { (meta[GPA], soft(e.gpa)) },
      )
    }
  ]
}

#section[Research Interests]
#entry(meta[Main])[#cv.research.main.map(r => r.short).join(", ")]
#entry(meta[Related])[#cv.research.sub.map(r => r.short).join(", ")]

#section[Publications]
#block(below: 1.2em, grid(columns: (gutter, 1fr), column-gutter: gap, [], text(size: 8.4pt, fill: slate)[An asterisk (\*) marks equal contribution. \ Citations are on #link(p.scholar)[Google Scholar].]))
#{
  let last = none
  for pub in cv.publications {
    let y = pub.date.slice(0, 4)
    let mark = if y != last { text(font: sign, stretch: 87.5%, weight: 600, size: 10.5pt, fill: ink, y) } else { [] }
    entry(mark)[
      #strong(pub.title) \
      #if opt(pub, "title_ko") != none [#ko(pub.title_ko) \ ]
      #soft(authors(pub.authors)) \
      #emph(pub.venue)#h(4pt)#badge(kind(pub.type))
      #if opt(pub, "honor") != none [\ #meta[#pub.honor_label:] #text(font: sans-600, weight: 600, size: 8.6pt, pub.honor)]
      #if opt(pub, "keywords") != none [\ #meta[Keywords: #pub.keywords.join(", ")]]
    ]
    last = y
  }
}

#section[Patents]
#for pt in cv.patents {
  entry(pt.date)[
    #strong(pt.title) \
    #if opt(pt, "title_ko") != none [#ko(pt.title_ko) \ ]
    #meta[Application No. #pt.number (#pt.country)]
  ]
}

#section[Projects]
#for pr in cv.projects {
  entry(range(pr.start, pr.end))[
    #strong(pr.title)
    #v(0.15em)
    #set text(size: 8.6pt)
    #for it in pr.items [
      #grid(columns: (3mm, 1fr), soft[–], soft(it))
    ]
    #if opt(pr, "sponsor") != none { meta[Sponsor: #pr.sponsor] }
    #if opt(pr, "org") != none { meta(pr.org) }
  ]
}

#section[Awards]
#for a in cv.awards {
  entry(a.date)[
    #strong(a.title) \
    #meta(a.detail)
  ]
}

#section[Academic Services]
#for s in cv.academic_services {
  entry(s.date)[
    #s.event \
    #text(size: 8.4pt, font: if s.role == "Organizer" { sans-600 } else { sans-500 }, weight: if s.role == "Organizer" { 600 } else { 500 }, fill: ink2, s.role)#meta[, #s.location]
  ]
}

#section[Skills]
#grid(
  columns: (gutter, 1fr),
  column-gutter: gap,
  [],
  grid(
    columns: (44mm, 1fr),
    column-gutter: 3mm,
    row-gutter: 0.75em,
    ..cv.skills.map(s => (
      strong(s.area),
      if opt(s, "text") != none { soft(s.text) } else {
        [#s.main#if opt(s, "sub") != none { meta[; also #s.sub] }]
      },
    )).flatten(),
  ),
)

// Short section: keep it on one page instead of stranding an item.
#block(breakable: false, above: section-gap, below: item-gap)[
  #section[Certificates]
  #for c in cv.certificates {
    entry(c.date.slice(0, 7))[
      #c.title#if opt(c, "title_ko") != none [ #ko[(#c.title_ko)]]
      #if opt(c, "score") != none [\ #soft(c.score)]
      \ #meta(c.issuer)
    ]
  }
]

#section[Educational Programs]
#for e in cv.educational_programs {
  entry(range(e.start, e.end))[
    #e.title \
    #meta(e.detail)#if opt(e, "honor") != none [#meta[, awarded] #text(font: sans-600, weight: 600, size: 8.4pt, e.honor)]
  ]
}

#section[Other Services]
#for o in cv.other_services {
  entry(range(o.start, o.end))[
    #o.title
    #if opt(o, "role") != none or opt(o, "detail") != none [
      \ #meta(((opt(o, "role"), opt(o, "detail")).filter(x => x != none)).join(", "))
    ]
  ]
}
