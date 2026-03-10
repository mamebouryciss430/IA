

% les pavions 
pavillon(pavillonA).
pavillon(pavillonB).

% etudiants
etudiant(boury,femme).
etudiant(aissatou,femme).
etudiant(fatima,femme).
etudiant(astou,femme).
etudiant(ali,homme).
etudiant(mor,homme).
etudiant(fanta,femme).
etudiant(khadi,femme).
etudiant(awa,femme).
etudiant(yacine,femme).
etudiant(mostapha,homme).
etudiant(amdy,homme).
etudiant(adama,femme).
etudiant(bachir,homme).
etudiant(samba,homme).
etudiant(moussa,homme).
etudiant(jean,homme).
etudiant(robert,homme).
etudiant(silvi,femme).
etudiant(rokhy,femme).
etudiant(bamba,homme).
etudiant(omar,homme).
etudiant(sofi,femme).
etudiant(aliou,homme).

% chambres
chambre(boury,1,pavillonA,12).
chambre(fatima,1,pavillonA,12).
chambre(aissatou,2,pavillonA,12).
chambre(astou,2,pavillonA,12).
chambre(ali,2,pavillonB,12).
chambre(bada,2,pavillonB,12).
chambre(saliou,2,pavillonB,12).
chambre(amadou,2,pavillonB,12).
chambre(falou,2,pavillonB,12).
chambre(yague,2,pavillonB,12).
chambre(babacar,2,pavillonB,12).
chambre(demba,2,pavillonB,12).
chambre(elhadji,2,pavillonB,12).
chambre(macoumba,2,pavillonB,12).
chambre(mor,2,pavillonB,12).
chambre(fanta,2,pavillonA,12).
chambre(khadi,2,pavillonA,12).
chambre(awa,2,pavillonA,12).
chambre(adama,2,pavillonA,12).
chambre(diarra,1,pavillonA,12).
chambre(mami,1,pavillonA,12).
chambre(moustapha,2,pavillonB,12).
chambre(rokhy,2,pavillonA,12).
chambre(sofi,8,pavillonA,12).
chambre(silvi,8,pavillonA,12).
chambre(4,pavillonA,12).
chambre(5,pavillonB,12).
chambre(6,pavillonB,12).
chambre(7,pavillonB,12).

% Questions 
% Nombre homme
nombreHommes(NombreHommes) :-
    aggregate_all(count, etudiant(_, homme), NombreHommes).

% Nombre femme
nombreFemmes(NombreFemmes) :-
    aggregate_all(count, etudiant(_, femme), NombreFemmes).

% Nombre total étudiants logés
nombreTotalLoges(NombreTotal) :- findall(X, etudiant(X, _), L), length(L, NombreTotal).

% Nombre de pavillon
nombrePavillon(X) :- findall(X, pavillon(X), L), length(L, X).

% La chambre de numéro tel contient combien de personnes et leur noms
personnesDansChambre(NumChambre, NumPavillon, NbrPersonnes, NomsPersonnes, Capacite) :-
    findall(Nom, chambre(Nom, NumChambre, NumPavillon, Capacite), NomsPersonnes),
    length(NomsPersonnes, NbrPersonnes).


% Quels sont les chambre disponibles (qui peuvent encore accueillir des étudiants)

chambresADisponibles(ChambresDisponibles) :-
    findall((NumChambre, pavillonA), (
        chambre(_, NumChambre, NumPavillon, Capacite),
        personnesDansChambre(NumChambre, NumPavillon, NbrPersonnes, _, Capacite),
        NbrPersonnes < Capacite
    ), Chambres),
    list_to_set(Chambres, ChambresDisponibles).
chambresBDisponibles(ChambresDisponibles) :-
    findall((NumChambre, pavillonB), (
        chambre(_, NumChambre, NumPavillon, Capacite),
        personnesDansChambre(NumChambre, NumPavillon, NbrPersonnes, _, Capacite),
        NbrPersonnes < Capacite
    ), Chambres),
    list_to_set(Chambres, ChambresDisponibles).


%Quels sont les chambre qui sont vides

chambresVide(ChambresVide) :-
    findall((NumChambre, NumPavillon), (
        chambre(NumChambre, NumPavillon, Capacite),
        personnesDansChambre(NumChambre, NumPavillon, NbrPersonnes, _, Capacite),
        NbrPersonnes == 0
    ), Chambres),
    list_to_set(Chambres, ChambresVide).

%Quels sont les chambres qui sont pleine

