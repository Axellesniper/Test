import 'package:learning/database/models/Docmodel.dart';
import 'package:learning/database/models/Question.dart';

List<Docmodel> Tableauxlist = [
  Docmodel(
    titre: "Qu'est-ce qu'un tableau ?",
    developpement:
        "Un tableau est une structure de données qui stocke plusieurs valeurs "
        "du même type sous un seul nom. "
        "Chaque valeur est accessible via son indice (sa position). "
        "Les indices commencent généralement à 1 (ou 0 selon les langages). "
        "Un tableau évite de créer une variable séparée pour chaque valeur.",
    exemple:
        "Sans tableau : note1, note2, note3, note4, note5 — 5 variables\n\n"
        "Avec tableau :\nnotes : Tableau[5] d'Entiers\nnotes[1] ← 14\n"
        "notes[2] ← 11\nnotes[3] ← 17\nnotes[4] ← 9\nnotes[5] ← 13\n\n"
        "notes[3] retourne 17.",
    questions: [
      Question(
        question:
            "Un programme gère 100 notes. Sans tableau, combien de variables faut-il ?",
        options: [
          "100",
          "1",
          "10",
          "1000",
        ],
        answerIndex: 0,
        explanation:
            "Sans tableau, chaque note nécessite sa propre variable : "
            "note1, note2, ... note100. "
            "Avec un tableau de taille 100, une seule structure suffit.",
      ),
      Question(
        question:
            "notes[0] dans un tableau indexé à partir de 1. "
            "Que se passe-t-il ?",
        options: [
          "On accède au premier élément",
          "On accède au dernier élément",
          "Erreur — l'indice 0 est hors des bornes valides",
          "Rien de spécial",
        ],
        answerIndex: 2,
        explanation:
            "Dans un tableau indexé de 1 à N, l'indice 0 n'existe pas. "
            "Accéder hors des bornes est une erreur d'exécution.",
      ),
      Question(
        question:
            "notes : Tableau[5] d'Entiers. "
            "Peut-on stocker une chaîne dans notes[3] ?",
        options: [
          "Oui, un tableau peut contenir n'importe quel type",
          "Non, un tableau d'Entiers ne peut contenir que des entiers",
          "Oui, si la chaîne est un nombre",
          "Ça dépend de la taille du tableau",
        ],
        answerIndex: 1,
        explanation:
            "Un tableau est typé — tous ses éléments doivent être du même type. "
            "Stocker une chaîne dans un tableau d'entiers est une erreur de type.",
      ),
      Question(
        question:
            "Un tableau de taille 5 est déclaré. "
            "On tente d'accéder à notes[6]. Que se passe-t-il ?",
        options: [
          "notes[6] retourne 0",
          "notes[6] retourne la dernière valeur du tableau",
          "Le tableau s'agrandit automatiquement",
          "Erreur d'exécution — accès hors des bornes du tableau",
        ],
        answerIndex: 3,
        explanation:
            "Un tableau a une taille fixe. "
            "Accéder à un indice au-delà de cette taille est une erreur critique.",
      ),
      Question(
        question:
            "Quelle est la principale contrainte d'un tableau par rapport "
            "à des variables séparées ?",
        options: [
          "la taille est généralement fixée à la déclaration",
          "Tous les éléments doivent être du même type et Un tableau est plus lent",
          "Un tableau ne peut pas être passé à une fonction",
          "Un tableau ne peut pas être parcouru avec une boucle",
        ],
        answerIndex: 1,
        explanation:
            "La contrainte de type et de taille fixe est la limitation principale. "
            "En contrepartie, le tableau permet d'accéder à n'importe quel élément "
            "par son indice en temps constant.",
      ),
    ],
  ),

  Docmodel(
    titre: "Parcourir un tableau",
    developpement:
        "On parcourt un tableau avec une boucle POUR qui fait varier l'indice "
        "de 1 (ou 0) jusqu'à la taille du tableau. "
        "Parcourir signifie visiter chaque élément une fois, dans l'ordre. "
        "Combiner parcours et conditions permet de filtrer, compter, chercher.",
    exemple:
        "Afficher tous les éléments :\nPOUR i ← 1 JUSQU'A 5 FAIRE\n"
        "  ECRIRE(notes[i])\nFIN POUR\n\n"
        "Calculer la somme :\nsomme ← 0\nPOUR i ← 1 JUSQU'A 5 FAIRE\n"
        "  somme ← somme + notes[i]\nFIN POUR",
    questions: [
      Question(
        question:
            "Un tableau de 10 éléments. La boucle fait POUR i ← 1 JUSQU'A 9. "
            "Quel élément n'est pas traité ?",
        options: [
          "Le premier élément (i=1)",
          "Le milieu (i=5)",
          "Tous les éléments sont traités",
          "Le dernier élément (i=10) — la boucle s'arrête à 9",
        ],
        answerIndex: 3,
        explanation:
            "La boucle s'arrête à i=9. notes[10] n'est jamais traité. "
            "Pour traiter tous les éléments, il faut JUSQU'A 10.",
      ),
      Question(
        question:
            "On veut compter les éléments supérieurs à 10 dans un tableau. "
            "Quelle structure est nécessaire ?",
        options: [
          "Une boucle POUR + une condition SI + un compteur",
          "Une boucle seule",
          "Une condition seule",
          "Deux boucles imbriquées",
        ],
        answerIndex: 0,
        explanation:
            "POUR parcourt. SI filtre. Le compteur accumule. "
            "Les trois éléments ensemble résolvent le problème.",
      ),
      Question(
        question:
            "Un tableau est parcouru deux fois pour deux traitements différents. "
            "Un élève fusionne en un seul parcours. "
            "Cela change-t-il le résultat ?",
        options: [
          "Oui, l'ordre des traitements change le résultat",
          "Non, mais c'est une mauvaise pratique",
          "Non, fusionner deux traitements dans un seul parcours donne le même résultat si les traitements sont indépendants",
          "Ça dépend de la taille du tableau",
        ],
        answerIndex: 2,
        explanation:
            "Si les deux traitements sont indépendants (l'un n'affecte pas l'autre), "
            "les fusionner dans un seul parcours donne le même résultat "
            "et est plus efficace.",
      ),
      Question(
        question:
            "notes[i] dans une boucle où i vaut 0 alors que le tableau "
            "commence à l'indice 1. Que se passe-t-il ?",
        options: [
          "On accède au premier élément",
          "On accède à une valeur aléatoire",
          "La boucle ignore i=0",
          "Erreur d'accès hors bornes",
        ],
        answerIndex: 3,
        explanation:
            "Un accès à l'indice 0 dans un tableau indexé à partir de 1 "
            "est hors bornes. "
            "C'est l'une des erreurs les plus fréquentes avec les tableaux.",
      ),
      Question(
        question:
            "Pour inverser l'ordre d'un tableau de N éléments, "
            "combien d'échanges sont nécessaires ?",
        options: [
          "N / 2 échanges — on échange les premiers avec les derniers jusqu'au milieu",
          "N échanges",
          "N * N échanges",
          "1 seul échange",
        ],
        answerIndex: 0,
        explanation:
            "On échange tab[1] avec tab[N], tab[2] avec tab[N-1], etc. "
            "On s'arrête au milieu — N/2 échanges suffisent.",
      ),
    ],
  ),

  Docmodel(
    titre: "Recherche dans un tableau",
    developpement:
        "Rechercher un élément dans un tableau consiste à parcourir le tableau "
        "jusqu'à trouver la valeur cherchée ou épuiser tous les éléments. "
        "Il existe deux approches principales :\n\n"
        "Recherche séquentielle : parcourir de gauche à droite, "
        "s'arrêter dès qu'on trouve.\n\n"
        "Recherche dichotomique : uniquement sur tableau trié, "
        "diviser l'espace de recherche par deux à chaque étape.",
    exemple:
        "Recherche séquentielle :\ntrouve ← Faux\ni ← 1\n"
        "TANT QUE i <= N ET NON trouve FAIRE\n"
        "  SI tab[i] = cible ALORS\n"
        "    trouve ← Vrai\n"
        "  SINON\n"
        "    i ← i + 1\n"
        "  FIN SI\nFIN TANT QUE\n"
        "SI trouve ALORS ECRIRE('Trouvé en position', i)\n"
        "SINON ECRIRE('Non trouvé')",
    questions: [
      Question(
        question:
            "La cible est à l'indice 1 d'un tableau de 100 éléments. "
            "Combien d'itérations la recherche séquentielle effectue-t-elle ?",
        options: [
          "100",
          "1",
          "50",
          "0",
        ],
        answerIndex: 1,
        explanation:
            "La recherche séquentielle s'arrête dès la première trouvaille. "
            "Si l'élément est en première position, une seule itération suffit.",
      ),
      Question(
        question:
            "La cible n'existe pas dans le tableau. "
            "Combien d'itérations la recherche séquentielle effectue-t-elle ?",
        options: [
          "0",
          "N/2",
          "N — on parcourt tout le tableau sans trouver",
          "1",
        ],
        answerIndex: 2,
        explanation:
            "Si l'élément n'existe pas, on parcourt tout le tableau. "
            "C'est le pire cas de la recherche séquentielle.",
      ),
      Question(
        question:
            "Un élève oublie la condition 'NON trouve' dans la boucle TANT QUE. "
            "Que se passe-t-il après avoir trouvé la cible ?",
        options: [
          "La boucle continue jusqu'à la fin du tableau —travail inutile et 'trouvé' peut être écrasé",
          "La boucle s'arrête correctement",
          "Le programme plante",
          "La variable 'trouvé' est automatiquement gérée",
        ],
        answerIndex: 0,
        explanation:
            "Sans 'NON trouve', on continue le parcours même après la trouvaille. "
            "Si une autre condition modifie 'trouvé', le résultat peut être incorrect.",
      ),
      Question(
        question:
            "Pourquoi la recherche dichotomique nécessite-t-elle un tableau trié ?",
        options: [
          "Parce qu'elle élimine la moitié des éléments à chaque étape en comparant avec l'élément central — Par convention uniquement",
          "Parce qu'elle ne peut pas traiter les nombres négatifs",
          "ce n'est valide que si les éléments sont ordonnés",
          "Pour des raisons de performance uniquement",
        ],
        answerIndex: 2,
        explanation:
            "La dichotomie déduit si la cible est avant ou après le milieu. "
            "Cette déduction n'est valide que si le tableau est ordonné.",
      ),
      Question(
        question:
            "Un tableau de 1000 éléments trié. "
            "En dichotomique, combien d'étapes maximum pour trouver ou confirmer l'absence ?",
        options: [
          "1000",
          "10",
          "500",
          "100",
        ],
        answerIndex: 1,
        explanation:
            "La dichotomie divise par deux à chaque étape : "
            "1000 → 500 → 250 → ... → 1. "
            "log2(1000) ≈ 10 étapes. C'est l'avantage majeur sur la séquentielle.",
      ),
    ],
  ),

  Docmodel(
    titre: "Tri d'un tableau",
    developpement:
        "Trier un tableau consiste à réordonner ses éléments selon un critère "
        "(croissant, décroissant, alphabétique). "
        "Le tri à bulles est le plus simple à comprendre : "
        "on compare des paires adjacentes et on les échange si nécessaire, "
        "en répétant jusqu'à ce que le tableau soit trié.",
    exemple:
        "Tri à bulles de [5, 2, 8, 1] :\n\n"
        "Passe 1 : [2,5,8,1] → [2,5,8,1] → [2,5,1,8]  ← 8 'remonte'\n"
        "Passe 2 : [2,5,1,8] → [2,1,5,8]\n"
        "Passe 3 : [1,2,5,8]\n\n"
        "POUR i ← 1 JUSQU'A N-1 FAIRE\n"
        "  POUR j ← 1 JUSQU'A N-i FAIRE\n"
        "    SI tab[j] > tab[j+1] ALORS\n"
        "      echanger(tab[j], tab[j+1])\n"
        "    FIN SI\n"
        "  FIN POUR\nFIN POUR",
    questions: [
      Question(
        question:
            "Pourquoi la boucle interne va jusqu'à N-i et pas N ?",
        options: [
          "inutile de les comparer à nouveau",
          "Pour éviter une division par zéro",
          "Pour que le tri soit plus rapide",
          "Les i derniers éléments sont déjà triés après i passes — Par convention",
        ],
        answerIndex: 3,
        explanation:
            "Après chaque passe, le plus grand élément non trié 'remonte' à sa position finale. "
            "Comparer les éléments déjà en place est du travail inutile.",
      ),
      Question(
        question:
            "Un tableau est déjà trié. Le tri à bulles s'exécute-t-il quand même ?",
        options: [
          "Non, il détecte que le tableau est trié et s'arrête",
          "Oui, il effectue toutes les passes mais sans aucun échange",
          "Non, il produit une erreur",
          "Oui, et il désorganise le tableau",
        ],
        answerIndex: 1,
        explanation:
            "Le tri à bulles de base ne détecte pas qu'un tableau est trié. "
            "Il effectue toutes les passes sans échange. "
            "Une optimisation consiste à s'arrêter si une passe complète n'a produit aucun échange.",
      ),
      Question(
        question:
            "Pour trier en ordre décroissant, quelle modification est nécessaire ?",
        options: [
          "Parcourir le tableau à l'envers",
          "Utiliser une boucle TANT QUE",
          "Inverser le tableau après le tri croissant",
          "Changer SI tab[j] > tab[j+1] en SI tab[j] < tab[j+1]",
        ],
        answerIndex: 3,
        explanation:
            "La seule modification est le sens de la comparaison. "
            "< fait remonter les petits au lieu des grands — "
            "résultat : ordre décroissant.",
      ),
      Question(
        question:
            "Combien d'échanges maximum pour trier [4, 3, 2, 1] en croissant ?",
        options: [
          "6",
          "3",
          "4",
          "1",
        ],
        answerIndex: 0,
        explanation:
            "C'est le pire cas (ordre inversé). "
            "Passe 1 : 3 échanges. Passe 2 : 2. Passe 3 : 1. Total : 6. "
            "En général, le tri à bulles fait N*(N-1)/2 comparaisons au maximum.",
      ),
      Question(
        question:
            "Pourquoi le tri à bulles est-il considéré inefficace sur de grandes listes ?",
        options: [
          "Il ne fonctionne pas sur les grands tableaux",
          "Il utilise trop de mémoire",
          "Le nombre de comparaisons croît en N² —pour 1000 éléments, jusqu'à 500 000 comparaisons",
          "Il ne peut trier que des entiers",
        ],
        answerIndex: 2,
        explanation:
            "N² croît rapidement. Pour N=1000, jusqu'à 499 500 comparaisons. "
            "Des algorithmes comme le tri rapide (quicksort) font N×log(N) comparaisons — "
            "beaucoup plus efficace.",
      ),
    ],
  ),

  Docmodel(
    titre: "Tableaux à deux dimensions",
    developpement:
        "Un tableau à deux dimensions (matrice) est un tableau de tableaux. "
        "On l'utilise pour représenter des données en grille : "
        "tableau de notes par élève et par matière, image en pixels, plateau de jeu. "
        "Chaque élément est accédé avec deux indices : ligne et colonne.",
    exemple:
        "notes : Tableau[3][4] d'Entiers\n"
        "← 3 élèves, 4 matières\n\n"
        "notes[2][3] ← la note de l'élève 2 en matière 3\n\n"
        "Parcourir toute la matrice :\nPOUR i ← 1 JUSQU'A 3 FAIRE\n"
        "  POUR j ← 1 JUSQU'A 4 FAIRE\n"
        "    ECRIRE(notes[i][j])\n"
        "  FIN POUR\nFIN POUR",
    questions: [
      Question(
        question:
            "Un tableau notes[5][3] représente 5 élèves et 3 matières. "
            "Combien d'éléments au total ?",
        options: [
          "8",
          "5",
          "3",
          "15",
        ],
        answerIndex: 3,
        explanation:
            "5 lignes × 3 colonnes = 15 éléments. "
            "Chaque élément est la note d'un élève dans une matière.",
      ),
      Question(
        question:
            "Pour calculer la moyenne de chaque élève (ligne), "
            "combien de boucles imbriquées sont nécessaires ?",
        options: [
          "Deux boucles : une externe sur les élèves, une interne sur les matières",
          "Une seule boucle",
          "Trois boucles",
          "Aucune boucle",
        ],
        answerIndex: 0,
        explanation:
            "La boucle externe parcourt les élèves. "
            "La boucle interne additionne les notes de chaque matière pour cet élève. "
            "Deux boucles imbriquées sont nécessaires.",
      ),
      Question(
        question:
            "notes[4][0] dans un tableau indexé à partir de 1. "
            "Que se passe-t-il ?",
        options: [
          "On accède à la 4ème ligne, première matière",
          "Erreur — l'indice 0 en colonne est hors des bornes valides",
          "On accède à la dernière matière",
          "Rien de spécial",
        ],
        answerIndex: 1,
        explanation:
            "Dans un tableau indexé à partir de 1, l'indice 0 est invalide "
            "pour les lignes ET les colonnes.",
      ),
      Question(
        question:
            "Pour parcourir uniquement la 2ème colonne d'une matrice N×M, "
            "quelle boucle utiliser ?",
        options: [
          "POUR i ← 1 JUSQU'A M FAIRE ECRIRE(tab[i][2])",
          "Deux boucles imbriquées",
          "POUR i ← 1 JUSQU'A N FAIRE ECRIRE(tab[i][2])",
          "Aucune boucle, accès direct",
        ],
        answerIndex: 2,
        explanation:
            "Pour une colonne fixe (j=2), on fait varier i de 1 à N (le nombre de lignes). "
            "Une seule boucle suffit.",
      ),
      Question(
        question:
            "Un élève confond tab[i][j] et tab[j][i] dans son parcours. "
            "Sur quelle matrice cela ne fait-il aucune différence ?",
        options: [
          "Sur une matrice carrée (même nombre de lignes et de colonnes)",
          "Sur n'importe quelle matrice",
          "Sur une matrice à une seule ligne",
          "Sur une matrice vide",
        ],
        answerIndex: 0,
        explanation:
            "Sur une matrice carrée N×N, les indices i et j ont la même plage. "
            "La transposition ne cause pas d'erreur d'accès hors bornes — "
            "mais les valeurs accédées sont différentes.",
      ),
    ],
  ),

  Docmodel(
    titre: "Synthèse — Tableaux en pratique",
    developpement:
        "Règles fondamentales pour travailler avec les tableaux :\n\n"
        "1. Toujours vérifier les bornes avant d'accéder à un indice\n"
        "2. Initialiser le tableau avant de l'utiliser\n"
        "3. Utiliser POUR avec les indices corrects (1 à N ou 0 à N-1)\n"
        "4. Ne pas modifier le tableau pendant une recherche séquentielle\n"
        "5. Trier avant une recherche dichotomique",
    exemple:
        "Programme complet — notes d'une classe :\n\n"
        "notes : Tableau[30] de Réels\nPOUR i ← 1 JUSQU'A 30 FAIRE LIRE(notes[i])\n\n"
        "Calcul de moyenne :\nsomme ← 0\nPOUR i ← 1 JUSQU'A 30 FAIRE\n"
        "  somme ← somme + notes[i]\nFIN POUR\nmoyenne ← somme / 30\n\n"
        "Recherche du maximum :\nmax ← notes[1]\nPOUR i ← 2 JUSQU'A 30 FAIRE\n"
        "  SI notes[i] > max ALORS max ← notes[i]\nFIN POUR",
    questions: [
      Question(
        question:
            "Un tableau de 30 notes. La somme est calculée avec une boucle "
            "POUR i ← 1 JUSQU'A 29. "
            "Quel est le problème ?",
        options: [
          "Aucun, 29 itérations suffisent",
          "La boucle accède hors des bornes",
          "La 30ème note n'est jamais additionnée — la somme est incomplète",
          "Le résultat sera 0",
        ],
        answerIndex: 2,
        explanation:
            "La boucle s'arrête à i=29. notes[30] n'est jamais traité. "
            "Un off-by-one (erreur de borne de 1) est une erreur très fréquente.",
      ),
      Question(
        question:
            "Un élève accède à notes[31] dans un tableau de 30 éléments. "
            "Que risque-t-il ?",
        options: [
          "notes[31] retourne 0",
          "Accès hors bornes — comportement indéfini ou erreur d'exécution",
          "notes[31] retourne la dernière valeur du tableau",
          "Le tableau s'agrandit automatiquement",
        ],
        answerIndex: 1,
        explanation:
            "Un accès hors bornes est une des erreurs les plus dangereuses en programmation. "
            "Elle peut produire des valeurs incorrectes, corrompre d'autres données "
            "ou planter le programme.",
      ),
      Question(
        question:
            "Pour trouver la position de la note maximale (pas seulement sa valeur), "
            "que doit-on stocker dans la variable de référence ?",
        options: [
          "La valeur maximale",
          "Les deux : la valeur ET l'indice",
          "Le nombre d'éléments",
          "L'indice de la note maximale",
        ],
        answerIndex: 3,
        explanation:
            "Pour retourner la POSITION, on stocke l'indice. "
            "posMax ← i quand notes[i] > notes[posMax]. "
            "La valeur est ensuite accessible via notes[posMax].",
      ),
      Question(
        question:
            "Un programme doit faire une recherche dichotomique sur un tableau "
            "de notes saisi par l'utilisateur sans garantie d'ordre. "
            "Que doit-il faire avant la recherche ?",
        options: [
          "Rien, la dichotomique fonctionne sur tout tableau",
          "Trier le tableau — la dichotomique exige un tableau trié",
          "Copier le tableau",
          "Initialiser tous les éléments à 0",
        ],
        answerIndex: 1,
        explanation:
            "La recherche dichotomique est invalide sur un tableau non trié. "
            "Il faut toujours trier avant de dichotomiser.",
      ),
      Question(
        question:
            "Un tableau est parcouru pour calculer à la fois la somme ET le maximum. "
            "Vaut-il mieux faire deux parcours séparés ou un seul ?",
        options: [
          "Ça n'a aucune importance",
          "Deux parcours obligatoires",
          "Deux parcours — plus clair",
          "Un seul — les deux calculs sont indépendants et peuvent coexisterdans le même parcours",
        ],
        answerIndex: 3,
        explanation:
            "Calculer somme et max dans une seule boucle est plus efficace. "
            "Les deux accumulateurs évoluent indépendamment — "
            "les fusionner dans un parcours unique est correct et plus rapide.",
      ),
    ],
  ),
];