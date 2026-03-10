# -*- coding: utf-8 -*-
"""
Created on Tue Jan 23 10:12:32 2024

@author: seye informatique
"""

#%%
import pandas as pd
from sklearn.preprocessing import OrdinalEncoder, DecisionTreeClassifier, export_graphviz, graphviz

#%%
base=pd.read_csv("C:/Users/seye informatique/Desktop/MAME BOURY CISSE M1 2022-2023/semestre 1/Introduction à l'IA/officiel/TP/arbre.txt",sep='\t')
base.shape # Dimention de la base

#%% #TOUTES LES VARIABLES
col_names=base.columns
for var in col_names:
        print("Modalites de la variable %s ",var)
        print(pd.Categorical(base[var]).categories)

#%%
base['Temps '] = base['Temps '].replace('Pluvieux ','Pluvieux')

#%%   ENCODAGE
enc= OrdinalEncoder()
descripteurs=list(col_names).remove('Jouer ')
base[descripteurs]=enc.fit_transform(base[descripteurs])

#%% Les descripteurs et la variable cible
x= base[descripteurs]
y= base['Jouer ']

#%%
model =  DecisionTreeClassifier()
result = model.fit(x,y)

#%%
graphique=export_graphviz(
     model,
     feature_names=x.columns,
     class_names=pd.Categorial(y).categories,
     special_characters=True,
     filled=True,
     rounder=True
    )
graph=graphviz.Source(graphique)
graph

#%% Sauvegarder le graphique du model
graph.render("C:/Users/seye informatique/Desktop/MAME BOURY CISSE M1 2022-2023/semestre 1/Introduction à l'IA/officiel/TP", view=True)

