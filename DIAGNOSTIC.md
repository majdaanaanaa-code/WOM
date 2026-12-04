# Rapport DBA - Diagnostic de lenteurs

## 1. Résumé de l'incident

L'équipe applicative signale des lenteurs intermittentes sur l'écran « Recherche des commandes » : le temps habituel indiqué est inférieur à 2 secondes, contre 15 à 30 secondes lors des ralentissements. Le contexte fourni situe l'incident sur PostgreSQL, dans l'environnement TEST, avec environ 8 millions de lignes dans `orders`.

Le journal comporte trois durées signalées comme lentes (18 734 à 27 791 ms) et une durée de 843 ms. Le SQL fourni filtre sur le pays France et sur l'année 2026, alors que le contexte décrit une recherche des commandes d'un client sur les derniers mois. Les fichiers ne permettent pas de confirmer que cette requête est celle associée aux durées du journal. Aucune cause n'est établie à ce stade.

## 2. Faits observés

- Le contexte de l'incident indique PostgreSQL, TEST, l'application OrderManager et environ 8 millions de lignes dans `orders` (`README.md`).
- Le symptôme décrit est intermittent, avec un temps habituel inférieur à 2 secondes et des temps observés de 15 à 30 secondes (`README.md`).
- Le journal daté du 20 octobre 2026 contient quatre entrées « Search orders started » :
  - à 08:15:11, durée signalée de 26 142 ms, puis recherche terminée à 08:15:40 ;
  - à 08:17:03, durée signalée de 18 734 ms ; aucune entrée de fin n'apparaît dans le fichier ;
  - à 08:20:15, durée de 843 ms, puis recherche terminée à 08:20:16 ;
  - à 08:24:41, durée signalée de 27 791 ms ; aucune entrée de fin n'apparaît dans le fichier.
- Le journal contient une entrée de connexion à la base à 08:14:02. Il ne donne pas d'identifiant de requête, de paramètres SQL, de fuseau horaire ni de définition de la durée mesurée (`database.log`).
- Le SQL fourni sélectionne des colonnes de `orders`, joint `customers` sur `customers.id = orders.customer_id`, filtre avec `UPPER(customers.country) = 'FRANCE'`, limite `orders.created_at` du 1er janvier 2026 inclus au 1er janvier 2027 exclu, puis trie par `created_at` décroissant (`slow_query.sql`).
- Il existe une différence entre le scénario décrit (recherche par client sur les derniers mois) et le SQL fourni (filtre par pays sur l'année 2026). Les fichiers ne prouvent pas que ce SQL correspond aux recherches journalisées.
- Les fichiers fournis ne contiennent ni plan d'exécution, ni définition des index, ni métriques de charge ou d'attente de la base au moment de l'incident.

## 3. Hypothèses de diagnostic

Les éléments ci-dessous sont des hypothèses à vérifier, et non des conclusions :

- L'expression `UPPER(country)` pourrait empêcher l'utilisation d'un index ordinaire sur `country`, selon les index présents et le plan choisi.
- Le filtre de période, la jointure et le tri pourraient traiter ou ordonner un volume important de lignes, selon les données, leur sélectivité et les index disponibles.
- Des statistiques inadéquates ou une distribution des données qui influence les estimations du plan pourraient contribuer à une exécution coûteuse.
- La variabilité pourrait provenir de la charge concurrente, d'attentes de verrous, d'une pression sur le CPU, la mémoire ou les entrées/sorties, ou de différences d'état du cache.
- Une partie du temps observé pourrait se situer dans l'application ou dans la récupération et le traitement des résultats, plutôt que dans l'exécution SQL seule. Le journal ne définit pas la mesure.
- Les recherches pourraient porter sur des paramètres ou des volumes de résultats différents. Les fichiers ne donnent pas les paramètres effectivement utilisés.

## 4. Informations manquantes

- Le SQL réellement exécuté pour chaque recherche lente et rapide, ses paramètres et un identifiant permettant de le corréler avec les journaux de base.
- La définition exacte du chronométrage applicatif, ainsi que les traces de fin absentes pour les recherches commencées à 08:17 et 08:24.
- Les plans d'exécution mesurés pour une recherche lente et une recherche rapide représentatives.
- Les index, contraintes, statistiques, tailles et cardinalités réelles de `orders` et `customers`.
- Le nombre de lignes examinées et retournées, ainsi que la sélectivité des critères de recherche.
- Les métriques PostgreSQL et système aux heures concernées : activité concurrente, attentes et verrous, CPU, mémoire, entrées/sorties, cache et opérations de maintenance.
- Les critères réellement saisis dans l'application (client, pays, période, pagination éventuelle) et le volume de résultats correspondant.
- La confirmation de l'environnement utilisé pour les observations et du fuseau horaire des horodatages.

## 5. Vérifications recommandées

1. **Corréler les événements applicatifs et base de données.** Identifier la requête exécutée à chaque horodatage et déterminer ce que couvre la durée enregistrée. C'est nécessaire avant d'attribuer les lenteurs au SQL fourni.
2. **Confirmer le scénario et les paramètres réels.** Résoudre l'écart entre la recherche par client sur les derniers mois et le SQL filtrant par pays sur l'année 2026.
3. **Comparer une exécution lente et une exécution rapide représentatives en TEST**, avec leurs paramètres réels et des conditions documentées. Ne pas extrapoler à partir d'une requête qui n'est pas corrélée.
4. **Examiner les plans d'exécution et les lignes traitées** pour ces cas afin d'identifier les opérations coûteuses et les écarts entre estimations et résultats réels.
5. **Vérifier index, statistiques et sélectivité** des tables et prédicats impliqués, notamment le filtre exprimé avec `UPPER`, la jointure et le tri.
6. **Comparer les métriques de charge et d'attente** aux horaires des exécutions lentes et rapides pour évaluer la concurrence, les verrous et les ressources.
7. **Documenter les résultats et incertitudes.** Distinguer durée SQL et durée applicative et confirmer l'environnement et la période avant de tirer une conclusion.

Ces vérifications sont proposées à titre d'investigation. Aucune commande SQL n'a été exécutée et aucune connexion à une base de données n'a été effectuée dans le cadre de ce rapport.

## 6. Risques avant toute intervention

Aucune intervention n'est proposée dans ce rapport. Avant d'envisager une action, il faudrait notamment évaluer et faire valider les risques suivants :

- Une intervention effectuée sans confirmer la requête et la cause pourrait ne pas traiter le problème, ou dégrader d'autres recherches.
- Toute opération sur une base partagée peut consommer des ressources ou affecter les utilisateurs concurrents ; son impact dépend de l'opération et de l'environnement.
- Une modification d'index peut avoir des coûts en espace disque et influencer les écritures ou la maintenance ; l'impact précis n'est pas déterminable avec les informations disponibles.
- Toute modification de requête ou de configuration doit préserver les résultats attendus et être évaluée selon les critères réels de recherche.
- La possibilité et les modalités de retour arrière, ainsi que les sauvegardes et validations nécessaires, doivent être établies avant une intervention.
- Le contexte mentionne TEST, mais la portée des observations et leur correspondance avec un éventuel environnement de production ne sont pas établies. Ne pas appliquer de changement en production sur la seule base des éléments de ce rapport.
