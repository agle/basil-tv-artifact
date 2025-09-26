

stats.csv: BASIL/out/assembly.dest/out.jar
	./scripts/runall.sh

#bzip2_O2/output: BASIL/out/assembly.dest/out.jar
#	mkdir -p bzip2_O2
#	java -jar BASIL/out/assembly.dest/out.jar -i basilbench/bzip2/bzip2.gts --lifter --trim-early --simplify-tv bzip2_O2 2>&1 | tee bzip2_O2/output
#

BASIL/out/assembly.dest/out.jar:
	cd BASIL && ./mill assembly

