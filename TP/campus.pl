
% boury est dans la chambre numéro 01 pavillon a qui contient actuellement 2 etudiant
% et elle peut contenir 12 etudiant
chambre(boury,01,a,02,12).
chambre(fatima,01,a,03,12).

chambre(aissatou,02,a,03,12).
chambre(astou,02,a,03,12).

chambre(aly,02,b,03,12).
chambre(mor,02,b,03,12).

pavillon(a).
pavillon(b).
% etudiants
etudiant(boury,femme).
etudiant(aissatou,femme).
etudiant(fatima,femme).
etudiant(astou,femme).
etudiant(ali,homme).
etudiant(mor,homme).

% Questions 
% quels sont les chambres qui peuvent encore acceuillir des etudiants
% quels sont les chambres vides 
% les chambres pleins 
% Qui sont dans une meme chambre 
% Qui sont dans des chambres différents
% Nombre de chambres 
% Nombre de pavillon 
% Nombre de chambre dans chaque pavillon
% etudiants qui sont dans le meme pavillon 
% Nombre homme
% Nombre femme
% Nombre étudiant hommes
% Nombre etudiant femmes
% La chambre de x contient combien de personnes

%Regles
etreDansLamemeChambre(X,Y,N,P):- chambre(X,N,P,_,_), chambre(Y,N,P,_,_). 
