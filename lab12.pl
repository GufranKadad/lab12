% Directed connections between cities
edge('Makkah', 'Madinah').
edge('Makkah', 'Riyadh').
edge('Madinah', 'Makkah').
edge('Madinah', 'Taif').
edge('Madinah', 'Tabuk').
edge('Taif', 'Dammam').
edge('Taif', 'Tabuk').
edge('Tabuk', 'Taif').
edge('Dammam', 'Qatif').
edge('Dammam', 'Riyadh').
edge('Qatif', 'Madinah').
edge('Qatif', 'Dammam').
edge('Riyadh', 'Dammam').

% Find a path and return cities in travel order
travel(From, To, Path) :-
    path(From, To, [From], ReversedPath),
    reverse(ReversedPath, Path).

% Destination reached
path(To, To, Visited, Visited).

% Continue without revisiting cities
path(From, To, Visited, Path) :-
    From \= To,
    edge(From, Next),
    \+ member(Next, Visited),
    path(Next, To, [Next|Visited], Path).