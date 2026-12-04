## Le Parcours
 
## 🎯 But de la formation
 
> **Comprendre progressivement l'IA et les outils qui l'entourent,  
> pour gagner en autonomie sans chercher à devenir expert technique.**
 
### 🛤️ Le parcours
 
`Aujourd'hui` ────────────────────────────────────────────────► `Demain`
 
| 🧰 OUTILS | 💬 PROMPT |  💻 CODE | 🧠 LLM | 🗄️ VECTOR DB |
|:---:|:---:|:---:|:---:|:---:|
| **Harmoniser** | **Bien communiquer** | **Comprendre** | **Comprendre** | **Contextualiser** |
| nos outils | avec l'IA | nos outils | la logique du code | le fonctionnement de l'IA | et enrichir l'IA |
 
### 📈 L'objectif dans le temps
 
**Utiliser** → **Harmoniser** → **Comprendre** → **Maîtriser davantage**
 
> 🎯 **Objectif final :** passer de simple utilisateur de l'IA à un utilisateur plus autonome,  
> capable de comprendre les outils, leurs possibilités et leurs limites.
 
 
# Comprendre VS Code, Git, GitHub, GitHub Copilot et les LLM
 
Ce document explique simplement les différences et les relations entre :
 
- Visual Studio Code (VS Code)
- Git
- GitHub
- GitHub Copilot
- les LLM comme GPT et Claude
 
---
 
# 1. Vue d'ensemble
 
Il faut voir ces technologies comme plusieurs couches qui travaillent ensemble.
 
```text
┌───────────────────────────────────────────────┐
│                 TON ORDINATEUR                │
│                                               │
│   ┌───────────────────────────────────────┐   │
│   │              VS CODE                  │   │
│   │         Éditeur de code               │   │
│   │                                       │   │
│   │   main.py                             │   │
│   │   config.json                         │   │
│   │   README.md                           │   │
│   │                                       │   │
│   │   ┌───────────────────────────────┐   │   │
│   │   │       GitHub Copilot          │   │   │
│   │   │     Assistant IA              │   │   │
│   │   │                               │   │   │
│   │   │    GPT / Claude / etc.        │   │   │
│   │   │          LLM                  │   │   │
│   │   └───────────────────────────────┘   │   │
│   │                                       │   │
│   │              Git                      │   │
│   │     Gestion des versions              │   │
│   └───────────────────────────────────────┘   │
│                                               │
└───────────────────────────────────────────────┘
                    │
                    │ git push / git pull
                    ▼
             ┌──────────────┐
             │    GitHub    │
             │              │
             │ Dépôts Git   │
             │ Pull Request │
             │ Issues       │
             │ etc.         │
             └──────────────┘
```
 
En très résumé :
 
```text
VS Code
   │
   ├── sert à écrire le code
   │
   ├── peut utiliser Git
   │      │
   │      └──────────────► GitHub
   │
   └── peut intégrer GitHub Copilot
                    │
                    ▼
                LLM / IA
         GPT, Claude, etc.
```
 
---
 
# 2. VS Code
 
**Visual Studio Code**, généralement appelé **VS Code**, est un **éditeur de code** développé par Microsoft.
 
C'est l'application installée sur l'ordinateur.
 
Par exemple, je peux ouvrir dans VS Code un projet contenant :
 
```text
mon-projet/
│
├── main.py
├── configuration.json
├── requirements.txt
└── README.md
```
 
Puis écrire du code :
 
```python
def hello(name):
    return f"Bonjour {name}"
 
print(hello("Michel"))
```
 
VS Code permet notamment d'éditer des fichiers dans de très nombreux langages :
 
- Python
- JavaScript
- TypeScript
- Java
- C#
- C/C++
- HTML/CSS
- SQL
- PowerShell
- YAML
- JSON
- etc.
 
## Important
 
VS Code peut fonctionner **sans GitHub et sans GitHub Copilot**.
 
```text
VS Code ≠ GitHub
VS Code ≠ GitHub Copilot
```
 
VS Code est avant tout l'environnement dans lequel on travaille sur le code.
 
---
 
