% on a une logique propositionnelle car pas de variables ni de quantificateurs
% la LP est un cas particulier de la LDP
% 
% Faits
  pommes.
  oeufs.
  poires.
  farine.
  beure.
  sucre.
  sel.
  abricots.

% Regles
  pate :- farine,beure, oeufs, sel.
  pommes_sucrees :- pommes, sucre.
  tarte_aux_pommes :-  pommes_sucrees, pate.
  tarte_aux_abricots :- abricots, pate.
  tarte_aux_poires :- poires, pate.
  tarte_aux_cerises :-  cerises, pates.
