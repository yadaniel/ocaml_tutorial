#!/bin/bash

set -x
set -e

ocamlc IX.mli foo.ml bar.ml main.ml -o main && ocamlrun ./main

