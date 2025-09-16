ALL=release.pdf

all:V: $ALL

%.pdf: %.ms
	cat $stem.ms | pic | tbl | eqn | troff -ms usr/src/sun/doc/sunhead.ms - | dpost >$stem.ps
	ps2pdf $stem.ps $stem.pdf
	rm $stem.ps

clean:V:
	rm -f *.ps *.pdf
