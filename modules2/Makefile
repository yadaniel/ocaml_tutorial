# make bash expansion work
SHELL = /bin/bash

.PHONY: clean mods

# %.out:%.in
# 	cp $< $@

# main: a.out
# 	echo "da"

# $<
# $^
# $+
# $@

MODULES = IX.mli
OBJS = foo.cmo bar.cmo

prog: main

%.cmi:%.mli
	ocamlc $< -c

%.cmo %cmi:%.ml
	ocamlc $< -c

mods:
	ocamlc $(MODULES)

main: mods foo.cmo bar.cmo
	# ocamlc $^ main.ml -o main
	ocamlc $(OBJS) main.ml -o main

run: main
	ocamlrun ./main

clean:
	rm -f {main,foo,bar}.{cmi,cmo} {IX,IX}.{cmi,cmi} main

