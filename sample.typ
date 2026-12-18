#import "soups.typ": noindent, soups

#show: soups.with(
  title: [Formatting Submissions for a USENIX Conference:\ An (Incomplete) Example],
  anonymous: false,
  plain-author: "Author name(s) for PDF metadata. Don't forget to anonymize for submission!",
  authors: (
    (name: [Your N. Here], affiliation: [Your Institution]),
    (name: [Second Name], affiliation: [Second Institution]),
  ),
)

= Abstract

Your abstract text goes here. Just a few facts. Whet our appetites.
Not more than 200 words, if possible, and preferably closer to 150.

= Introduction

A paragraph of text goes here. Lots of text. Plenty of interesting
text. Text text text text text text text text text text text text text
text text text text text text text text text text text text text text
text text text text text text text text text text text text text text
text text text text text text text.
More fascinating text. Features galore, plethora of promises.

= Footnotes, Verbatim, and Citations

Footnotes should be places after punctuation characters, without any
spaces between said characters and footnotes, like so.#footnote[Remember that USENIX format stopped using endnotes and is
  now using regular footnotes.] And some embedded literal code may
look as follows.

```c
int main(int argc, char *argv[])
{
    return 0;
}
```

Now we're going to cite somebody. Watch for the cite tag. Here it
comes. Arpachi-Dusseau and Arpachi-Dusseau co-authored an excellent OS
book, which is also really funny~@arpachiDusseau18:osbook, and
Waldspurger got into the SIGOPS hall-of-fame due to his seminal paper
about resource management in the ESX hypervisor~@waldspurger02.

The tilde character (`~`) in the tex source means a non-breaking
space. This way, your reference will always be attached to the word
that preceded it, instead of going to the next line.

And the 'cite' package sorts your citations by their numerical order
of the corresponding references at the end of the paper, ridding you
from the need to notice that, e.g, "Waldspurger" appears after
"Arpachi-Dusseau" when sorting references
alphabetically~@waldspurger02 @arpachiDusseau18:osbook.

It'd be nice and thoughtful of you to include a suitable link in each
and every bibtex entry that you use in your submission, to allow
reviewers (and other readers) to easily get to the cited work, as is
done in all entries found in the References section of this document.

Now we're going take a look at @sec:figs, but not before
observing that refs to sections and citations and such are colored and
clickable in the PDF because of the packages we've included.

= Floating Figures and Lists <sec:figs>

#figure(
  box(width: 4cm + 24pt, height: 4cm + 24pt, {
    let cx = 2cm + 12pt
    let cy = 2cm + 12pt
    let u = 1cm
    for i in range(-2, 3) {
      let off = i * u
      place(dx: cx + off, dy: cy - 2 * u, line(
        start: (0pt, 0pt),
        end: (0pt, 4 * u),
        stroke: 0.4pt + luma(204),
      ))
      place(dx: cx - 2 * u, dy: cy + off, line(
        start: (0pt, 0pt),
        end: (4 * u, 0pt),
        stroke: 0.4pt + luma(204),
      ))
    }
    place(dx: cx - 2 * u, dy: cy, line(
      start: (0pt, 0pt),
      end: (4 * u, 0pt),
      stroke: 0.4pt + black,
    ))
    place(dx: cx, dy: cy - 2 * u, line(
      start: (0pt, 0pt),
      end: (0pt, 4 * u),
      stroke: 0.4pt + black,
    ))
    place(dx: cx + 2 * u - 3pt, dy: cy - 2pt, polygon(
      fill: black,
      (0pt, 0pt),
      (3pt, 2pt),
      (0pt, 4pt),
    ))
    place(dx: cx - 2 * u, dy: cy - 2pt, polygon(
      fill: black,
      (3pt, 0pt),
      (0pt, 2pt),
      (3pt, 4pt),
    ))
    place(dx: cx - 2pt, dy: cy - 2 * u, polygon(
      fill: black,
      (0pt, 3pt),
      (2pt, 0pt),
      (4pt, 3pt),
    ))
    place(dx: cx - 2pt, dy: cy + 2 * u - 3pt, polygon(
      fill: black,
      (0pt, 0pt),
      (2pt, 3pt),
      (4pt, 0pt),
    ))
    place(dx: cx + 2 * u + 3pt, dy: cy - 4pt)[$x$]
    place(dx: cx - 3pt, dy: cy - 2 * u - 12pt)[$y$]
    place(dx: cx, dy: cy - u, line(
      start: (0pt, u),
      end: (u, 0pt),
      stroke: 2pt + blue,
    ))
    place(dx: cx + u - 5pt, dy: cy - u - 2pt, rotate(45deg, polygon(
      fill: blue,
      (0pt, 2pt),
      (7pt, 0pt),
      (5pt, 6pt),
    )))
    place(dx: cx + u + 3pt, dy: cy - u - 10pt, text(fill: blue)[$bold(u)$])
    place(dx: cx - u, dy: cy, line(
      start: (u, 0pt),
      end: (0pt, u),
      stroke: 2pt + red,
    ))
    place(dx: cx - u - 2pt, dy: cy + u - 4pt, rotate(45deg, polygon(
      fill: red,
      (0pt, 6pt),
      (7pt, 4pt),
      (2pt, 0pt),
    )))
    place(dx: cx - u - 18pt, dy: cy + u + 2pt, text(fill: red)[$bold(-u)$])
  }),
  caption: [
    Text size inside figure should be as big as caption's text.
    Text size inside figure should be as big as caption's text.
    Text size inside figure should be as big as caption's text.
    Text size inside figure should be as big as caption's text.
    Text size inside figure should be as big as caption's text.
  ],
) <fig:vectors>

Here's a typical reference to a floating figure:
@fig:vectors. Floats should usually be placed where latex
that instructs you to make sure that the size of the text within the
figures that you use is as big as (or bigger than) the size of the
text in the caption of the figures. Please do. Really.

In our case, we've explicitly drawn the figure inlined in latex, to
allow this tex file to cleanly compile. But usually, your figures will
reside in some file.pdf, and you'd include them in your document
with, say, `\includegraphics`.

Lists are sometimes quite handy. If you want to itemize things, feel
free:

/ fread: a function that reads from a `stream` into the
  array `ptr` at most `nobj` objects of size
  `size`, returning returns the number of objects read.

/ Fred: a person's name, e.g., there once was a dude named Fred
  who separated usenix.sty from this file to allow for easy
  inclusion.

#noindent
The noindent at the start of this paragraph in its tex version makes
it clear that it's a continuation of the preceding paragraph, as
opposed to a new paragraph in its own right.

== LaTeX-ing Your TeX File

People often use `pdflatex` these days for creating pdf-s from
tex files via the shell. And `bibtex`, of course. Works for us.

#heading(numbering: none)[Ethics]

This section does not count into the page limits.
Use this section to describe relevant ethical considerations, such as risk minimization, consent procedures, privacy protection, compensation practices, and (if applicable) institutional ethics approval.

#heading(numbering: none)[Acknowledgments]

This section does not count into the page limits.
Leave it empty for anonymous peer review.

#bibliography("sample.bib")
