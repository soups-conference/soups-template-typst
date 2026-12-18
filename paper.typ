#import "soups.typ": appendix, paragraph, soups

#show: soups.with(
  title: [Paper Title],
  plain-author: "Author Name(s)",
  authors: (
    (name: [First Author], affiliation: [First Institution]),
    (name: [Second Author], affiliation: [Second Institution]),
  ),
  anonymous: true,
)

= Abstract

Your abstract goes here.


= Introduction

We hope you enjoy using Typst for SOUPS.

#paragraph[Be bold.]
At least when writing your headings.


= Related Work
Stand on the shoulders of giants~@waldspurger02.


#heading(numbering: none)[Ethics]

This section does not count into the page limits.
Use this section to describe relevant ethical considerations, such as risk minimization, consent procedures, privacy protection, compensation practices, and (if applicable) institutional ethics approval.


#bibliography("sample.bib")


#show: appendix


= Appendix Section

Additional material goes here.

