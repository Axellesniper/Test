import 'package:learning/database/models/Docmodel.dart';
import 'package:learning/database/models/Question.dart';

List<Docmodel> Procedurelist = [
  Docmodel(
    titre: "Qu'est-ce qu'une procédure ?",
    developpement:
        "Une procédure est un bloc d'instructions nommé qui effectue une action "
        "sans retourner de valeur. "
        "Elle est utilisée pour des actions comme afficher, sauvegarder, initialiser. "
        "La différence avec une fonction : la procédure agit, la fonction calcule.",
    exemple:
        "PROCEDURE afficherBonjour(prenom : Chaîne)\n"
        "  ECRIRE('Bonjour, ', prenom, '!')\n"
        "FIN PROCEDURE\n\n"
        "PROCEDURE initialiserTableau(tab : Tableau, valeur : Entier)\n"
        "  POUR i ← 1 JUSQU'A taille(tab) FAIRE\n"
        "    tab[i] ← valeur\n"
        "  FIN POUR\nFIN PROCEDURE\n\n"
        "Appel : afficherBonjour('Axel')  → affiche 'Bonjour, Axel!'",
    questions: [
      Question(
        question:
            "Un élève appelle : resultat ← afficherBonjour('Axel'). "
            "Y a-t-il un problème ?",
        options: [
          "Oui, une procédure ne retourne rien —on ne peut pas affecter son 'résultat' à une variable",
          "Non, on peut toujours affecter le résultat d'une procédure",
          "Non, resultat sera vide",
          "Oui, mais seulement si resultat est de type Chaîne",
        ],
        answerIndex: 0,
        explanation:
            "Une procédure effectue une action sans produire de valeur. "
            "L'appel correct est juste : afficherBonjour('Axel').",
      ),
      Question(
        question:
            "Quelle tâche est mieux adaptée à une procédure qu'à une fonction ?",
        options: [
          "Calculer la racine carrée d'un nombre",
          "Vérifier si un nombre est premier",
          "Afficher un menu d'options à l'écran",
          "Convertir des degrés Celsius en Fahrenheit",
        ],
        answerIndex: 2,
        explanation:
            "Afficher un menu est une action — elle ne produit pas de valeur. "
            "Les trois autres produisent un résultat calculé — ce sont des fonctions.",
      ),
      Question(
        question:
            "Peut-on appeler une procédure dans une expression ?",
        options: [
          "Oui, comme une fonction",
          "Non, une procédure n'a pas de valeur de retour —elle ne peut pas être utilisée dans une expression",
          "Oui, mais seulement si elle retourne un booléen",
          "Ça dépend du langage",
        ],
        answerIndex: 1,
        explanation:
            "Une expression nécessite une valeur. "
            "Une procédure ne retourne rien — impossible de l'utiliser dans un calcul.",
      ),
      Question(
        question:
            "Pourquoi créer une procédure 'afficherResultats(liste)' "
            "plutôt que d'écrire le code d'affichage directement dans le programme principal ?",
        options: [
          "Les procédures sont toujours plus rapides",
          "Il n'y a aucune raison valable",
          "Pour que le programme soit plus long",
          "Pour isoler la logique d'affichage —si le format change, on modifie seulement la procédure",
        ],
        answerIndex: 3,
        explanation:
            "Isoler l'affichage dans une procédure respecte le principe "
            "de séparation des responsabilités. "
            "Le programme principal reste lisible et non encombré de détails d'affichage.",
      ),
      Question(
        question:
            "Une procédure peut-elle appeler une autre procédure ?",
        options: [
          "Non, les procédures ne peuvent pas s'appeler entre elles",
          "Oui, les procédures peuvent appeler d'autres procédures et fonctions",
          "Oui, mais seulement des fonctions pas d'autres procédures",
          "Non, une procédure est toujours indépendante",
        ],
        answerIndex: 1,
        explanation:
            "Les procédures peuvent librement appeler d'autres fonctions et procédures. "
            "C'est ce qui permet de construire des programmes modulaires.",
      ),
    ],
  ),

  Docmodel(
    titre: "Paramètres par valeur et par référence",
    developpement:
        "Les paramètres peuvent être passés de deux façons :\n\n"
        "Par valeur : la fonction reçoit une copie — "
        "modifier le paramètre ne change pas la variable originale.\n\n"
        "Par référence : la fonction reçoit l'adresse — "
        "modifier le paramètre change directement la variable originale.\n\n"
        "Les procédures utilisent souvent les paramètres par référence "
        "pour retourner des résultats sans valeur de retour.",
    exemple:
        "Par valeur :\nPROCEDURE doubler(x : Entier)\n  x ← x * 2\nFIN PROCEDURE\n"
        "a ← 5\ndoubler(a)  → a reste à 5 (copie modifiée)\n\n"
        "Par référence :\nPROCEDURE doubler(VAR x : Entier)\n  x ← x * 2\nFIN PROCEDURE\n"
        "a ← 5\ndoubler(a)  → a vaut maintenant 10",
    questions: [
      Question(
        question:
            "a ← 8. Une procédure reçoit a par valeur et le divise par 2. "
            "Quelle est la valeur de a après l'appel ?",
        options: [
          "4",
          "16",
          "0",
          "8",
        ],
        answerIndex: 3,
        explanation:
            "Par valeur, la procédure reçoit une copie de 8. "
            "Elle divise la copie. a reste inchangé à 8.",
      ),
      Question(
        question:
            "Quand faut-il utiliser un passage par référence ?",
        options: [
          "et qu'on ne peut pas utiliser de valeur de retour",
          "Quand la procédure doit modifier la variable originale Toujours, c'est plus efficace",
          "Jamais, les effets de bord sont toujours mauvais",
          "Seulement avec les tableaux",
        ],
        answerIndex: 0,
        explanation:
            "Le passage par référence est utile pour les procédures qui modifient "
            "plusieurs variables — puisqu'elles ne peuvent pas retourner de valeur.",
      ),
      Question(
        question:
            "Une procédure d'échange de deux variables nécessite quel type de passage ?",
        options: [
          "Par valeur — pour ne pas modifier les originaux",
          "Les deux fonctionnent pareil",
          "Par référence — pour que les modifications soient visibles hors de la procédure",
          "Aucun passage de paramètre n'est nécessaire",
        ],
        answerIndex: 2,
        explanation:
            "Pour échanger a et b, la procédure doit modifier les variables originales. "
            "Par valeur, elle modifierait des copies — les originaux resteraient inchangés.",
      ),
      Question(
        question:
            "Un tableau est passé par valeur à une procédure de tri. "
            "Après l'appel, le tableau original est-il trié ?",
        options: [
          "Oui, les tableaux sont toujours modifiés",
          "Oui, si le tableau est grand",
          "Ça dépend de la procédure de tri",
          "Non, une copie du tableau a été triée — l'original reste inchangé",
        ],
        answerIndex: 3,
        explanation:
            "Par valeur, c'est la copie qui est triée. "
            "Pour que la procédure trie l'original, le tableau doit être passé par référence.",
      ),
      Question(
        question:
            "Modifier un paramètre passé par référence dans une procédure "
            "et oublier que l'original sera modifié crée quel type d'erreur ?",
        options: [
          "Un effet de bord non intentionnel —la variable originale est modifiée sans que l'appelant s'y attende",
          "Une erreur d'exécution",
          "Une erreur de syntaxe",
          "Aucune erreur — c'est le comportement attendu",
        ],
        answerIndex: 0,
        explanation:
            "Les effets de bord non intentionnels sont parmi les bugs les plus difficiles à tracer. "
            "Il faut toujours documenter qu'un paramètre est modifié par référence.",
      ),
    ],
  ),

  Docmodel(
    titre: "Organisation d'un programme avec procédures et fonctions",
    developpement:
        "Un programme bien organisé sépare clairement :\n\n"
        "1. Les fonctions de calcul : reçoivent des données, retournent des résultats\n"
        "2. Les procédures d'action : affichage, saisie, modification\n"
        "3. Le programme principal : orchestre les appels\n\n"
        "Le programme principal doit être lisible comme un résumé de la solution.",
    exemple:
        "Programme de gestion de notes :\n\n"
        "FONCTION calculerMoyenne(notes : Liste) : Réel\n"
        "FONCTION mention(moyenne : Réel) : Chaîne\n"
        "PROCEDURE afficherBulletin(nom : Chaîne, moyenne : Réel, mention : Chaîne)\n"
        "PROCEDURE saisirNotes(VAR notes : Liste)\n\n"
        "Programme principal :\nsaisirNotes(notes)\n"
        "moy ← calculerMoyenne(notes)\nmen ← mention(moy)\n"
        "afficherBulletin(nom, moy, men)",
    questions: [
      Question(
        question:
            "Le programme principal appelle saisirNotes, calculerMoyenne, "
            "mention et afficherBulletin dans l'ordre. "
            "Si on veut aussi calculer le rang de l'élève, où ajoute-t-on ce code ?",
        options: [
          "Dans afficherBulletin",
          "Dans une nouvelle fonction calculerRang() appelée dans le programme principal",
          "Dans calculerMoyenne",
          "Directement dans le programme principal sans créer de fonction",
        ],
        answerIndex: 1,
        explanation:
            "La modularité permet d'ajouter des fonctionnalités sans modifier l'existant. "
            "Une nouvelle fonction calculerRang() s'intègre proprement dans l'architecture.",
      ),
      Question(
        question:
            "Un programme principal fait 150 lignes avec tout le code dedans. "
            "Quel est le principal inconvénient ?",
        options: [
          "Il est plus lent",
          "Il utilise plus de mémoire",
          "Il est difficile à lire, à tester et à modifier sans risquer de casser autre chose",
          "Il ne peut pas utiliser de variables",
        ],
        answerIndex: 2,
        explanation:
            "Un programme principal sans découpage est une 'boîte noire'. "
            "Impossible de tester une partie sans exécuter tout. "
            "Impossible de modifier une partie sans lire tout.",
      ),
      Question(
        question:
            "saisirNotes doit-elle être une procédure ou une fonction ?",
        options: [
          "Procédure avec paramètre par référence, car elle modifie la liste directement",
          "Fonction, car elle produit une liste de notes",
          "Les deux sont équivalents",
          "Ni l'une ni l'autre",
        ],
        answerIndex: 0,
        explanation:
            "Saisir des notes modifie directement la liste — c'est une action. "
            "Procédure avec VAR notes permet de modifier l'original. "
            "On pourrait aussi faire une fonction qui retourne la liste.",
      ),
      Question(
        question:
            "Pourquoi le programme principal doit-il ressembler à un résumé ?",
        options: [
          "sans lire chaque détail",
          "Pour économiser la mémoire",
          "Pour que n'importe qui lise les appels et comprenne la logique globalePar convention uniquement",
          "Pour qu'il soit plus court",
        ],
        answerIndex: 2,
        explanation:
            "Un programme principal lisible est de la documentation. "
            "saisirNotes → calculerMoyenne → mention → afficherBulletin "
            "raconte l'histoire du programme en 4 lignes.",
      ),
      Question(
        question:
            "Un bug est dans la procédure afficherBulletin. "
            "Doit-on modifier calculerMoyenne pour le corriger ?",
        options: [
          "Oui, les deux sont liées",
          "Non, chaque procédure est indépendante — on corrige uniquement afficherBulletin",
          "Oui, car elles partagent les mêmes paramètres",
          "Ça dépend du bug",
        ],
        answerIndex: 1,
        explanation:
            "L'isolation des procédures garantit que corriger l'une ne casse pas les autres. "
            "C'est l'avantage principal de la modularité.",
      ),
    ],
  ),

  Docmodel(
    titre: "Procédures récursives",
    developpement:
        "Comme les fonctions, les procédures peuvent être récursives. "
        "Une procédure récursive s'appelle elle-même pour traiter un sous-problème. "
        "Les règles sont les mêmes : cas de base obligatoire, "
        "chaque appel doit se rapprocher du cas de base.",
    exemple:
        "PROCEDURE afficherCompteur(n : Entier)\n"
        "  SI n = 0 ALORS RETOURNER\n"
        "  SINON\n"
        "    ECRIRE(n)\n"
        "    afficherCompteur(n - 1)\n"
        "  FIN SI\nFIN PROCEDURE\n\n"
        "afficherCompteur(3) :\nAffiche 3\nAffiche 2\nAffiche 1\n(n=0 → arrêt)",
    questions: [
      Question(
        question:
            "afficherCompteur(3) affiche-t-il 3, 2, 1 ou 1, 2, 3 ?",
        options: [
          "1, 2, 3",
          "3 seulement",
          "L'ordre est aléatoire",
          "3, 2, 1 — ECRIRE est avant l'appel récursif",
        ],
        answerIndex: 3,
        explanation:
            "ECRIRE(n) s'exécute avant l'appel récursif. "
            "On affiche 3, puis on appelle avec 2 (affiche 2), puis 1 (affiche 1), puis arrêt.",
      ),
      Question(
        question:
            "Si on place ECRIRE(n) APRÈS l'appel récursif dans afficherCompteur, "
            "quel ordre d'affichage obtient-on ?",
        options: [
          "3, 2, 1",
          "1, 2, 3 — les appels s'empilent jusqu'au cas de base, puis se déroulent",
          "Toujours 3",
          "L'ordre ne change pas",
        ],
        answerIndex: 1,
        explanation:
            "Avec ECRIRE après l'appel récursif, les affichages se font "
            "lors du déroulement de la pile : 0→1→2→3. "
            "C'est l'inverse de l'ordre d'appel.",
      ),
      Question(
        question:
            "Quelle est la règle fondamentale pour qu'une procédure récursive "
            "ne soit pas infinie ?",
        options: [
          "et chaque appel doit s'en rapprocher",
          "Elle doit utiliser une variable globale",
          "Elle ne doit pas modifier ses paramètres",
          "Elle doit avoir exactement deux appels récursifsElle doit avoir un cas de base qui arrête la récursion",
        ],
        answerIndex: 3,
        explanation:
            "Sans cas de base et sans convergence, la récursion est infinie. "
            "Ces deux conditions sont indissociables.",
      ),
      Question(
        question:
            "Peut-on toujours remplacer une procédure récursive par une boucle ?",
        options: [
          "Oui, toute récursion peut être simulée avec une boucle et une pile",
          "Non, certains problèmes ne peuvent être résolus que récursivement",
          "Non, les boucles ne peuvent pas traiter les sous-problèmes",
          "Oui, et la version boucle est toujours plus simple",
        ],
        answerIndex: 0,
        explanation:
            "Théoriquement, toute récursion est convertible en boucle. "
            "En pratique, la version récursive est parfois plus naturelle "
            "(arbres, fractales) et la version boucle plus efficace (performance).",
      ),
      Question(
        question:
            "Une procédure récursive affiche une liste à l'envers. "
            "Elle n'a pas de cas de base. Que se passe-t-il ?",
        options: [
          "Elle affiche la liste dans l'ordre normal",
          "Elle n'affiche rien",
          "Elle s'appelle indéfiniment — dépassement de pile",
          "Elle s'arrête après le dernier élément",
        ],
        answerIndex: 2,
        explanation:
            "Sans condition d'arrêt, les appels récursifs s'accumulent en mémoire "
            "jusqu'à saturation. "
            "Le cas de base pour une liste est : liste vide → RETOURNER.",
      ),
    ],
  ),

  Docmodel(
    titre: "Différences pratiques entre fonctions et procédures",
    developpement:
        "Choisir entre fonction et procédure :\n\n"
        "Utiliser une FONCTION quand :\n"
        "- On calcule et on retourne une valeur\n"
        "- Le résultat sera utilisé dans une expression\n\n"
        "Utiliser une PROCÉDURE quand :\n"
        "- On effectue une action (afficher, saisir, modifier)\n"
        "- On modifie plusieurs variables (passage par référence)\n"
        "- Il n'y a pas de résultat à retourner",
    exemple:
        "FONCTION → résultat utilisé immédiatement :\n"
        "SI estValide(note) ALORS ...  ou  total ← calculerTVA(prix)\n\n"
        "PROCÉDURE → action sans valeur retournée :\n"
        "afficherMenu()  ou  saisirDonnees(VAR liste)  ou  trierTableau(VAR tab)",
    questions: [
      Question(
        question:
            "Convertir une température de Celsius en Fahrenheit — "
            "fonction ou procédure ?",
        options: [
          "Procédure — c'est une action de conversion",
          "Les deux sont équivalents",
          "Ni l'une ni l'autre",
          "Fonction — elle calcule et retourne la température convertie",
        ],
        answerIndex: 3,
        explanation:
            "La conversion produit une valeur utilisable dans des calculs. "
            "FONCTION convertirCelsiusFahrenheit(celsius : Réel) : Réel "
            "est la bonne structure.",
      ),
      Question(
        question:
            "Afficher un menu principal — fonction ou procédure ?",
        options: [
          "Procédure si elle affiche seulement. Fonction si elle retourne aussi le choix",
          "Fonction — elle retourne le choix de l'utilisateur",
          "Toujours une procédure",
          "Toujours une fonction",
        ],
        answerIndex: 0,
        explanation:
            "Afficher sans retourner = procédure. "
            "Afficher ET retourner le choix saisi = fonction. "
            "Le contexte d'utilisation détermine le choix.",
      ),
      Question(
        question:
            "Un élève crée une procédure qui affiche un résultat au lieu de le retourner. "
            "Le programme principal ne peut plus utiliser ce résultat dans un calcul. "
            "Quelle erreur conceptuelle a-t-il faite ?",
        options: [
          "Il n'y a aucune erreur",
          "Il a confondu affichage et retour —une fonction qui retourne la valeur aurait permis de l'utiliser dans un calcul",
          "Il aurait dû utiliser une variable globale",
          "Il aurait dû utiliser un tableau",
        ],
        answerIndex: 1,
        explanation:
            "Afficher et retourner sont deux choses distinctes. "
            "Une procédure qui affiche ne produit pas de valeur utilisable. "
            "Si le résultat doit être réutilisé, c'est une fonction.",
      ),
      Question(
        question:
            "Un programme doit trier un tableau ET retourner le nombre d'échanges effectués. "
            "Quelle structure utiliser ?",
        options: [
          "Deux fonctions séparées",
          "Une procédure avec le tableau par référence",
          "et modifie le tableau par référence (paramètre VAR)Une fonction qui retourne le nombre d'échanges",
          "Une procédure sans paramètre",
        ],
        answerIndex: 2,
        explanation:
            "La fonction trie le tableau (par référence) ET retourne le nombre d'échanges. "
            "Une seule structure couvre les deux besoins.",
      ),
      Question(
        question:
            "Peut-on appeler une procédure dans une condition SI ?",
        options: [
          "Non, une procédure ne retourne pas de valeur —impossible de la tester dans une condition",
          "Oui, comme une fonction",
          "Oui, si elle retourne un entier",
          "Ça dépend du langage",
        ],
        answerIndex: 0,
        explanation:
            "SI nécessite une expression booléenne. "
            "Une procédure ne retourne rien — impossible de l'utiliser dans SI. "
            "Il faut une fonction qui retourne un booléen.",
      ),
    ],
  ),

  Docmodel(
    titre: "Synthèse — Fonctions et Procédures",
    developpement:
        "Récapitulatif des distinctions et des bonnes pratiques :\n\n"
        "Fonction : calcule et retourne. Procédure : agit sans retourner.\n"
        "Passage par valeur : copie, l'original est protégé.\n"
        "Passage par référence : direct, l'original est modifié.\n"
        "Récursion : s'appelle soi-même, cas de base obligatoire.\n"
        "Modularité : un programme = programme principal + fonctions + procédures.",
    exemple:
        "Programme de calcul d'impôt :\n\n"
        "FONCTION calculerImpot(revenu : Réel) : Réel\n"
        "FONCTION categorieImpot(montant : Réel) : Chaîne\n"
        "PROCEDURE afficherAvertissement(message : Chaîne)\n"
        "PROCEDURE saisirRevenu(VAR revenu : Réel)\n\n"
        "Principal :\nsaisirRevenu(revenu)\n"
        "montant ← calculerImpot(revenu)\n"
        "SI montant > 500000 ALORS afficherAvertissement('Montant élevé')\n"
        "ECRIRE(categorieImpot(montant))",
    questions: [
      Question(
        question:
            "Dans le programme d'impôt ci-dessus, "
            "pourquoi saisirRevenu est-elle une procédure avec VAR "
            "et non une fonction ?",
        options: [
          "passage par référence nécessaire",
          "Elle est trop simple pour être une fonction",
          "Elle modifie directement la variable revenu de l'appelant — Par convention uniquement",
          "Les fonctions ne peuvent pas lire des Réels",
        ],
        answerIndex: 2,
        explanation:
            "saisirRevenu doit modifier la variable du programme principal. "
            "Avec VAR, la modification est directe. "
            "On pourrait aussi faire : revenu ← saisirRevenu() si c'était une fonction.",
      ),
      Question(
        question:
            "Si on veut ajouter un calcul de réduction d'impôt pour les familles, "
            "où l'ajoute-t-on dans ce programme ?",
        options: [
          "Dans saisirRevenu",
          "Dans une nouvelle fonction calculerReduction(nbEnfants : Entier) : Réel",
          "Directement dans le programme principal",
          "Dans afficherAvertissement",
        ],
        answerIndex: 1,
        explanation:
            "La modularité permet d'étendre sans modifier l'existant. "
            "Une nouvelle fonction s'intègre proprement et peut être testée indépendamment.",
      ),
      Question(
        question:
            "Un élève remplace toutes ses procédures par des fonctions "
            "qui retournent 0 quand elles n'ont rien à retourner. "
            "Est-ce une bonne pratique ?",
        options: [
          "Oui, les fonctions sont toujours supérieures aux procédures",
          "Oui, ça simplifie le code",
          "Ça dépend du langage",
          "Non, retourner une valeur bidon crée de la confusion sur le rôle de la fonction",
        ],
        answerIndex: 3,
        explanation:
            "Retourner une valeur sans signification pollue l'interface. "
            "Si une action n'a pas de résultat, une procédure communique "
            "clairement cette intention.",
      ),
      Question(
        question:
            "calculerImpot(revenu) est appelée deux fois avec le même revenu. "
            "Retourne-t-elle toujours la même valeur ?",
        options: [
          "sans effets de bord — même entrée, même sortie",
          "Oui, si calculerImpot est une fonction pure Pas nécessairement, ça dépend de l'état du programme",
          "Non, les fonctions peuvent retourner des valeurs différentes",
          "Ça dépend de si revenu a changé entre les deux appels",
        ],
        answerIndex: 1,
        explanation:
            "Une fonction pure retourne toujours la même valeur pour la même entrée. "
            "C'est ce qui la rend testable et prévisible.",
      ),
      Question(
        question:
            "Le programme principal orchestre 5 appels. "
            "Un non-programmeur peut-il comprendre la logique en lisant seulement le principal ?",
        options: [
          "saisirRevenu → calculerImpot → categorieImpot → afficherAvertissement Oui, si les noms sont explicites —raconte l'histoire",
          "Ça dépend de sa culture informatique",
          "Non, il doit lire toutes les fonctions et procédures",
          "Non, la logique est trop complexe",
        ],
        answerIndex: 3,
        explanation:
            "Un programme principal bien nommé est compréhensible comme une phrase. "
            "C'est l'objectif final de la modularité : "
            "la lisibilité à tous les niveaux.",
      ),
    ],
  ),
];