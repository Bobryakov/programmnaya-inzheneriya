:- encoding(utf8).

left_of(X, Y) :-
    ((X is Y-1) ; (X =:= 4, Y =:= 1)).

right_of(X, Y) :-
    left_of(Y, X).

oppos(X, Y) :-
    (X =:= 1, Y =:= 3) ;
    (X =:= 3, Y =:= 1) ;
    (X =:= 2, Y =:= 4) ;
    (X =:= 4, Y =:= 2).

solve :-
    permutation([1, 2, 3, 4], [PosVolk, PosNif, PosNaf, PosNuf]),
    permutation([fauna, cosmos, flora, sport],
                [MarkVolk, MarkNif, MarkNaf, MarkNuf]),
    MarkVolk = fauna,
    MarkNuf \= sport,
    left_of(PosVolk, PosNaf),
    oppos(PosNuf, PosNaf),
    ( MarkVolk = cosmos, CosmosPerson = PosVolk
    ; MarkNif = cosmos, CosmosPerson = PosNif
    ; MarkNaf = cosmos, CosmosPerson = PosNaf
    ; MarkNuf = cosmos, CosmosPerson = PosNuf
    ),
    right_of(PosNif, CosmosPerson),
    format('Волк (место ~w): ~w~n', [PosVolk, MarkVolk]),
    format('Ниф (место ~w): ~w~n', [PosNif, MarkNif]),
    format('Наф (место ~w): ~w~n', [PosNaf, MarkNaf]),
    format('Нуф (место ~w): ~w~n', [PosNuf, MarkNuf]).
