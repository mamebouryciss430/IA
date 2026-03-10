% Nom genre numestDansChambre numpavillon nbrplace capcite
% boury est dans la estDansChambre numéro 01 pavillon a qui contient actuellement 2 etudiant
% et elle peut contenir 12 etudiant
estDansChambre(boury,01,pavillonA,02,12).
estDansChambre(fatima,01,pavillonA,03,12).

estDansChambre(aissatou,02,pavillonA,03,12).
estDansChambre(astou,02,pavillonA,03,12).

estDansChambre(aly,02,pavillonB,03,12).
estDansChambre(mor,02,pavillonB,03,12).

pavillon(pavillonA).
pavillon(pavillonB).
% etudiants
etudiant(boury,femme).
etudiant(aissatou,femme).
etudiant(fatima,femme).
etudiant(astou,femme).
etudiant(ali,homme).
etudiant(mor,homme).

% Questions 
% quels sont les estDansChambres qui peuvent encore acceuillir des etudiants
% quels sont les estDansChambres vides 
% les estDansChambres pleins 
% Qui sont dans une meme estDansChambre 
% Qui sont dans des estDansChambres différents
% Nombre de estDansChambres 
% Nombre de pavillon 
% Nombre de estDansChambre dans chaque pavillon
% etudiants qui sont dans le meme pavillon 
% Nombre homme
% Nombre femme
% Nombre étudiant hommes
% Nombre etudiant femmes
% La estDansChambre de x contient combien de personnes

%Regles
etreDansMemeChambre(X,Y,N,P):- estDansChambre(X,N,P,_,_), estDansChambre(Y,N,P,_,_). 