# 3. Git
 
Git est encore autre chose.
 
**Git est un système de gestion de versions.**
 
Il permet de suivre l'évolution des fichiers d'un projet.
 
Par exemple :
 
```text
Version 1
   │
   ▼
Version 2
   │
   ▼
Version 3
```
 
Git permet notamment de créer des commits :
 
```bash
git add .
git commit -m "Ajout de la connexion à la base"
```
 
L'historique peut alors ressembler à :
 
```text
A ───── B ───── C ───── D
 
│       │       │       │
│       │       │       └── Correction d'un bug
│       │       └────────── Ajout de l'API
│       └────────────────── Ajout de la base
└────────────────────────── Création du projet
```
 
Git fonctionne localement sur l'ordinateur.
 
## Git n'est pas GitHub
 
C'est une distinction très importante :
 
```text
Git      ≠ GitHub
```
 
Git est la technologie de gestion des versions.
 
GitHub est un service qui peut héberger les dépôts Git.
 
---
 
# 4. GitHub
 
**GitHub** est une plateforme en ligne permettant notamment d'héberger et de collaborer sur des dépôts Git.
 
On peut donc avoir quelque chose comme :
 
```text
ORDINATEUR
│
│
├── mon-projet/
│   ├── main.py
│   ├── README.md
│   └── config.json
│
│
│          git push
│             │
└─────────────┼────────────────► INTERNET
              │
              ▼
        ┌──────────────┐
        │    GitHub    │
        │              │
        │ mon-projet   │
        │ ├─ main.py   │
        │ ├─ README.md │
        │ └─ config    │
        └──────────────┘
```
 
GitHub permet notamment de centraliser le code d'un projet et les mécanismes de collaboration autour des dépôts.
 
Ainsi :
 
```text
Git
│
│ système de gestion
│ des versions
│
▼
Projet Git local
│
│ git push
▼
GitHub
│
└── dépôt distant
```
 
---
 
# 5. GitHub Copilot
 
**GitHub Copilot** est encore un produit différent.
 
C'est un **assistant IA destiné au développement**.
 
Dans VS Code, GitHub Copilot peut notamment proposer du code automatiquement ou fournir une interface de conversation avec l'IA.
 
Exemple :
 
Je commence à écrire :
 
```python
def calculate_average(
```
 
Copilot peut suggérer la suite du code.
 
On peut représenter cela simplement comme :
 
```text
Moi
 │
 │ j'écris du code
 ▼
VS Code
 │
 │
 ▼
GitHub Copilot
 │
 │ demande à un modèle d'IA
 ▼
LLM
 │
 │ génère une réponse
 ▼
GitHub Copilot
 │
 ▼
VS Code
 │
 ▼
Suggestion de code
```
 
Donc :
 
```text
VS Code
    = l'éditeur
 
GitHub Copilot
    = l'assistant IA
 
LLM
    = le modèle d'intelligence
      artificielle utilisé par l'assistant
```
 
---
 
# 6. Qu'est-ce qu'un LLM ?
 
LLM signifie :
 
> **Large Language Model**
 
Un LLM est un modèle d'intelligence artificielle capable de traiter et générer du langage, et dans ce contexte, du code.
 
Parmi les familles de modèles que l'on peut rencontrer figurent par exemple :
 
```text
OpenAI
   └── GPT
 
Anthropic
   └── Claude
 
Google
   └── Gemini
```
 
GitHub Copilot prend en charge plusieurs modèles d'IA et leur disponibilité dépend notamment du plan et de l'environnement dans lequel Copilot est utilisé.
 
Il est donc important de comprendre que :
 
```text
GitHub Copilot ≠ GPT
```
 
et :
 
```text
GitHub Copilot ≠ Claude
```
 
Copilot est **le produit qui utilise des modèles d'IA**.
 
Une représentation plus juste est :
 
```text
                 GitHub Copilot
                       │
           ┌───────────┼───────────┐
           ▼           ▼           ▼
          GPT        Claude      autres
        OpenAI      Anthropic    modèles
```
 
---
 
# 7. Analogie simple
 
