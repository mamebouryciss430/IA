% Faits
pere(charlie, david).
pere(henri, charlie).


% Regles
grandpere(X,Y) :-pere(X,Z), pere(Z,Y).