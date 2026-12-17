#!/bin/sh
set -eu

case "${1:-all}" in
    01|02|03|all|test) command=${1:-all} ;;
    *) printf 'Usage: sh run.sh [01|02|03|all|test]\n' >&2; exit 2 ;;
esac

cd "$(dirname "$0")"
build_dir=$(mktemp -d "${TMPDIR:-/tmp}/team24-erlang.XXXXXX")
trap 'rm -rf -- "$build_dir"' 0
trap 'exit 1' HUP INT TERM

erlc -Werror -o "$build_dir" 01/src/*.erl 02/src/*.erl 03/src/*.erl

run_demo() {
    erl -noshell -pa "$build_dir" -s "$1" main -s init stop
}

run_tests() {
    erl -noshell -pa "$build_dir" -eval '
        Modules = [t24_basics_tests, t24_data_tests, t24_otp_tests],
        case eunit:test(Modules, [verbose]) of
            ok -> halt(0);
            error -> halt(1)
        end.'
}

case "$command" in
    01) run_demo t24_basics ;;
    02) run_demo t24_data ;;
    03) run_demo t24_otp_demo ;;
    test) run_tests ;;
    all)
        run_demo t24_basics
        run_demo t24_data
        run_demo t24_otp_demo
        run_tests
        ;;
esac