On peut utiliser l'analogie suivante :
 
```text
┌──────────────────────┬───────────────────────────────┐
│ Informatique         │ Analogie                     │
├──────────────────────┼───────────────────────────────┤
│ VS Code              │ La voiture                   │
│ GitHub Copilot       │ L'assistance de la voiture   │
│ GPT / Claude         │ Le moteur de cette assistance│
│ Git                  │ Le journal des modifications │
│ GitHub               │ Le garage / dépôt en ligne   │
└──────────────────────┴───────────────────────────────┘
```
 
Cette analogie est volontairement simplifiée, mais elle permet de retenir les rôles.
 
---
 
# 8. GitHub Copilot dans VS Code
 
Dans VS Code, on peut intégrer GitHub Copilot.
 
Conceptuellement :
 
```text
┌──────────────────────────────────────────┐
│                 VS CODE                  │
│                                          │
│  ┌────────────────────────────────────┐  │
│  │         Éditeur de code            │  │
│  │                                    │  │
│  │  def hello():                      │  │
│  │      print("Hello")                │  │
│  │                                    │  │
│  └────────────────────────────────────┘  │
│                                          │
│  ┌────────────────────────────────────┐  │
│  │         GitHub Copilot             │  │
│  │                                    │  │
│  │   Chat                             │  │
│  │   Suggestions                      │  │
│  │   Assistance au développement      │  │
│  └────────────────────────────────────┘  │
│                                          │
└──────────────────────────────────────────┘
                    │
                    ▼
            Modèle d'IA / LLM
```
 
Donc quand du code est suggéré grâce à Copilot, il faut distinguer :
 
1. **VS Code** affiche l'interface.
2. **GitHub Copilot** fournit le service d'assistance.
3. Un **modèle d'IA** traite la demande.
4. Copilot restitue le résultat dans VS Code.
 
---
 
# 9. GitHub Copilot Free
 
GitHub propose une offre gratuite appelée **GitHub Copilot Free**.
 
Les modèles et les limites disponibles peuvent évoluer avec le temps.
 
Il faut donc éviter de considérer qu'un modèle précis sera toujours utilisé par Copilot Free.
 
De façon générale :
 
```text
GitHub Copilot Free
         │
         ▼
   Fonction Copilot
         │
         ▼
  Modèle disponible
         │
    ┌────┴────┐
    ▼         ▼
   GPT      Claude
    │         │
    └────┬────┘
         ▼
      Réponse
```
 
Le modèle utilisé pour une fonctionnalité donnée n'est donc pas nécessairement synonyme de « GitHub Copilot ».
 
Copilot est le produit qui se trouve entre l'utilisateur et les modèles.
 
---
 
# 10. Attention : Copilot Chat et les suggestions de code
 
Il faut également distinguer plusieurs utilisations de Copilot.
 
## Copilot Chat
 
On lui pose une question :
 
```text
Moi
 │
 │ "Explique-moi cette fonction Python"
 ▼
Copilot Chat
 │
 ▼
LLM
 │
 ▼
Réponse
```
 
## Suggestions de code
 
Je suis directement en train d'écrire :
 
```python
def fibonacci(n):
```
 
Copilot peut proposer automatiquement la suite.
 
```text
Moi
 │
 ▼
Code dans VS Code
 │
 ▼
Copilot
 │
 ▼
Suggestion
 │
 ▼
TAB pour accepter
```
 
Ces deux expériences font partie de Copilot, mais il ne faut pas automatiquement supposer qu'elles fonctionnent exactement de la même façon ou utilisent toujours le même modèle.
 
---
 
# 11. Où intervient mon compte GitHub ?
 
Pour utiliser GitHub Copilot dans VS Code, le compte GitHub sert notamment à accéder au service Copilot associé au compte et à son plan.
 
Schéma :
 
```text
             Moi
              │
              ▼
       ┌─────────────┐
       │   VS Code   │
       └──────┬──────┘
              │
              ▼
       ┌─────────────┐
       │   Compte    │
       │   GitHub    │
       └──────┬──────┘
              │
              ▼
       ┌─────────────┐
       │   GitHub    │
       │   Copilot   │
       └──────┬──────┘
              │
              ▼
       ┌─────────────┐
       │     LLM     │
       │ GPT/Claude… │
       └─────────────┘
```
 
