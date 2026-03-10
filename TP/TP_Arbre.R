rm(list = ls())   #Effacer toutes les variables en mémoire
library(rpart)
library(rpart.plot)
base <- read.table("C:/Users/seye informatique/Desktop/MAME BOURY CISSE M1 2022-2023/semestre 1/Introduction à l'IA/officiel/TP/arbre.txt",header = TRUE, sep='\t')

base

model <-  rpart(Jouer ~., method = "class", data = base, control = rpart.control(minsplit = 1))
post(model,file="") #Method 1

prp(model, extra = 1,type = 1, nn = TRUE, box.palette = "auto", branch.col = "gray")
rpart.plot(model,roundint = FALSE,box.palette = "BuBn",type = 5)# Method 3




