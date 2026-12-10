// Figcraft module showcase. Versions are pinned so builds remain reproducible.
#import "@preview/cetz:0.5.3" as cetz
#import "@preview/fletcher:0.6.0": diagram, node, edge
#import "@preview/chronos:0.3.0"
#import "@preview/lilaq:0.6.0" as lq
#import "@preview/cetz-plot:0.1.4" as cetzplot
#import "@preview/codly:2.0.0" as codly
#import "@preview/codly-languages:0.1.8": codly-languages
#import "@preview/physica:0.9.8": grad, curl
#import "@preview/unify:0.8.1": qty, num
#import "@preview/mitex:0.2.8" as mitex
#import "@preview/quill:0.8.0" as quill
#import "@preview/touying:0.8.0" as touying
#import "@preview/polylux:0.4.0" as polylux
#import "@preview/showybox:2.0.4": showybox
#import "@preview/gentle-clues:1.3.3" as clues
#import "@preview/glossarium:0.5.10" as glossary
#import "@preview/hydra:0.6.3" as hydra
#import "@preview/i-figured:0.2.4" as figured
#import "@preview/wrap-it:0.1.1" as wrapping

#set page(margin: 22mm, numbering: "1")
#set text(font: "Libertinus Serif", size: 10pt)
#set heading(numbering: "1.")
#show heading.where(level: 1): set text(fill: rgb("253B50"))

#align(center)[
  #text(size: 24pt, weight: "bold")[Figcraft]
  #linebreak()
  #text(size: 12pt, fill: gray)[A practical Typst module showcase]
]

= Start here

This document is a working index of the ecosystem Figcraft brings together. It pins the requested packages and provides representative snippets. Keep only the sections you need in your own document.

#showybox(title: "Build note", frame: (border-color: rgb("527A8A")))[The compiler and package versions are pinned. The release archive includes the Linux musl compiler and the package cache used for this document.]

= Diagrams and drawing

Fletcher uses CeTZ to draw arrow and node diagrams:

#diagram(
  node((0, 0), [Input]), edge("-|>"),
  node((1, 0), [Process]), edge("-|>"),
  node((2, 0), [Output]),
)

Chronos creates sequence diagrams using participants and messages:

#chronos.diagram({
  import chronos: *
  _par("Client")
  _par("Service")
  _seq("Client", "Service", comment: "request")
  _seq("Service", "Client", comment: "response")
})

CeTZ can also draw directly on a canvas:

#cetz.canvas({
  import cetz.draw: *
  rect((0, 0), (2, 1), fill: rgb("E9F0F5"), stroke: rgb("527A8A"))
})

The cetz-plot module adds plot and chart primitives inside that same canvas for cases where you need to position axes and marks yourself.

= Plots, code, and math

Lilaq is the high-level plotting option. Use the plotting documentation for mark and axis options:

#lq.diagram(lq.plot((0, 1, 2, 3), (0, 1, 4, 9)))

Codly formats fenced code blocks with line numbers and a language badge:

#show: codly.lang-set_(languages: codly-languages)
#show raw.where(block: true): codly.new

```python
def figcraft(value):
    return value * 2
```

Physica provides common vector-calculus notation, while Unify formats quantities:

$ grad f $

A measured distance is #qty("12.5", "km") and the uncertainty is #num("12.5+-0.2").

MiTeX renders LaTeX-style inline math: #mitex.mi("\\frac{a}{b}"). Quill renders quantum-circuit notation:

#{
  quill.quantum-circuit(
    quill.lstick($|0〉$), $H$, quill.ctrl(1),
    quill.rstick($(|00〉+|11〉)/√2$, n: 2), [\ ],
    quill.lstick($|0〉$), 1, quill.targ(), 1,
  )
}

= Presentations and callouts

The separate `slides-touying.typ` and `slides-polylux.typ` files compile minimal decks with the full-featured Touying framework and the lighter Polylux alternative. Use one presentation framework per slide deck; their document setup differs from a book or report.

#showybox(title: "Tip")[Use a callout for a short action or decision.]

#clues.tip(title: "Package note")[Gentle-clues is also included for note, warning, and tip callouts.]

= Long-form documents

Glossarium manages terms and acronyms. Hydra adds running section headers. I-figured supports figure numbering by chapter. Wrap-it supports text around figures. Each is imported and cached in this bundle; configure its show rules to match the structure of the document you are writing.

The Typst standard outline remains available for a table of contents:

#outline(title: [Contents])