---
 
# 12. Et mon code dans tout ça ?
 
Prenons un exemple complet.
 
J'ai un projet Python :
 
```text
my-python-project/
│
├── main.py
├── database.py
├── requirements.txt
└── README.md
```
 
Je l'ouvre dans VS Code :
 
```text
my-python-project
        │
        ▼
     VS Code
```
 
J'utilise Git pour suivre les modifications :
 
```text
my-python-project
        │
        ▼
       Git
        │
        ├── commit 1
        ├── commit 2
        └── commit 3
```
 
Je peux envoyer le dépôt vers GitHub :
 
```text
Git local
   │
   │ git push
   ▼
GitHub
```
 
Et pendant que je programme, je peux utiliser Copilot :
 
```text
VS Code
   │
   ├──────────────► Git / GitHub
   │
   │
   └──────────────► GitHub Copilot
                           │
                           ▼
                          LLM
                           │
                           ▼
                    Suggestion de code
```
 
---
 
# 13. Schéma général complet
 
Voici finalement l'ensemble du système :
 
```text
                         DÉVELOPPEUR
                             │
                             ▼
              ┌──────────────────────────┐
              │          VS CODE         │
              │                          │
              │   Écriture / lecture     │
              │        du code           │
              └────────────┬─────────────┘
                           │
             ┌─────────────┴─────────────┐
             │                           │
             ▼                           ▼
      ┌──────────────┐            ┌──────────────┐
      │     Git      │            │    GitHub    │
      │              │            │   Copilot    │
      │  versions    │            │      IA      │
      │  commits     │            └──────┬───────┘
      │  branches    │                   │
      └──────┬───────┘                   ▼
             │                    ┌──────────────┐
             │                    │     LLM      │
             │                    ├──────────────┤
             │                    │ GPT          │
             │                    │ Claude       │
             │                    │ etc.         │
             │                    └──────────────┘
             │
             │ git push
             ▼
      ┌──────────────┐
      │    GitHub    │
      │              │
      │ Dépôt distant│
      │ Collaboration│
      └──────────────┘
```
 
---
 
# 14. Ce qu'il faut absolument retenir
 
## VS Code
 
```text
VS Code = éditeur de code
```
 
C'est l'application dans laquelle je programme.
 
---
 
## Git
 
```text
Git = gestion des versions
```
 
Il garde l'historique des modifications du projet.
 
---
 
## GitHub
 
```text
GitHub = plateforme en ligne autour de Git
```
 
Elle permet notamment d'héberger les dépôts et de collaborer.
 
---
 
## GitHub Copilot
 
```text
GitHub Copilot = assistant IA pour le développement
```
 
Il s'intègre notamment à VS Code.
 
---
 
## LLM
 
```text
LLM = modèle d'intelligence artificielle
```
 
Exemples de familles :
 
```text
GPT
Claude
Gemini
...
```
 
---
 
# Le Markdown
 ```text
.md = Le Markdown est un langage de balisage léger
```
Il permet de mettre en forme du texte (titres, gras, italique, listes, liens) en utilisant des caractères simples du clavier (comme #, * ou -), sans avoir besoin de cliquer sur des boutons complexes ou d'écrire du code HTML lourd.
Son principal avantage est d'être très lisible en texte brut (même sans mise en page) tout en pouvant être converti facilement en HTML, en PDF ou en document Word.
 
## 1. Comprendre et apprendre le Markdown en 30 Minutes
je vous invite à apprendre cequ'est le Markdown, en 30 minutes maximum.
- [Lecture Introduction à Markdown (15 minutes)] (https://programminghistorian.org/fr/lecons/debuter-avec-markdown)
- [Cours interactif avec pratique (10 minutes)] (https://www.markdowntutorial.com/fr/)
- [Une fiche mémo (Cheat Sheet) (5 minutes)] (https://www.markdownguide.org/cheat-sheet/)
 