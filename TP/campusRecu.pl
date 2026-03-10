%les pavion 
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


% boury est dans la chambre numéro 1 pavillon A qui contient n etudiants et qui peut contenir que 12 au maximun.
chambre(boury,1,pavillonA,1,12).
chambre(fatima,1,pavillonA,2,12).
chambre(aissatou,2,pavillonA,1,12).
chambre(astou,2,pavillonA,2,12).
chambre(ali,2,pavillonB,1,12).
chambre(bada,2,pavillonB,2,12).
chambre(saliou,2,pavillonB,3,12).
chambre(amadou,2,pavillonB,4,12).
chambre(falou,2,pavillonB,5,12).
chambre(yague,2,pavillonB,6,12).
chambre(babacar,2,pavillonB,7,12).
chambre(demba,2,pavillonB,8,12).
chambre(elhadji,2,pavillonB,9,12).
chambre(macoumba,2,pavillonB,10,12).
chambre(mor,2,pavillonB,11,12).
chambre(fanta,2,pavillonA,3,12).
chambre(khadi,2,pavillonA,4,12).
chambre(awa,2,pavillonA,5,12).
chambre(adama,2,pavillonA,6,12).
chambre(diarra,1,pavillonA,3,12).
chambre(mami,1,pavillonA,4,12).
chambre(moustapha,2,pavillonB,12,12).
chambre(rokhy,2,pavillonA,7,12).
chambre(sofi,8,pavillonA,1,12).
chambre(silvi,8,pavillonA,2,12).
chambre("",4,pavillonA,0,12).
chambre("",5,pavillonB,0,12).
chambre("",6,pavillonB,0,12).
chambre("",7,pavillonB,0,12).


% Questions 

% La chambre de x contient combien de personnes et leur noms

personnesDansChambre(NumChambre,NumPavillon,NbrPersonnes,NomsPersonnes,Capacite) :-
    findall(Nom,chambre(Nom,NumChambre,NumPavillon,_,Capacite),NomsPersonnes),
    length(NomsPersonnes,NbrPersonnes).

    
% Quels sont les chambre disponibles (qui peuvent encore accueillir des étudiants)

chambresDisponibles(ChambresDisponibles) :-
    findall((NumChambre,NumPavillon),(
        chambre(_,NumChambre,NumPavillon,NbrPersonnes,Capacite),
        personnesDansChambre(NumChambre,NumPavillon,NbrPersonnes,_,Capacite),
        NbrPersonnes < Capacite
    ),Chambres),
    list_to_set(Chambres,ChambresDisponibles).

%Quels sont les chambre qui sont vides

chambresVide(ChambresVide) :-
    findall((NumChambre,NumPavillon),(
        chambre(_,NumChambre,NumPavillon,NbrPersonnes,Capacite),
        personnesDansChambre(NumChambre,NumPavillon,NbrPersonnes,_,Capacite),
        NbrPersonnes ==0 
    ),Chambres),
    list_to_set(Chambres,ChambresVide).

%Quels sont les chambres qui sont pleine

chambresPleine(ChambresPleine) :-
    findall((NumChambre,NumPavillon),(
        chambre(_,NumChambre,NumPavillon,NbrPersonnes,Capacite),
        personnesDansChambre(NumChambre,NumPavillon,NbrPersonnes,_,Capacite),
        NbrPersonnes == Capacite
    ),Chambres),
    list_to_set(Chambres,ChambresPleine).



% Nombre homme
nombreHommes(NombreHommes) :-
    aggregate_all(count,etudiant(_,homme),NombreHommes).

% Nombre femme
nombreFemmes(NombreFemmes) :-
    aggregate_all(count,etudiant(_,femme),NombreFemmes).

% Règle pour obtenir le nombre total d'étudiants logés
nombreTotalLoges(NombreTotal) :-
    nombreHommes(NombreHommes),
    nombreFemmes(NombreFemmes),
    NombreTotal is NombreHommes + NombreFemmes.



% Nombre de chambre dans chaque pavillon
% Règle pour obtenir le nombre de chambres dans chaque pavillon
nombreChambresParPavillon(NomPavillon,NombreChambres) :-
    aggregate_all(count,chambre(_,_,NomPavillon,_,_),NombreChambres).

% Nombre de chambres 
% Nombre de pavillon 