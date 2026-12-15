:- module(dynamic_store, [store_demo/1]).
:- dynamic stock/2.

store_demo(Count) :-
    retractall(stock(apples, _)),
    assertz(stock(apples, 7)),
    stock(apples, Count),
    retractall(stock(apples, _)).
