:- module(errors, [error_demo/0]).
:- use_module('math_utils.pl').

error_demo :-
    catch(
        safe_divide(10, 0, _),
        error(zero_division, _),
        writeln('Ошибка: деление на ноль обработано')
    ).
