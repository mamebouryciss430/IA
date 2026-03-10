
#%% IMPORTATION DES MODULES

import pandas as pd
from sklearn.preprocessing import OrdinalEncoder
from sklearn.model_selection import train_test_split
from sklearn.tree import DecisionTreeClassifier, export_graphviz 
import graphviz
from sklearn.metrics import accuracy_score

#%% CHARGEMENT DE LA BASE 

base = pd.read_excel('base.xls')

#%% TOUTES LES COLONNES AVANT SUPPRESSION

print("AVANT TRAITEMENT ")
col_names = base.columns
for var in col_names:
        print("Modalites de la variable %s " % var)
        print(pd.Categorical(base[var]).categories)
 
#%%             SUPPRESSION

# SUPPRESSION DES VARIABLES NON UTILISEES 

enc= OrdinalEncoder()
descripteurs = [var for var in col_names
                if 
                var != 'ticket' and var != 'home.dest' and
                var != 'cabin' and var != 'embarked' and
                var != 'body' and var != 'boat'
                ]
#SUPPESSION DES LIGNES MANQUANTES

base_sans_ligne_manquante = base[descripteurs].dropna()
base_sans_ligne_manquante[descripteurs]=enc.fit_transform(base_sans_ligne_manquante[descripteurs])

# VERIFICATION DE LA SUPPRESSION DE TOUTES LES LIGNES MANQUANTES

print("CHAQUE COLONNE AVEC SON NOMBRE DE LIGNE MANQUE AVANT TRAITEMENT")
print(base[descripteurs].isnull().sum())
print("CHAQUE COLONNE AVEC SON NOMBRE DE LIGNE MANQUE APRES TRAITEMEMT")
print(base_sans_ligne_manquante.isnull().sum())

#%% LES DESCRIPTEURS ET LA VARIABLE CIBLE

descripteursX=[var for var in descripteurs
                if 
                var != 'survived' 
                ]
X = base_sans_ligne_manquante[descripteursX]
y = base_sans_ligne_manquante['survived']

#%%  HOLDOUT VALIDATION

X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2,random_state=0)

#%%  MODEL

model = DecisionTreeClassifier()
result = model.fit(X_train,y_train)

#%% GRAPHIQUE


class_names_str = list(map(str, pd.Categorical(y_train).categories))    
graphique = export_graphviz(
    model,
    feature_names=X_train.columns,
    class_names=class_names_str,
    filled=True,
    rounded=True
)
graph = graphviz.Source(graphique)
graph

#%% SAUVEGARDE DU GRAPHIQUE 

graph.render('graph', view=True)


#%% EVALUATION DU MODEL

y_pred_test = model.predict(X_test)

score = accuracy_score(y_test,y_pred_test)

print("Accuracy:", score)


#%% INITIALISATION DU MODELE D'ELAGAGE

model_elague = DecisionTreeClassifier(criterion='gini', max_depth=5,
            max_features=None, max_leaf_nodes=10, min_samples_leaf=5,
            min_samples_split=2, min_weight_fraction_leaf=0.0, random_state=None, splitter='random'
            
    )
model_elague.fit(X_train,y_train)


# GENERATION DU GRAPHIQUE APRES ELAGAGE
class_names_str = list(map(str, pd.Categorical(y_train).categories))
graph_elague = export_graphviz(
    model_elague,
    feature_names=X_train.columns,
    class_names=class_names_str,
    special_characters=True,
    filled=True,
    rounded=True
)
graph_elague = graphviz.Source(graph_elague)
graph_elague

#%% EVALUATION DU MODELE ELAGUE
y_pred_test_elague = model_elague.predict(X_test)

score_elague = accuracy_score(y_test, y_pred_test_elague)

print("Accuracy après élagage:", score_elague)

#%% SAUVEGARDE DU GRAPHIQUE ELAGUE

graph_elague.render('elague', view=True)





