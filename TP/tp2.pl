animal(coq) :-
            est_vrai("a t il des plumes?"),
            est_vrai("dit il cocorico ?").

animal(canard) :-
            est_vrai("a t il des plumes?"),
            est_vrai("dit il quack ?").

animal(chien) :-
            est_vrai("a t il des plois?"),
            est_vrai("aboit il ?").

est_vrai(Q) :-write(Q), nl, read(oui).