:- module(io_examples, [run_io_demo/2]).
:- use_module(library(readutil)).

run_io_demo(Path, Content) :-
    setup_call_cleanup(
        open(Path, write, Stream, [encoding(utf8)]),
        format(Stream, 'Привет из Prolog!~nСтрока 2~n', []),
        close(Stream)
    ),
    read_file_to_string(Path, Content, [encoding(utf8)]).
