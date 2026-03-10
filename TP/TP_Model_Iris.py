# -*- coding: utf-8 -*-
"""
Created on Tue Jan 23 11:17:10 2024

@author: seye informatique
"""

#%%
import pandas as pd
#from sklearn.preprocessing import OrdinalEncoder, DecisionTreeClassifier, export_graphviz, graphviz

#%%
base=pd.read_csv("C:/Users/seye informatique/Desktop/MAME BOURY CISSE M1 2022-2023/semestre 1/Introduction à l'IA/officiel/TP/Iris.csv",sep='\t')
base.shape # Dimention de la base

#%% #TOUTES LES VARIABLES
col_names=base.columns
for var in col_names:
        print("Modalites de la variable %s ",var)
        print(pd.Categorical(base[var]).categories)
