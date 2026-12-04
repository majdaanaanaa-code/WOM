# Incident DBA - Application de commandes
 
## Contexte
 
L'équipe applicative signale des lenteurs sur l'écran
"Recherche des commandes".
 
Le problème semble particulièrement visible lorsque les utilisateurs
recherchent les commandes d'un client sur les derniers mois.
 
## Environnement
 
- Base de données : PostgreSQL
- Environnement : TEST
- Application : OrderManager
- Table principale : orders
- Nombre approximatif de lignes : 8 millions
 
## Symptômes
 
Les utilisateurs indiquent :
 
- temps de réponse habituel : inférieur à 2 secondes
- temps de réponse observé : entre 15 et 30 secondes
- le problème est intermittent
 
## Mission
 
Vous êtes DBA.
 
Analysez les informations disponibles dans ce workspace afin de proposer
un diagnostic.
 
Important :
 
- Ne modifiez pas les fichiers.
- N'exécutez aucune action sur une base de données.
- Distinguez les faits des hypothèses.
- Identifiez les informations manquantes.
- Proposez les prochaines vérifications à effectuer.