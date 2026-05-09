

stats.csv: BASIL/out/assembly.dest/out.jar
	./scripts/runall.sh

#bzip2_O2/output: BASIL/out/assembly.dest/out.jar
#	mkdir -p bzip2_O2
#	java -jar BASIL/out/assembly.dest/out.jar -i basilbench/bzip2/bzip2.gts --lifter --trim-early --simplify-tv bzip2_O2 2>&1 | tee bzip2_O2/output
#

BASIL/out/assembly.dest/out.jar:
	cd BASIL && ./mill assembly

basil-tv-artifact-image.tar.gz: Containerfile $(shell find scripts) $(shell find plots)
	bash build-image.sh

artifact.zip: basil-tv-artifact-image.tar.gz 
	zip artifact.zip basil-tv-artifact-image.tar.gz README.md LICENSE.md
	sha256sum artifact.zip
