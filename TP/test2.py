#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Created on Tue Jan 23 15:07:51 2024

@author: farmataball
"""

# Modules

import pandas as pd
from sklearn.preprocessing import OrdinalEncoder
from sklearn.model_selection import train_test_split
from sklearn.tree import DecisionTreeClassifier, export_graphviz 
import graphviz
from sklearn.metrics import accuracy_score


# Donnees

base = pd.read_csv('/Users/farmataball/Desktop/Master1-Informatique/semestre1/I.A/iris.csv')
X = base[['SepalLengthCm', 'SepalWidthCm', 'PetalLengthCm', 'PetalWidthCm']]
y = base['Species']

# Holdout validation

X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2,random_state=0)

# model

model = DecisionTreeClassifier()
result = model.fit(X_train,y_train)


# Evaluation du model

y_pred_test = model.predict(X_test)

score = accuracy_score(y_test,y_pred_test)

print("Accuracy:", score)