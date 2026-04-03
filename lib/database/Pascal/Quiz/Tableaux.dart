import "package:learning/database/models/Level.dart";
import "package:learning/database/models/Question.dart";

final List<Level> tableauPlist = [
  Level(
    title: "Creer un tableau de 5 nombres",
    levelNumber: 1,
    exercise: "Creer un tableau de 5 nombres",
    explanation:
        "Un tableau regroupe plusieurs valeurs du meme type dans une seule structure. Chaque case est reperable par son indice. En Pascal, on declare un tableau avec le mot-cle array, suivi de la plage d indices et du type des elements.",
    questions: [
      Question(
        question: "Quelle declaration crée correctement un tableau de 5 entiers en Pascal ?",
      options: [
        "var tab : array[1..5] of Integer;",
        "var tab : array[5] of Integer;",
        "tab : array[1..5] of Integer;",
        "var tab : Array(1,5) of Integer;",
      ],
      answerIndex: 0,
        explanation: "En Pascal, on ecrit array[borneBasse..borneHaute] of Type. Les crochets et les deux points sont obligatoires.",
      ),
      Question(
        question: "Quelle est la valeur de tab[3] après ce code ?\nfor i := 1 to 5 do\n  tab[i] := i * 3;",
      options: [
        "3",
        "9",
        "6",
        "15",
      ],
      answerIndex: 1,
        explanation: "Quand i vaut 3, tab[3] := 3 * 3 = 9.",
      ),
      Question(
        question: "Qu\'affiche ce code ?\ntab[1] := 4;\ntab[2] := tab[1] + 6;\nwriteln(tab[2]);",
      options: [
        "6",
        "4",
        "10",
        "2",
      ],
      answerIndex: 2,
        explanation: "tab[1] = 4, donc tab[2] = 4 + 6 = 10.",
      ),
      Question(
        question: "Pourquoi utiliser un tableau plutôt que cinq variables séparées ?",
      options: [
        "Car Pascal ne permet pas plus de 3 variables",
        "Pour economiser de la memoire systematiquement",
        "Car les variables separees ne peuvent pas stocker des entiers",
        "Pour regrouper les valeurs et les traiter avec une boucle",
      ],
      answerIndex: 3,
        explanation: "Un tableau permet de parcourir toutes les valeurs avec une seule boucle, ce qui est impossible avec des variables isolees.",
      ),
      Question(
        question: "Un tableau est déclaré avec array[1..5]. Quel indice est invalide ?",
      options: [
        "6",
        "1",
        "3",
        "5",
      ],
      answerIndex: 0,
        explanation: "Le tableau va de l indice 1 a 5. L indice 6 est hors limites et cause une erreur a l execution.",
      ),
      Question(
        question: "Que vaut tab[5] après ce code ?\nfor i := 1 to 5 do\n  tab[i] := i * i;",
      options: [
        "5",
        "25",
        "10",
        "20",
      ],
      answerIndex: 1,
        explanation: "Quand i vaut 5, tab[5] := 5 * 5 = 25.",
      ),
    ],
  ),
  Level(
    title: "Afficher tous les elements du tableau",
    levelNumber: 2,
    exercise: "Afficher tous les elements du tableau",
    explanation:
        "Pour afficher toutes les valeurs d un tableau, on parcourt chaque case avec une boucle for. A chaque iteration, on utilise writeln ou write pour afficher l element courant tab[i].",
    questions: [
      Question(
        question: "Quel code affiche tous les éléments d\'un tableau tab de taille n sur des lignes séparées ?",
      options: [
        "writeln(tab);",
        "for i := 0 to n do\n  writeln(tab[i]);",
        "for i := 1 to n do\n  writeln(tab[i]);",
        "write(tab[1..n]);",
      ],
      answerIndex: 2,
        explanation: "On parcourt de 1 a n et on affiche chaque element avec writeln pour aller a la ligne.",
      ),
      Question(
        question: "Quelle est la différence entre write et writeln dans une boucle d\'affichage ?",
      options: [
        "write affiche des reels, writeln affiche des entiers",
        "writeln est plus rapide que write",
        "Il n y a aucune difference",
        "write reste sur la meme ligne, writeln passe a la ligne suivante",
      ],
      answerIndex: 3,
        explanation: "write affiche sans retour a la ligne. writeln ajoute un retour a la ligne apres chaque affichage.",
      ),
      Question(
        question: "Avec tab = [7, 2, 5] et n = 3, que produit ce code ?\nfor i := 1 to n do\n  write(tab[i], \' \');",
      options: [
        "7 2 5 ",
        "7\n2\n5",
        "7,2,5",
        "5 2 7 ",
      ],
      answerIndex: 0,
        explanation: "write affiche chaque element suivi d un espace sur la meme ligne : 7 2 5 avec un espace final.",
      ),
      Question(
        question: "Que se passe-t-il si n vaut 0 dans la boucle for i := 1 to n do ?",
      options: [
        "Une erreur d execution se produit",
        "La boucle ne s execute pas du tout",
        "La boucle s execute une fois",
        "Le programme plante",
      ],
      answerIndex: 1,
        explanation: "En Pascal, si la borne superieure est inferieure a la borne inferieure, la boucle for ne s execute pas.",
      ),
      Question(
        question: "Quel code affiche l\'indice ET la valeur de chaque case, par exemple \"2 : 8\" ?",
      options: [
        "for i := 1 to n do\n  writeln(tab[i]);",
        "for i := 1 to n do\n  writeln(i);",
        "for i := 1 to n do\n  writeln(i, \' : \', tab[i]);",
        "writeln(tab, i);",
      ],
      answerIndex: 2,
        explanation: "On concatène l indice i, le separateur et la valeur tab[i] dans un meme writeln.",
      ),
      Question(
        question: "Avec tab = [10, 20, 30] et n = 3, combien de fois writeln(tab[i]) s\'exécute-t-il ?",
      options: [
        "2",
        "4",
        "1",
        "3",
      ],
      answerIndex: 3,
        explanation: "La boucle for i := 1 to 3 s execute exactement 3 fois, une fois par element.",
      ),
    ],
  ),
  Level(
    title: "Trouver le plus grand element",
    levelNumber: 3,
    exercise: "Trouver le plus grand element",
    explanation:
        "Pour trouver le maximum, on initialise une variable max avec le premier element du tableau. Ensuite on parcourt les elements suivants : si l un depasse max, il devient le nouveau max. A la fin du parcours, max contient la plus grande valeur.",
    questions: [
      Question(
        question: "Quelle initialisation est correcte pour rechercher le maximum ?",
      options: [
        "max := tab[1];",
        "max := 0;",
        "max := 9999;",
        "max := -1;",
      ],
      answerIndex: 0,
        explanation: "On initialise max avec le premier element du tableau. Cela garantit que max est toujours une valeur reelle, meme si tous les elements sont negatifs.",
      ),
      Question(
        question: "Avec tab = [12, 5, 8, 20, 3], quelle est la valeur de max après l\'algorithme ?",
      options: [
        "12",
        "20",
        "8",
        "3",
      ],
      answerIndex: 1,
        explanation: "On parcourt le tableau et 20 est la valeur la plus grande rencontree.",
      ),
      Question(
        question: "Pourquoi ne pas initialiser max à 0 ?",
      options: [
        "Car 0 n est pas un entier valide en Pascal",
        "Car la boucle ne demarrerait pas",
        "Si tous les elements sont negatifs, 0 serait choisi a tort comme maximum",
        "Car max doit etre different de tab[1]",
      ],
      answerIndex: 2,
        explanation: "Si le tableau contient uniquement des valeurs negatives comme [-5, -3, -8], max resterait a 0 ce qui est faux.",
      ),
      Question(
        question: "Que vaut max après ce code ?\nmax := tab[1];\nfor i := 2 to 4 do\n  if tab[i] > max then max := tab[i];\navec tab = [7, 9, 4, 6]",
      options: [
        "7",
        "6",
        "4",
        "9",
      ],
      answerIndex: 3,
        explanation: "max demarre a 7. Puis 9 > 7 donc max = 9. Ensuite 4 et 6 ne depassent pas 9.",
      ),
      Question(
        question: "Que trouve-t-on si on remplace \">\" par \"<\" dans la condition de recherche du maximum ?",
      options: [
        "Le minimum du tableau",
        "Le maximum quand meme",
        "La somme des elements",
        "Une erreur de compilation",
      ],
      answerIndex: 0,
        explanation: "Avec la condition tab[i] < min, on conserve la plus petite valeur rencontree : c est l algorithme du minimum.",
      ),
      Question(
        question: "Quelle est la complexité de l\'algorithme de recherche du maximum dans un tableau de n éléments ?",
      options: [
        "O(n²) : on compare chaque element avec tous les autres",
        "O(n) : on parcourt le tableau une seule fois",
        "O(log n) : on divise le tableau en deux",
        "O(1) : le resultat est immediat",
      ],
      answerIndex: 1,
        explanation: "On visite chaque element exactement une fois, donc la complexite est lineaire en n.",
      ),
    ],
  ),
  Level(
    title: "Trouver le plus petit element",
    levelNumber: 4,
    exercise: "Trouver le plus petit element",
    explanation:
        "La recherche du minimum est symetrique a celle du maximum. On initialise min avec le premier element, puis on parcourt les suivants. Si un element est plus petit que min, il devient le nouveau min.",
    questions: [
      Question(
        question: "Quelle ligne de code initialise correctement la recherche du minimum ?",
      options: [
        "min := 0;",
        "min := 9999;",
        "min := tab[1];",
        "min := tab[n];",
      ],
      answerIndex: 2,
        explanation: "On part du premier element du tableau pour etre sur que min est toujours une valeur existante, quel que soit le contenu.",
      ),
      Question(
        question: "Avec tab = [15, 3, 8, 1, 12], quelle est la valeur de min après l\'algorithme ?",
      options: [
        "3",
        "8",
        "15",
        "1",
      ],
      answerIndex: 3,
        explanation: "On parcourt le tableau et 1 est la plus petite valeur rencontree.",
      ),
      Question(
        question: "Que vaut min après ce code ?\nmin := tab[1];\nfor i := 2 to 4 do\n  if tab[i] < min then min := tab[i];\navec tab = [5, 2, 7, 3]",
      options: [
        "2",
        "5",
        "3",
        "7",
      ],
      answerIndex: 0,
        explanation: "min demarre a 5. Puis 2 < 5 donc min = 2. Ensuite 7 et 3 ne sont pas inferieurs a 2.",
      ),
      Question(
        question: "Quel est le risque d\'initialiser min avec une grande valeur constante comme 9999 ?",
      options: [
        "La boucle ne demarrera pas",
        "Si toutes les valeurs du tableau depassent 9999, min sera faux",
        "Il n y a aucun risque",
        "Le programme compilera avec une erreur",
      ],
      answerIndex: 1,
        explanation: "Si le tableau contient par exemple [10000, 20000], 9999 resterait comme minimum alors qu il n est pas dans le tableau.",
      ),
      Question(
        question: "Avec tab = [10, 10, 10] et n = 3, que vaut min à la fin ?",
      options: [
        "0",
        "3",
        "10",
        "Erreur",
      ],
      answerIndex: 2,
        explanation: "Tous les elements sont egaux a 10. min reste 10 car aucun element n est strictement inferieur.",
      ),
      Question(
        question: "Quelle est la seule différence entre l\'algorithme du minimum et celui du maximum ?",
      options: [
        "L initialisation : 0 pour le minimum, 9999 pour le maximum",
        "Le nom de la variable utilisee",
        "La borne de la boucle for",
        "La condition : < pour le minimum, > pour le maximum",
      ],
      answerIndex: 3,
        explanation: "Les deux algorithmes ont la meme structure. Seule la condition de comparaison change.",
      ),
    ],
  ),
  Level(
    title: "Calculer la somme du tableau",
    levelNumber: 5,
    exercise: "Calculer la somme du tableau",
    explanation:
        "Pour sommer les elements d un tableau, on initialise une variable somme a 0, puis on l incremente de tab[i] a chaque etape de la boucle. On appelle cela une accumulation.",
    questions: [
      Question(
        question: "Quel code calcule correctement la somme de tous les éléments d\'un tableau ?",
      options: [
        "somme := 0;\nfor i := 1 to n do\n  somme := somme + tab[i];",
        "somme := tab[1];\nfor i := 1 to n do\n  somme := somme + tab[i];",
        "for i := 1 to n do\n  somme := somme + tab[i];",
        "somme := 0;\nfor i := 0 to n do\n  somme := somme + tab[i];",
      ],
      answerIndex: 0,
        explanation: "On initialise somme a 0 (element neutre de l addition) puis on ajoute chaque element de 1 a n.",
      ),
      Question(
        question: "Pourquoi initialise-t-on somme à 0 et non à tab[1] ?",
      options: [
        "Car tab[1] n existe pas toujours",
        "Pour ne pas compter tab[1] deux fois si la boucle commence a 1",
        "Car 0 est plus grand que tab[1]",
        "C est une obligation syntaxique de Pascal",
      ],
      answerIndex: 1,
        explanation: "Si on ecrit somme := tab[1] et que la boucle commence a i = 1, tab[1] serait ajoute deux fois. Il faut soit initialiser a 0 et boucler de 1 a n, soit initialiser a tab[1] et boucler de 2 a n.",
      ),
      Question(
        question: "Avec tab = [4, 7, 2, 9], quelle est la somme ?",
      options: [
        "20",
        "18",
        "22",
        "24",
      ],
      answerIndex: 2,
        explanation: "4 + 7 + 2 + 9 = 22.",
      ),
      Question(
        question: "Que vaut somme après ce code ?\nsomme := 0;\nfor i := 1 to 3 do\n  somme := somme + i;",
      options: [
        "3",
        "0",
        "9",
        "6",
      ],
      answerIndex: 3,
        explanation: "1 + 2 + 3 = 6. La boucle ajoute les indices eux-memes ici.",
      ),
      Question(
        question: "Que vaut la somme si n vaut 0 ?",
      options: [
        "0, car la boucle ne s execute pas",
        "1",
        "Erreur",
        "Indetermine",
      ],
      answerIndex: 0,
        explanation: "La boucle for i := 1 to 0 ne s execute pas. somme reste a 0, ce qui est correct par convention.",
      ),
      Question(
        question: "Quel code calcule en une seule boucle la somme ET le nombre d\'éléments positifs ?",
      options: [
        "somme := 0;\nfor i := 1 to n do\n  somme := somme + tab[i];\ncpt := n;",
        "somme := 0; cpt := 0;\nfor i := 1 to n do begin\n  somme := somme + tab[i];\n  if tab[i] > 0 then cpt := cpt + 1;\nend;",
        "somme := 0; cpt := n;\nfor i := 1 to n do\n  somme := somme + tab[i];",
        "On ne peut pas faire les deux en meme temps",
      ],
      answerIndex: 1,
        explanation: "On peut placer plusieurs instructions dans le corps d une boucle en utilisant begin...end.",
      ),
    ],
  ),
  Level(
    title: "Calculer la moyenne",
    levelNumber: 6,
    exercise: "Calculer la moyenne",
    explanation:
        "La moyenne d un tableau se calcule en deux etapes : d abord on additionne tous les elements pour obtenir la somme, puis on divise par le nombre d elements. La variable de resultat doit etre de type Real car la moyenne peut etre decimale.",
    questions: [
      Question(
        question: "Quel type de variable faut-il utiliser pour stocker une moyenne ?",
      options: [
        "Integer",
        "Boolean",
        "Real",
        "String",
      ],
      answerIndex: 2,
        explanation: "La moyenne peut etre un nombre decimal. Par exemple la moyenne de [1, 2] est 1.5, qui ne peut pas etre stockee dans un Integer.",
      ),
      Question(
        question: "Avec tab = [10, 20, 30], quelle est la moyenne ?",
      options: [
        "15.0",
        "30.0",
        "60.0",
        "20.0",
      ],
      answerIndex: 3,
        explanation: "(10 + 20 + 30) / 3 = 60 / 3 = 20.",
      ),
      Question(
        question: "Que se passe-t-il si on divise par n alors que n vaut 0 ?",
      options: [
        "Une erreur de division par zero se produit a l execution",
        "La moyenne vaut 0",
        "Le programme affiche \"infini\"",
        "Pascal retourne automatiquement 0",
      ],
      answerIndex: 0,
        explanation: "En Pascal, diviser par zero provoque une erreur fatale a l execution. Il faut toujours verifier que n > 0 avant de diviser.",
      ),
      Question(
        question: "Que vaut la moyenne après ce code ?\nsomme := 0;\nfor i := 1 to 5 do\n  somme := somme + i;\nmoyenne := somme / 5;",
      options: [
        "2.5",
        "3.0",
        "5.0",
        "15.0",
      ],
      answerIndex: 1,
        explanation: "Somme de 1 a 5 = 15. Moyenne = 15 / 5 = 3.",
      ),
      Question(
        question: "Quelle erreur y a-t-il dans ce code ?\nsomme := 0;\nfor i := 1 to n do\n  somme := somme + tab[i];\nmoyenne := somme / n;\nif n = 0 then writeln(\'Tableau vide\');",
      options: [
        "La somme est mal initialisee",
        "Il faut utiliser write a la place de writeln",
        "La verification de n = 0 doit etre faite AVANT la division",
        "Il n y a pas d erreur",
      ],
      answerIndex: 2,
        explanation: "Si n = 0, la division somme / n se produit avant le test et cause une erreur. Il faut toujours tester avant de diviser.",
      ),
      Question(
        question: "Quelle formule est correcte pour obtenir la moyenne en Pascal ?",
      options: [
        "moyenne := somme div n;",
        "moyenne := n / somme;",
        "moyenne := somme * n;",
        "moyenne := somme / n;",
      ],
      answerIndex: 3,
        explanation: "On utilise \"/\" pour la division reelle. \"div\" donne une division entiere et perdrait la partie decimale.",
      ),
    ],
  ),
  Level(
    title: "Remplir un tableau de 10 valeurs",
    levelNumber: 7,
    exercise: "Remplir un tableau de 10 valeurs",
    explanation:
        "Remplir un tableau consiste a placer une valeur dans chaque case. On peut remplir avec des valeurs calculees automatiquement ou avec des valeurs saisies par l utilisateur grace a readln.",
    questions: [
      Question(
        question: "Quel code remplit un tableau tab en lisant 10 valeurs au clavier ?",
      options: [
        "for i := 1 to 10 do\n  readln(tab[i]);",
        "readln(tab);",
        "for i := 0 to 9 do\n  readln(tab[i]);",
        "read(tab[1..10]);",
      ],
      answerIndex: 0,
        explanation: "On parcourt les 10 cases avec une boucle for et on lit chaque valeur individuellement avec readln.",
      ),
      Question(
        question: "Que contient tab après ce code ?\nfor i := 1 to 10 do\n  tab[i] := i * 2;",
      options: [
        "Les entiers de 1 a 10",
        "Les entiers pairs de 2 a 20",
        "Les puissances de 2 de 2 a 1024",
        "Les entiers impairs de 1 a 19",
      ],
      answerIndex: 1,
        explanation: "i * 2 donne 2, 4, 6, 8, 10, 12, 14, 16, 18, 20.",
      ),
      Question(
        question: "Que vaut tab[7] après ce code ?\nfor i := 1 to 10 do\n  tab[i] := i * i;",
      options: [
        "7",
        "14",
        "49",
        "77",
      ],
      answerIndex: 2,
        explanation: "7 * 7 = 49.",
      ),
      Question(
        question: "Pourquoi la boucle for est-elle préférable à while pour remplir un tableau de taille connue ?",
      options: [
        "Car while ne fonctionne pas avec les tableaux",
        "Car for est plus rapide",
        "Car while ne permet pas d utiliser readln",
        "Car le nombre d iterations est fixe et connu a l avance",
      ],
      answerIndex: 3,
        explanation: "Quand on connait exactement le nombre d iterations, for est plus clair et moins sujet aux erreurs (oubli d incrementer le compteur).",
      ),
      Question(
        question: "Quelle instruction lit correctement la valeur dans la case d\'indice i du tableau ?",
      options: [
        "readln(tab[i]);",
        "readln(tab(i));",
        "readln(tab.i);",
        "input(tab[i]);",
      ],
      answerIndex: 0,
        explanation: "En Pascal, les indices de tableau s ecrivent entre crochets : tab[i]. La syntaxe tab(i) est reservee aux appels de fonctions.",
      ),
      Question(
        question: "Que vaut tab[10] après ce code ?\nfor i := 1 to 10 do\n  tab[i] := 100 - i;",
      options: [
        "100",
        "90",
        "10",
        "99",
      ],
      answerIndex: 1,
        explanation: "Quand i = 10 : tab[10] := 100 - 10 = 90.",
      ),
    ],
  ),
  Level(
    title: "Compter les nombres pairs",
    levelNumber: 8,
    exercise: "Compter les nombres pairs",
    explanation:
        "Pour compter les nombres pairs d un tableau, on parcourt chaque element et on teste si son reste par division entiere par 2 est egal a zero. Si oui, on incremente un compteur. L operateur \"mod\" donne le reste d une division.",
    questions: [
      Question(
        question: "Quelle condition teste si un nombre est pair en Pascal ?",
      options: [
        "tab[i] mod 2 = 1",
        "tab[i] div 2 = 0",
        "tab[i] mod 2 = 0",
        "tab[i] / 2 = 0",
      ],
      answerIndex: 2,
        explanation: "Un nombre est pair si le reste de sa division par 2 est nul. \"mod\" donne ce reste.",
      ),
      Question(
        question: "Avec tab = [2, 5, 8, 11, 14] et n = 5, combien de nombres pairs ?",
      options: [
        "2",
        "4",
        "1",
        "3",
      ],
      answerIndex: 3,
        explanation: "Les nombres pairs sont 2, 8 et 14. Il y en a 3.",
      ),
      Question(
        question: "Que vaut compteur après ce code ?\ncompteur := 0;\nfor i := 1 to 4 do\n  if i mod 2 = 0 then\n    compteur := compteur + 1;",
      options: [
        "2",
        "1",
        "4",
        "0",
      ],
      answerIndex: 0,
        explanation: "i = 2 et i = 4 satisfont la condition. Compteur vaut donc 2.",
      ),
      Question(
        question: "Quelle erreur y a-t-il dans ce code ?\nfor i := 1 to n do\n  if tab[i] mod 2 = 0 then\n    compteur := compteur + 1;",
      options: [
        "La condition mod 2 = 0 est fausse",
        "compteur n est pas initialise avant la boucle",
        "On devrait utiliser div au lieu de mod",
        "Il n y a pas d erreur",
      ],
      answerIndex: 1,
        explanation: "Si compteur n est pas initialise, il contient une valeur aleatoire et le resultat final sera incorrect.",
      ),
      Question(
        question: "Avec tab = [1, 3, 5, 7, 9], que vaut compteur à la fin ?",
      options: [
        "5",
        "2",
        "0",
        "1",
      ],
      answerIndex: 2,
        explanation: "Aucun element n est pair. compteur reste a 0.",
      ),
      Question(
        question: "Quel code compte les nombres pairs ET affiche leur somme en une seule boucle ?",
      options: [
        "cpt := 0;\nfor i := 1 to n do\n  if tab[i] mod 2 = 0 then\n    cpt := cpt + 1;\nsomme := cpt;",
        "On ne peut pas faire les deux dans la meme boucle",
        "cpt := 0; somme := 0;\nfor i := 1 to n do\n  cpt := cpt + 1; somme := somme + tab[i];",
        "cpt := 0; somme := 0;\nfor i := 1 to n do\n  if tab[i] mod 2 = 0 then begin\n    cpt := cpt + 1;\n    somme := somme + tab[i];\n  end;",
      ],
      answerIndex: 3,
        explanation: "begin...end permet d executer plusieurs instructions dans le corps d un if.",
      ),
    ],
  ),
  Level(
    title: "Compter les nombres impairs",
    levelNumber: 9,
    exercise: "Compter les nombres impairs",
    explanation:
        "Un nombre est impair si le reste de sa division par 2 est different de zero. La condition peut s ecrire tab[i] mod 2 = 1 ou tab[i] mod 2 <> 0. Les deux sont equivalentes pour les entiers positifs.",
    questions: [
      Question(
        question: "Laquelle de ces conditions détecte un nombre impair de façon sûre pour tout entier ?",
      options: [
        "tab[i] mod 2 <> 0",
        "tab[i] mod 2 = 1",
        "tab[i] div 2 = 1",
        "tab[i] mod 2 = -1",
      ],
      answerIndex: 0,
        explanation: "Pour les entiers negatifs en Pascal, tab[i] mod 2 peut valoir -1 (ex: -3 mod 2 = -1). Utiliser <> 0 est plus fiable que = 1.",
      ),
      Question(
        question: "Avec tab = [3, 6, 9, 12, 15], combien de nombres impairs ?",
      options: [
        "2",
        "3",
        "4",
        "5",
      ],
      answerIndex: 1,
        explanation: "3, 9 et 15 sont impairs. Il y en a 3.",
      ),
      Question(
        question: "Que vaut compteur après ce code ?\ncompteur := 0;\nfor i := 1 to 4 do\n  if i mod 2 <> 0 then\n    compteur := compteur + 1;",
      options: [
        "4",
        "1",
        "2",
        "0",
      ],
      answerIndex: 2,
        explanation: "i = 1 et i = 3 sont impairs. compteur = 2.",
      ),
      Question(
        question: "Quelle est la différence entre \"tab[i] mod 2 = 1\" et \"i mod 2 = 1\" ?",
      options: [
        "Ils sont toujours equivalents",
        "Le second est une erreur de syntaxe",
        "Le premier est invalide en Pascal",
        "Le premier teste la valeur stockee, le second teste la position",
      ],
      answerIndex: 3,
        explanation: "tab[i] fait reference au contenu de la case, tandis que i est le numero de la case. Ce sont deux notions distinctes.",
      ),
      Question(
        question: "Avec tab = [2, 4, 6, 8, 10], que vaut compteur à la fin ?",
      options: [
        "0",
        "5",
        "3",
        "2",
      ],
      answerIndex: 0,
        explanation: "Tous les elements sont pairs. Aucun n est impair. compteur reste a 0.",
      ),
      Question(
        question: "Que vaut compteur après ce code avec tab = [1, 2, 3, 4, 5] ?\ncompteur := 0;\nfor i := 1 to 5 do\n  if tab[i] mod 2 <> 0 then\n    compteur := compteur + 1;",
      options: [
        "2",
        "3",
        "5",
        "1",
      ],
      answerIndex: 1,
        explanation: "1, 3 et 5 sont impairs. compteur = 3.",
      ),
    ],
  ),
  Level(
    title: "Inverser un tableau",
    levelNumber: 10,
    exercise: "Inverser un tableau",
    explanation:
        "Inverser un tableau en place consiste a echanger les elements symetriques : le premier avec le dernier, le deuxieme avec l avant-dernier, etc. On s arrete au milieu pour ne pas annuler les echanges deja effectues. Un echange necessite une variable temporaire.",
    questions: [
      Question(
        question: "Pourquoi faut-il une variable temporaire pour échanger deux éléments ?",
      options: [
        "Car Pascal l exige syntaxiquement",
        "Car les deux elements sont a des indices differents",
        "Car sans elle, on ecrase une valeur avant de la sauvegarder",
        "Pour accelerer le programme",
      ],
      answerIndex: 2,
        explanation: "Si on ecrit tab[i] := tab[j] directement, la valeur de tab[i] est perdue. On doit la sauvegarder dans temp avant.",
      ),
      Question(
        question: "Avec tab = [1, 2, 3, 4], que donne l\'inversion complète ?",
      options: [
        "[2, 1, 4, 3]",
        "[1, 2, 3, 4]",
        "[4, 2, 3, 1]",
        "[4, 3, 2, 1]",
      ],
      answerIndex: 3,
        explanation: "On echange 1 et 4 (positions 1 et 4), puis 2 et 3 (positions 2 et 3).",
      ),
      Question(
        question: "Pourquoi la boucle d\'inversion ne va-t-elle que jusqu\'à n div 2 ?",
      options: [
        "Pour ne pas annuler les echanges deja faits en repassant sur eux",
        "Car les indices au-dela sont invalides",
        "Pour economiser de la memoire",
        "C est une contrainte de Pascal",
      ],
      answerIndex: 0,
        explanation: "Si on parcourait jusqu a n, on echangerait chaque paire deux fois et on obtiendrait le tableau original.",
      ),
      Question(
        question: "Que vaut tab[2] après l\'inversion de [5, 8, 12] ?",
      options: [
        "5",
        "8",
        "12",
        "0",
      ],
      answerIndex: 1,
        explanation: "[5, 8, 12] inverse donne [12, 8, 5]. tab[2] = 8 car c est l element du milieu et il ne change pas.",
      ),
      Question(
        question: "Quel est l\'ordre correct des trois instructions pour échanger tab[i] et tab[j] ?",
      options: [
        "tab[i] := tab[j]; tab[j] := tab[i]; temp := tab[i];",
        "temp := tab[j]; tab[i] := tab[j]; tab[j] := temp;",
        "temp := tab[i]; tab[i] := tab[j]; tab[j] := temp;",
        "tab[j] := tab[i]; temp := tab[i]; tab[i] := temp;",
      ],
      answerIndex: 2,
        explanation: "On sauvegarde tab[i] dans temp, on ecrase tab[i] avec tab[j], puis on place temp dans tab[j].",
      ),
      Question(
        question: "Que vaut tab après l\'inversion de [7] (tableau d\'un seul élément) ?",
      options: [
        "[0]",
        "Erreur",
        "Le tableau devient vide",
        "[7], rien ne change",
      ],
      answerIndex: 3,
        explanation: "n div 2 = 0 donc la boucle ne s execute pas. Le tableau reste inchange.",
      ),
    ],
  ),
  Level(
    title: "Rechercher une valeur",
    levelNumber: 11,
    exercise: "Rechercher une valeur",
    explanation:
        "La recherche sequentielle consiste a parcourir le tableau element par element jusqu a trouver la valeur cherchee. On utilise une variable booleenne pour memoriser si la valeur a ete trouvee.",
    questions: [
      Question(
        question: "Quel code recherche si val est présent dans tab et stocke le résultat dans trouve ?",
      options: [
        "trouve := false;\nfor i := 1 to n do\n  if tab[i] = val then trouve := true;",
        "trouve := true;\nfor i := 1 to n do\n  if tab[i] = val then trouve := false;",
        "trouve := false;\nfor i := 1 to n do\n  if tab[i] <> val then trouve := true;",
        "trouve := true;\nfor i := 1 to n do\n  if tab[i] <> val then trouve := false;",
      ],
      answerIndex: 0,
        explanation: "On part de false (non trouve) et on passe a true des qu on trouve une occurrence.",
      ),
      Question(
        question: "Avec tab = [5, 8, 12, 3] et val = 8, que vaut trouve ?",
      options: [
        "false",
        "true",
        "8",
        "Erreur",
      ],
      answerIndex: 1,
        explanation: "8 est present dans le tableau a l indice 2. trouve devient true.",
      ),
      Question(
        question: "Avec tab = [2, 4, 6] et val = 5, que vaut trouve ?",
      options: [
        "true",
        "5",
        "false",
        "0",
      ],
      answerIndex: 2,
        explanation: "5 n est pas dans le tableau. trouve reste false.",
      ),
      Question(
        question: "Quel est l\'avantage d\'arrêter la boucle dès que val est trouvé (avec break) ?",
      options: [
        "Cela change le resultat final",
        "C est obligatoire en Pascal",
        "Cela evite les erreurs de compilation",
        "On evite de parcourir inutilement le reste du tableau",
      ],
      answerIndex: 3,
        explanation: "Si val est a l indice 1, il est inutile de continuer jusqu a n. break optimise la recherche.",
      ),
      Question(
        question: "Pourquoi initialiser trouve à false et non à true ?",
      options: [
        "Car au depart on ne sait pas encore si val est present",
        "Car true n est pas une valeur valide en Pascal",
        "Car false est plus rapide a tester",
        "C est une convention sans importance",
      ],
      answerIndex: 0,
        explanation: "On suppose d abord que la valeur est absente. La boucle va infirmer cette hypothese si elle trouve val.",
      ),
      Question(
        question: "Comment modifier la recherche pour aussi mémoriser l\'indice de val quand il est trouvé ?",
      options: [
        "Changer la condition en tab[i] >= val",
        "Ajouter pos := i; dans le corps du if",
        "Utiliser une deuxieme boucle",
        "Ce n est pas possible dans la meme boucle",
      ],
      answerIndex: 1,
        explanation: "On declare une variable pos et on l affecte en meme temps que trouve := true.",
      ),
    ],
  ),
  Level(
    title: "Remplacer un element",
    levelNumber: 12,
    exercise: "Remplacer un element",
    explanation:
        "Acceder a une case specifique d un tableau se fait avec l operateur crochet et son indice. Pour modifier la valeur d une case, on utilise l operateur d affectation := comme pour toute variable.",
    questions: [
      Question(
        question: "Quelle instruction remplace la valeur à l\'indice 3 du tableau par 10 ?",
      options: [
        "tab[3] = 10;",
        "tab(3) := 10;",
        "tab[3] := 10;",
        "tab[3] -> 10;",
      ],
      answerIndex: 2,
        explanation: "En Pascal, l affectation se fait avec :=. Les crochets servent a specifier l indice.",
      ),
      Question(
        question: "Avec tab = [1, 2, 3, 4], après tab[2] := 7, que vaut tab ?",
      options: [
        "[1, 2, 7, 4]",
        "[7, 2, 3, 4]",
        "[1, 2, 3, 7]",
        "[1, 7, 3, 4]",
      ],
      answerIndex: 3,
        explanation: "Seule la case d indice 2 est modifiee. Elle passe de 2 a 7.",
      ),
      Question(
        question: "Avec tab = [5, 8, 2, 9], après tab[1] := tab[3], que vaut tab[1] ?",
      options: [
        "2",
        "5",
        "8",
        "9",
      ],
      answerIndex: 0,
        explanation: "tab[3] vaut 2. Apres l affectation, tab[1] prend la valeur 2.",
      ),
      Question(
        question: "Que vaut tab[4] après ce code avec tab = [2, 4, 6, 8] ?\ntab[4] := tab[2] + 3;",
      options: [
        "11",
        "7",
        "8",
        "4",
      ],
      answerIndex: 1,
        explanation: "tab[2] = 4. Donc tab[4] := 4 + 3 = 7.",
      ),
      Question(
        question: "Quelle valeur a tab[2] après ce code avec tab = [5, 0, 0, 0] ?\ntab[2] := tab[1];\ntab[1] := tab[2] + 1;",
      options: [
        "6",
        "0",
        "5",
        "1",
      ],
      answerIndex: 2,
        explanation: "D abord tab[2] := 5. Puis tab[1] := 5 + 1 = 6. tab[2] reste a 5.",
      ),
      Question(
        question: "Quel code remplace toutes les valeurs négatives du tableau par 0 ?",
      options: [
        "for i := 1 to n do\n  tab[i] := 0;",
        "if tab[i] < 0 then\n  for i := 1 to n do tab[i] := 0;",
        "tab := 0;",
        "for i := 1 to n do\n  if tab[i] < 0 then tab[i] := 0;",
      ],
      answerIndex: 3,
        explanation: "On parcourt tout le tableau et on remet a 0 uniquement les cases dont la valeur est negative.",
      ),
    ],
  ),
  Level(
    title: "Ajouter un element",
    levelNumber: 13,
    exercise: "Ajouter un element",
    explanation:
        "En Pascal, un tableau a une taille fixe. Pour simuler l ajout d un element, on utilise une variable n qui represente le nombre d elements actifs. On incremente n puis on place la nouvelle valeur en tab[n].",
    questions: [
      Question(
        question: "Dans quel ordre doit-on écrire les deux instructions pour ajouter valeur à la fin ?",
      options: [
        "n := n + 1; tab[n] := valeur;",
        "tab[n] := valeur; n := n + 1;",
        "tab[n+1] := valeur;",
        "n := n + 1; tab[n-1] := valeur;",
      ],
      answerIndex: 0,
        explanation: "On incremente d abord n pour pointer sur la nouvelle case libre, puis on y place la valeur.",
      ),
      Question(
        question: "Avec tab = [1, 2, 3] et n = 3, après ajout de 4, que vaut tab[4] ?",
      options: [
        "3",
        "4",
        "0",
        "Erreur",
      ],
      answerIndex: 1,
        explanation: "n passe a 4 et tab[4] reçoit la valeur 4.",
      ),
      Question(
        question: "Quelle précaution faut-il prendre avant d\'ajouter un élément ?",
      options: [
        "Verifier que la valeur est positive",
        "Vider le tableau avant",
        "Verifier que n est strictement inferieur a la taille maximale du tableau",
        "Aucune precaution n est necessaire",
      ],
      answerIndex: 2,
        explanation: "Si n est deja egal a la taille maximale, on sortirait des limites du tableau ce qui cause une erreur.",
      ),
      Question(
        question: "Après avoir ajouté 4 à tab = [2, 4, 6], que vaut n ?",
      options: [
        "3",
        "7",
        "1",
        "4",
      ],
      answerIndex: 3,
        explanation: "n etait 3. Apres l ajout, n := 3 + 1 = 4.",
      ),
      Question(
        question: "Que vaut tab après ajout de 5 à [2, 4, 6] (n = 3) ?",
      options: [
        "[2, 4, 6, 5]",
        "[5, 2, 4, 6]",
        "[2, 4, 5, 6]",
        "[2, 4, 6]",
      ],
      answerIndex: 0,
        explanation: "L ajout se fait toujours a la fin du tableau actif.",
      ),
      Question(
        question: "Quelle est la différence entre la taille déclarée du tableau et la variable n ?",
      options: [
        "Elles sont toujours identiques",
        "La taille declaree est le maximum possible, n est le nombre d elements reellement utilises",
        "n est la taille declaree, la taille declaree est n+1",
        "Il n y a pas de difference",
      ],
      answerIndex: 1,
        explanation: "Un tableau peut avoir 100 cases mais n\'en utiliser que 7. n permet de gerer dynamiquement cette quantite.",
      ),
    ],
  ),
  Level(
    title: "Supprimer un element",
    levelNumber: 14,
    exercise: "Supprimer un element",
    explanation:
        "Supprimer un element a l indice k consiste a decaler vers la gauche tous les elements qui le suivent, puis a reduire n de 1. Cela evite de laisser un \"trou\" dans le tableau.",
    questions: [
      Question(
        question: "Quel code supprime l\'élément à l\'indice k en décalant les suivants ?",
      options: [
        "tab[k] := 0;\nn := n - 1;",
        "for i := n downto k do\n  tab[i] := tab[i-1];\nn := n - 1;",
        "for i := k to n-1 do\n  tab[i] := tab[i+1];\nn := n - 1;",
        "tab[k] := tab[n];\nn := n - 1;",
      ],
      answerIndex: 2,
        explanation: "On recopie chaque element vers la gauche de i = k a n-1, puis on reduit n.",
      ),
      Question(
        question: "Avec tab = [5, 8, 12, 3] et suppression à l\'indice 2, que devient tab ?",
      options: [
        "[5, 8, 3]",
        "[5, 8, 12]",
        "[8, 12, 3]",
        "[5, 12, 3]",
      ],
      answerIndex: 3,
        explanation: "On supprime la case 2 qui contient 8. Apres decalage : [5, 12, 3].",
      ),
      Question(
        question: "Avec n = 4 avant la suppression, que vaut n après ?",
      options: [
        "3",
        "4",
        "2",
        "5",
      ],
      answerIndex: 0,
        explanation: "On supprime un element donc n diminue de 1.",
      ),
      Question(
        question: "Pourquoi ne suffit-il pas de mettre tab[k] := 0 pour supprimer un élément ?",
      options: [
        "Car le tableau aurait un \"trou\" avec une valeur parasite",
        "Les deux raisons : trou et n non mis a jour",
        "Car 0 n est pas toujours valide",
        "Car n ne serait pas mis a jour",
      ],
      answerIndex: 1,
        explanation: "Mettre 0 laisse un trou (valeur incorrecte en case k) et n ne reflete plus le vrai nombre d elements.",
      ),
      Question(
        question: "Avec tab = [10, 20, 30, 40] et suppression à l\'indice 2, que vaut tab[3] après ?",
      options: [
        "30",
        "20",
        "40",
        "10",
      ],
      answerIndex: 2,
        explanation: "Apres suppression de 20, le tableau devient [10, 30, 40]. tab[3] = 40.",
      ),
      Question(
        question: "Dans quelle direction faut-il parcourir le tableau lors du décalage ?",
      options: [
        "De droite a gauche, de n vers k",
        "Dans les deux sens simultanement",
        "L ordre n a pas d importance",
        "De gauche a droite, de k vers n-1",
      ],
      answerIndex: 3,
        explanation: "On doit copier tab[i+1] dans tab[i]. Si on allait de droite a gauche, on ecraserait les valeurs avant de les copier.",
      ),
    ],
  ),
  Level(
    title: "Trier un tableau",
    levelNumber: 15,
    exercise: "Trier un tableau",
    explanation:
        "Le tri a bulles compare des elements adjacents et les echange s ils sont dans le mauvais ordre. On repete ce processus jusqu a ce que le tableau soit entierement trie. Apres chaque passage, le plus grand element non place remonte a sa position finale.",
    questions: [
      Question(
        question: "Quel algorithme compare et échange des éléments adjacents pour trier ?",
      options: [
        "Tri a bulles",
        "Tri par insertion",
        "Tri rapide",
        "Tri fusion",
      ],
      answerIndex: 0,
        explanation: "Le tri a bulles est caracterise par les echanges d elements voisins. Son nom vient du fait que les grands elements \"remontent\" comme des bulles.",
      ),
      Question(
        question: "Combien de passages complets faut-il au maximum pour trier un tableau de n éléments ?",
      options: [
        "n passages",
        "n - 1 passages",
        "n / 2 passages",
        "1 passage",
      ],
      answerIndex: 1,
        explanation: "Il faut au plus n-1 passages. Apres chaque passage, au moins un element est place a sa position definitive.",
      ),
      Question(
        question: "Comment échange-t-on correctement tab[i] et tab[i+1] ?",
      options: [
        "tab[i] := tab[i+1]; tab[i+1] := tab[i];",
        "temp := tab[i+1]; tab[i] := tab[i+1]; tab[i+1] := tab[i];",
        "temp := tab[i]; tab[i] := tab[i+1]; tab[i+1] := temp;",
        "tab[i] := tab[i+1]; temp := tab[i]; tab[i+1] := temp;",
      ],
      answerIndex: 2,
        explanation: "On sauvegarde tab[i] dans temp avant de l ecraser. Sans temp, une valeur serait perdue.",
      ),
      Question(
        question: "Avec tab = [3, 1, 4, 2], que vaut tab après UN seul passage de tri à bulles ?",
      options: [
        "[1, 2, 3, 4]",
        "[3, 1, 2, 4]",
        "[1, 3, 4, 2]",
        "[1, 3, 2, 4]",
      ],
      answerIndex: 3,
        explanation: "On compare 3 et 1 (echange), puis 3 et 4 (pas d echange), puis 4 et 2 (echange). Resultat : [1, 3, 2, 4].",
      ),
      Question(
        question: "Si le tableau est déjà trié, que fait le tri à bulles ?",
      options: [
        "Il effectue les passages mais sans aucun echange",
        "Il inverse l ordre du tableau",
        "Il produit une erreur",
        "Il ne s execute pas",
      ],
      answerIndex: 0,
        explanation: "La boucle se deroule normalement mais aucun echange n est effectue. On peut optimiser en detectant cette situation pour s arreter.",
      ),
      Question(
        question: "Comment détecter qu\'un tableau est déjà trié en cours de tri à bulles ?",
      options: [
        "Si le premier element est le plus petit",
        "Si aucun echange n a eu lieu pendant un passage complet",
        "Si la somme est constante",
        "Si tous les elements sont pairs",
      ],
      answerIndex: 1,
        explanation: "On utilise un drapeau booleen echange := false avant chaque passage. Si on n echange rien, le tableau est trie et on peut arreter.",
      ),
    ],
  ),
  Level(
    title: "Copier un tableau",
    levelNumber: 16,
    exercise: "Copier un tableau",
    explanation:
        "Copier un tableau signifie recopier chaque element du tableau source dans un tableau destination de meme taille. Apres la copie, les deux tableaux sont independants : modifier l un n affecte pas l autre.",
    questions: [
      Question(
        question: "Quel code copie correctement src dans dest (même taille n) ?",
      options: [
        "dest := src;",
        "move(src, dest);",
        "for i := 1 to n do\n  dest[i] := src[i];",
        "copy(src, dest, n);",
      ],
      answerIndex: 2,
        explanation: "En Pascal standard, on copie les tableaux element par element avec une boucle.",
      ),
      Question(
        question: "Avec src = [2, 4, 6] et dest initialement vide, que vaut dest[2] après la copie ?",
      options: [
        "2",
        "6",
        "0",
        "4",
      ],
      answerIndex: 3,
        explanation: "dest[2] reçoit src[2] = 4.",
      ),
      Question(
        question: "Après la copie de src dans dest, on modifie src[1] := 99. Que vaut dest[1] ?",
      options: [
        "La valeur originale de src[1], pas 99",
        "99 aussi",
        "0",
        "Erreur",
      ],
      answerIndex: 0,
        explanation: "La copie est independante. Modifier src apres la copie ne change pas dest.",
      ),
      Question(
        question: "Pourquoi la copie de tableau est-elle utile avant un tri ou une modification ?",
      options: [
        "Pour accelerer le programme",
        "Pour conserver le tableau original intact",
        "Car Pascal efface le tableau apres chaque operation",
        "Ce n est pas utile",
      ],
      answerIndex: 1,
        explanation: "Faire une copie permet de travailler sur une version modifiable sans perdre les donnees originales.",
      ),
      Question(
        question: "Quelle est la taille nécessaire de dest pour recevoir la copie de src de taille n ?",
      options: [
        "n - 1",
        "n + 1 obligatoirement",
        "Exactement n (ou plus)",
        "La taille n a pas d importance",
      ],
      answerIndex: 2,
        explanation: "dest doit avoir au moins n cases pour recevoir tous les elements de src.",
      ),
      Question(
        question: "Combien d\'instructions d\'affectation sont exécutées lors de la copie d\'un tableau de 5 éléments ?",
      options: [
        "1",
        "10",
        "0",
        "5",
      ],
      answerIndex: 3,
        explanation: "La boucle tourne 5 fois et chaque iteration effectue une affectation : dest[i] := src[i].",
      ),
    ],
  ),
  Level(
    title: "Fusionner deux tableaux",
    levelNumber: 17,
    exercise: "Fusionner deux tableaux",
    explanation:
        "Fusionner deux tableaux A (de taille n) et B (de taille m) consiste a copier d abord tous les elements de A dans C, puis a copier tous les elements de B a la suite. Le tableau C doit donc avoir une taille d au moins n + m.",
    questions: [
      Question(
        question: "Quelle taille doit avoir le tableau C pour contenir la fusion de A (n éléments) et B (m éléments) ?",
      options: [
        "n + m",
        "n",
        "m",
        "n * m",
      ],
      answerIndex: 0,
        explanation: "C doit pouvoir contenir tous les elements de A et tous ceux de B.",
      ),
      Question(
        question: "Avec A = [1, 2] et B = [3, 4], que vaut C après fusion ?",
      options: [
        "[3, 4, 1, 2]",
        "[1, 2, 3, 4]",
        "[1, 3, 2, 4]",
        "[1, 2, 4, 3]",
      ],
      answerIndex: 1,
        explanation: "On copie d abord A entier, puis B a la suite.",
      ),
      Question(
        question: "Quelle boucle copie les éléments de B dans C après A ?",
      options: [
        "for i := 1 to m do\n  C[i] := B[i];",
        "for i := 1 to m do\n  C[n] := B[i];",
        "for i := 1 to m do\n  C[n+i] := B[i];",
        "for i := n to m do\n  C[i] := B[i];",
      ],
      answerIndex: 2,
        explanation: "Les elements de B doivent etre places apres ceux de A, donc a partir de l indice n+1.",
      ),
      Question(
        question: "Avec A = [5, 6, 7] et B = [8, 9], que vaut C[4] après fusion ?",
      options: [
        "9",
        "7",
        "5",
        "8",
      ],
      answerIndex: 3,
        explanation: "C[1]=5, C[2]=6, C[3]=7, C[4]=8 (premier element de B).",
      ),
      Question(
        question: "La fusion modifie-t-elle les tableaux A et B ?",
      options: [
        "Non, A et B restent inchanges",
        "Oui, A est vide apres",
        "Oui, B est vide apres",
        "Les deux sont vides apres",
      ],
      answerIndex: 0,
        explanation: "On ne fait que lire A et B pour ecrire dans C. A et B ne sont pas modifies.",
      ),
      Question(
        question: "Quel code complet fusionne A (taille n) et B (taille m) dans C ?",
      options: [
        "for i := 1 to n+m do C[i] := A[i];",
        "for i := 1 to n do C[i] := A[i];\nfor i := 1 to m do C[n+i] := B[i];",
        "C := A; C := B;",
        "for i := 1 to n do C[i] := A[i]+B[i];",
      ],
      answerIndex: 1,
        explanation: "Deux boucles distinctes : la premiere pour A, la seconde pour B en decalant les indices.",
      ),
    ],
  ),
  Level(
    title: "Trouver un doublon",
    levelNumber: 18,
    exercise: "Trouver un doublon",
    explanation:
        "Pour detecter un doublon, on compare chaque element du tableau avec tous les elements qui le suivent. Si deux elements sont egaux, un doublon existe. On utilise deux boucles imbriquees.",
    questions: [
      Question(
        question: "Pourquoi la boucle interne commence-t-elle à j := i+1 ?",
      options: [
        "Car j doit toujours etre superieur a i",
        "C est une convention sans raison logique",
        "Pour ne pas comparer un element avec lui-meme ni refaire deux fois la meme paire",
        "Car les indices en dessous de i ont deja ete supprimes",
      ],
      answerIndex: 2,
        explanation: "Comparer tab[i] avec tab[i] serait toujours vrai et faux. En commençant a i+1, on teste chaque paire unique une seule fois.",
      ),
      Question(
        question: "Avec tab = [3, 5, 3, 8], y a-t-il un doublon ?",
      options: [
        "Non",
        "Indetermine",
        "Erreur",
        "Oui, 3 apparait deux fois",
      ],
      answerIndex: 3,
        explanation: "tab[1] = 3 et tab[3] = 3. La comparaison tab[1] = tab[3] est vraie.",
      ),
      Question(
        question: "Avec tab = [1, 2, 3], que vaut trouve après l\'algorithme de doublon ?",
      options: [
        "false",
        "true",
        "1",
        "3",
      ],
      answerIndex: 0,
        explanation: "Tous les elements sont distincts. Aucune paire egale n est trouvee.",
      ),
      Question(
        question: "Quelle est la complexité de l\'algorithme de détection de doublon par double boucle ?",
      options: [
        "O(n) car on parcourt le tableau une fois",
        "O(n²) car on compare toutes les paires",
        "O(log n)",
        "O(1)",
      ],
      answerIndex: 1,
        explanation: "Deux boucles imbriquees de taille n donnent environ n*(n-1)/2 comparaisons, soit O(n²).",
      ),
      Question(
        question: "Avec tab = [2, 2, 4, 5], que vaut trouve ?",
      options: [
        "false",
        "2",
        "true",
        "0",
      ],
      answerIndex: 2,
        explanation: "tab[1] = tab[2] = 2. La condition est vraie des la premiere comparaison.",
      ),
      Question(
        question: "Quelle optimisation peut-on apporter une fois le doublon trouvé ?",
      options: [
        "Continuer pour compter tous les doublons",
        "Relancer depuis le debut",
        "Aucune optimisation n est possible",
        "Arreter immediatement les deux boucles avec break ou un flag",
      ],
      answerIndex: 3,
        explanation: "Des qu on sait qu un doublon existe, continuer est inutile. On peut sortir des boucles avec break.",
      ),
    ],
  ),
  Level(
    title: "Afficher les index et valeurs",
    levelNumber: 19,
    exercise: "Afficher les index et valeurs",
    explanation:
        "Un tableau associe a chaque valeur une position appelee indice. Afficher les deux ensemble aide a comprendre la structure du tableau et a debogguer un programme.",
    questions: [
      Question(
        question: "Quel code affiche \"2 : 20\" pour la case d\'indice 2 contenant 20 ?",
      options: [
        "writeln(i, \' : \', tab[i]);",
        "writeln(tab[i]);",
        "writeln(i, tab[i]);",
        "write(i); write(tab[i]);",
      ],
      answerIndex: 0,
        explanation: "On affiche i (indice), puis le separateur \" : \", puis tab[i] (valeur), le tout dans un writeln.",
      ),
      Question(
        question: "Avec tab = [10, 20, 30] et n = 3, que produit le code ?\nfor i := 1 to n do\n  writeln(i, \' : \', tab[i]);",
      options: [
        "10 20 30",
        "1 : 10\n2 : 20\n3 : 30",
        "1 10\n2 20\n3 30",
        "10\n20\n30",
      ],
      answerIndex: 1,
        explanation: "Chaque ligne affiche l indice, puis \": \", puis la valeur.",
      ),
      Question(
        question: "Quelle est la différence entre i et tab[i] dans une boucle ?",
      options: [
        "i et tab[i] sont identiques",
        "i est la valeur, tab[i] est la position",
        "i est la position, tab[i] est la valeur stockee a cette position",
        "tab[i] est toujours egal a i",
      ],
      answerIndex: 2,
        explanation: "i represente le numero de la case (indice). tab[i] represente ce qui est contenu dans cette case.",
      ),
      Question(
        question: "Que vaut i lors de l\'affichage du troisième élément ?",
      options: [
        "2",
        "1",
        "0",
        "3",
      ],
      answerIndex: 3,
        explanation: "La troisieme iteration de la boucle correspond a i = 3.",
      ),
      Question(
        question: "Quel affichage produit writeln(i, tab[i]) SANS séparateur avec i=1 et tab[1]=10 ?",
      options: [
        "110",
        "1 10",
        "1:10",
        "10",
      ],
      answerIndex: 0,
        explanation: "Sans espace entre i et tab[i], les deux nombres sont colles : 1 et 10 donnent 110.",
      ),
      Question(
        question: "Dans quel cas afficher index et valeur est-il particulièrement utile ?",
      options: [
        "Seulement quand les valeurs sont negatives",
        "Pour debogguer et localiser une valeur dans le tableau",
        "Uniquement pour les tableaux de grande taille",
        "Ce n est jamais necessaire",
      ],
      answerIndex: 1,
        explanation: "Savoir ou se trouve une valeur (son indice) est essentiel pour debogguer ou pour afficher des resultats contextuels.",
      ),
    ],
  ),
  Level(
    title: "Multiplier chaque element par 2",
    levelNumber: 20,
    exercise: "Multiplier chaque element par 2",
    explanation:
        "Pour transformer chaque element d un tableau, on parcourt le tableau et on reaffecte chaque case avec la nouvelle valeur calculee. Ici on double chaque valeur : tab[i] := tab[i] * 2.",
    questions: [
      Question(
        question: "Quel code double correctement chaque valeur du tableau ?",
      options: [
        "for i := 1 to n do\n  tab[i] := 2;",
        "for i := 1 to n do\n  tab[i] := i * 2;",
        "for i := 1 to n do\n  tab[i] := tab[i] * 2;",
        "for i := 1 to n do\n  tab[i] := tab[i] + 2;",
      ],
      answerIndex: 2,
        explanation: "tab[i] := tab[i] * 2 remplace la valeur actuelle par le double de cette valeur.",
      ),
      Question(
        question: "Quelle est la différence entre tab[i] := tab[i] * 2 et tab[i] := i * 2 ?",
      options: [
        "Ils sont equivalents",
        "Le second est une erreur de syntaxe",
        "Le premier multiplie l indice, le second multiplie la valeur",
        "Le premier double la valeur, le second place le double de l indice",
      ],
      answerIndex: 3,
        explanation: "tab[i] * 2 utilise la valeur stockee en case i. i * 2 utilise le numero de la case, ce qui donne un resultat independant du contenu.",
      ),
      Question(
        question: "Avec tab = [1, 3, 5], que donne la multiplication par 2 ?",
      options: [
        "[2, 6, 10]",
        "[2, 4, 6]",
        "[3, 5, 7]",
        "[1, 3, 5]",
      ],
      answerIndex: 0,
        explanation: "1*2=2, 3*2=6, 5*2=10.",
      ),
      Question(
        question: "Avec tab = [0, 0, 0], que vaut tab après multiplication par 2 ?",
      options: [
        "[2, 2, 2]",
        "[0, 0, 0]",
        "[0, 2, 0]",
        "Erreur",
      ],
      answerIndex: 1,
        explanation: "0 * 2 = 0. Multiplier zero donne toujours zero.",
      ),
      Question(
        question: "Que vaut tab[2] après ce code avec tab = [4, 8, 12] ?\nfor i := 1 to 3 do\n  tab[i] := tab[i] * 2;",
      options: [
        "8",
        "24",
        "16",
        "4",
      ],
      answerIndex: 2,
        explanation: "tab[2] = 8, 8 * 2 = 16.",
      ),
      Question(
        question: "Quel opérateur effectue la multiplication en Pascal ?",
      options: [
        "x",
        "mul",
        "×",
        "*",
      ],
      answerIndex: 3,
        explanation: "En Pascal (comme dans la plupart des langages), l asterisque * est l operateur de multiplication.",
      ),
    ],
  ),
  Level(
    title: "Calculer la somme des elements a indices pairs",
    levelNumber: 21,
    exercise: "Calculer la somme des elements a indices pairs",
    explanation:
        "Un indice pair est un numero de case divisible par 2 (2, 4, 6...). Pour sommer uniquement les elements des cases paires, on teste la parite de i (et non de tab[i]).",
    questions: [
      Question(
        question: "Quelle condition sélectionne les cases d\'indice pair ?",
      options: [
        "i mod 2 = 0",
        "tab[i] mod 2 = 0",
        "i mod 2 = 1",
        "i div 2 = 0",
      ],
      answerIndex: 0,
        explanation: "On teste la parite de l indice i, pas de la valeur tab[i]. Un indice pair verifie i mod 2 = 0.",
      ),
      Question(
        question: "Avec tab = [5, 8, 2, 7, 4] et n = 5, que vaut la somme des cases d\'indices pairs ?",
      options: [
        "11",
        "15",
        "26",
        "8",
      ],
      answerIndex: 1,
        explanation: "Indices pairs : 2 et 4. Valeurs : tab[2]=8 et tab[4]=7. Somme = 8 + 7 = 15.",
      ),
      Question(
        question: "Quelle est la différence entre \"i mod 2 = 0\" et \"tab[i] mod 2 = 0\" ?",
      options: [
        "Ils sont equivalents",
        "Le second est toujours faux",
        "Le premier selectionne les cases d indice pair, le second les cases dont la valeur est paire",
        "Le premier selectionne les valeurs paires",
      ],
      answerIndex: 2,
        explanation: "i est la position dans le tableau. tab[i] est le contenu. Ce sont deux notions distinctes.",
      ),
      Question(
        question: "Avec tab = [1, 2, 3, 4], que vaut la somme des éléments aux indices pairs ?",
      options: [
        "4",
        "10",
        "2",
        "6",
      ],
      answerIndex: 3,
        explanation: "Indices pairs 2 et 4 : tab[2]=2 et tab[4]=4. Somme = 2 + 4 = 6.",
      ),
      Question(
        question: "Que vaut somme après ce code ?\nsomme := 0;\nfor i := 1 to 4 do\n  if i mod 2 = 0 then\n    somme := somme + i;",
      options: [
        "6",
        "4",
        "10",
        "2",
      ],
      answerIndex: 0,
        explanation: "Les indices pairs sont 2 et 4. On additionne les indices eux-memes : 2 + 4 = 6.",
      ),
      Question(
        question: "Avec un tableau de 6 cases, quels sont les indices pairs ?",
      options: [
        "1, 3 et 5",
        "2, 4 et 6",
        "2 et 4 seulement",
        "1, 2, 3, 4, 5 et 6",
      ],
      answerIndex: 1,
        explanation: "Les indices pairs de 1 a 6 sont 2, 4 et 6.",
      ),
    ],
  ),
  Level(
    title: "Calculer la difference max min",
    levelNumber: 22,
    exercise: "Calculer la difference max min",
    explanation:
        "L etendue d un tableau est la difference entre le plus grand et le plus petit element. Pour la calculer, on cherche le maximum et le minimum en un seul parcours, puis on soustrait.",
    questions: [
      Question(
        question: "Comment calculer max et min en une seule boucle ?",
      options: [
        "Faire deux boucles separees",
        "Utiliser la fonction built-in \"range\"",
        "Utiliser une seule boucle avec deux if independants : un pour max et un pour min",
        "Trier d abord le tableau",
      ],
      answerIndex: 2,
        explanation: "En une seule boucle, on peut avoir deux if independants : l un pour max et l autre pour min.",
      ),
      Question(
        question: "Avec tab = [5, 2, 8, 1, 9], que vaut diff = max - min ?",
      options: [
        "9",
        "7",
        "4",
        "8",
      ],
      answerIndex: 3,
        explanation: "max = 9, min = 1. diff = 9 - 1 = 8.",
      ),
      Question(
        question: "Que vaut diff si tous les éléments du tableau sont identiques ?",
      options: [
        "0",
        "1",
        "La valeur commune",
        "Indetermine",
      ],
      answerIndex: 0,
        explanation: "Si max = min, alors diff = max - min = 0.",
      ),
      Question(
        question: "Pourquoi initialise-t-on max et min avec tab[1] plutôt que 0 ou 9999 ?",
      options: [
        "Car 0 et 9999 causent des erreurs de compilation",
        "Pour garantir que max et min sont des valeurs reelles du tableau",
        "Car tab[1] est toujours le plus grand",
        "C est une convention sans interet",
      ],
      answerIndex: 1,
        explanation: "Partir d une valeur existante dans le tableau est la seule initialisation correcte dans tous les cas.",
      ),
      Question(
        question: "Avec tab = [3, 5, 2, 7] et n = 4, que vaut diff ?",
      options: [
        "7",
        "4",
        "5",
        "2",
      ],
      answerIndex: 2,
        explanation: "max = 7, min = 2. diff = 7 - 2 = 5.",
      ),
      Question(
        question: "Que vaut diff si n = 1 ?",
      options: [
        "tab[1]",
        "1",
        "Erreur",
        "0",
      ],
      answerIndex: 3,
        explanation: "Avec un seul element, max = min = tab[1]. diff = 0.",
      ),
    ],
  ),
  Level(
    title: "Compter les valeurs positives",
    levelNumber: 23,
    exercise: "Compter les valeurs positives",
    explanation:
        "Un nombre est positif si il est strictement superieur a zero. Zero n est ni positif ni negatif. On parcourt le tableau et on incremente un compteur pour chaque element qui verifie la condition tab[i] > 0.",
    questions: [
      Question(
        question: "Quelle condition teste si un nombre est strictement positif ?",
      options: [
        "tab[i] > 0",
        "tab[i] >= 0",
        "tab[i] < 0",
        "tab[i] <> 0",
      ],
      answerIndex: 0,
        explanation: "Strictement positif signifie superieur a 0. La condition >= 0 inclurait zero qui n est pas positif.",
      ),
      Question(
        question: "Avec tab = [3, -2, 5, 0, -1], combien de valeurs positives ?",
      options: [
        "3",
        "2",
        "1",
        "4",
      ],
      answerIndex: 1,
        explanation: "3 et 5 sont strictement positifs. 0 et les negatifs ne comptent pas.",
      ),
      Question(
        question: "Que vaut compteur après ce code avec tab = [-1, 0, 2, -3] ?\ncompteur := 0;\nfor i := 1 to 4 do\n  if tab[i] > 0 then\n    compteur := compteur + 1;",
      options: [
        "0",
        "2",
        "1",
        "3",
      ],
      answerIndex: 2,
        explanation: "Seul 2 est strictement positif. compteur = 1.",
      ),
      Question(
        question: "Pourquoi utilise-t-on > 0 et non >= 0 pour compter les positifs ?",
      options: [
        "Car >= 0 est une erreur de syntaxe",
        "Car cela rendrait le comptage plus lent",
        "Il n y a pas de difference",
        "Car zero n est pas un nombre positif",
      ],
      answerIndex: 3,
        explanation: "En mathematiques, zero n appartient ni aux positifs ni aux negatifs. La condition stricte > 0 est donc correcte.",
      ),
      Question(
        question: "Que vaut compteur si tous les éléments sont négatifs ou nuls ?",
      options: [
        "0",
        "n",
        "1",
        "Indetermine",
      ],
      answerIndex: 0,
        explanation: "Aucun element ne verifie la condition > 0. compteur reste a 0.",
      ),
      Question(
        question: "Avec tab = [5, -1, 0, 2, 4], que vaut compteur ?",
      options: [
        "2",
        "3",
        "4",
        "5",
      ],
      answerIndex: 1,
        explanation: "5, 2 et 4 sont positifs. compteur = 3.",
      ),
    ],
  ),
  Level(
    title: "Compter les valeurs negatives",
    levelNumber: 24,
    exercise: "Compter les valeurs negatives",
    explanation:
        "Un nombre est negatif si il est strictement inferieur a zero. On teste tab[i] < 0. La structure de l algorithme est identique a celle du comptage des positifs, seule la condition change.",
    questions: [
      Question(
        question: "Quelle condition teste si un nombre est strictement négatif ?",
      options: [
        "tab[i] <= 0",
        "tab[i] > 0",
        "tab[i] < 0",
        "tab[i] = 0",
      ],
      answerIndex: 2,
        explanation: "Strictement negatif signifie inferieur a 0. La condition <= 0 inclurait zero.",
      ),
      Question(
        question: "Avec tab = [3, -2, 5, -1, 0], combien de valeurs négatives ?",
      options: [
        "3",
        "1",
        "4",
        "2",
      ],
      answerIndex: 3,
        explanation: "-2 et -1 sont strictement negatifs. Il y en a 2.",
      ),
      Question(
        question: "Que vaut compteur après ce code avec tab = [-1, 0, 2, -3] ?\ncompteur := 0;\nfor i := 1 to 4 do\n  if tab[i] < 0 then\n    compteur := compteur + 1;",
      options: [
        "2",
        "1",
        "3",
        "0",
      ],
      answerIndex: 0,
        explanation: "-1 et -3 sont negatifs. compteur = 2.",
      ),
      Question(
        question: "Quelle est la seule différence entre l\'algorithme \"compter positifs\" et \"compter négatifs\" ?",
      options: [
        "L initialisation du compteur",
        "La condition : > 0 pour les positifs, < 0 pour les negatifs",
        "La borne de la boucle",
        "Le type de la variable compteur",
      ],
      answerIndex: 1,
        explanation: "La structure est identique. Seule la condition de test change.",
      ),
      Question(
        question: "Que vaut compteur si tous les éléments sont positifs ?",
      options: [
        "n",
        "1",
        "0",
        "Indetermine",
      ],
      answerIndex: 2,
        explanation: "Aucun element ne verifie < 0. compteur reste a 0.",
      ),
      Question(
        question: "Avec tab = [5, -1, -2, 0, 4], que vaut compteur ?",
      options: [
        "3",
        "1",
        "0",
        "2",
      ],
      answerIndex: 3,
        explanation: "-1 et -2 sont negatifs. compteur = 2.",
      ),
    ],
  ),
  Level(
    title: "Remplir avec des valeurs saisies",
    levelNumber: 25,
    exercise: "Remplir avec des valeurs saisies",
    explanation:
        "Pour remplir un tableau avec des valeurs entrees par l utilisateur, on utilise une boucle for et readln a chaque iteration. Il est utile d afficher un message avant chaque lecture pour guider l utilisateur.",
    questions: [
      Question(
        question: "Quel code lit n valeurs au clavier et les place dans le tableau ?",
      options: [
        "for i := 1 to n do\n  readln(tab[i]);",
        "readln(tab);",
        "for i := 1 to n do\n  writeln(tab[i]);",
        "for i := 1 to n do\n  read(tab);",
      ],
      answerIndex: 0,
        explanation: "readln(tab[i]) lit une valeur et la place directement dans la case i du tableau.",
      ),
      Question(
        question: "Avec n = 3 et saisie successive de 10, 20, 30, que vaut tab[2] ?",
      options: [
        "10",
        "20",
        "30",
        "0",
      ],
      answerIndex: 1,
        explanation: "i = 1 lit 10, i = 2 lit 20, i = 3 lit 30. tab[2] = 20.",
      ),
      Question(
        question: "Pourquoi est-il conseillé d\'afficher un message avant readln ?",
      options: [
        "Car readln ne fonctionne pas sans writeln avant",
        "Pour eviter les erreurs de compilation",
        "Pour indiquer a l utilisateur quoi saisir",
        "Pour accelerer la saisie",
      ],
      answerIndex: 2,
        explanation: "Sans message, l utilisateur ne sait pas qu il doit entrer une valeur, ni laquelle.",
      ),
      Question(
        question: "Quelle est la différence entre read et readln pour la saisie ?",
      options: [
        "read est plus rapide",
        "readln ne fonctionne qu avec les reels",
        "Il n y a aucune difference",
        "readln consomme le retour a la ligne, read ne le fait pas",
      ],
      answerIndex: 3,
        explanation: "Avec read, le retour chariot reste dans le buffer et peut perturber la prochaine lecture. readln le consomme.",
      ),
      Question(
        question: "Que faut-il déclarer avant de remplir un tableau via readln ?",
      options: [
        "Le tableau et la variable d indice i",
        "Seulement le tableau",
        "Seulement i",
        "Rien de special",
      ],
      answerIndex: 0,
        explanation: "Il faut declarer le tableau (var tab : array[...]), la taille n, et la variable de boucle i.",
      ),
      Question(
        question: "Quel code affiche un message pour chaque case avant la saisie ?",
      options: [
        "readln(tab[i]);\nwriteln(\'Valeur : \');",
        "for i := 1 to n do begin\n  write(\'Entrez tab[\', i, \'] : \');\n  readln(tab[i]);\nend;",
        "writeln(tab[i]);\nfor i := 1 to n do readln(tab[i]);",
        "for i := 1 to n do\n  readln(tab[i]); writeln(i);",
      ],
      answerIndex: 1,
        explanation: "On utilise begin...end pour regrouper le write et le readln dans le corps de la boucle.",
      ),
    ],
  ),
  Level(
    title: "Trouver le deuxieme plus grand element",
    levelNumber: 26,
    exercise: "Trouver le deuxieme plus grand element",
    explanation:
        "Pour trouver le deuxieme plus grand element, on maintient deux variables max1 et max2. Si un nouvel element depasse max1, l ancien max1 devient max2. Sinon, s il depasse max2, il devient le nouveau max2.",
    questions: [
      Question(
        question: "Quelle est la logique pour mettre à jour max1 et max2 quand tab[i] > max1 ?",
      options: [
        "max1 := tab[i]; max2 := tab[i];",
        "max2 := tab[i]; max1 := tab[i];",
        "max2 := max1; max1 := tab[i];",
        "max1 := max2; max2 := tab[i];",
      ],
      answerIndex: 2,
        explanation: "Quand on trouve un nouveau maximum, l ancien max1 descend en max2, puis max1 prend la nouvelle valeur.",
      ),
      Question(
        question: "Avec tab = [5, 8, 2, 9, 3], quel est le deuxième plus grand ?",
      options: [
        "9",
        "5",
        "3",
        "8",
      ],
      answerIndex: 3,
        explanation: "Le plus grand est 9. Le deuxieme est 8.",
      ),
      Question(
        question: "Pourquoi initialise-t-on max2 à une valeur très petite comme -maxint ?",
      options: [
        "Pour que tout element du tableau soit superieur a max2 au depart",
        "Car -maxint est la valeur par defaut en Pascal",
        "Pour eviter une division par zero",
        "Car max2 doit etre negatif",
      ],
      answerIndex: 0,
        explanation: "En initialisant max2 a -maxint, la premiere valeur du tableau qui depasse sera acceptee comme second maximum.",
      ),
      Question(
        question: "Avec tab = [10, 20, 15], que vaut max2 à la fin ?",
      options: [
        "20",
        "15",
        "10",
        "0",
      ],
      answerIndex: 1,
        explanation: "20 devient max1. Puis 15 > 10 (l ancien max2) donc max2 = 15.",
      ),
      Question(
        question: "Que se passe-t-il si tous les éléments sont identiques, par exemple tab = [5, 5, 5] ?",
      options: [
        "max2 vaut 5 aussi",
        "max2 vaut 0",
        "max2 reste a sa valeur initiale, pas de vrai deuxieme distinct",
        "Une erreur se produit",
      ],
      answerIndex: 2,
        explanation: "Comme aucun element ne depasse max1 strictement, max2 ne sera jamais mis a jour apres l initialisation.",
      ),
      Question(
        question: "Quelle structure conditionnelle est utilisée dans l\'algorithme du deuxième maximum ?",
      options: [
        "case ... of ...",
        "while ... do ...",
        "repeat ... until ...",
        "if ... then ... else if ...",
      ],
      answerIndex: 3,
        explanation: "On teste d abord si tab[i] > max1, sinon si tab[i] > max2. Le else if evite de tester les deux conditions quand la premiere est vraie.",
      ),
    ],
  ),
  Level(
    title: "Verifier si un tableau est trie en ordre croissant",
    levelNumber: 27,
    exercise: "Verifier si un tableau est trie en ordre croissant",
    explanation:
        "Un tableau est trie en ordre croissant si chaque element est inferieur ou egal au suivant. Il suffit de trouver une seule violation (un element superieur au suivant) pour conclure que le tableau n est pas trie.",
    questions: [
      Question(
        question: "Quelle condition détecte que le tableau n\'est PAS en ordre croissant ?",
      options: [
        "tab[i] > tab[i+1]",
        "tab[i] < tab[i+1]",
        "tab[i] = tab[i+1]",
        "tab[i] >= tab[i+1]",
      ],
      answerIndex: 0,
        explanation: "Si un element est strictement superieur a son suivant, l ordre croissant est brise.",
      ),
      Question(
        question: "Avec tab = [1, 3, 5, 7], que vaut trie après vérification ?",
      options: [
        "false",
        "true",
        "1",
        "7",
      ],
      answerIndex: 1,
        explanation: "Chaque element est inferieur au suivant. Aucune violation detectee. trie = true.",
      ),
      Question(
        question: "Avec tab = [5, 3, 7], que vaut trie après vérification ?",
      options: [
        "true",
        "5",
        "false",
        "3",
      ],
      answerIndex: 2,
        explanation: "5 > 3, ce qui viole l ordre croissant. trie devient false.",
      ),
      Question(
        question: "Pourquoi la boucle s\'arrête-t-elle à n-1 et non à n ?",
      options: [
        "Car c est plus rapide",
        "Car la derniere case est toujours correcte",
        "C est une erreur, on devrait aller jusqu a n",
        "Car tab[n] n a pas de suivant tab[n+1] a comparer",
      ],
      answerIndex: 3,
        explanation: "On compare tab[i] avec tab[i+1]. Si i = n, tab[n+1] n existe pas et causerait une erreur.",
      ),
      Question(
        question: "Un tableau avec des valeurs égales consécutives est-il trié en ordre croissant ?",
      options: [
        "Oui, l egalite est autorisee",
        "Non, il faut des valeurs strictement croissantes",
        "Ca depend du contexte",
        "Oui, uniquement si toutes les valeurs sont identiques",
      ],
      answerIndex: 0,
        explanation: "L ordre croissant large accepte l egalite. tab[i] <= tab[i+1] est la condition de tri correcte.",
      ),
      Question(
        question: "Quelle initialisation est correcte avant de vérifier si le tableau est trié ?",
      options: [
        "trie := false;",
        "trie := true;",
        "trie := 0;",
        "Aucune initialisation n est necessaire",
      ],
      answerIndex: 1,
        explanation: "On part de l hypothese que le tableau est trie (true). La boucle va infirmer si elle trouve une violation.",
      ),
    ],
  ),
  Level(
    title: "Supprimer toutes les occurrences d un nombre donne",
    levelNumber: 28,
    exercise: "Supprimer toutes les occurrences d un nombre donne",
    explanation:
        "Pour supprimer toutes les occurrences d une valeur val, on construit une version filtree du tableau en place. On parcourt le tableau avec un indice i et on ne garde dans le tableau (a la position j) que les elements differents de val.",
    questions: [
      Question(
        question: "Quelle est l\'idée principale de la méthode par filtrage en place ?",
      options: [
        "On met 0 a la place des elements a supprimer",
        "On cree un nouveau tableau vide",
        "On copie dans les premieres cases uniquement les elements a conserver",
        "On trie d abord puis on supprime",
      ],
      answerIndex: 2,
        explanation: "On utilise un indice j qui avance seulement quand on garde un element. A la fin, j contient la nouvelle taille.",
      ),
      Question(
        question: "Avec tab = [2, 4, 2, 6] et val = 2, que contient tab après suppression ?",
      options: [
        "[0, 4, 0, 6]",
        "[2, 4, 6]",
        "[4, 2, 6]",
        "[4, 6]",
      ],
      answerIndex: 3,
        explanation: "On ne garde que 4 et 6, les deux valeurs differentes de 2.",
      ),
      Question(
        question: "Que vaut n après avoir supprimé toutes les occurrences de val dans [2, 4, 2, 6] ?",
      options: [
        "2",
        "4",
        "3",
        "0",
      ],
      answerIndex: 0,
        explanation: "Il restait 4 et 6. La nouvelle taille est 2.",
      ),
      Question(
        question: "Pourquoi la variable j est-elle distincte de i dans cet algorithme ?",
      options: [
        "i et j sont identiques",
        "i parcourt tous les elements, j avance seulement pour les elements gardes",
        "j parcourt le tableau en sens inverse",
        "j sert a compter les suppressions",
      ],
      answerIndex: 1,
        explanation: "i avance toujours. j avance seulement quand on ecrit un element. A la fin, j = nouvelle taille.",
      ),
      Question(
        question: "Avec tab = [1, 3, 3, 5] et suppression de val = 3, que vaut tab[2] après ?",
      options: [
        "3",
        "1",
        "5",
        "0",
      ],
      answerIndex: 2,
        explanation: "Apres suppression des 3, il reste [1, 5]. tab[2] = 5.",
      ),
      Question(
        question: "Que vaut n si val n\'apparaît pas du tout dans le tableau ?",
      options: [
        "n devient 0",
        "n augmente",
        "n vaut -1",
        "n reste inchange",
      ],
      answerIndex: 3,
        explanation: "Si val n est pas dans le tableau, tous les elements sont gardes. j finit egal a n.",
      ),
    ],
  ),
  Level(
    title: "Decaler tous les elements vers la droite",
    levelNumber: 29,
    exercise: "Decaler tous les elements vers la droite",
    explanation:
        "Decaler vers la droite signifie que chaque element prend la place de son voisin de droite. Le dernier element est perdu et la premiere case est liberee. Il faut parcourir de droite a gauche pour ne pas ecraser des valeurs non encore copiees.",
    questions: [
      Question(
        question: "Dans quelle direction faut-il parcourir le tableau pour décaler vers la droite ?",
      options: [
        "De droite a gauche, de n vers 2",
        "De gauche a droite, de 1 vers n",
        "Dans les deux sens",
        "L ordre est sans importance",
      ],
      answerIndex: 0,
        explanation: "Si on allait de gauche a droite, on ecraserait tab[2] avec tab[1] avant d avoir copie tab[2] ailleurs.",
      ),
      Question(
        question: "Avec tab = [1, 2, 3, 4], que vaut tab après décalage d\'un cran vers la droite ?",
      options: [
        "[2, 3, 4, ?]",
        "[?, 1, 2, 3]",
        "[1, 1, 2, 3]",
        "[2, 2, 3, 4]",
      ],
      answerIndex: 1,
        explanation: "Chaque element se deplace d un cran vers la droite. tab[1] devient libre et le dernier element est perdu.",
      ),
      Question(
        question: "Quel code effectue correctement le décalage vers la droite ?",
      options: [
        "for i := 1 to n-1 do\n  tab[i] := tab[i+1];",
        "for i := n downto 1 do\n  tab[i] := tab[i+1];",
        "for i := n downto 2 do\n  tab[i] := tab[i-1];",
        "for i := 1 to n do\n  tab[i+1] := tab[i];",
      ],
      answerIndex: 2,
        explanation: "On parcourt de droite a gauche. tab[i] := tab[i-1] copie chaque element vers la droite.",
      ),
      Question(
        question: "Que vaut tab[3] après décalage à droite de [5, 6, 7, 8] ?",
      options: [
        "7",
        "8",
        "5",
        "6",
      ],
      answerIndex: 3,
        explanation: "Apres le decalage, tab[2]=5, tab[3]=6, tab[4]=7. tab[3] prend l ancien tab[2] = 6.",
      ),
      Question(
        question: "Quel est l\'élément perdu lors d\'un décalage vers la droite ?",
      options: [
        "Le dernier element tab[n]",
        "Le premier element tab[1]",
        "L element du milieu",
        "Aucun element n est perdu",
      ],
      answerIndex: 0,
        explanation: "tab[n] est ecrase par tab[n-1]. Sans sauvegarde, cette valeur est perdue.",
      ),
      Question(
        question: "Quelle est la différence principale entre décaler à gauche et décaler à droite ?",
      options: [
        "C est la meme chose",
        "La direction de parcours est opposee et l element perdu est different",
        "Seul le sens du tableau change",
        "Le decalage a gauche est plus rapide",
      ],
      answerIndex: 1,
        explanation: "Decalage gauche : parcours de gauche a droite, le premier element est perdu. Decalage droite : parcours de droite a gauche, le dernier element est perdu.",
      ),
    ],
  ),
  Level(
    title: "Afficher les elements en ordre inverse",
    levelNumber: 30,
    exercise: "Afficher les elements en ordre inverse",
    explanation:
        "Afficher en ordre inverse ne modifie pas le tableau. On utilise une boucle descendante avec downto, ou on calcule l indice correspondant avec n-i+1. Le tableau reste intact.",
    questions: [
      Question(
        question: "Quel mot-clé permet une boucle for décroissante en Pascal ?",
      options: [
        "reverse",
        "down",
        "downto",
        "to -1",
      ],
      answerIndex: 2,
        explanation: "En Pascal, \"for i := n downto 1 do\" permet de parcourir les indices de n a 1.",
      ),
      Question(
        question: "Avec tab = [10, 20, 30], que produit l\'affichage en ordre inverse ?",
      options: [
        "10\n20\n30",
        "30 20 10",
        "10 30 20",
        "30\n20\n10",
      ],
      answerIndex: 3,
        explanation: "On affiche d abord tab[3]=30, puis tab[2]=20, puis tab[1]=10.",
      ),
      Question(
        question: "Quelle valeur prend i lors de la première itération de \"for i := n downto 1\" avec n = 5 ?",
      options: [
        "5",
        "1",
        "0",
        "n",
      ],
      answerIndex: 0,
        explanation: "La boucle commence a la valeur la plus haute et descend. Elle demarre donc a n = 5.",
      ),
      Question(
        question: "Afficher en ordre inverse modifie-t-il le contenu du tableau ?",
      options: [
        "Oui, les elements sont reordonnes",
        "Non, le tableau reste inchange",
        "Oui, les elements sont effaces",
        "Oui, l ordre est inverse en memoire",
      ],
      answerIndex: 1,
        explanation: "On ne fait que lire les elements du tableau. Aucune affectation n est effectuee.",
      ),
      Question(
        question: "Avec n = 4, quel est l\'indice affiché en premier par \"for i := n downto 1\" ?",
      options: [
        "1",
        "0",
        "4",
        "3",
      ],
      answerIndex: 2,
        explanation: "La boucle commence a n = 4.",
      ),
      Question(
        question: "Quelle formule d\'indice permet d\'afficher en inverse avec une boucle croissante ?",
      options: [
        "tab[n - i]",
        "tab[i - n]",
        "tab[n + i]",
        "tab[n - i + 1]",
      ],
      answerIndex: 3,
        explanation: "Quand i = 1, n-1+1 = n. Quand i = n, n-n+1 = 1. On parcourt les cases en ordre inverse.",
      ),
    ],
  ),
  Level(
    title: "Calculer le produit des elements",
    levelNumber: 31,
    exercise: "Calculer le produit des elements",
    explanation:
        "Le produit de tous les elements s appelle aussi la factorielle quand les elements sont 1, 2, ..., n. On initialise la variable produit a 1 (element neutre de la multiplication) puis on multiplie par chaque element du tableau.",
    questions: [
      Question(
        question: "Pourquoi initialise-t-on produit à 1 et non à 0 ?",
      options: [
        "Car multiplier par 0 donnerait toujours 0",
        "Car 1 est la valeur maximale",
        "Car c est une obligation syntaxique",
        "Car 0 ne peut pas etre stocke dans un entier",
      ],
      answerIndex: 0,
        explanation: "Si produit = 0, alors produit * tab[i] = 0 quel que soit tab[i]. 1 est l element neutre de la multiplication.",
      ),
      Question(
        question: "Avec tab = [2, 3, 4], que vaut le produit ?",
      options: [
        "9",
        "24",
        "12",
        "6",
      ],
      answerIndex: 1,
        explanation: "2 * 3 * 4 = 24.",
      ),
      Question(
        question: "Que vaut produit après ce code ?\nproduit := 1;\nfor i := 1 to 4 do\n  produit := produit * i;",
      options: [
        "10",
        "4",
        "24",
        "1",
      ],
      answerIndex: 2,
        explanation: "1 * 1 * 2 * 3 * 4 = 24. C est 4! (factorielle de 4).",
      ),
      Question(
        question: "Que vaut le produit si le tableau contient un zéro ?",
      options: [
        "1",
        "Le produit des autres elements",
        "Indetermine",
        "0",
      ],
      answerIndex: 3,
        explanation: "Multiplier par 0 annule tout. Le produit sera toujours 0 si le tableau contient un zero.",
      ),
      Question(
        question: "Avec tab = [1, 1, 1, 1], que vaut le produit ?",
      options: [
        "1",
        "4",
        "0",
        "1111",
      ],
      answerIndex: 0,
        explanation: "1 * 1 * 1 * 1 = 1.",
      ),
      Question(
        question: "Quel type de variable est recommandé si le produit peut devenir très grand ?",
      options: [
        "Integer",
        "Int64 ou LongInt",
        "Char",
        "Boolean",
      ],
      answerIndex: 1,
        explanation: "Le produit de grands nombres peut depasser la capacite d un Integer standard. Int64 offre une plage bien plus large.",
      ),
    ],
  ),
  Level(
    title: "Compter les valeurs superieures a un seuil",
    levelNumber: 32,
    exercise: "Compter les valeurs superieures a un seuil",
    explanation:
        "Un seuil est une valeur de reference. On compte combien d elements du tableau depassent ce seuil. C est une generalisation du comptage des positifs : on remplace \"tab[i] > 0\" par \"tab[i] > S\".",
    questions: [
      Question(
        question: "Avec S = 15 et tab = [10, 25, 8, 30, 15], combien de valeurs strictement supérieures à S ?",
      options: [
        "3",
        "1",
        "2",
        "4",
      ],
      answerIndex: 2,
        explanation: "25 et 30 sont strictement superieurs a 15. Il y en a 2.",
      ),
      Question(
        question: "Quelle condition utilise-t-on pour les valeurs supérieures ou égales au seuil S ?",
      options: [
        "tab[i] > S",
        "tab[i] <= S",
        "tab[i] < S",
        "tab[i] >= S",
      ],
      answerIndex: 3,
        explanation: ">= S inclut les valeurs egales au seuil. > S ne les inclut pas.",
      ),
      Question(
        question: "Avec S = 3 et tab = [2, 5, 1, 6], que vaut compteur ?",
      options: [
        "2",
        "1",
        "3",
        "4",
      ],
      answerIndex: 0,
        explanation: "5 et 6 sont superieurs a 3. compteur = 2.",
      ),
      Question(
        question: "Que vaut compteur si toutes les valeurs sont inférieures au seuil ?",
      options: [
        "n",
        "0",
        "S",
        "1",
      ],
      answerIndex: 1,
        explanation: "Aucune valeur ne satisfait la condition. compteur reste a 0.",
      ),
      Question(
        question: "En quoi cet algorithme est-il une généralisation du comptage des positifs ?",
      options: [
        "Ce sont deux algorithmes totalement differents",
        "Le comptage des positifs est plus rapide",
        "Compter les positifs est un cas particulier avec S = 0",
        "Il n y a pas de lien",
      ],
      answerIndex: 2,
        explanation: "Si S = 0, \"tab[i] > S\" devient \"tab[i] > 0\" : on retrouve exactement le comptage des positifs.",
      ),
      Question(
        question: "Avec S = 10 et tab = [12, 8, 15, 3, 10], que vaut compteur ?",
      options: [
        "3",
        "1",
        "0",
        "2",
      ],
      answerIndex: 3,
        explanation: "12 et 15 sont strictement superieurs a 10. 10 n est pas superieur a 10. compteur = 2.",
      ),
    ],
  ),
  Level(
    title: "Calculer la somme des elements a indices impairs",
    levelNumber: 33,
    exercise: "Calculer la somme des elements a indices impairs",
    explanation:
        "Un indice est impair s il donne un reste de 1 lors de la division par 2. On somme les elements dont la position est impaire (1, 3, 5...). Cela est symetrique a la somme aux indices pairs.",
    questions: [
      Question(
        question: "Quelle condition sélectionne les cases d\'indice impair ?",
      options: [
        "i mod 2 = 1",
        "i mod 2 = 0",
        "tab[i] mod 2 = 1",
        "i div 2 = 1",
      ],
      answerIndex: 0,
        explanation: "Un indice est impair si son reste par 2 est egal a 1.",
      ),
      Question(
        question: "Avec tab = [5, 8, 2, 7, 4] et n = 5, que vaut la somme aux indices impairs ?",
      options: [
        "15",
        "11",
        "26",
        "5",
      ],
      answerIndex: 1,
        explanation: "Indices impairs : 1, 3, 5. Valeurs : tab[1]=5, tab[3]=2, tab[5]=4. Somme = 5+2+4 = 11.",
      ),
      Question(
        question: "Avec tab = [1, 2, 3, 4], que vaut la somme aux indices impairs ?",
      options: [
        "6",
        "10",
        "4",
        "2",
      ],
      answerIndex: 2,
        explanation: "Indices impairs 1 et 3 : tab[1]=1 et tab[3]=3. Somme = 1+3 = 4.",
      ),
      Question(
        question: "Quelle est la relation entre \"somme indices pairs\" et \"somme indices impairs\" pour un tableau de n éléments ?",
      options: [
        "Elles sont toujours egales",
        "La somme des indices pairs est toujours plus grande",
        "Il n y a pas de lien",
        "Les deux sommees totalisent la somme complete du tableau",
      ],
      answerIndex: 3,
        explanation: "Tout element appartient soit a un indice pair, soit a un indice impair. Les deux sommes s additionnent pour donner la somme totale.",
      ),
      Question(
        question: "Avec un tableau de 1 seul element, quelle somme est non nulle (si tab[1] != 0) ?",
      options: [
        "La somme des indices impairs",
        "La somme des indices pairs",
        "Les deux",
        "Aucune",
      ],
      answerIndex: 0,
        explanation: "tab[1] est a l indice 1, qui est impair. La somme aux indices pairs reste a 0.",
      ),
      Question(
        question: "Que vaut somme après ce code ?\nsomme := 0;\nfor i := 1 to 4 do\n  if i mod 2 = 1 then\n    somme := somme + i;",
      options: [
        "6",
        "4",
        "10",
        "1",
      ],
      answerIndex: 1,
        explanation: "Indices impairs parmi 1,2,3,4 : 1 et 3. On additionne les indices eux-memes : 1+3 = 4.",
      ),
    ],
  ),
  Level(
    title: "Decaler tous les elements vers la gauche",
    levelNumber: 34,
    exercise: "Decaler tous les elements vers la gauche",
    explanation:
        "Decaler vers la gauche signifie que chaque element prend la place de son voisin de gauche. Le premier element est perdu et la derniere case reste non definie. Il faut parcourir de gauche a droite.",
    questions: [
      Question(
        question: "Dans quelle direction faut-il parcourir le tableau pour décaler vers la gauche ?",
      options: [
        "De droite a gauche, de n vers 2",
        "Dans les deux sens",
        "De gauche a droite, de 1 vers n-1",
        "L ordre n a pas d importance",
      ],
      answerIndex: 2,
        explanation: "tab[i] := tab[i+1] ecrit dans la case i en lisant la case i+1. Si on allait de droite a gauche, on lirait des valeurs deja ecrasees.",
      ),
      Question(
        question: "Avec tab = [1, 2, 3, 4], que vaut tab après décalage d\'un cran vers la gauche ?",
      options: [
        "[?, 1, 2, 3]",
        "[1, 2, 3, 4]",
        "[4, 1, 2, 3]",
        "[2, 3, 4, ?]",
      ],
      answerIndex: 3,
        explanation: "tab[1] est perdu, les autres se decalent d un cran vers la gauche. La derniere case reste non definie.",
      ),
      Question(
        question: "Que vaut tab[3] après décalage à gauche de [5, 6, 7, 8] ?",
      options: [
        "8",
        "7",
        "6",
        "5",
      ],
      answerIndex: 0,
        explanation: "tab[3] prend la valeur de l ancien tab[4] = 8.",
      ),
      Question(
        question: "Quel code effectue correctement le décalage vers la gauche ?",
      options: [
        "for i := n downto 2 do\n  tab[i] := tab[i-1];",
        "for i := 1 to n-1 do\n  tab[i] := tab[i+1];",
        "for i := 1 to n do\n  tab[i] := tab[i+1];",
        "for i := 2 to n do\n  tab[i-1] := tab[i+1];",
      ],
      answerIndex: 1,
        explanation: "On va de 1 a n-1. A chaque etape, tab[i] reçoit tab[i+1].",
      ),
      Question(
        question: "Quel élément est perdu lors d\'un décalage vers la gauche ?",
      options: [
        "Le dernier element tab[n]",
        "L element du milieu",
        "Le premier element tab[1]",
        "Aucun element n est perdu",
      ],
      answerIndex: 2,
        explanation: "tab[1] est ecrase par tab[2] sans avoir ete sauvegarde. Il est perdu.",
      ),
      Question(
        question: "Pourquoi la boucle s\'arrête-t-elle à n-1 et non à n ?",
      options: [
        "Car la derniere case ne change pas",
        "C est une convention sans raison",
        "Car la boucle planterait a l indice n",
        "Car tab[n] n a pas de suivant tab[n+1] a copier",
      ],
      answerIndex: 3,
        explanation: "Si i = n, tab[i+1] = tab[n+1] qui est hors limites. La boucle s arrete a n-1.",
      ),
    ],
  ),
  Level(
    title: "Verifier si deux tableaux sont identiques",
    levelNumber: 35,
    exercise: "Verifier si deux tableaux sont identiques",
    explanation:
        "Deux tableaux sont identiques si ils ont la meme taille et les memes valeurs aux memes positions. On compare element par element. Si une seule paire differe, les tableaux ne sont pas identiques.",
    questions: [
      Question(
        question: "Quelle est la première vérification à faire avant de comparer case à case ?",
      options: [
        "Verifier que les deux tableaux ont la meme taille",
        "Verifier que les tableaux sont tries",
        "Calculer la somme des deux tableaux",
        "Aucune verification prealable n est necessaire",
      ],
      answerIndex: 0,
        explanation: "Si les tailles different, les tableaux ne peuvent pas etre identiques. On evite la comparaison case a case inutile.",
      ),
      Question(
        question: "Avec A = [1, 2, 3] et B = [1, 2, 4], que vaut identiques ?",
      options: [
        "true",
        "false",
        "3",
        "4",
      ],
      answerIndex: 1,
        explanation: "Le troisieme element differe : A[3]=3 et B[3]=4. identiques devient false.",
      ),
      Question(
        question: "Avec A = [5, 5, 5] et B = [5, 5, 5], que vaut identiques ?",
      options: [
        "false",
        "5",
        "true",
        "0",
      ],
      answerIndex: 2,
        explanation: "Tous les elements sont egaux deux a deux. Aucune difference detectee.",
      ),
      Question(
        question: "Pourquoi commence-t-on avec identiques := true ?",
      options: [
        "Car true est la valeur par defaut en Pascal",
        "Pour accelerer la boucle",
        "C est une convention sans raison logique",
        "Car on suppose les tableaux identiques jusqu a preuve du contraire",
      ],
      answerIndex: 3,
        explanation: "On part de l hypothese positive. La boucle va infirmer si elle trouve une difference.",
      ),
      Question(
        question: "Combien de différences doit-on trouver pour conclure que les tableaux ne sont pas identiques ?",
      options: [
        "Une seule suffit",
        "Au moins la moitie des cases",
        "Toutes les cases doivent differer",
        "Plus de deux",
      ],
      answerIndex: 0,
        explanation: "Des la premiere difference trouvee, on peut conclure que les tableaux ne sont pas identiques.",
      ),
      Question(
        question: "Que vaut identiques si A = [1, 2] et B = [1, 2, 3] ?",
      options: [
        "true, car les deux premiers elements sont egaux",
        "false, car les tailles sont differentes",
        "Erreur d execution",
        "Indetermine",
      ],
      answerIndex: 1,
        explanation: "Des qu on detecte que les tailles different, on conclut que les tableaux ne sont pas identiques.",
      ),
    ],
  ),
  Level(
    title: "Calculer la somme des carres des elements",
    levelNumber: 36,
    exercise: "Calculer la somme des carres des elements",
    explanation:
        "La somme des carres consiste a elever chaque element au carre puis a les additionner. En Pascal, on peut ecrire tab[i] * tab[i] ou utiliser la fonction sqr(tab[i]).",
    questions: [
      Question(
        question: "Comment calcule-t-on le carré d\'un nombre x en Pascal ?",
      options: [
        "x ^ 2",
        "x ** 2",
        "x * x ou sqr(x)",
        "power(x, 2)",
      ],
      answerIndex: 2,
        explanation: "En Pascal, on utilise x * x ou la fonction standard sqr(x). L operateur ^ n existe pas.",
      ),
      Question(
        question: "Avec tab = [2, 3, 4], que vaut la somme des carrés ?",
      options: [
        "9",
        "24",
        "14",
        "29",
      ],
      answerIndex: 3,
        explanation: "2²+3²+4² = 4+9+16 = 29.",
      ),
      Question(
        question: "Pourquoi la somme des carrés est-elle différente du carré de la somme ?",
      options: [
        "Car (a+b)² = a² + 2ab + b², pas a² + b²",
        "Elles sont toujours differentes par convention",
        "Car Pascal calcule differemment",
        "Il n y a pas de difference",
      ],
      answerIndex: 0,
        explanation: "(2+3)² = 25 mais 2²+3² = 4+9 = 13. Ce sont deux calculs tres differents.",
      ),
      Question(
        question: "Que vaut somme après ce code ?\nsomme := 0;\nfor i := 1 to 3 do\n  somme := somme + i * i;",
      options: [
        "6",
        "14",
        "9",
        "36",
      ],
      answerIndex: 1,
        explanation: "1²+2²+3² = 1+4+9 = 14.",
      ),
      Question(
        question: "Que vaut la somme des carrés si tous les éléments sont nuls ?",
      options: [
        "1",
        "n",
        "0",
        "Indetermine",
      ],
      answerIndex: 2,
        explanation: "0² = 0. La somme de n zeros est 0.",
      ),
      Question(
        question: "Quel type de variable peut être nécessaire pour stocker la somme des carrés d\'un grand tableau ?",
      options: [
        "Char",
        "Boolean",
        "Integer suffit toujours",
        "LongInt ou Int64 si les valeurs sont grandes",
      ],
      answerIndex: 3,
        explanation: "Les carres peuvent etre tres grands. La somme de n carres peut depasser la limite d un Integer.",
      ),
    ],
  ),
  Level(
    title: "Compter les valeurs multiples de 3",
    levelNumber: 37,
    exercise: "Compter les valeurs multiples de 3",
    explanation:
        "Un nombre est multiple de 3 si le reste de sa division par 3 est zero. On utilise l operateur mod : tab[i] mod 3 = 0. C est la meme logique que pour les nombres pairs mais avec le diviseur 3.",
    questions: [
      Question(
        question: "Quelle condition teste si un nombre est multiple de 3 ?",
      options: [
        "tab[i] mod 3 = 0",
        "tab[i] mod 3 = 1",
        "tab[i] div 3 = 0",
        "tab[i] / 3 = 0",
      ],
      answerIndex: 0,
        explanation: "Un multiple de 3 se divise exactement par 3. Le reste est donc 0.",
      ),
      Question(
        question: "Avec tab = [3, 5, 9, 12, 8], combien de multiples de 3 ?",
      options: [
        "2",
        "3",
        "4",
        "1",
      ],
      answerIndex: 1,
        explanation: "3, 9 et 12 sont multiples de 3. Il y en a 3.",
      ),
      Question(
        question: "Avec tab = [2, 4, 6, 9] et n = 4, que vaut compteur ?",
      options: [
        "1",
        "3",
        "2",
        "4",
      ],
      answerIndex: 2,
        explanation: "6 et 9 sont multiples de 3. 2 et 4 ne le sont pas. compteur = 2.",
      ),
      Question(
        question: "Parmi [6, 9, 12, 15], lesquels ne sont PAS multiples de 3 ?",
      options: [
        "6 et 12",
        "9 et 15",
        "12 seulement",
        "Aucun, tous sont multiples de 3",
      ],
      answerIndex: 3,
        explanation: "6=3*2, 9=3*3, 12=3*4, 15=3*5. Tous sont bien multiples de 3.",
      ),
      Question(
        question: "Cet algorithme peut-il s\'adapter pour compter les multiples de 5 ? Comment ?",
      options: [
        "Oui, en remplaçant mod 3 par mod 5",
        "Non, il faut un algorithme different",
        "Oui, en remplaçant mod 3 par div 5",
        "Oui, en ajoutant 5 a la condition",
      ],
      answerIndex: 0,
        explanation: "La structure est identique. Seul le diviseur change dans la condition mod.",
      ),
      Question(
        question: "Avec tab = [1, 2, 3, 4, 5] et n = 5, que vaut compteur ?",
      options: [
        "2",
        "1",
        "0",
        "3",
      ],
      answerIndex: 1,
        explanation: "Seul 3 est multiple de 3 parmi [1,2,3,4,5]. compteur = 1.",
      ),
    ],
  ),
  Level(
    title: "Calculer la moyenne des valeurs positives",
    levelNumber: 38,
    exercise: "Calculer la moyenne des valeurs positives",
    explanation:
        "Pour calculer la moyenne uniquement des valeurs positives, on accumule leur somme et leur nombre simultanement pendant le parcours. On divise ensuite la somme par le compteur (en verifiant qu il est non nul).",
    questions: [
      Question(
        question: "Pourquoi faut-il un compteur en plus de la somme pour calculer la moyenne des positifs ?",
      options: [
        "Car la somme est suffisante",
        "Car on divise par n dans tous les cas",
        "Car le nombre de positifs est inconnu a l avance et different de n",
        "Pour afficher les positifs",
      ],
      answerIndex: 2,
        explanation: "On ne peut pas diviser par n car certains elements ne sont pas positifs. On divise par le nombre reel de positifs.",
      ),
      Question(
        question: "Avec tab = [3, -2, 5, 0, 4], quelle est la moyenne des valeurs positives ?",
      options: [
        "2.0",
        "6.0",
        "12.0",
        "4.0",
      ],
      answerIndex: 3,
        explanation: "Les positifs sont 3, 5 et 4. Somme = 12, compteur = 3. Moyenne = 12 / 3 = 4.",
      ),
      Question(
        question: "Que doit-on faire avant de diviser somme par compteur ?",
      options: [
        "Verifier que compteur > 0 pour eviter une division par zero",
        "Verifier que somme > 0",
        "Trier le tableau",
        "Rien de special",
      ],
      answerIndex: 0,
        explanation: "Si le tableau ne contient aucun positif, compteur = 0 et la division causerait une erreur.",
      ),
      Question(
        question: "Avec tab = [-1, 4, 6] et n = 3, que vaut la moyenne des positifs ?",
      options: [
        "4.0",
        "5.0",
        "6.0",
        "3.0",
      ],
      answerIndex: 1,
        explanation: "Les positifs sont 4 et 6. Somme = 10, compteur = 2. Moyenne = 10 / 2 = 5.",
      ),
      Question(
        question: "Que vaut la moyenne si le tableau ne contient aucun positif ?",
      options: [
        "0",
        "La moyenne de tout le tableau",
        "Indetermine, on ne calcule pas (cas a traiter separement)",
        "1",
      ],
      answerIndex: 2,
        explanation: "On ne peut pas diviser par 0. Il faut tester si compteur > 0 avant de calculer la moyenne.",
      ),
      Question(
        question: "Quel type de variable est necessaire pour stocker la moyenne des positifs ?",
      options: [
        "Integer",
        "Boolean",
        "String",
        "Real",
      ],
      answerIndex: 3,
        explanation: "La division de deux entiers peut donner un resultat decimal. Il faut une variable Real.",
      ),
    ],
  ),
  Level(
    title: "Trouver le plus petit element et sa position",
    levelNumber: 39,
    exercise: "Trouver le plus petit element et sa position",
    explanation:
        "Trouver la position du minimum est une extension de l algorithme du minimum. On maintient deux variables : min pour la valeur et pos pour l indice. Chaque fois qu on met a jour min, on met aussi a jour pos.",
    questions: [
      Question(
        question: "Quelles sont les deux variables à maintenir pour trouver le minimum et sa position ?",
      options: [
        "min pour la valeur et pos pour l indice",
        "min et max",
        "pos et compteur",
        "min et somme",
      ],
      answerIndex: 0,
        explanation: "On a besoin de savoir QUELLE est la plus petite valeur (min) et OU elle se trouve (pos).",
      ),
      Question(
        question: "Avec tab = [5, 8, 2, 9, 1], que valent min et pos à la fin ?",
      options: [
        "min = 2, pos = 3",
        "min = 1, pos = 5",
        "min = 1, pos = 4",
        "min = 5, pos = 1",
      ],
      answerIndex: 1,
        explanation: "La valeur la plus petite est 1 et elle se trouve a l indice 5.",
      ),
      Question(
        question: "Avec tab = [7, 3, 5, 2], que vaut pos après l\'algorithme ?",
      options: [
        "2",
        "3",
        "4",
        "1",
      ],
      answerIndex: 2,
        explanation: "Le minimum est 2 a l indice 4. pos = 4.",
      ),
      Question(
        question: "Que se passe-t-il pour pos si plusieurs éléments sont égaux au minimum ?",
      options: [
        "pos garde le dernier indice",
        "pos prend la valeur 0",
        "Une erreur se produit",
        "pos garde l indice de la premiere occurrence",
      ],
      answerIndex: 3,
        explanation: "Avec la condition stricte tab[i] < min, on ne change pas pos pour les egalites. La premiere occurrence est conservee.",
      ),
      Question(
        question: "Quelle initialisation est correcte pour min et pos ?",
      options: [
        "min := tab[1]; pos := 1;",
        "min := 0; pos := 0;",
        "min := 9999; pos := 0;",
        "min := tab[n]; pos := n;",
      ],
      answerIndex: 0,
        explanation: "On commence avec le premier element comme minimum provisoire, a l indice 1.",
      ),
      Question(
        question: "Quelle est l\'utilité de connaître pos (la position du minimum) ?",
      options: [
        "C est purement decoratif",
        "Pour pouvoir localiser, remplacer ou supprimer cet element",
        "Pour calculer la moyenne",
        "Pour verifier si le tableau est trie",
      ],
      answerIndex: 1,
        explanation: "Savoir ou se trouve le minimum permet de le modifier, de l afficher avec son contexte, ou de le supprimer.",
      ),
    ],
  ),
  Level(
    title: "Somme des elements aux positions paires et impaires",
    levelNumber: 40,
    exercise: "Somme des elements aux positions paires et impaires",
    explanation:
        "On peut calculer simultanement la somme des elements aux indices pairs et celle aux indices impairs en une seule boucle. On utilise une condition if...else pour separer les deux cas selon la parite de i.",
    questions: [
      Question(
        question: "Comment séparer les indices pairs et impairs dans une seule boucle ?",
      options: [
        "Deux boucles separees sont obligatoires",
        "On ne peut pas faire les deux en meme temps",
        "for i := 1 to n do\n  if i mod 2 = 0 then\n    sommePaire := sommePaire + tab[i]\n  else\n    sommeImpaire := sommeImpaire + tab[i];",
        "En utilisant while a la place de for",
      ],
      answerIndex: 2,
        explanation: "Un if...else dans la boucle redirige chaque element vers la bonne somme selon la parite de son indice.",
      ),
      Question(
        question: "Avec tab = [5, 8, 2, 7, 4], que valent sommePaire et sommeImpaire ?",
      options: [
        "Paire=11, Impaire=15",
        "Paire=26, Impaire=0",
        "Paire=0, Impaire=26",
        "Paire=15, Impaire=11",
      ],
      answerIndex: 3,
        explanation: "Indices pairs 2 et 4 : 8+7=15. Indices impairs 1,3,5 : 5+2+4=11.",
      ),
      Question(
        question: "Quelle est la relation entre sommePaire, sommeImpaire et la somme totale ?",
      options: [
        "sommePaire + sommeImpaire = somme totale",
        "Elles n ont aucun lien",
        "sommePaire = sommeImpaire toujours",
        "sommePaire * sommeImpaire = somme totale",
      ],
      answerIndex: 0,
        explanation: "Tout indice est soit pair soit impair. Les deux sommes couvrent tous les elements sans doublon.",
      ),
      Question(
        question: "Avec tab = [1, 2, 3, 4, 5, 6], quelle est la valeur de sommePaire ?",
      options: [
        "9",
        "12",
        "21",
        "6",
      ],
      answerIndex: 1,
        explanation: "Indices pairs 2,4,6 : tab[2]+tab[4]+tab[6] = 2+4+6 = 12.",
      ),
      Question(
        question: "Si le tableau a un seul élément (n=1), quelle variable contient sa valeur ?",
      options: [
        "sommePaire, car 1 est un numero",
        "Les deux",
        "sommeImpaire, car l indice 1 est impair",
        "Aucune, une erreur se produit",
      ],
      answerIndex: 2,
        explanation: "1 mod 2 = 1, donc l indice 1 est impair. La valeur va dans sommeImpaire.",
      ),
      Question(
        question: "Quel est l\'intérêt de calculer séparément les deux sommes ?",
      options: [
        "Trier le tableau",
        "Trouver le maximum",
        "Il n y a aucun interet pratique",
        "Analyser si les elements aux positions paires et impaires ont des distributions differentes",
      ],
      answerIndex: 3,
        explanation: "Cette separation peut etre utile pour detecter des patterns dans les donnees selon leur position.",
      ),
    ],
  ),
];
