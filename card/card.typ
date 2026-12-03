// The profile card, rendered by shine (github.com/mborejdo/shine) in CI:
//   shine card/card.typ --font-path fonts --width 3200 -o card/card.jpg
//   shine card/card.typ --font-path fonts --width 3200 --input theme=dark -o card/card-dark.jpg
// #halo marks what shines: the ring around the photo.

#let dark = sys.inputs.at("theme", default: "light") == "dark"
#let corner = if dark { rgb("#0d1117") } else { white }

#set page(width: 1600pt, height: 480pt, margin: 0pt, fill: corner)
#set text(font: "Inter", fill: rgb("#1f2328"))

#box(width: 100%, height: 100%, radius: 36pt, clip: true, fill: white)[
  #place(rect(
    width: 100%,
    height: 100%,
    fill: tiling(size: (24pt, 24pt), place(dx: 10.4pt, dy: 10.4pt, circle(radius: 1.6pt, fill: rgb("#d0d7de")))),
  ))

  #place(dx: -8pt, dy: 40pt, halo(40)[#image("photo.png", width: 440pt)])

  #place(dx: 540pt, box(height: 480pt, align(horizon, stack(
    dir: ttb,
    spacing: 30pt,
    text(font: "Inter Display", weight: "black", size: 104pt)[Michael Borejdo],
    text(weight: "bold", size: 46pt, fill: rgb("#0969da"))[Software architect & fullstack engineer],
    text(font: "Fira Code", size: 30pt, fill: rgb("#59636e"))[TypeScript, Rust | B2B commerce, APIs & internal tools],
  ))))
]
