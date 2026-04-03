import 'package:learning/database/models/Docmodel.dart';
import 'package:learning/database/models/Question.dart';

List<Docmodel> Variablelist = [
  Docmodel(
    titre: "Qu'est-ce qu'une variable ?",
    developpement:
        "Une variable est une boîte dans la mémoire de l'ordinateur qui permet de stocker une valeur. "
        "Cette valeur peut être lue, modifiée ou réutilisée à tout moment dans le programme. "
        "Chaque variable a un nom (pour l'identifier), un type (ce qu'elle peut contenir) "
        "et une valeur (ce qu'elle contient à un instant donné).",
    exemple:
        "age ← 17\n"
        "Ici, 'age' est le nom. La valeur est 17. Le type est un entier.\n\n"
        "prenom ← 'Axel'\n"
        "Ici, 'prenom' est le nom. La valeur est 'Axel'. Le type est une chaîne de caractères.",
    questions: [
      Question(
        question:
            "Un élève écrit : x ← 10. Ensuite il écrit : x ← 20. "
            "Quelle est la valeur de x après ces deux lignes ?",
        options: [
          "20",
          "10",
          "30",
          "x contient les deux valeurs",
        ],
        answerIndex: 0,
        explanation:
            "La deuxième affectation remplace la première. "
            "x vaut maintenant 20 — la valeur 10 est perdue.",
      ),
      Question(
        question:
            "Un élève utilise une variable sans lui donner de valeur au départ. "
            "Il essaie de l'afficher. Que se passe-t-il ?",
        options: [
          "Elle affiche 0 automatiquement",
          "Elle affiche son nom",
          "Le programme affiche une valeur indéfinie ou plante",
          "Elle affiche une chaîne vide",
        ],
        answerIndex: 2,
        explanation:
            "Une variable non initialisée contient une valeur inconnue. "
            "L'utiliser sans l'avoir initialisée est une erreur courante.",
      ),
      Question(
        question:
            "Quelle est la différence entre le nom d'une variable et sa valeur ?",
        options: [
          "Il n'y a aucune différence",
          "Le nom est l'étiquette permanente, la valeur est ce qu'elle contient à un instant donné",
          "La valeur est permanente, le nom change",
          "Le nom et la valeur sont toujours identiques",
        ],
        answerIndex: 1,
        explanation:
            "Le nom est fixe — il identifie la boîte. "
            "La valeur peut changer à tout moment pendant l'exécution.",
      ),
      Question(
        question:
            "Un élève nomme sa variable '1nombre'. Son programme refuse de compiler. Pourquoi ?",
        options: [
          "Le nom est trop court",
          "Le mot 'nombre' est réservé",
          "Les underscores sont interdits",
          "Un nom de variable ne peut pas commencer par un chiffre",
        ],
        answerIndex: 3,
        explanation:
            "Les noms de variables doivent commencer par une lettre ou un underscore. "
            "Commencer par un chiffre est une erreur de syntaxe universelle.",
      ),
      Question(
        question:
            "Un programme utilise la même valeur 3.14 à 10 endroits différents. "
            "Un élève la stocke dans une variable 'pi'. "
            "Un autre la réécrit 10 fois. Quel avantage le premier a-t-il ?",
        options: [
          "Son programme est plus rapide",
          "Si la valeur doit changer, il modifie un seul endroit au lieu de dix",
          "Son programme utilise moins de mémoire",
          "Il n'y a aucun avantage",
        ],
        answerIndex: 1,
        explanation:
            "Stocker une valeur dans une variable centralisée facilite la maintenance. "
            "Changer la valeur une seule fois la met à jour partout.",
      ),
    ],
  ),

  Docmodel(
    titre: "Les types de variables",
    developpement:
        "Chaque variable a un type qui définit ce qu'elle peut contenir. "
        "Les types de base sont : entier (nombres sans virgule), réel (nombres avec virgule), "
        "booléen (vrai ou faux), et chaîne de caractères (texte). "
        "Utiliser le mauvais type crée des erreurs ou des résultats inattendus.",
    exemple:
        "age : Entier ← 17\n"
        "taille : Réel ← 1.75\n"
        "estMajeur : Booléen ← Faux\n"
        "prenom : Chaîne ← 'Axel'\n\n"
        "Si on essaie de stocker 1.75 dans une variable de type Entier, "
        "la partie décimale est perdue et on obtient 1.",
    questions: [
      Question(
        question:
            "Un élève stocke la valeur 3.7 dans une variable de type Entier. "
            "Quelle valeur sera réellement stockée ?",
        options: [
          "3.7",
          "4",
          "Une erreur sera levée",
          "3",
        ],
        answerIndex: 3,
        explanation:
            "Un entier ne peut pas contenir de partie décimale. "
            "La valeur est tronquée — la partie après la virgule est perdue.",
      ),
      Question(
        question:
            "Quel type utiliser pour stocker le résultat de 'l'élève a-t-il réussi son examen ?'",
        options: [
          "Booléen",
          "Entier",
          "Réel",
          "Chaîne",
        ],
        answerIndex: 0,
        explanation:
            "La réponse est oui ou non — c'est exactement ce que stocke un booléen : Vrai ou Faux.",
      ),
      Question(
        question:
            "Un élève utilise une variable Chaîne pour stocker l'âge '17'. "
            "Il essaie d'additionner cet âge avec 1. Quel problème surgit ?",
        options: [
          "Aucun, ça marchera",
          "Le résultat sera '171'",
          "On ne peut pas additionner une chaîne et un entier directement",
          "L'âge deviendra automatiquement un entier",
        ],
        answerIndex: 2,
        explanation:
            "'17' en chaîne et 17 en entier sont deux choses différentes. "
            "L'addition d'une chaîne et d'un entier produit une erreur ou une concaténation selon le langage.",
      ),
      Question(
        question:
            "Quel type est le plus adapté pour stocker le prix d'un article comme 2500.50 FCFA ?",
        options: [
          "Entier",
          "Booléen",
          "Chaîne",
          "Réel",
        ],
        answerIndex: 3,
        explanation:
            "Un prix peut avoir des centimes — une partie décimale. "
            "Le type Réel est le seul capable de stocker des nombres à virgule.",
      ),
      Question(
        question:
            "Un élève déclare : estConnecte : Entier ← 1 pour simuler Vrai. "
            "Est-ce une bonne pratique ?",
        options: [
          "Non, un booléen est plus clair et évite les erreurs d'interprétation",
          "Oui, 1 et 0 sont universels pour vrai et faux",
          "Oui, les booléens ne sont pas disponibles dans tous les langages",
          "Non, on doit toujours utiliser des chaînes 'vrai' et 'faux'",
        ],
        answerIndex: 0,
        explanation:
            "Utiliser un entier à la place d'un booléen fonctionne mais crée de la confusion. "
            "Un autre développeur pourrait ne pas comprendre que 1 signifie Vrai.",
      ),
    ],
  ),

  Docmodel(
    titre: "Déclarer et initialiser une variable",
    developpement:
        "Déclarer une variable, c'est la créer en lui donnant un nom et un type. "
        "Initialiser une variable, c'est lui donner une première valeur. "
        "En algorithmique, on déclare toujours avant d'utiliser. "
        "Une variable déclarée mais non initialisée est dangereuse car sa valeur est imprévisible.",
    exemple:
        "Déclaration seule :\nage : Entier\n\n"
        "Déclaration + initialisation :\nage : Entier ← 0\n\n"
        "Mauvaise pratique — utilisation avant initialisation :\n"
        "age : Entier\nafficher(age)  ← ERREUR : valeur inconnue",
    questions: [
      Question(
        question:
            "Un élève déclare : total : Entier. "
            "Il oublie de l'initialiser et fait total ← total + 5. "
            "Quel est le problème ?",
        options: [
          "Rien, total vaudra 5",
          "total a une valeur indéfinie au départ — total + 5 donnera un résultat imprévisible",
          "La syntaxe est incorrecte",
          "total vaudra 0 automatiquement",
        ],
        answerIndex: 1,
        explanation:
            "Additionner une valeur indéfinie avec 5 donne un résultat imprévisible. "
            "Il faut toujours initialiser : total : Entier ← 0.",
      ),
      Question(
        question:
            "Quelle est la différence entre déclarer et initialiser ?",
        options: [
          "C'est la même chose",
          "Initialiser crée la variable, déclarer lui donne une valeur",
          "Déclarer crée la variable, initialiser lui donne sa première valeur",
          "Déclarer est pour les entiers, initialiser pour les réels",
        ],
        answerIndex: 2,
        explanation:
            "Déclarer = créer la boîte. Initialiser = mettre quelque chose dedans. "
            "On peut faire les deux en même temps ou séparément.",
      ),
      Question(
        question:
            "Deux variables sont déclarées dans un programme : compteur et total. "
            "Un élève initialise compteur à 0 mais oublie total. "
            "À quel moment l'erreur apparaîtra-t-elle ?",
        options: [
          "La première fois qu'on utilise total dans un calcul",
          "À la déclaration",
          "À la fin du programme",
          "Jamais, le programme fonctionnera normalement",
        ],
        answerIndex: 0,
        explanation:
            "L'erreur surgit quand on essaie d'utiliser total. "
            "La déclaration seule ne produit pas d'erreur immédiate.",
      ),
      Question(
        question:
            "Peut-on changer la valeur d'une variable après l'avoir initialisée ?",
        options: [
          "Non, une valeur initialisée est permanente",
          "Oui, mais seulement une fois",
          "Oui, c'est exactement le but d'une variable — sa valeur peut changer",
          "Ça dépend du type de la variable",
        ],
        answerIndex: 2,
        explanation:
            "Une variable est conçue pour varier. "
            "On peut lui affecter une nouvelle valeur autant de fois que nécessaire.",
      ),
      Question(
        question:
            "Un élève écrit dans son algorithme :\nnombre ← 5\nnombre : Entier\n"
            "L'utilisation avant la déclaration. Quel est le problème ?",
        options: [
          "Aucun, l'ordre n'a pas d'importance",
          "On ne peut pas utiliser une variable avant de l'avoir déclarée",
          "La valeur 5 sera ignorée",
          "Le type Entier sera remplacé automatiquement",
        ],
        answerIndex: 1,
        explanation:
            "La déclaration doit toujours précéder l'utilisation. "
            "Utiliser une variable non encore déclarée est une erreur fondamentale.",
      ),
    ],
  ),

  Docmodel(
    titre: "L'affectation",
    developpement:
        "L'affectation est l'opération qui consiste à donner une valeur à une variable. "
        "En algorithmique, on utilise le symbole ←. "
        "La valeur à droite est calculée, puis stockée dans la variable à gauche. "
        "L'ordre est crucial : gauche ← droite, jamais l'inverse.",
    exemple:
        "x ← 5          → x vaut 5\n"
        "x ← x + 1      → x vaut maintenant 6\n"
        "y ← x * 2      → y vaut 12\n"
        "x ← y          → x vaut maintenant 12\n\n"
        "Erreur fréquente :\n5 ← x  ← IMPOSSIBLE, on ne peut pas affecter à un nombre",
    questions: [
      Question(
        question:
            "Un élève écrit : x ← 3, puis y ← x, puis x ← 10. "
            "Quelle est la valeur de y à la fin ?",
        options: [
          "10",
          "13",
          "y est vide",
          "3",
        ],
        answerIndex: 3,
        explanation:
            "y ← x a copié la valeur de x au moment de l'affectation — soit 3. "
            "Modifier x ensuite ne change pas y. Les variables sont indépendantes.",
      ),
      Question(
        question:
            "Que signifie l'instruction : compteur ← compteur + 1 ?",
        options: [
          "C'est une erreur — une variable ne peut pas apparaître des deux côtés",
          "On lit la valeur actuelle de compteur, on lui ajoute 1, et on stocke le résultat dans compteur",
          "compteur est mis à 1",
          "On crée une nouvelle variable compteur",
        ],
        answerIndex: 1,
        explanation:
            "Le côté droit est évalué en premier avec l'ancienne valeur. "
            "Ensuite le résultat est stocké dans la variable. C'est l'instruction d'incrémentation.",
      ),
      Question(
        question:
            "Un élève veut échanger les valeurs de a et b. Il écrit :\n"
            "a ← b\nb ← a\n"
            "Le résultat est-il correct ?",
        options: [
          "Oui, les valeurs sont bien échangées",
          "Oui, mais seulement si a et b sont des entiers",
          "Non, il faut utiliser une opération spéciale",
          "Non — après a ← b, a contient la valeur de b. Ensuite b ← a recopie encore la valeur de b dans b",
        ],
        answerIndex: 3,
        explanation:
            "La première affectation écrase la valeur originale de a. "
            "Il faut une variable temporaire : temp ← a, a ← b, b ← temp.",
      ),
      Question(
        question:
            "Après les instructions : x ← 4, y ← 7, z ← x + y, x ← z - x. "
            "Quelle est la valeur de x ?",
        options: [
          "7",
          "4",
          "11",
          "3",
        ],
        answerIndex: 0,
        explanation:
            "z ← 4 + 7 = 11. x ← 11 - 4 = 7. "
            "On lit la valeur actuelle de x (4) dans le calcul de z avant qu'elle change.",
      ),
      Question(
        question:
            "Pourquoi l'affectation s'écrit a ← b et non b → a ?",
        options: [
          "C'est une convention arbitraire sans signification",
          "b → a est une autre notation valide selon les langages",
          "La flèche pointe vers la destination — la valeur va dans la variable à gauche",
          "Pour éviter la confusion avec les inégalités mathématiques",
        ],
        answerIndex: 2,
        explanation:
            "La flèche ← indique le sens du flux : la valeur calculée à droite "
            "se déplace vers la variable à gauche. C'est une convention mnémotechnique.",
      ),
    ],
  ),

  Docmodel(
    titre: "Portée et durée de vie d'une variable",
    developpement:
        "La portée d'une variable définit où dans le programme elle est accessible. "
        "Une variable déclarée dans un bloc (une fonction, une boucle) "
        "n'existe que dans ce bloc — elle disparaît quand le bloc se termine. "
        "Une variable globale est accessible partout dans le programme. "
        "Une variable locale n'est accessible que dans son bloc.",
    exemple:
        "Variable globale : déclarée au début du programme, accessible partout.\n\n"
        "Variable locale :\nPROCEDURE calculer()\n  resultat : Entier ← 0\n  ...\nFIN PROCEDURE\n"
        "← resultat n'existe plus ici, en dehors de la procédure",
    questions: [
      Question(
        question:
            "Un élève déclare une variable 'total' à l'intérieur d'une boucle. "
            "Il essaie de l'utiliser après la boucle. Que se passe-t-il ?",
        options: [
          "total garde sa dernière valeur",
          "total vaut 0",
          "total est accessible partout",
          "total n'existe plus — elle a disparu à la fin de la boucle",
        ],
        answerIndex: 3,
        explanation:
            "Une variable locale disparaît à la fin de son bloc. "
            "Pour l'utiliser après, il faut la déclarer avant la boucle.",
      ),
      Question(
        question:
            "Quelle est la différence entre une variable locale et une variable globale ?",
        options: [
          "La variable locale n'existe que dans son bloc, la globale est accessible partout",
          "La variable globale est plus grande",
          "La variable locale est plus rapide",
          "Il n'y a pas de différence",
        ],
        answerIndex: 0,
        explanation:
            "La portée détermine où la variable est visible. "
            "Local = limité au bloc. Global = visible dans tout le programme.",
      ),
      Question(
        question:
            "Deux fonctions utilisent toutes les deux une variable nommée 'i'. "
            "Sont-elles la même variable ?",
        options: [
          "Oui, elles partagent la même variable",
          "Non, chaque fonction a sa propre variable 'i' indépendante",
          "Oui, mais seulement si elles ont le même type",
          "Ça dépend de l'ordre d'exécution",
        ],
        answerIndex: 1,
        explanation:
            "Deux variables locales dans des blocs différents portant le même nom "
            "sont totalement indépendantes. Modifier l'une ne change pas l'autre.",
      ),
      Question(
        question:
            "Pourquoi éviter d'utiliser trop de variables globales ?",
        options: [
          "Elles ralentissent le programme",
          "Elles prennent plus de mémoire",
          "N'importe quelle partie du programme peut les modifier — les bugs deviennent difficiles à tracer",
          "Les variables globales sont interdites",
        ],
        answerIndex: 2,
        explanation:
            "Une variable globale modifiable partout est une source de bugs silencieux. "
            "On ne sait jamais quel bloc l'a modifiée en dernier.",
      ),
      Question(
        question:
            "Un élève initialise 'compteur ← 0' à l'intérieur d'une boucle "
            "pour compter les éléments. Quel est le résultat ?",
        options: [
          "Le compteur est réinitialisé à 0 à chaque itération — il ne comptera jamais plus de 1",
          "Le compteur s'incrémente correctement",
          "Le programme plantera",
          "Le compteur sera négatif",
        ],
        answerIndex: 0,
        explanation:
            "Initialiser dans la boucle remet le compteur à zéro à chaque tour. "
            "L'initialisation doit se faire avant la boucle.",
      ),
    ],
  ),

  Docmodel(
    titre: "Synthèse — Variables en pratique",
    developpement:
        "Une variable bien utilisée respecte quatre règles :\n\n"
        "1. Elle est déclarée avec le bon type avant d'être utilisée\n"
        "2. Elle est initialisée avant tout calcul\n"
        "3. Son nom est explicite — il décrit ce qu'elle contient\n"
        "4. Sa portée est aussi réduite que possible\n\n"
        "Un bon nom de variable vaut mieux qu'un commentaire. "
        "'nbElevesReussis' est infiniment plus lisible que 'n'.",
    exemple:
        "Mauvais nommage :\na ← 0\nb ← 0\na ← a + 1\nb ← b + a\n\n"
        "Bon nommage :\nnbEleves : Entier ← 0\ntotalPoints : Entier ← 0\n"
        "nbEleves ← nbEleves + 1\ntotalPoints ← totalPoints + nbEleves",
    questions: [
      Question(
        question:
            "Un élève nomme ses variables a, b, c, d, e. "
            "Son programme est correct mais illisible. "
            "Quel est le problème concret que cela crée ?",
        options: [
          "Quand il devra corriger un bug 3 semaines plus tard,il ne saura plus à quoi correspond chaque variable",
          "Le programme sera plus lent",
          "Les noms courts sont interdits",
          "Il n'y a aucun problème si le programme fonctionne",
        ],
        answerIndex: 2,
        explanation:
            "Un nom explicite est de la documentation intégrée. "
            "Des noms sans signification rendent le code impossible à maintenir.",
      ),
      Question(
        question:
            "Un programme calcule la moyenne d'une classe. "
            "Quelles variables sont nécessaires ?",
        options: [
          "une variable pour la moyenne",
          "Au moins : un accumulateur pour la somme, un compteur pour le nombre d'élèves, Une seule variable pour le résultat final",
          "Deux variables : entrée et sortie",
          "Autant de variables que d'élèves",
        ],
        answerIndex: 1,
        explanation:
            "La somme et le nombre d'élèves sont nécessaires pour calculer la moyenne. "
            "Chaque donnée intermédiaire a besoin de sa propre variable.",
      ),
      Question(
        question:
            "Après l'exécution de :\nn ← 5\nm ← n\nn ← n * 2\n"
            "Quelles sont les valeurs de n et m ?",
        options: [
          "n = 10, m = 10",
          "n = 5, m = 5",
          "n = 5, m = 10",
          "n = 10, m = 5",
        ],
        answerIndex: 3,
        explanation:
            "m ← n copie la valeur 5 dans m. "
            "Ensuite n ← 5 * 2 = 10. m reste à 5 car les variables sont indépendantes.",
      ),
      Question(
        question:
            "Pourquoi initialiser un compteur à 0 et un accumulateur à 0 "
            "est-il une bonne pratique universelle ?",
        options: [
          "Parce que 0 est le nombre le plus courant",
          "0 est l'élément neutre de l'addition — additionner 0 ne fausse pas le résultat",
          "Pour économiser de la mémoire",
          "C'est obligatoire dans tous les langages",
        ],
        answerIndex: 1,
        explanation:
            "L'élément neutre de l'addition est 0 : x + 0 = x. "
            "Initialiser à 0 garantit que le premier ajout donne le bon résultat.",
      ),
      Question(
        question:
            "Un élève utilise la même variable 'resultat' pour stocker "
            "trois résultats intermédiaires différents. "
            "Quel problème cela crée-t-il ?",
        options: [
          "Aucun, une variable peut contenir plusieurs résultats",
          "Le programme sera plus lent",
          "La variable ne peut pas changer de valeur",
          "Chaque affectation écrase le résultat précédent — les valeurs intermédiaires sont perdues",
        ],
        answerIndex: 3,
        explanation:
            "Si on a besoin de trois résultats en même temps, "
            "il faut trois variables distinctes. Réutiliser la même variable efface les valeurs précédentes.",
      ),
    ],
  ),
];