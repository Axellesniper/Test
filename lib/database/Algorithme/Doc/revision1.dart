import 'package:learning/database/models/Docmodel.dart';
import 'package:learning/database/models/Question.dart';

List<Docmodel> Revision1list = [
  Docmodel(
    titre: "Révision — Variables et types",
    developpement:
        "Rappel des points clés sur les variables :\n\n"
        "- Une variable a un nom, un type et une valeur\n"
        "- Elle doit être déclarée avant d'être utilisée\n"
        "- Elle doit être initialisée avant tout calcul\n"
        "- Son type détermine ce qu'elle peut contenir\n"
        "- Sa portée détermine où elle est accessible\n\n"
        "Ces règles s'appliquent dans tout langage de programmation.",
    exemple:
        "Erreur type 1 : utiliser sans déclarer\nECRIRE(x)  ← x n'existe pas\n\n"
        "Erreur type 2 : mauvais type\nage : Entier ← 17.5  ← perd la décimale\n\n"
        "Erreur type 3 : utiliser avant d'initialiser\ntotal : Entier\ntotal ← total + 5  ← valeur inconnue",
    questions: [
      Question(
        question:
            "Un élève déclare : montant : Entier ← 1500.75. "
            "Quelle valeur est réellement stockée ?",
        options: [
          "1500",
          "1500.75",
          "1501",
          "Une erreur est levée",
        ],
        answerIndex: 0,
        explanation:
            "Un Entier ne peut pas contenir de décimale. "
            "La valeur est tronquée à 1500. Il faut déclarer montant en Réel.",
      ),
      Question(
        question:
            "Après : a←5, b←a, a←10. Un élève croit que b vaut aussi 10. A-t-il raison ?",
        options: [
          "Oui, b suit a automatiquement",
          "Oui, car a et b partagent la même mémoire",
          "Modifier a ne change pas bNon, b←a a copié 5 dans b.",
          "Ça dépend du type de la variable",
        ],
        answerIndex: 2,
        explanation:
            "L'affectation copie la valeur à un instant donné. "
            "b et a sont indépendantes — modifier l'une ne change pas l'autre.",
      ),
      Question(
        question:
            "Quel type choisir pour stocker le résultat de 'l'étudiant a-t-il passé son examen ?' ?",
        options: [
          "Entier (0 ou 1)",
          "Booléen",
          "Réel",
          "Chaîne ('oui'/'non')",
        ],
        answerIndex: 1,
        explanation:
            "Un booléen est exactement fait pour les réponses oui/non. "
            "C'est le type le plus précis et le plus lisible pour ce cas.",
      ),
      Question(
        question:
            "Un compteur initialisé à l'intérieur d'une boucle vaut toujours 1 à la fin. Pourquoi ?",
        options: [
          "La boucle ne fonctionne pas",
          "Le compteur s'incrémente correctement",
          "La boucle ne s'exécute qu'une fois",
          "Le compteur est réinitialisé à 0 à chaque itération — il ne s'accumule jamais",
        ],
        answerIndex: 3,
        explanation:
            "Initialiser dans la boucle = remettre à zéro à chaque tour. "
            "L'initialisation doit être avant la boucle.",
      ),
      Question(
        question:
            "Pourquoi nommer une variable 'n' au lieu de 'nbEtudiants' est une mauvaise pratique ?",
        options: [
          "Le compilateur refuse les noms courts",
          "'n' ne communique pas ce que contient la variable — le code devient illisible",
          "Les noms courts ralentissent le programme",
          "C'est une bonne pratique dans certains langages",
        ],
        answerIndex: 1,
        explanation:
            "Le nom d'une variable est de la documentation. "
            "'nbEtudiants' dit immédiatement ce qu'elle représente. 'n' ne dit rien.",
      ),
    ],
  ),

  Docmodel(
    titre: "Révision — Structure d'un algorithme",
    developpement:
        "Rappel des points clés sur la structure algorithmique :\n\n"
        "- Un algorithme a un en-tête, une section VARIABLES, un DEBUT et un FIN\n"
        "- Les instructions sont séquentielles — dans l'ordre où elles sont écrites\n"
        "- LIRE récupère les entrées, ECRIRE produit les sorties\n"
        "- Les opérateurs respectent des priorités (*, / avant +, -)\n"
        "- La trace manuelle valide la logique avant le codage",
    exemple:
        "Erreur séquentielle classique :\nECRIRE(resultat)  ← affiche avant calcul\nresultat ← a + b  ← trop tard\n\n"
        "Erreur de priorité :\nmoyenne ← a + b / 2  ← divise b par 2 seulement\nCorrect : moyenne ← (a + b) / 2",
    questions: [
      Question(
        question:
            "Un algorithme calcule prixTTC ← prixHT + prixHT * 0.18. "
            "prixHT vaut 1000. Quel est prixTTC ?",
        options: [
          "1018",
          "1000.18",
          "180",
          "1180",
        ],
        answerIndex: 3,
        explanation:
            "* a priorité sur +. prixHT * 0.18 = 180. prixHT + 180 = 1180. "
            "La priorité des opérateurs donne ici le résultat correct.",
      ),
      Question(
        question:
            "Un élève écrit : x ← 5 / 2 * 2 avec x Entier. Quelle est la valeur de x ?",
        options: [
          "4",
          "5",
          "2.5",
          "1",
        ],
        answerIndex: 0,
        explanation:
            "5 / 2 = 2 (division entière). 2 * 2 = 4. "
            "La division entière perd la décimale avant la multiplication — résultat 4, pas 5.",
      ),
      Question(
        question:
            "Quelle instruction permet de récupérer une valeur saisie par l'utilisateur ?",
        options: [
          "ECRIRE",
          "AFFICHER",
          "LIRE",
          "OBTENIR",
        ],
        answerIndex: 2,
        explanation:
            "LIRE transfère la valeur saisie au clavier dans la variable spécifiée. "
            "ECRIRE affiche — elle ne lit pas.",
      ),
      Question(
        question:
            "Un algorithme a 5 instructions séquentielles. La 3ème est incorrecte. "
            "Les instructions 4 et 5 utilisent le résultat de la 3ème. "
            "Que se passe-t-il ?",
        options: [
          "Seule la 3ème est fausse, les autres sont correctes",
          "Le programme s'arrête à la 3ème",
          "Les instructions 4 et 5 corrigent automatiquement l'erreur",
          "L'erreur de la 3ème se propage — les instructions 4 et 5 produisent aussi des résultats faux",
        ],
        answerIndex: 3,
        explanation:
            "En séquentiel, chaque instruction dépend des précédentes. "
            "Une erreur en 3ème se propage à toutes les instructions qui utilisent son résultat.",
      ),
      Question(
        question:
            "Quel est le rôle de la section VARIABLES dans un algorithme ?",
        options: [
          "Déclarer toutes les variables utilisées avec leur type avant le corps de l'algorithme",
          "Écrire les instructions principales",
          "Initialiser les variables",
          "Stocker les résultats intermédiaires",
        ],
        answerIndex: 0,
        explanation:
            "VARIABLES est la section de déclaration. "
            "Elle liste toutes les variables avec leurs types — pas les calculs.",
      ),
    ],
  ),

  Docmodel(
    titre: "Révision — Programmes de base",
    developpement:
        "Rappel des points clés sur les programmes de base :\n\n"
        "- Pseudocode = logique, Code = traduction en langage\n"
        "- Il existe trois types d'erreurs : syntaxe, exécution, logique\n"
        "- L'erreur logique est la plus dangereuse — elle ne produit pas de message d'erreur\n"
        "- Tester avec des cas normaux ET des cas limites\n"
        "- La trace manuelle détecte les erreurs avant le codage",
    exemple:
        "Processus complet :\n"
        "1. Comprendre → 2. Pseudocode → 3. Tracer → 4. Corriger → 5. Coder → 6. Tester\n\n"
        "L'erreur logique la plus fréquente :\n"
        "moyenne ← a + b / 2  → résultat : a + (b/2) au lieu de (a+b)/2",
    questions: [
      Question(
        question:
            "Un programme affiche 'Bonjour' quand on saisit 'au revoir'. "
            "De quel type d'erreur s'agit-il ?",
        options: [
          "Erreur de syntaxe",
          "Erreur logique — le programme tourne mais la condition est inversée",
          "Erreur d'exécution",
          "Ce n'est pas une erreur",
        ],
        answerIndex: 1,
        explanation:
            "Le programme fonctionne sans crash mais produit un résultat faux. "
            "C'est une erreur dans la logique conditionnelle.",
      ),
      Question(
        question:
            "Un élève teste son programme avec les valeurs 5 et 10 et ça marche. "
            "Il teste avec 0 et 10 et le programme plante. De quel type d'erreur s'agit-il ?",
        options: [
          "Erreur de syntaxe",
          "Erreur logique",
          "Erreur d'exécution sur un cas limite — division par zéro probable",
          "Ce n'est pas une erreur",
        ],
        answerIndex: 2,
        explanation:
            "Le programme plante sur une valeur spécifique — cas limite non géré. "
            "Division par zéro est la cause la plus probable quand la valeur 0 fait planter.",
      ),
      Question(
        question:
            "Pourquoi le pseudocode est-il indépendant du langage de programmation ?",
        options: [
          "Il décrit la logique sans syntaxe formelle — cette logique se traduit dans n'importe quel langage",
          "Il utilise un langage universel que tous les ordinateurs comprennent",
          "Il est automatiquement compilé en code machine",
          "Il est plus rapide à exécuter que le code",
        ],
        answerIndex: 0,
        explanation:
            "Le pseudocode capture la logique pure. "
            "La même logique se traduit en Python, C, Java ou tout autre langage.",
      ),
      Question(
        question:
            "Un élève dit : 'Je n'ai pas besoin de trace, je suis sûr que mon algorithme est correct.' "
            "Quelques minutes plus tard il trouve une erreur. Que prouve cet exemple ?",
        options: [
          "Que la trace est inutile",
          "Que l'élève n'est pas doué",
          "Que même un algorithme qui semble correct peut avoir des erreurs non détectées sans trace",
          "Que les erreurs sont inévitables",
        ],
        answerIndex: 2,
        explanation:
            "La confiance ne remplace pas la vérification. "
            "La trace objective révèle ce que l'esprit rationnel peut manquer.",
      ),
      Question(
        question:
            "Un programme de calcul de remise fonctionne avec 20% mais pas avec 0%. "
            "Quel cas a été oublié lors du test ?",
        options: [
          "Le test avec une valeur normale",
          "Le cas limite où la remise est nulle — division ou calcul incorrect avec 0",
          "Le test avec des nombres négatifs",
          "Le test avec des Réels",
        ],
        answerIndex: 1,
        explanation:
            "Une remise de 0% est un cas limite valide. "
            "Le programme doit retourner le prix original sans modification.",
      ),
    ],
  ),

  Docmodel(
    titre: "Révision — Liens entre les trois chapitres",
    developpement:
        "Les variables, la structure algorithmique et les programmes de base "
        "sont intimement liés :\n\n"
        "- Un algorithme utilise des variables pour stocker ses données\n"
        "- La structure séquentielle garantit que les variables sont utilisées dans le bon ordre\n"
        "- Un programme traduit cet algorithme en utilisant les mêmes variables et la même logique\n\n"
        "Maîtriser ces trois blocs, c'est maîtriser les fondations de toute programmation.",
    exemple:
        "Connexion des trois concepts :\nVariables : prix : Réel, quantite : Entier, total : Réel\n"
        "Structure : DEBUT → LIRE → calculer → ECRIRE → FIN\n"
        "Programme : translation de la structure avec les variables dans un langage réel",
    questions: [
      Question(
        question:
            "Un algorithme sans variables peut-il stocker des résultats intermédiaires ?",
        options: [
          "Oui, il peut les afficher directement",
          "Oui, avec des constantes",
          "Ça dépend de la complexité",
          "Non, sans variables il n'y a nulle part où stocker les valeurs intermédiaires",
        ],
        answerIndex: 3,
        explanation:
            "Les variables sont la mémoire de travail de l'algorithme. "
            "Sans elles, impossible de retenir une valeur pour la réutiliser.",
      ),
      Question(
        question:
            "Pourquoi l'ordre séquentiel est-il crucial quand on utilise plusieurs variables ?",
        options: [
          "Pour économiser la mémoire",
          "Parce qu'une variable doit avoir une valeur avant d'être utilisée dans un calcul",
          "Pour que le code soit plus court",
          "L'ordre n'a pas d'importance",
        ],
        answerIndex: 1,
        explanation:
            "Si on calcule avant de lire les entrées, les variables n'ont pas encore de valeur. "
            "L'ordre séquentiel garantit que chaque variable est prête avant d'être utilisée.",
      ),
      Question(
        question:
            "Un programme et son pseudocode divergent — le pseudocode est correct "
            "mais le code produit un résultat faux. Quelle est la cause ?",
        options: [
          "Le pseudocode est incorrect",
          "Le langage de programmation est buggé",
          "L'ordinateur a fait une erreur",
          "Une erreur s'est produite lors de la traduction du pseudocode en code",
        ],
        answerIndex: 3,
        explanation:
            "Si le pseudocode est correct et que le code ne l'est pas, "
            "l'erreur est dans la traduction — mauvaise syntaxe, type incorrect, ordre modifié.",
      ),
      Question(
        question:
            "Lequel de ces problèmes nécessite les trois concepts ensemble "
            "(variables + structure + programme) ?",
        options: [
          "Lire le nom et l'âge d'un utilisateur, calculer l'année de naissance et l'afficher",
          "Afficher 'Bonjour'",
          "Calculer 2 + 2",
          "Déclarer une variable",
        ],
        answerIndex: 0,
        explanation:
            "Ce problème nécessite des variables (nom, age, annee), "
            "une structure séquentielle (lire puis calculer puis afficher) "
            "et un programme complet traduit dans un langage.",
      ),
      Question(
        question:
            "Un élève maîtrise les variables mais ignore la structure algorithmique. "
            "Quel problème concret rencontrera-t-il ?",
        options: [
          "Il ne pourra pas déclarer de variables",
          "Ses variables auront des types incorrects",
          "Il saura quoi stocker mais pas dans quel ordre faire les opérations",
          "Il ne pourra pas afficher de résultats",
        ],
        answerIndex: 2,
        explanation:
            "Les variables seules ne suffisent pas. "
            "La structure définit l'ordre dans lequel les variables sont lues, "
            "calculées et affichées. Sans structure, les données existent mais ne servent à rien.",
      ),
    ],
  ),

  Docmodel(
    titre: "Révision — Exercice de synthèse guidé",
    developpement:
        "Appliquer les trois chapitres sur un problème complet :\n\n"
        "'Un commerçant saisit le prix d'un article et la quantité achetée. "
        "Il obtient une remise de 10% si le montant total dépasse 10 000 FCFA. "
        "Afficher le montant à payer.'\n\n"
        "Cette situation mobilise : des variables (prix, quantité, total, remise, montantFinal), "
        "une structure séquentielle (lire → calculer → décider → afficher), "
        "et un programme complet avec tous les cas.",
    exemple:
        "VARIABLES\n"
        "  prix, total, remise, montantFinal : Réel\n"
        "  quantite : Entier\n"
        "DEBUT\n"
        "  LIRE(prix, quantite)\n"
        "  total ← prix * quantite\n"
        "  SI total > 10000 ALORS\n"
        "    remise ← total * 0.10\n"
        "  SINON\n"
        "    remise ← 0\n"
        "  FIN SI\n"
        "  montantFinal ← total - remise\n"
        "  ECRIRE(montantFinal)\n"
        "FIN",
    questions: [
      Question(
        question:
            "Dans cet algorithme, si prix=500 et quantite=15, "
            "y a-t-il une remise ?",
        options: [
          "Non, 500 < 10000",
          "Oui, car 15 articles donnent toujours une remise",
          "Non, la remise est fixe à 0",
          "Oui, car total = 7500 qui est inférieur à 10000, donc pas de remise",
        ],
        answerIndex: 3,
        explanation:
            "total = 500 * 15 = 7500. 7500 > 10000 ? Non. "
            "Donc remise = 0 et montantFinal = 7500.",
      ),
      Question(
        question:
            "Si prix=2000 et quantite=6, quel est le montantFinal ?",
        options: [
          "10800",
          "12000",
          "11000",
          "1200",
        ],
        answerIndex: 0,
        explanation:
            "total = 2000 * 6 = 12000. 12000 > 10000 → remise = 12000 * 0.10 = 1200. "
            "montantFinal = 12000 - 1200 = 10800.",
      ),
      Question(
        question:
            "Quelle variable est inutile si on remplace 'remise ← 0' "
            "par l'initialisation directe de remise à 0 dans VARIABLES ?",
        options: [
          "quantite",
          "La ligne remise ← 0 dans le SINON devient inutile si remise est initialisée à 0",
          "prix",
          "total",
        ],
        answerIndex: 1,
        explanation:
            "Initialiser remise ← 0 dans VARIABLES couvre le cas où il n'y a pas de remise. "
            "La branche SINON devient alors redondante.",
      ),
      Question(
        question:
            "Un élève oublie de calculer total avant de le comparer à 10000. "
            "Que se passe-t-il ?",
        options: [
          "Le programme calculera total automatiquement",
          "La comparaison sera ignorée",
          "La comparaison utilisera 0 ou une valeur indéfinie — résultat toujours faux",
          "Le programme affichera une erreur explicite",
        ],
        answerIndex: 2,
        explanation:
            "total non calculé vaut 0. 0 > 10000 est toujours Faux. "
            "Aucun client n'obtiendra jamais de remise — bug silencieux.",
      ),
      Question(
        question:
            "Quel cas limite important doit-on tester sur cet algorithme ?",
        options: [
          "Prix = 0 ou quantité = 0 — montant total = 0, aucune remise, montantFinal = 0",
          "Prix très grand",
          "Quantité = 1000",
          "Remise = 50%",
        ],
        answerIndex: 0,
        explanation:
            "Si prix ou quantité vaut 0, total = 0. "
            "0 > 10000 est Faux, remise = 0, montantFinal = 0. "
            "Ce cas doit être testé pour s'assurer qu'il ne plante pas.",
      ),
    ],
  ),

  Docmodel(
    titre: "Révision globale — Chapitres 1, 2 et 3",
    developpement:
        "Questions de révision couvrant l'ensemble des trois premiers chapitres "
        "dans des scénarios intégrant plusieurs concepts à la fois.\n\n"
        "Objectif : confirmer que les trois blocs fonctionnent ensemble "
        "et qu'aucun concept n'a été isolé dans la mémoire.",
    exemple:
        "Scénario intégrateur :\nUn programme lit la note d'un étudiant (sur 20), "
        "calcule la mention (0-9:D, 10-12:C, 13-15:B, 16-20:A) et l'affiche.\n\n"
        "Variables nécessaires : note (Réel), mention (Chaîne)\n"
        "Structure : LIRE → SI/SINON SI → ECRIRE\n"
        "Cas limites : note=0, note=20, note=10 exactement",
    questions: [
      Question(
        question:
            "Un algorithme lit une note, calcule une mention, puis affiche la note initiale. "
            "Si on modifie la note après le calcul de mention, que se passe-t-il à l'affichage ?",
        options: [
          "La note initiale s'affiche — le calcul de mention n'a pas changé la variable note",
          "La mention change automatiquement",
          "La note affichée sera la valeur modifiée",
          "Le programme plantera",
        ],
        answerIndex: 2,
        explanation:
            "Si on modifie note après le calcul de mention mais avant l'affichage, "
            "c'est la valeur modifiée qui s'affiche. L'ordre séquentiel est absolu.",
      ),
      Question(
        question:
            "Un programme utilise une variable 'resultat : Réel' pour stocker "
            "une division entière. Quel type serait plus approprié ?",
        options: [
          "Booléen",
          "Entier — si le résultat est toujours un entier, Réel est inutilement précis",
          "Chaîne",
          "Réel est toujours le bon choix",
        ],
        answerIndex: 1,
        explanation:
            "Utiliser le type le plus précis pour les données stockées est une bonne pratique. "
            "Un Entier pour un résultat entier est plus clair qu'un Réel.",
      ),
      Question(
        question:
            "Un élève écrit un programme de 30 lignes sans pseudocode préalable. "
            "Il trouve un bug à la ligne 25 qui vient d'une erreur de logique à la ligne 5. "
            "Que devait-il faire ?",
        options: [
          "Tester plus fréquemment",
          "Écrire moins de code",
          "Utiliser un meilleur éditeur",
          "Écrire le pseudocode d'abord et tracer — l'erreur de logique ligne 5 aurait été détectée avant le codage",
        ],
        answerIndex: 3,
        explanation:
            "La trace du pseudocode aurait révélé l'erreur ligne 5 en quelques secondes. "
            "Dans le code, la même erreur demande de naviguer 30 lignes pour la trouver.",
      ),
      Question(
        question:
            "Lequel de ces algorithmes est structurellement incorrect ?",
        options: [
          "DEBUT → LIRE(x) → calcul → ECRIRE(resultat) → FIN",
          "DEBUT → ECRIRE(resultat) → LIRE(x) → calcul → FIN",
          "DEBUT → LIRE(x) → LIRE(y) → calcul → ECRIRE(resultat) → FIN",
          "DEBUT → calcul direct avec constantes → ECRIRE → FIN",
        ],
        answerIndex: 1,
        explanation:
            "Afficher resultat avant de le calculer est une erreur séquentielle. "
            "On affiche une valeur non encore calculée.",
      ),
      Question(
        question:
            "Quelle est la règle d'or qui lie les trois chapitres ensemble ?",
        options: [
          "Déclarer les bonnes variables, dans une structure ordonnée, Toujours utiliser des variables globales",
          "traduite en programme testé sur tous les cas",
          "Toujours utiliser le type Réel",
          "Écrire le moins de code possible",
        ],
        answerIndex: 3,
        explanation:
            "Les trois chapitres forment une chaîne : bons types + bon ordre + bon test. "
            "Maîtriser les trois ensemble, c'est écrire des programmes corrects et maintenables.",
      ),
    ],
  ),
];