chambresPleine(ChambresPleine) :-
    findall((NumChambre, NumPavillon), (
        chambre(_, NumChambre, NumPavillon, Capacite),
        personnesDansChambre(NumChambre, NumPavillon, NbrPersonnes, _, Capacite),
        NbrPersonnes >= Capacite
    ), Chambres),
    list_to_set(Chambres, ChambresPleine).



% Renvoie une liste de pavillons avec les étudiants et leur genre
etudiantsParPavillonA(ListePavillons) :-
    findall(NomPavillon-ListeEtudiants, (
        pavillon(pavillonA),
        findall(Nom-Gender, (
            chambre(Nom, _, pavillonA, _),
            etudiant(Nom, Gender)
        ), ListeEtudiants)
    ), ListePavillons).
etudiantsParPavillonB(ListePavillons) :-
    findall(NomPavillon-ListeEtudiants, (
        pavillon(pavillonB),
        findall(Nom-Gender, (
            chambre(Nom, _, pavillonB, _),
            etudiant(Nom, Gender)
        ), ListeEtudiants)
    ), ListePavillons).

% Règle pour obtenir le nombre de chambres dans chaque pavillon
nombreEtudiantsParPavillon(NomPavillon, NombreChambres) :-
    aggregate_all(count, chambre(_, _, NomPavillon, _), NombreChambres).

% Règle pour afficher la capacité maximale et le contenu actuel de chaque pavillon
afficherCapaciteContenuPavillons :-
    findall((NomPavillon, CapaciteMaximale, ContenuActuel), (
        pavillon(NomPavillon),
        aggregate_all(sum(Capacite), chambre(_, _, NomPavillon, Capacite), ContenuActuel),
        nombreEtudiantsParPavillon(NomPavillon, CapaciteMaximale)
    ), ListePavillons),
    write('Pavillon - Capacite Maximale - Contenu Actuel'), nl,
    write('-------------------------------------'), nl,
    afficherListePavillons(ListePavillons).
afficherListePavillons([]).
afficherListePavillons([(NomPavillon,    ContenuActuel,    CapaciteMaximale) | Reste]) :-
    write(NomPavillon), write(' - '), write(CapaciteMaximale), write(' - '), write(ContenuActuel), nl,
    afficherListePavillons(Reste).

%Quelle est le nombre de chambre par pavion
% Règle pour obtenir le nombre de chambres dans chaque pavillon
nombreChambresParPavillon(NomPavillon, NombreChambres) :-
    findall(NumChambre, chambre(_, NumChambre, NomPavillon, _), NumerosChambres),
    list_to_set(NumerosChambres, NumerosChambresUniques),
    length(NumerosChambresUniques, NombreChambres).

% Quelle est le nom des étudiants dans chaque pavillon avec leur genre
afficherEtudiantsParPavillon :-
    findall((NomPavillon, ListeEtudiants), (
        pavillon(NomPavillon),
        findall((Nom, Genre), (
            chambre(Nom, _, NomPavillon, _, _),
            etudiant(Nom, Genre)
        ), ListeEtudiants)
    ), ListePavillons),
    write('Pavillon - Etudiants'), nl,
    write('-----------------------'), nl,
    afficherListePavillonsEtudiants(ListePavillons).
afficherListePavillonsEtudiants([]).
afficherListePavillonsEtudiants([(NomPavillon, ListeEtudiants) | Reste]) :-
    write(NomPavillon), write(' - '), write(ListeEtudiants), nl,
    afficherListePavillonsEtudiants(Reste).

% Règle pour afficher la capacité maximale et le contenu actuel de chaque pavillon
afficherCapaciteContenuPavillons :-
    findall((NomPavillon, CapaciteMaximale, ContenuActuel), (
        pavillon(NomPavillon),
        aggregate_all(sum(Capacite), chambre(_, _, NomPavillon, _, Capacite), ContenuActuel),
        nombreEtudiantsParPavillon(NomPavillon, CapaciteMaximale)
    ), ListePavillons),
    write('Pavillon - Capacite Maximale - Contenu Actuel'), nl,
    write('-------------------------------------'), nl,
    afficherListePavillons(ListePavillons).

afficherListePavillons([(NomPavillon,    ContenuActuel,    CapaciteMaximale) | Reste]) :-
    write(NomPavillon), write(' - '), write(CapaciteMaximale), write(' - '), write(ContenuActuel), nl,
    afficherListePavillons(Reste).