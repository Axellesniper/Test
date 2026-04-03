import 'package:learning/database/models/Docmodel.dart';
import 'package:learning/database/models/Question.dart';

List<Docmodel> Fonctionlist = [
  Docmodel(
    titre: "Qu'est-ce qu'une fonction ?",
    developpement:
        "Une fonction est un bloc d'instructions nommé qui effectue une tâche précise "
        "et retourne une valeur. "
        "On définit la fonction une fois et on peut l'appeler autant de fois que nécessaire. "
        "Une fonction a des paramètres (les données qu'elle reçoit) "
        "et une valeur de retour (le résultat qu'elle produit).",
    exemple:
        "FONCTION carre(n : Entier) : Entier\n"
        "  RETOURNER n * n\n"
        "FIN FONCTION\n\n"
        "Appel : resultat ← carre(5)  → resultat vaut 25\n"
        "Appel : resultat ← carre(3)  → resultat vaut 9\n\n"
        "On écrit la logique une fois, on l'utilise partout.",
    questions: [
      Question(
        question:
            "Un programme calcule le carré d'un nombre à 5 endroits différents. "
            "Un élève écrit 5 fois le calcul. Un autre crée une fonction carre(). "
            "Si la formule doit changer, combien de modifications chaque approche nécessite-t-elle ?",
        options: [
          "Premier : 5 modifications. Second : 1 seule modification dans la fonction",
          "Les deux nécessitent 5 modifications",
          "Les deux nécessitent 1 modification",
          "Second : 5 modifications, car la fonction est appelée 5 fois",
        ],
        answerIndex: 0,
        explanation:
            "Une fonction centralise la logique. "
            "Modifier la fonction met à jour tous ses appels automatiquement.",
      ),
      Question(
        question:
            "Quelle est la différence fondamentale entre une fonction et une procédure ?",
        options: [
          "Une fonction est plus longue qu'une procédure",
          "Une procédure peut avoir des paramètres, une fonction non",
          "Une fonction retourne une valeur, une procédure effectue une action sans retourner de valeur",
          "Il n'y a aucune différence",
        ],
        answerIndex: 2,
        explanation:
            "RETOURNER est la marque d'une fonction. "
            "Une procédure exécute des instructions sans produire de résultat utilisable.",
      ),
      Question(
        question:
            "Peut-on appeler une fonction dans une expression arithmétique ?",
        options: [
          "Non, une fonction ne peut être qu'une instruction indépendante",
          "Oui — par exemple : surface ← carre(longueur) + carre(largeur)",
          "Oui, mais seulement avec des fonctions de type Entier",
          "Ça dépend du langage",
        ],
        answerIndex: 1,
        explanation:
            "Une fonction retourne une valeur utilisable directement dans une expression. "
            "carre(5) est équivalent à 25 dans tout calcul.",
      ),
      Question(
        question:
            "Un élève appelle une fonction mais n'utilise pas sa valeur de retour. "
            "Y a-t-il un problème ?",
        options: [
          "Non, le retour est optionnel",
          "Non, la valeur de retour est toujours stockée automatiquement",
          "Le programme plantera",
          "Oui, si l'objectif était d'utiliser le résultat —le calcul est effectué mais le résultat est perdu",
        ],
        answerIndex: 3,
        explanation:
            "Si on appelle une fonction pour son résultat sans le stocker, "
            "le travail de la fonction est perdu. "
            "Il faut : resultat ← maFonction().",
      ),
      Question(
        question:
            "Pourquoi nommer une fonction 'faire()' est une mauvaise pratique ?",
        options: [
          "un bon nom comme 'calculerMoyenne()' documente le code",
          "'faire' ne décrit pas ce que la fonction fait — Les noms courts sont interdits",
          "Le compilateur refusera ce nom",
          "Ça ralentit l'exécution",
        ],
        answerIndex: 1,
        explanation:
            "Le nom d'une fonction est sa documentation principale. "
            "'calculerMoyenne()' dit immédiatement ce qu'on obtient en l'appelant.",
      ),
    ],
  ),

  Docmodel(
    titre: "Paramètres et valeur de retour",
    developpement:
        "Les paramètres sont les variables que la fonction reçoit pour travailler. "
        "Ils sont définis dans la signature de la fonction et reçoivent leurs valeurs à l'appel. "
        "La valeur de retour est produite par l'instruction RETOURNER. "
        "Une fonction peut avoir 0, 1 ou plusieurs paramètres mais une seule valeur de retour.",
    exemple:
        "FONCTION estPair(n : Entier) : Booléen\n"
        "  RETOURNER n MOD 2 = 0\nFIN FONCTION\n\n"
        "FONCTION max(a : Entier, b : Entier) : Entier\n"
        "  SI a > b ALORS RETOURNER a\n"
        "  SINON RETOURNER b\n"
        "  FIN SI\nFIN FONCTION\n\n"
        "Appel : SI estPair(14) ALORS ECRIRE('Pair')\n"
        "Appel : grand ← max(7, 12)  → grand = 12",
    questions: [
      Question(
        question:
            "FONCTION doubler(x : Entier) : Entier → RETOURNER x * 2.\n"
            "Appel : resultat ← doubler(6). Quelle est la valeur de resultat ?",
        options: [
          "6",
          "3",
          "2",
          "12",
        ],
        answerIndex: 3,
        explanation:
            "x reçoit la valeur 6. La fonction retourne 6 * 2 = 12. "
            "resultat vaut 12.",
      ),
      Question(
        question:
            "Une fonction est appelée avec doubler(a) où a = 5. "
            "La fonction modifie x en x ← 10. "
            "Quelle est la valeur de a après l'appel ?",
        options: [
          "5 — x est une copie locale de a, modifier x ne change pas a",
          "10 — a est modifié par la fonction",
          "0 — la variable a est réinitialisée",
          "Ça dépend du type de a",
        ],
        answerIndex: 0,
        explanation:
            "Les paramètres sont des copies locales. "
            "Modifier x dans la fonction ne change pas la variable a de l'appelant.",
      ),
      Question(
        question:
            "Une fonction doit retourner la somme ET le produit de deux nombres. "
            "Peut-elle retourner deux valeurs avec RETOURNER ?",
        options: [
          "Oui, en les séparant par une virgule",
          "Oui, RETOURNER accepte plusieurs valeurs",
          "Non, RETOURNER ne renvoie qu'une valeur —il faut restructurer ou utiliser une procédure avec des variables globales",
          "Ça dépend du langage",
        ],
        answerIndex: 2,
        explanation:
            "Une fonction ne retourne qu'une valeur. "
            "Pour retourner plusieurs résultats, on peut retourner une structure "
            "ou passer des variables en paramètres de sortie.",
      ),
      Question(
        question:
            "Qu'est-ce qu'une fonction sans paramètre ?",
        options: [
          "Une procédure",
          "Ça n'existe pas",
          "Une fonction incorrecte",
          "Une fonction qui travaille sans recevoir de données —elle utilise des constantes ou des variables globales",
        ],
        answerIndex: 3,
        explanation:
            "Une fonction sans paramètre est valide. "
            "Par exemple, une fonction qui retourne la date du jour n'a pas besoin de paramètre.",
      ),
      Question(
        question:
            "Un élève appelle : grand ← max(max(a, b), c). "
            "Est-ce une utilisation valide ?",
        options: [
          "Non, il faut deux appels séparéscette valeur est passée comme paramètre au second max",
          "Oui — max(a, b) retourne une valeur,",
          "Non, une fonction ne peut pas être dans une autre",
          "Ça dépend si a, b, c sont du bon type",
        ],
        answerIndex: 0,
        explanation:
            "Les appels imbriqués sont valides. "
            "Le résultat interne devient le paramètre de l'appel externe. "
            "C'est une manière concise de trouver le maximum de trois valeurs.",
      ),
    ],
  ),

  Docmodel(
    titre: "Portée des variables dans les fonctions",
    developpement:
        "Les variables déclarées dans une fonction sont locales à cette fonction. "
        "Elles n'existent que pendant l'exécution de la fonction et disparaissent ensuite. "
        "Le programme principal et les autres fonctions ne peuvent pas y accéder. "
        "C'est ce qui rend les fonctions indépendantes et réutilisables.",
    exemple:
        "FONCTION calculer(a : Entier) : Entier\n"
        "  resultat : Entier ← a * 2\n"
        "  RETOURNER resultat\n"
        "FIN FONCTION\n\n"
        "← 'resultat' n'existe plus ici\n\n"
        "x ← calculer(5)  ← x vaut 10\n"
        "ECRIRE(resultat)  ← ERREUR : resultat n'existe pas dans ce contexte",
    questions: [
      Question(
        question:
            "Deux fonctions utilisent chacune une variable locale 'temp'. "
            "L'une modifie 'temp' à 42. L'autre lit 'temp' juste après. "
            "Quelle valeur lit-elle ?",
        options: [
          "42 — les variables sont partagées",
          "Sa propre valeur locale de 'temp' — les deux variables sont indépendantes",
          "0 — les variables locales sont toujours réinitialisées",
          "Une erreur est levée",
        ],
        answerIndex: 1,
        explanation:
            "Chaque fonction a son propre espace de variables. "
            "Deux variables locales portant le même nom dans deux fonctions "
            "différentes sont totalement indépendantes.",
      ),
      Question(
        question:
            "Pourquoi les variables locales rendent-elles les fonctions plus sûres ?",
        options: [
          "par d'autres parties du programme",
          "Parce qu'elles utilisent moins de mémoire",
          "Parce qu'elles ne peuvent pas être modifiées accidentellement Parce qu'elles sont plus rapides",
          "Parce qu'elles sont de types plus précis",
        ],
        answerIndex: 2,
        explanation:
            "L'isolation des variables locales protège contre les modifications accidentelles. "
            "Une fonction peut être testée et déboguée indépendamment.",
      ),
      Question(
        question:
            "Une fonction utilise une variable globale au lieu d'un paramètre. "
            "Quel problème cela crée-t-il ?",
        options: [
          "La fonction dépend de l'état global — Aucun, les variables globales sont plus pratiques",
          "elle n'est plus indépendante et réutilisable",
          "La variable globale sera détruite",
          "La fonction sera plus lente",
        ],
        answerIndex: 0,
        explanation:
            "Une fonction qui dépend de variables globales ne peut pas être "
            "testée ou réutilisée sans l'environnement global. "
            "Les paramètres rendent la fonction autonome.",
      ),
      Question(
        question:
            "Une variable déclarée dans une boucle à l'intérieur d'une fonction "
            "est-elle accessible après la boucle, dans la même fonction ?",
        options: [
          "Oui, elle est accessible dans toute la fonction",
          "Oui, mais seulement en lecture",
          "Non, elle disparaît à la fin de la boucle",
          "Ça dépend du type de la variable",
        ],
        answerIndex: 2,
        explanation:
            "Une variable locale à un bloc (boucle, condition) disparaît "
            "quand ce bloc se termine. "
            "Pour l'utiliser après la boucle, la déclarer avant la boucle.",
      ),
      Question(
        question:
            "Un élève dit : 'Je vais déclarer toutes mes variables en global "
            "pour éviter les problèmes de portée.' "
            "Quelle est la conséquence principale ?",
        options: [
          "à tout moment — bugs difficiles à trouver",
          "N'importe quelle partie du programme peut modifier ces variables Aucune, les variables globales sont la meilleure approche",
          "Les fonctions seront plus rapides",
          "Le programme sera plus court",
        ],
        answerIndex: 1,
        explanation:
            "Des variables globales partout créent des dépendances cachées. "
            "Un bug peut venir de n'importe où dans le programme — "
            "impossible à isoler.",
      ),
    ],
  ),

  Docmodel(
    titre: "Fonctions récursives",
    developpement:
        "Une fonction récursive est une fonction qui s'appelle elle-même. "
        "Elle doit avoir une condition d'arrêt (cas de base) "
        "pour éviter une récursion infinie. "
        "Chaque appel doit rapprocher le problème du cas de base.",
    exemple:
        "FONCTION factorielle(n : Entier) : Entier\n"
        "  SI n = 0 ALORS RETOURNER 1\n"
        "  SINON RETOURNER n * factorielle(n - 1)\n"
        "FIN FONCTION\n\n"
        "factorielle(3) :\n"
        "3 * factorielle(2)\n"
        "3 * 2 * factorielle(1)\n"
        "3 * 2 * 1 * factorielle(0)\n"
        "3 * 2 * 1 * 1 = 6",
    questions: [
      Question(
        question:
            "Une fonction récursive sans condition d'arrêt. Que se passe-t-il ?",
        options: [
          "Elle s'arrête quand la valeur atteint 0",
          "Elle retourne 0 automatiquement",
          "Elle s'arrête après 100 appels",
          "Elle s'appelle indéfiniment jusqu'à saturer la mémoire — erreur de dépassement de pile",
        ],
        answerIndex: 3,
        explanation:
            "Sans cas de base, la récursion n'a pas de condition d'arrêt. "
            "La mémoire allouée aux appels de fonction finit par s'épuiser.",
      ),
      Question(
        question:
            "factorielle(0) doit retourner quelle valeur selon la définition mathématique ?",
        options: [
          "0",
          "1",
          "-1",
          "Indéfini",
        ],
        answerIndex: 1,
        explanation:
            "0! = 1 par convention mathématique. "
            "C'est aussi le cas de base de la récursion — la condition d'arrêt.",
      ),
      Question(
        question:
            "Quel est le cas de base d'une fonction récursive qui calcule la somme "
            "des entiers de 1 à n ?",
        options: [
          "n = 10",
          "n > 100",
          "Il n'y a pas de cas de base",
          "n = 1 → retourner 1 (ou n = 0 → retourner 0)",
        ],
        answerIndex: 3,
        explanation:
            "somme(1) = 1, somme(0) = 0. "
            "C'est la valeur triviale à partir de laquelle on construit la réponse. "
            "Sans cas de base, la récursion est infinie.",
      ),
      Question(
        question:
            "Une fonction récursive résout-elle toujours plus efficacement "
            "qu'une boucle ?",
        options: [
          "Oui, la récursion est toujours plus efficaceNon, la récursion est plus élégante pour certains problèmes",
          "mais peut être plus lente et plus gourmande en mémoire",
          "Oui, car elle évite les boucles",
          "Les deux approches sont toujours équivalentes",
        ],
        answerIndex: 0,
        explanation:
            "La récursion est naturelle pour certains problèmes (arbres, fractales). "
            "Mais chaque appel récursif consomme de la mémoire — "
            "une boucle est souvent plus efficace pour les problèmes simples.",
      ),
      Question(
        question:
            "FONCTION compte(n : Entier) : Entier\n"
            "  SI n = 0 ALORS RETOURNER 0\n"
            "  SINON RETOURNER 1 + compte(n - 1)\n"
            "FIN FONCTION\n"
            "Que retourne compte(4) ?",
        options: [
          "0",
          "10",
          "4",
          "1",
        ],
        answerIndex: 2,
        explanation:
            "compte(4) = 1 + compte(3) = 1 + 1 + compte(2) = ... = 4 * 1 + 0 = 4. "
            "La fonction compte simplement jusqu'à atteindre 0.",
      ),
    ],
  ),

  Docmodel(
    titre: "Bonnes pratiques des fonctions",
    developpement:
        "Une bonne fonction respecte ces principes :\n\n"
        "1. Responsabilité unique : elle fait une seule chose\n"
        "2. Nom explicite : le nom décrit ce qu'elle retourne\n"
        "3. Courte : idéalement moins de 20 lignes\n"
        "4. Sans effets de bord : elle ne modifie pas de variables globales\n"
        "5. Testable indépendamment : avec des exemples précis",
    exemple:
        "Mauvaise fonction : calculerTout()\n"
        "→ lit les données, calcule la moyenne, filtre, trie, affiche\n\n"
        "Bonnes fonctions :\nlireDonnees() → retourne une liste\n"
        "calculerMoyenne(liste) → retourne un Réel\n"
        "filtrer(liste, seuil) → retourne une liste\n"
        "afficherResultat(resultat) → procédure",
    questions: [
      Question(
        question:
            "Une fonction fait 5 choses différentes en 80 lignes. "
            "Quel est le problème principal ?",
        options: [
          "Elle est trop lente",
          "Elle utilise trop de mémoire",
          "Elle ne peut pas avoir de paramètres",
          "Elle est difficile à tester, à déboguer et à réutiliser— chaque responsabilité devrait être dans sa propre fonction",
        ],
        answerIndex: 3,
        explanation:
            "Une fonction qui fait tout est impossible à tester unitairement. "
            "Si un seul aspect change, toute la fonction doit être revue.",
      ),
      Question(
        question:
            "Pourquoi tester une fonction avec des exemples précis est-il important ?",
        options: [
          "Pour vérifier que pour une entrée donnée, la sortie est toujours la même et correcte",
          "Pour montrer que la fonction existe",
          "Pour que le code soit plus long",
          "Les fonctions n'ont pas besoin d'être testées",
        ],
        answerIndex: 0,
        explanation:
            "Un test précis documente le comportement attendu et détecte les régressions. "
            "Si la fonction retourne toujours le même résultat pour la même entrée, "
            "elle est prévisible et fiable.",
      ),
      Question(
        question:
            "Une fonction modifie une variable globale en plus de retourner une valeur. "
            "Comment appelle-t-on cela ?",
        options: [
          "Un bonus",
          "Un effet de bord — la fonction change quelque chose en dehors de son périmètre",
          "Une optimisation",
          "Une bonne pratique",
        ],
        answerIndex: 1,
        explanation:
            "Un effet de bord est une modification non déclarée dans la signature. "
            "Les effets de bord rendent le code imprévisible et difficile à déboguer.",
      ),
      Question(
        question:
            "Deux fonctions s'appellent mutuellement sans jamais s'arrêter. "
            "Comment appelle-t-on ce problème ?",
        options: [
          "Récursion mutuelle infinie — Récursion normale",
          "Un effet de bord",
          "il manque un cas de base dans l'une des deux fonctions",
          "Une boucle infinie classique",
        ],
        answerIndex: 2,
        explanation:
            "A() appelle B() qui appelle A() qui appelle B()... "
            "Sans condition d'arrêt, la récursion est infinie. "
            "L'une des fonctions doit avoir un cas de base.",
      ),
      Question(
        question:
            "Un élève veut tester sa fonction calculerTVA(prix, taux). "
            "Il appelle : calculerTVA(1000, 18) et attend 180. "
            "La fonction retourne 181. "
            "Que doit-il faire ?",
        options: [
          "Tracer la fonction manuellement pour trouver à quelle étape le calcul diverge",
          "Accepter 181 comme résultat",
          "Modifier le test pour accepter 181",
          "Changer le langage de programmation",
        ],
        answerIndex: 0,
        explanation:
            "Le test a détecté une divergence. "
            "Tracer le calcul : 1000 * 18 / 100 = 180. "
            "Un bug de priorité ou d'arrondi explique la valeur 181.",
      ),
    ],
  ),

  Docmodel(
    titre: "Synthèse — Fonctions en pratique",
    developpement:
        "Les fonctions permettent de décomposer un problème complexe "
        "en sous-problèmes indépendants. "
        "Un programme bien structuré en fonctions est :\n\n"
        "- Plus lisible : chaque fonction a un nom qui décrit son rôle\n"
        "- Plus maintenable : modifier une fonction ne casse pas le reste\n"
        "- Plus testable : chaque fonction peut être validée indépendamment\n"
        "- Plus réutilisable : une même fonction sert dans plusieurs contextes",
    exemple:
        "Programme complet structuré en fonctions :\n\n"
        "FONCTION lireNotes() : Liste\nFONCTION calculerMoyenne(notes : Liste) : Réel\n"
        "FONCTION mention(moyenne : Réel) : Chaîne\n\n"
        "Programme principal :\nnotes ← lireNotes()\n"
        "moyenne ← calculerMoyenne(notes)\n"
        "ECRIRE(mention(moyenne))",
    questions: [
      Question(
        question:
            "Un programme principal contient 200 lignes de code. "
            "Un autre décompose la même logique en 10 fonctions de 20 lignes chacune. "
            "Lequel est plus facile à déboguer ?",
        options: [
          "Le premier — tout est visible d'un coup",
          "Les deux sont équivalents",
          "Le second — chaque fonction peut être testée et déboguée indépendamment",
          "Le premier car il n'y a pas d'appels de fonctions",
        ],
        answerIndex: 2,
        explanation:
            "Tester une fonction de 20 lignes est infiniment plus simple "
            "que chercher un bug dans 200 lignes consécutives.",
      ),
      Question(
        question:
            "Un programme utilise 3 fois la même logique de validation d'email. "
            "Un élève la duplique 3 fois. Un autre crée une fonction validerEmail(). "
            "Un bug est trouvé dans la validation. "
            "Combien de corrections chaque approche nécessite-t-elle ?",
        options: [
          "Les deux : 1 correction",
          "Premier : 3 corrections. Second : 1 seule correction dans la fonction",
          "Les deux : 3 corrections",
          "Second : 3 corrections car la fonction est appelée 3 fois",
        ],
        answerIndex: 1,
        explanation:
            "La centralisation dans une fonction garantit qu'une seule correction "
            "résout le bug partout. "
            "La duplication oblige à corriger chaque occurrence séparément.",
      ),
      Question(
        question:
            "Une fonction retourne toujours la même valeur pour la même entrée. "
            "Comment appelle-t-on cette propriété ?",
        options: [
          "Récursivité",
          "Portée locale",
          "Effet de bord",
          "Déterminisme — une fonction déterministe est prévisible et testable",
        ],
        answerIndex: 3,
        explanation:
            "Une fonction déterministe : même entrée → même sortie, toujours. "
            "C'est la propriété qui rend les fonctions testables et fiables.",
      ),
      Question(
        question:
            "Un programme doit calculer la moyenne de deux listes différentes. "
            "Un élève crée deux fonctions : moyenneListe1() et moyenneListe2(). "
            "Quelle approche est meilleure ?",
        options: [
          "Une seule fonction calculerMoyenne(liste) —",
          "Deux fonctions séparées pour plus de clartéparamétrable, réutilisable pour n'importe quelle liste",
          "Les deux approches sont équivalentes",
          "Aucune des deux — utiliser une boucle directement",
        ],
        answerIndex: 1,
        explanation:
            "Une fonction paramétrable est réutilisable. "
            "Deux fonctions qui font la même chose avec des données différentes "
            "violent le principe de responsabilité unique.",
      ),
      Question(
        question:
            "Quelle est la règle la plus importante pour nommer une fonction ?",
        options: [
          "Le nom doit commencer par 'f_'",
          "Le nom doit être le plus court possible",
          "Le nom peut être quelconque si la fonction est documentée",
          "Le nom doit décrire ce que la fonction retourne ou fait —sans avoir besoin de lire son code",
        ],
        answerIndex: 3,
        explanation:
            "'estPair(n)' — on sait qu'elle retourne un booléen indiquant la parité. "
            "'calculerRemise(prix, taux)' — on sait ce qu'elle fait et ce qu'elle prend. "
            "Un bon nom est de la documentation gratuite.",
      ),
    ],
  ),
];