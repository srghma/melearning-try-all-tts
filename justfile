nix_flags := "--max-jobs 2 --cores 2 --accept-flake-config"

default:
    @just --list

build-all: build-mikan build-cooltt build-redtt build-smalltt build-cctt build-yacctt build-cubicaltt build-anders build-rzk build-narya build-hyperion build-numlin build-qcdtt

build-mikan:
    nix build ./mikan -o mikan/result {{ nix_flags }}

build-redtt:
    nix build ./redtt -o redtt/result {{ nix_flags }}

build-smalltt:
    nix build ./smalltt -o smalltt/result {{ nix_flags }}

build-cctt:
    nix build ./cctt -o cctt/result {{ nix_flags }}

build-yacctt:
    nix build ./yacctt -o yacctt/result {{ nix_flags }}

build-cubicaltt:
    nix build ./cubicaltt -o cubicaltt/result {{ nix_flags }}

build-anders:
    nix build ./anders -o anders/result {{ nix_flags }}

build-rzk:
    nix build ./rzk -o rzk/result {{ nix_flags }}

build-narya:
    nix build ./narya -o narya/result {{ nix_flags }}

build-hyperion:
    nix build ./hyperion-tt -o hyperion-tt/result {{ nix_flags }}

build-numlin:
    nix build ./NumLin -o NumLin/result {{ nix_flags }}

build-cooltt:
    nix build ./cooltt -o cooltt/result {{ nix_flags }}

build-qcdtt:
    LEAN_NUM_THREADS=2 lake -d q-cdtt build

test-s1:
    @set -eu; \
    export PATH="$PWD/mikan/result-bin/bin:$PWD/cooltt/result/bin:$PWD/redtt/result/bin:$PWD/smalltt/result/bin:$PWD/cctt/result/bin:$PWD/yacctt/result/bin:$PWD/cubicaltt/result/bin:$PWD/anders/result/bin:$PWD/rzk/result/bin:$PWD/narya/result/bin:$PWD/hyperion-tt/result/bin:$PWD/NumLin/result/bin:$PATH"; \
    LIBS=/nix/store/4hszcvq4a3kj8fqblv0m9pdmx1lph7iq-libraries; \
    (cd test-s1/cctt && cctt s1.cctt); \
    (cd test-s1/cctt && cctt torus-diagonal.cctt); \
    (cd test-s1/cctt && cctt eckmann-hilton.cctt); \
    (cd test-s1/yacctt && yacctt -b s1.ytt); \
    (cd test-s1/cubicaltt && cubical -b s1.ctt); \
    (cd test-s1/rzk && rzk typecheck s1.rzk); \
    (cd test-s1/narya && narya s1.ny); \
    (cd test-s1/cooltt && cooltt s1.cooltt); \
    (cd test-s1/cooltt && cooltt torus-diagonal.cooltt); \
    (tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT; cp test-s1/redtt/s1.red test-s1/redtt/torus-diagonal.red test-s1/redtt/redlib "$tmp/"; cd "$tmp"; redtt load-file s1.red; redtt load-file torus-diagonal.red); \
    (cd test-s1/smalltt && printf ':l s1.stt\n' | smalltt 2>&1 | grep -q elaborated); \
    (cd test-s1/agda && agda --library-file="$LIBS" --library=cubical-0.9 -i . s1-cubical.agda); \
    (cd test-s1/agda && agda --library-file="$LIBS" --library=cubical-0.9 -i . torus-cubical.agda); \
    (cd test-s1/agda && agda --library-file="$LIBS" --library=cubical-0.9 -i . torus-fundamental-group.agda); \
    (cd test-s1/agda && agda --library-file="$LIBS" --library=standard-library-2.3 -i . s1-without-k.agda); \
    (cd anders && anders check ../test-s1/anders/s1.anders); \
    (cd test-s1/hyperion-tt && hyperion check s1.ht); \
    (cd test-s1/NumLin && numlin-transpile -i s1.lt -o /tmp/s1-lt.ml); \
    (cd test-s1/mikan && mikan --trace-imports=0 s1-1lab.agda); \
    (cd test-s1/mikan && mikan --trace-imports=0 torus-1lab.agda)
