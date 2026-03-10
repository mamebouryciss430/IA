
import pandas as pd
#%% Modules
#%%
base=pd.read_csv("C:/Users/seye informatique/Desktop/MAME BOURY CISSE M1 2022-2023/semestre 1/Introduction à l'IA/officiel/TP/arbre.txt",sep='\t')
base.shape
col_names=base.columns
modalites_jouer=pd.Categorical(base['Jouer ']).categories