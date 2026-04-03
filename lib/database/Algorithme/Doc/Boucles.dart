import 'package:learning/database/models/Docmodel.dart';
import 'package:learning/database/models/Question.dart';

List<Docmodel> Bouclelist = [
  Docmodel(
    titre: "Pourquoi les boucles ?",
    developpement:
        "Une boucle permet de répéter un bloc d'instructions plusieurs fois "
        "sans avoir à le réécrire. "
        "Sans boucle, pour traiter 100 élèves il faudrait écrire 100 fois la même instruction. "
        "Avec une boucle, on écrit l'instruction une fois et on la répète autant que nécessaire. "
        "Les boucles sont la structure qui donne aux programmes leur vraie puissance.",
    exemple:
        "Sans boucle — afficher 5 fois 'Bonjour' :\n"
        "ECRIRE('Bonjour')\nECRIRE('Bonjour')\nECRIRE('Bonjour')\n"
        "ECRIRE('Bonjour')\nECRIRE('Bonjour')\n\n"
        "Avec boucle :\nPOUR i ← 1 JUSQU'A 5 FAIRE\n"
        "  ECRIRE('Bonjour')\nFIN POUR",
    questions: [
      Question(
        question:
            "Un programme doit calculer la somme de 1000 nombres saisis par l'utilisateur. "
            "Sans boucle, combien de fois faut-il écrire l'instruction LIRE ?",
        options: [
          "1000 fois",
          "1 fois",
          "10 fois",
          "Impossible sans boucle",
        ],
        answerIndex: 0,
        explanation:
            "Sans boucle, chaque instruction doit être écrite explicitement. "
            "Pour 1000 nombres, 1000 LIRE — ce qui est impraticable. "
            "La boucle réduit ça à 2 lignes.",
      ),
      Question(
        question:
            "Un élève utilise une boucle pour traiter 50 élèves. "
            "Un autre écrit 50 fois le même bloc. "
            "Que se passe-t-il si on doit passer à 100 élèves ?",
        options: [
          "Le second est plus facile à modifier",
          "Les deux modifications sont équivalentes",
          "Le premier modifie un seul chiffre dans sa boucle",
          "Le premier doit réécrire toute la boucle",
        ],
        answerIndex: 2,
        explanation:
            "Avec une boucle, on change juste le nombre d'itérations. "
            "Sans boucle, on doit copier-coller 50 nouveaux blocs — "
            "source d'erreurs et de code ingérable.",
      ),
      Question(
        question:
            "Quelle est la condition pour qu'une boucle soit correcte ?",
        options: [
          "Elle doit toujours s'exécuter au moins une fois",
          "Elle doit toujours se terminer en un nombre fini d'itérations",
          "Elle doit contenir au moins 5 instructions",
          "Elle doit utiliser une variable nommée 'i'",
        ],
        answerIndex: 1,
        explanation:
            "Une boucle infinie est un programme bloqué. "
            "La terminaison garantie est une propriété fondamentale d'une boucle correcte.",
      ),
      Question(
        question:
            "Une boucle s'exécute 0 fois. Est-ce un comportement valide ?",
        options: [
          "Non, une boucle doit toujours s'exécuter au moins une fois",
          "Non, le programme plantera",
          "Ça dépend du type de boucle",
          "Oui, si la condition d'entrée est Fausse dès le départ",
        ],
        answerIndex: 3,
        explanation:
            "Certaines boucles peuvent légitimement ne jamais s'exécuter — "
            "si la liste est vide ou si la condition est Fausse dès le début. "
            "C'est un comportement valide à anticiper.",
      ),
      Question(
        question:
            "Quelle différence entre répéter une instruction avec une boucle "
            "et la réécrire plusieurs fois ?",
        options: [
          "La boucle est plus courte, plus maintenable",
          "Réécrire plusieurs fois est plus clairet permet de gérer un nombre inconnu de répétitions",
          "Aucune différence en termes de résultat",
          "La boucle est toujours plus lente",
        ],
        answerIndex: 1,
        explanation:
            "La boucle permet de traiter un nombre variable d'éléments "
            "connu seulement à l'exécution. Réécrire exige de connaître le nombre à l'avance.",
      ),
    ],
  ),

  Docmodel(
    titre: "La boucle POUR",
    developpement:
        "La boucle POUR est utilisée quand on connaît à l'avance le nombre d'itérations. "
        "Elle utilise un compteur qui va d'une valeur de départ à une valeur d'arrivée. "
        "À chaque itération, le compteur est automatiquement incrémenté.\n\n"
        "Syntaxe : POUR compteur ← debut JUSQU'A fin FAIRE\n"
        "  instructions\nFIN POUR",
    exemple:
        "Afficher les carrés de 1 à 5 :\nPOUR i ← 1 JUSQU'A 5 FAIRE\n"
        "  ECRIRE(i * i)\nFIN POUR\n\n"
        "Exécution : i=1→1, i=2→4, i=3→9, i=4→16, i=5→25\n\n"
        "Calculer la somme de 1 à N :\nsomme ← 0\nPOUR i ← 1 JUSQU'A N FAIRE\n"
        "  somme ← somme + i\nFIN POUR",
    questions: [
      Question(
        question:
            "POUR i ← 1 JUSQU'A 5 FAIRE ECRIRE(i) FIN POUR. "
            "Combien de fois ECRIRE est-il appelé ?",
        options: [
          "4 fois",
          "6 fois",
          "1 fois",
          "5 fois",
        ],
        answerIndex: 3,
        explanation:
            "i prend les valeurs 1, 2, 3, 4, 5 — soit 5 valeurs. "
            "ECRIRE est appelé 5 fois.",
      ),
      Question(
        question:
            "Un élève modifie i à l'intérieur de la boucle POUR. "
            "Que risque-t-il ?",
        options: [
          "Le comportement de la boucle devient imprévisible —le compteur est géré automatiquement par POUR",
          "Rien, c'est une pratique courante",
          "La boucle s'arrêtera plus tôt",
          "La boucle recommencera depuis le début",
        ],
        answerIndex: 0,
        explanation:
            "Le compteur d'une boucle POUR est géré automatiquement. "
            "Le modifier manuellement crée un comportement imprévisible et difficile à déboguer.",
      ),
      Question(
        question:
            "POUR i ← 5 JUSQU'A 1 FAIRE ECRIRE(i) FIN POUR. "
            "Combien de fois s'exécute-t-elle ?",
        options: [
          "5 fois en ordre décroissant",
          "1 fois",
          "0 fois — debut > fin donc la boucle ne s'exécute pas",
          "Une infinité de fois",
        ],
        answerIndex: 2,
        explanation:
            "Si la valeur de départ est supérieure à la valeur d'arrivée "
            "sans préciser un pas négatif, la boucle ne s'exécute pas.",
      ),
      Question(
        question:
            "Un algorithme calcule la somme de 1 à 100. "
            "Quelle boucle utiliser ?",
        options: [
          "TANT QUE, car on ne connaît pas le nombre d'itérations",
          "REPETER JUSQU'A, car on teste après chaque itération",
          "Aucune boucle n'est nécessaire",
          "POUR i ← 1 JUSQU'A 100, car le nombre d'itérations est connu à l'avance",
        ],
        answerIndex: 3,
        explanation:
            "On connaît exactement le nombre d'itérations : 100. "
            "La boucle POUR est faite pour ce cas.",
      ),
      Question(
        question:
            "Après une boucle POUR i ← 1 JUSQU'A 5, "
            "quelle est la valeur de i après la boucle ?",
        options: [
          "6",
          "5",
          "0",
          "La variable i n'existe plus",
        ],
        answerIndex: 0,
        explanation:
            "Selon les langages, i vaut 6 (la valeur qui a fait échouer la condition) "
            "ou reste à 5 selon l'implémentation. "
            "Ne jamais compter sur la valeur de i après la boucle.",
      ),
    ],
  ),

  Docmodel(
    titre: "La boucle TANT QUE",
    developpement:
        "La boucle TANT QUE répète un bloc tant qu'une condition reste Vraie. "
        "Elle est utilisée quand on ne connaît pas le nombre d'itérations à l'avance. "
        "La condition est vérifiée AVANT chaque itération — "
        "si elle est Fausse dès le départ, la boucle ne s'exécute jamais.",
    exemple:
        "Lire des notes jusqu'à saisir -1 :\nnote ← 0\n"
        "TANT QUE note ≠ -1 FAIRE\n"
        "  LIRE(note)\n"
        "  SI note ≠ -1 ALORS traiter(note) FIN SI\n"
        "FIN TANT QUE\n\n"
        "La boucle continue tant que l'utilisateur ne saisit pas -1.",
    questions: [
      Question(
        question:
            "compteur ← 0\nTANT QUE compteur < 5 FAIRE\n  compteur ← compteur + 1\nFIN TANT QUE\n"
            "Combien de fois la boucle s'exécute-t-elle ?",
        options: [
          "4 fois",
          "5 fois",
          "6 fois",
          "Indéfiniment",
        ],
        answerIndex: 1,
        explanation:
            "compteur passe par 0, 1, 2, 3, 4 — soit 5 itérations. "
            "Quand compteur vaut 5, 5 < 5 est Faux et la boucle s'arrête.",
      ),
      Question(
        question:
            "Un élève oublie d'incrémenter le compteur dans une boucle TANT QUE. "
            "Que se passe-t-il ?",
        options: [
          "La boucle s'arrête après une itération",
          "Le programme plante immédiatement",
          "La boucle est infinie — la condition reste toujours Vraie",
          "La boucle ne s'exécute jamais",
        ],
        answerIndex: 2,
        explanation:
            "Si le compteur ne change jamais, la condition ne devient jamais Fausse. "
            "La boucle tourne indéfiniment — c'est la cause la plus fréquente de boucle infinie.",
      ),
      Question(
        question:
            "TANT QUE Faux FAIRE ECRIRE('Bonjour') FIN TANT QUE. "
            "Combien de fois 'Bonjour' s'affiche-t-il ?",
        options: [
          "0 fois",
          "1 fois",
          "Toujours",
          "5 fois",
        ],
        answerIndex: 0,
        explanation:
            "La condition est Fausse dès le départ. "
            "La boucle TANT QUE vérifie AVANT d'exécuter — elle ne s'exécute jamais.",
      ),
      Question(
        question:
            "Quand choisir TANT QUE plutôt que POUR ?",
        options: [
          "la boucle dépend d'une condition variable",
          "Quand on ne connaît pas le nombre d'itérations —",
          "TANT QUE est toujours meilleur que POURQuand le nombre d'itérations est connu à l'avance",
          "Quand on veut s'arrêter à mi-parcours",
        ],
        answerIndex: 2,
        explanation:
            "POUR : nombre d'itérations connu. TANT QUE : nombre inconnu, "
            "on continue jusqu'à ce qu'une condition soit satisfaite.",
      ),
      Question(
        question:
            "Un élève veut lire des nombres jusqu'à ce que la somme dépasse 100. "
            "Quelle boucle utiliser ?",
        options: [
          "POUR, car on sait que ça va s'arrêter",
          "TANT QUE somme <= 100, car le nombre de saisies nécessaires est inconnu à l'avance",
          "REPETER, car on veut toujours lire au moins un nombre",
          "Aucune boucle n'est adaptée",
        ],
        answerIndex: 1,
        explanation:
            "On ne sait pas combien de nombres seront nécessaires pour dépasser 100. "
            "TANT QUE est la boucle adaptée quand la condition de sortie dépend des données.",
      ),
    ],
  ),

  Docmodel(
    titre: "La boucle REPETER JUSQU'A",
    developpement:
        "La boucle REPETER JUSQU'A exécute le bloc d'abord, puis vérifie la condition. "
        "Contrairement à TANT QUE, elle s'exécute TOUJOURS au moins une fois. "
        "Elle s'arrête quand la condition devient Vraie (et non Fausse comme TANT QUE).\n\n"
        "Syntaxe : REPETER\n  instructions\nJUSQU'A condition",
    exemple:
        "Demander une note valide (entre 0 et 20) :\nREPETER\n"
        "  ECRIRE('Entrez une note entre 0 et 20 :')\n"
        "  LIRE(note)\nJUSQU'A note >= 0 ET note <= 20\n\n"
        "La question est posée au moins une fois, puis répétée si la note est invalide.",
    questions: [
      Question(
        question:
            "Quelle est la différence fondamentale entre TANT QUE et REPETER JUSQU'A ?",
        options: [
          "TANT QUE est plus rapideREPETER JUSQU'A vérifie après — s'exécute toujours au moins une fois",
          "Il n'y a aucune différence",
          "TANT QUE vérifie avant — peut ne jamais s'exécuter. ",
          "REPETER JUSQU'A est plus précis",
        ],
        answerIndex: 3,
        explanation:
            "Le moment de vérification de la condition est la différence clé. "
            "REPETER garantit au moins une exécution — utile pour les menus et validations.",
      ),
      Question(
        question:
            "REPETER ECRIRE('Bonjour') JUSQU'A Vrai. "
            "Combien de fois 'Bonjour' s'affiche-t-il ?",
        options: [
          "0 fois",
          "1 fois",
          "Toujours",
          "5 fois",
        ],
        answerIndex: 1,
        explanation:
            "REPETER JUSQU'A s'arrête quand la condition est Vraie. "
            "Elle s'exécute une fois, vérifie : Vrai → arrêt. Résultat : 1 affichage.",
      ),
      Question(
        question:
            "Pourquoi REPETER JUSQU'A est-il naturel pour la validation de saisie ?",
        options: [
          "l'utilisateur ne peut pas valider sans avoir saisi quelque chose",
          "Parce que TANT QUE ne peut pas lire des entrées",
          "Pour aucune raison particulière",
          "Parce qu'on doit toujours demander au moins une fois — Parce qu'il est plus rapide",
        ],
        answerIndex: 3,
        explanation:
            "Demander une saisie et la valider nécessite au moins une lecture. "
            "REPETER JUSQU'A garantit cette première saisie avant toute vérification.",
      ),
      Question(
        question:
            "Un élève convertit une boucle REPETER JUSQU'A en TANT QUE. "
            "Que doit-il ajouter ?",
        options: [
          "Une condition différenteUne initialisation des variables avant la boucle",
          "Rien, la conversion est directe",
          "pour que la première vérification ne bloque pas",
          "Un compteur supplémentaire",
        ],
        answerIndex: 0,
        explanation:
            "TANT QUE vérifie avant d'entrer. Pour simuler REPETER JUSQU'A, "
            "il faut initialiser les variables à des valeurs qui rendent "
            "la condition initiale Vraie pour entrer dans la boucle.",
      ),
      Question(
        question:
            "REPETER ECRIRE(i) i ← i + 1 JUSQU'A i > 5 avec i initialement à 1. "
            "Quelles valeurs sont affichées ?",
        options: [
          "1, 2, 3, 4",
          "2, 3, 4, 5, 6",
          "1, 2, 3, 4, 5",
          "1, 2, 3, 4, 5, 6",
        ],
        answerIndex: 2,
        explanation:
            "i=1→affiche 1, i devient 2. i=2→affiche 2... i=5→affiche 5, i devient 6. "
            "6 > 5 est Vrai → arrêt. Valeurs affichées : 1 à 5.",
      ),
    ],
  ),

  Docmodel(
    titre: "Les boucles imbriquées",
    developpement:
        "Une boucle imbriquée est une boucle à l'intérieur d'une autre boucle. "
        "Pour chaque itération de la boucle externe, "
        "la boucle interne s'exécute complètement. "
        "Le nombre total d'itérations est : itérations_externe × itérations_interne.",
    exemple:
        "Table de multiplication de 1 à 3 :\nPOUR i ← 1 JUSQU'A 3 FAIRE\n"
        "  POUR j ← 1 JUSQU'A 3 FAIRE\n"
        "    ECRIRE(i, ' × ', j, ' = ', i*j)\n"
        "  FIN POUR\nFIN POUR\n\n"
        "i=1 : j=1,2,3 → 3 lignes\n"
        "i=2 : j=1,2,3 → 3 lignes\n"
        "i=3 : j=1,2,3 → 3 lignes\n"
        "Total : 9 lignes",
    questions: [
      Question(
        question:
            "Une boucle externe s'exécute 4 fois. "
            "La boucle interne s'exécute 5 fois par itération externe. "
            "Combien de fois la boucle interne s'exécute-t-elle au total ?",
        options: [
          "9 fois",
          "5 fois",
          "4 fois",
          "20 fois",
        ],
        answerIndex: 3,
        explanation:
            "4 × 5 = 20. Pour chaque itération externe, la boucle interne complète ses 5 tours.",
      ),
      Question(
        question:
            "Un élève utilise le même nom de variable 'i' pour la boucle externe et interne. "
            "Quel problème cela crée-t-il ?",
        options: [
          "La boucle interne écrase la valeur de 'i' de la boucle externe — Aucun, c'est une convention",
          "comportement imprévisible",
          "Les boucles ne peuvent pas partager des variables",
          "Le programme sera plus lent",
        ],
        answerIndex: 0,
        explanation:
            "Utiliser le même nom crée un conflit. "
            "Quand la boucle interne modifie 'i', "
            "elle interfère avec le compteur de la boucle externe. "
            "Utiliser 'i' pour l'externe et 'j' pour l'interne est la convention.",
      ),
      Question(
        question:
            "Pour afficher une grille de 5 lignes et 5 colonnes d'étoiles, "
            "combien d'étoiles au total ?",
        options: [
          "10",
          "25",
          "5",
          "50",
        ],
        answerIndex: 1,
        explanation:
            "5 lignes × 5 colonnes = 25 étoiles. "
            "Les boucles imbriquées permettent de couvrir une grille bidimensionnelle.",
      ),
      Question(
        question:
            "Dans une boucle imbriquée, 'break' (sortir) dans la boucle interne "
            "sort-il des deux boucles ?",
        options: [
          "Oui, mais seulement si c'est la dernière itération",
          "Oui, il sort de toutes les boucles",
          "Non, il sort uniquement de la boucle interne —la boucle externe continue",
          "Ça dépend du langage",
        ],
        answerIndex: 2,
        explanation:
            "Un break ne sort que de la boucle la plus proche. "
            "Pour sortir des deux boucles, il faut une technique supplémentaire "
            "comme un booléen de contrôle.",
      ),
      Question(
        question:
            "Quel est le risque principal des boucles imbriquées avec de grandes valeurs ?",
        options: [
          "Le nombre d'itérations explose — 1000 × 1000 = 1 000 000 itérations peuvent ralentir ou bloquer le programme",
          "Elles ne fonctionnent pas avec les grands nombres",
          "Les variables débordent",
          "Il n'y a aucun risque",
        ],
        answerIndex: 0,
        explanation:
            "La complexité d'une boucle imbriquée est multiplicative. "
            "Avant d'imbriquer, il faut estimer le nombre total d'itérations.",
      ),
    ],
  ),

  Docmodel(
    titre: "Synthèse — Choisir la bonne boucle",
    developpement:
        "Choisir la bonne boucle :\n\n"
        "POUR → nombre d'itérations connu à l'avance\n"
        "TANT QUE → condition à vérifier avant chaque itération, "
        "peut ne jamais s'exécuter\n"
        "REPETER JUSQU'A → doit s'exécuter au moins une fois, "
        "condition vérifiée après\n\n"
        "Règle anti-boucle infinie : "
        "toujours s'assurer que la variable de contrôle évolue vers la condition d'arrêt.",
    exemple:
        "POUR : POUR i ← 1 JUSQU'A N (N connu)\n"
        "TANT QUE : TANT QUE reponse ≠ 'quitter' (nombre de tours inconnu)\n"
        "REPETER : REPETER LIRE(note) JUSQU'A note >= 0 ET note <= 20 "
        "(valider une saisie — toujours au moins une fois)",
    questions: [
      Question(
        question:
            "Un programme lit des températures jusqu'à saisir 999 (valeur sentinelle). "
            "Quelle boucle est la plus adaptée ?",
        options: [
          "POUR, car on sait qu'il y aura au plus 365 jours",
          "REPETER JUSQU'A temperature = 999 uniquement",
          "TANT QUE temperature ≠ 999, car le nombre de saisies est inconnu",
          "Aucune boucle n'est adaptée",
        ],
        answerIndex: 2,
        explanation:
            "TANT QUE est adapté quand le nombre d'itérations dépend des données. "
            "Mais REPETER JUSQU'A est aussi valide ici — les deux fonctionnent.",
      ),
      Question(
        question:
            "total ← 0\nTANT QUE total < 100 FAIRE total ← total + total FIN TANT QUE\n"
            "total vaut 1 au départ. Combien d'itérations ?",
        options: [
          "7",
          "Boucle infinie",
          "100",
          "1",
        ],
        answerIndex: 1,
        explanation:
            "total ← total + total avec total = 0 donne 0 + 0 = 0. "
            "Si total vaut 0 au départ, il reste 0 indéfiniment. "
            "Si l'énoncé dit total = 1 : 1, 2, 4, 8, 16, 32, 64, 128 → 7 itérations. "
            "Mais avec total = 0, c'est une boucle infinie.",
      ),
      Question(
        question:
            "Un élève utilise une boucle POUR pour lire des données "
            "jusqu'à ce que l'utilisateur entre 'stop'. "
            "Quel problème cela crée-t-il ?",
        options: [
          "POUR est trop rapide pour attendre des saisies",
          "POUR ne peut pas lire des chaînes",
          "POUR peut aussi attendre des saisies",
          "POUR nécessite un nombre d'itérations fixe — Aucun,on ne peut pas savoir à l'avance combien de fois l'utilisateur saisira avant 'stop'",
        ],
        answerIndex: 3,
        explanation:
            "POUR est fait pour un nombre connu d'itérations. "
            "Attendre 'stop' nécessite TANT QUE ou REPETER JUSQU'A.",
      ),
      Question(
        question:
            "Quelle erreur rend une boucle TANT QUE infinie ?",
        options: [
          "Utiliser une variable de type Réel",
          "Ne jamais modifier la variable qui fait évoluer la condition vers Faux",
          "Utiliser des conditions avec ET",
          "Avoir trop d'instructions dans le corps de la boucle",
        ],
        answerIndex: 1,
        explanation:
            "Si la variable de contrôle ne change jamais, "
            "la condition reste toujours Vraie — boucle infinie garantie.",
      ),
      Question(
        question:
            "Un programme affiche les multiples de 3 jusqu'à 30. "
            "Quelle boucle est la plus naturelle ?",
        options: [
          "REPETER JUSQU'A, car on ne sait pas combien il y en a",
          "TANT QUE, car la condition est complexe",
          "Aucune boucle n'est nécessaire",
          "POUR i ← 3 JUSQU'A 30 PAS DE 3, car le nombre d'itérations est connu",
        ],
        answerIndex: 3,
        explanation:
            "On sait exactement qu'on va de 3 à 30 par pas de 3 — 10 itérations. "
            "POUR avec un pas de 3 est la solution la plus lisible.",
      ),
    ],
  ),
];