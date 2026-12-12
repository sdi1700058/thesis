# Thesis

BSc thesis, Department of Informatics and Telecommunications, National and
Kapodistrian University of Athens.

Panagiotis Kotsarinis, supervised by Prof. Panos Rondogiannis.

Working title: *Plannable Visual Relationship Detection on Real-World Video:
An Evaluation Framework for FOSAE*

## PDFs

- [thesis.pdf](pdf/thesis.pdf): the thesis so far
- [introduction.pdf](pdf/introduction.pdf): drafts of the introduction
- [methodology.pdf](pdf/methodology.pdf): drafts of the methodology
- [related-work.pdf](pdf/related-work.pdf): all drafts of the related work
- [outline.pdf](pdf/outline.pdf): outline options

[<img src="pdf/preview-cover.png" width="300">](pdf/thesis.pdf)
[<img src="pdf/preview-related-work.png" width="300">](pdf/thesis.pdf)

## Files

- `thesis.tex`: the thesis, with the chosen drafts copied in
- `introduction.tex`: the drafts of the introduction chapter
- `methodology.tex`: the drafts of the methodology chapter
- `related-work.tex`: the drafts of the related work chapter
- `outline.tex`: possible outlines of the thesis
- `refs.bib`: references
- `dithesis.cls`: the template of the department
  ([errikos/dithesis](https://github.com/errikos/dithesis), LPPL 1.3c, see
  `LICENSE-dithesis`), set up as in
  [errikos/bsc-thesis](https://github.com/errikos/bsc-thesis)

Compile with XeLaTeX. `./build.sh` runs latexmk for every document and
copies the PDFs to `pdf/`.
