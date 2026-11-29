# latexmk settings. latexmk reads this file on a local computer and on Overleaf.
# The class loads the Arial files with fontspec, so the engine must be XeLaTeX.
$pdf_mode = 5;                  # make the PDF with xelatex
$pdflatex = 'xelatex %O %S';    # use xelatex also when the compiler is pdfLaTeX
$bibtex_use = 2;                # run bibtex when the citations change
$out_dir = 'build';             # Overleaf replaces this value with its own folder
