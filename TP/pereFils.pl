% Faits
pere(jacques, charles).
pere(X,Z) :-pere(X,Y), frere(Y,Z).
frere(charles, francois).
frere(jacques, pierre).

