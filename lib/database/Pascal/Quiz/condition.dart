import "package:learning/database/models/Level.dart";
import "package:learning/database/models/Question.dart";

final List<Level> conditionPlist = [
  Level(
    title: "Dire si un nombre est positif ou negatif",
    levelNumber: 1,
    exercise: "Dire si un nombre est positif ou negatif",
    explanation:
        "Ce niveau apprend a utiliser une condition simple en Pascal pour reconnaitre le signe d un nombre. L eleve comprend qu un programme peut choisir une reponse selon la valeur lue.",
    questions: [
      Question(
        question: "Quelle instruction Pascal permet de tester si un nombre est positif ?",
      options: [
        "if nombre > 0 then writeln(\"Positif\");",
        "if nombre >= 0 then writeln(\"Positif\");",
        "if nombre = 0 then writeln(\"Positif\");",
        "if nombre < 0 then writeln(\"Positif\");",
      ],
      answerIndex: 0,
        explanation: "Un nombre positif est strictement superieur a zero.",
      ),
      Question(
        question: "Que faut-il placer avant le bloc \"begin ... end\" d une condition ?",
      options: [
        "Le mot-clé \"while\"",
        "Le mot-clé \"if\" suivi de la condition",
        "Le mot-clé \"repeat\"",
        "Le mot-clé \"case\"",
      ],
      answerIndex: 1,
        explanation: "En Pascal, une condition commence par \"if condition then\".",
      ),
      Question(
        question: "Comment ecrire en Pascal le test \"si nombre est negatif alors afficher Negatif\" ?",
      options: [
        "if nombre <= 0 then writeln(\"Negatif\");",
        "if nombre > 0 then writeln(\"Negatif\");",
        "if nombre < 0 then writeln(\"Negatif\");",
        "if nombre = 0 then writeln(\"Negatif\");",
      ],
      answerIndex: 2,
        explanation: "La comparaison \"<\" permet de tester si un nombre est strictement negatif.",
      ),
      Question(
        question: "Que se passe-t-il si on ecrit \"if nombre > 0 then writeln(\"Positif\") else writeln(\"Negatif\");\" ?",
      options: [
        "Affiche toujours \"Positif\"",
        "Affiche toujours \"Negatif\"",
        "Provoque une erreur de syntaxe",
        "Affiche \"Positif\" si nombre > 0, sinon \"Negatif\"",
      ],
      answerIndex: 3,
        explanation: "La structure if..then..else permet de choisir entre deux cas.",
      ),
      Question(
        question: "Quelle est la bonne syntaxe pour un \"if\" avec deux instructions dans le \"then\" ?",
      options: [
        "if condition then begin writeln(\"A\"); writeln(\"B\"); end;",
        "if condition then writeln(\"A\"); writeln(\"B\");",
        "if condition then begin writeln(\"A\"); writeln(\"B\"); end else ...",
        "if condition then (writeln(\"A\"); writeln(\"B\");)",
      ],
      answerIndex: 0,
        explanation: "Pour plusieurs instructions, on utilise un bloc begin..end.",
      ),
      Question(
        question: "Quelle est la sortie si nombre = 0 dans ce programme : if nombre > 0 then writeln(\"Positif\") else writeln(\"Negatif ou nul\"); ?",
      options: [
        "\"Positif\"",
        "\"Negatif ou nul\"",
        "Aucun affichage",
        "Erreur de compilation",
      ],
      answerIndex: 1,
        explanation: "Zero n\'est pas > 0, donc on execute la partie else.",
      ),
    ],
  ),
  Level(
    title: "Dire si un nombre est pair ou impair",
    levelNumber: 2,
    exercise: "Dire si un nombre est pair ou impair",
    explanation:
        "Ce niveau travaille un test classique base sur le reste de la division par 2 en Pascal. Il aide a comprendre le role d une condition simple.",
    questions: [
      Question(
        question: "En Pascal, comment tester si un nombre est pair ?",
      options: [
        "if nombre div 2 = 0 then writeln(\"Pair\");",
        "if nombre / 2 = 0 then writeln(\"Pair\");",
        "if nombre mod 2 = 0 then writeln(\"Pair\");",
        "if nombre * 2 = 0 then writeln(\"Pair\");",
      ],
      answerIndex: 2,
        explanation: "L\'operateur \"mod\" donne le reste de la division. Pair signifie reste 0.",
      ),
      Question(
        question: "Que signifie \"mod\" en Pascal ?",
      options: [
        "La division entiere",
        "La division reelle",
        "Le produit",
        "Le reste de la division entiere",
      ],
      answerIndex: 3,
        explanation: "\"mod\" est l\'operateur modulo qui renvoie le reste de la division entiere.",
      ),
      Question(
        question: "Quel est le resultat de l\'expression \"7 mod 2\" ?",
      options: [
        "1",
        "0",
        "2",
        "3",
      ],
      answerIndex: 0,
        explanation: "7 divise par 2 donne 3 reste 1.",
      ),
      Question(
        question: "Comment ecrire en Pascal \"si nombre est impair alors afficher Impair\" ?",
      options: [
        "if nombre mod 2 = 0 then writeln(\"Impair\");",
        "if nombre mod 2 = 1 then writeln(\"Impair\");",
        "if nombre div 2 = 1 then writeln(\"Impair\");",
        "if nombre / 2 = 1 then writeln(\"Impair\");",
      ],
      answerIndex: 1,
        explanation: "Un nombre impair donne un reste de 1 quand on le divise par 2.",
      ),
      Question(
        question: "Quelle structure permet de traiter les deux cas pair et impair ?",
      options: [
        "repeat ... until ...",
        "for ... do ...",
        "if ... then ... else ...",
        "case ... of ...",
      ],
      answerIndex: 2,
        explanation: "Le \"if..then..else\" est adapte pour deux cas mutuellement exclusifs.",
      ),
      Question(
        question: "Que fait le programme suivant : if nombre mod 2 = 0 then writeln(\"A\") else writeln(\"B\"); pour nombre = 4 ?",
      options: [
        "Affiche \"B\"",
        "Affiche \"A\" puis \"B\"",
        "Ne fait rien",
        "Affiche \"A\"",
      ],
      answerIndex: 3,
        explanation: "4 mod 2 = 0, donc la condition est vraie, on affiche \"A\".",
      ),
    ],
  ),
  Level(
    title: "Trouver le plus grand de deux nombres",
    levelNumber: 3,
    exercise: "Trouver le plus grand de deux nombres",
    explanation:
        "Ce niveau apprend a comparer deux valeurs pour garder la plus grande. Il renforce la logique du test puis du choix.",
    questions: [
      Question(
        question: "En Pascal, comment trouver le maximum de deux nombres a et b ?",
      options: [
        "if a > b then max := a else max := b;",
        "if a < b then max := a else max := b;",
        "max := a + b;",
        "max := a - b;",
      ],
      answerIndex: 0,
        explanation: "On compare a et b, si a est plus grand on le prend, sinon b.",
      ),
      Question(
        question: "Quelle instruction permet d affecter une valeur a une variable ?",
      options: [
        "=",
        ":=",
        "==",
        "<-",
      ],
      answerIndex: 1,
        explanation: "En Pascal, l\'affectation utilise \":=\".",
      ),
      Question(
        question: "Comment afficher le resultat du maximum ?",
      options: [
        "write(\"Le plus grand est \", max);",
        "writeln(\"Le plus grand est \" + max);",
        "writeln(\"Le plus grand est \", max);",
        "write(\"Le plus grand est \" + max);",
      ],
      answerIndex: 2,
        explanation: "On utilise writeln avec une virgule pour separer texte et variable.",
      ),
      Question(
        question: "Quelle est la condition correcte pour savoir si a est superieur a b ?",
      options: [
        "a < b",
        "a = b",
        "a >= b",
        "a > b",
      ],
      answerIndex: 3,
        explanation: "Le symbole \">\" signifie strictement superieur.",
      ),
      Question(
        question: "Que fait le code : if a > b then max := a else max := b; ?",
      options: [
        "Max prend la plus grande valeur",
        "Max prend la plus petite valeur",
        "Max prend toujours a",
        "Max prend toujours b",
      ],
      answerIndex: 0,
        explanation: "Si a > b, max = a, sinon max = b.",
      ),
      Question(
        question: "Quelle variable faut-il declarer pour stocker le resultat ?",
      options: [
        "var max: Real;",
        "var max: Integer;",
        "var max: String;",
        "max: Integer;",
      ],
      answerIndex: 1,
        explanation: "La declaration complete en Pascal est \"var max: Integer;\"",
      ),
    ],
  ),
  Level(
    title: "Trouver le plus petit de deux nombres",
    levelNumber: 4,
    exercise: "Trouver le plus petit de deux nombres",
    explanation:
        "Ce niveau reprend la comparaison de deux valeurs mais pour choisir la plus petite. L eleve comprend que la structure reste proche.",
    questions: [
      Question(
        question: "Comment trouver le minimum de deux nombres a et b en Pascal ?",
      options: [
        "if a > b then min := a else min := b;",
        "min := a + b;",
        "if a < b then min := a else min := b;",
        "min := a - b;",
      ],
      answerIndex: 2,
        explanation: "Si a est plus petit, on le prend, sinon on prend b.",
      ),
      Question(
        question: "Quelle condition utilise-t-on pour tester si a est plus petit que b ?",
      options: [
        "a > b",
        "a = b",
        "a <= b",
        "a < b",
      ],
      answerIndex: 3,
        explanation: "Le symbole \"<\" signifie strictement inferieur.",
      ),
      Question(
        question: "Que se passe-t-il si a = b dans l instruction \"if a < b then min := a else min := b;\" ?",
      options: [
        "min := b",
        "min := a",
        "Erreur de compilation",
        "Le programme se bloque",
      ],
      answerIndex: 0,
        explanation: "Si a = b, la condition est fausse, on execute le else : min := b.",
      ),
      Question(
        question: "Comment afficher le resultat du minimum ?",
      options: [
        "write(\"Le plus petit est \", min);",
        "writeln(\"Le plus petit est \", min);",
        "writeln(\"Le plus petit est \" + min);",
        "write(\"Le plus petit est \" + min);",
      ],
      answerIndex: 1,
        explanation: "writeln est plus courant pour un message suivi d\'un retour a la ligne.",
      ),
      Question(
        question: "Quel type de variable utiliser pour min si a et b sont des entiers ?",
      options: [
        "Real",
        "String",
        "Integer",
        "Boolean",
      ],
      answerIndex: 2,
        explanation: "Pour des entiers, on utilise le type Integer.",
      ),
      Question(
        question: "Que fait le programme suivant : if a < b then min := b else min := a; ?",
      options: [
        "Donne le minimum",
        "Donne toujours a",
        "Donne toujours b",
        "Donne le maximum",
      ],
      answerIndex: 3,
        explanation: "Si a < b, on prend b (le plus grand), sinon on prend a (qui est alors le plus grand).",
      ),
    ],
  ),
  Level(
    title: "Dire si une personne est majeure",
    levelNumber: 5,
    exercise: "Dire si une personne est majeure",
    explanation:
        "Ce niveau apprend a prendre une decision grace a une limite d age. Il montre le lien entre une valeur et une regle simple.",
    questions: [
      Question(
        question: "En Pascal, quel test permet de dire qu une personne est majeure (age >= 18) ?",
      options: [
        "if age >= 18 then writeln(\"Majeur\");",
        "if age > 18 then writeln(\"Majeur\");",
        "if age = 18 then writeln(\"Majeur\");",
        "if age <= 18 then writeln(\"Majeur\");",
      ],
      answerIndex: 0,
        explanation: "La majorite est atteinte a partir de 18 ans inclus.",
      ),
      Question(
        question: "Comment ecrire le test \"age est inferieur a 18\" ?",
      options: [
        "if age <= 18 then ...",
        "if age < 18 then ...",
        "if age > 18 then ...",
        "if age = 18 then ...",
      ],
      answerIndex: 1,
        explanation: "Le symbole \"<\" signifie strictement inferieur.",
      ),
      Question(
        question: "Quelle structure permet d afficher \"Majeur\" ou \"Mineur\" ?",
      options: [
        "if age >= 18 then writeln(\"Mineur\") else writeln(\"Majeur\");",
        "if age < 18 then writeln(\"Majeur\") else writeln(\"Mineur\");",
        "if age >= 18 then writeln(\"Majeur\") else writeln(\"Mineur\");",
        "if age = 18 then writeln(\"Majeur\") else writeln(\"Mineur\");",
      ],
      answerIndex: 2,
        explanation: "On utilise if..then..else pour les deux cas.",
      ),
      Question(
        question: "Que faut-il placer apres le \"then\" si on veut executer plusieurs instructions ?",
      options: [
        "Un point-virgule",
        "Un autre then",
        "Rien de special",
        "Un bloc begin..end",
      ],
      answerIndex: 3,
        explanation: "Pour plusieurs instructions, on utilise begin ... end.",
      ),
      Question(
        question: "Quel est le resultat pour age = 18 avec le test \"if age > 18 then writeln(\"Majeur\") else writeln(\"Mineur\");\" ?",
      options: [
        "\"Mineur\"",
        "\"Majeur\"",
        "Aucun affichage",
        "Erreur",
      ],
      answerIndex: 0,
        explanation: "18 n\'est pas strictement superieur a 18, donc on va dans le else.",
      ),
      Question(
        question: "Quelle est la bonne facon de comparer une variable avec une constante ?",
      options: [
        "age => 18",
        "age >= 18",
        "age >= 18;",
        "age => 18;",
      ],
      answerIndex: 1,
        explanation: "En Pascal, les operateurs de comparaison sont >=, <=, =, <>, >, <.",
      ),
    ],
  ),
  Level(
    title: "Verifier si un nombre est egal a 0",
    levelNumber: 6,
    exercise: "Verifier si un nombre est egal a 0",
    explanation:
        "Ce niveau travaille le test d egalite dans sa forme la plus simple. Il aide a distinguer un cas particulier.",
    questions: [
      Question(
        question: "En Pascal, comment tester si un nombre est egal a 0 ?",
      options: [
        "if nombre == 0 then ...",
        "if nombre := 0 then ...",
        "if nombre = 0 then ...",
        "if nombre = 0; then ...",
      ],
      answerIndex: 2,
        explanation: "L\'operateur d\'egalite en Pascal est \"=\".",
      ),
      Question(
        question: "Quelle est l instruction d affectation pour mettre une variable a 0 ?",
      options: [
        "nombre = 0;",
        "nombre == 0;",
        "nombre <- 0;",
        "nombre := 0;",
      ],
      answerIndex: 3,
        explanation: "L\'affectation utilise \":=\".",
      ),
      Question(
        question: "Que fait le code : if nombre = 0 then writeln(\"Nul\") else writeln(\"Non nul\"); ?",
      options: [
        "Affiche \"Nul\" si nombre est 0, sinon \"Non nul\"",
        "Affiche toujours \"Nul\"",
        "Affiche toujours \"Non nul\"",
        "Provoque une erreur",
      ],
      answerIndex: 0,
        explanation: "La condition est verifiee, puis le message adequat est affiche.",
      ),
      Question(
        question: "Quel operateur permet de tester si deux valeurs sont differentes en Pascal ?",
      options: [
        "!=",
        "<>",
        "not =",
        "><",
      ],
      answerIndex: 1,
        explanation: "L\'operateur \"<>\" signifie different de.",
      ),
      Question(
        question: "Comment ecrire \"si nombre n est pas egal a 0\" ?",
      options: [
        "if nombre != 0 then ...",
        "if not (nombre = 0) then ...",
        "if nombre <> 0 then ...",
        "if nombre =/ 0 then ...",
      ],
      answerIndex: 2,
        explanation: "Les deux premieres formes existent ; \"<>\" est la forme standard.",
      ),
      Question(
        question: "Que se passe-t-il si on ecrit \"if nombre = 0 then\" sans point-virgule avant le then ?",
      options: [
        "Erreur de compilation",
        "Le then est ignore",
        "Il faut un point-virgule apres la condition",
        "C\'est correct",
      ],
      answerIndex: 3,
        explanation: "En Pascal, on n\'ecrit pas de point-virgule avant then.",
      ),
    ],
  ),
  Level(
    title: "Verifier si un nombre est superieur a 100",
    levelNumber: 7,
    exercise: "Verifier si un nombre est superieur a 100",
    explanation:
        "Ce niveau apprend a comparer une valeur a un seuil numerique. Il montre comment une condition repose sur une borne.",
    questions: [
      Question(
        question: "En Pascal, comment tester si un nombre est superieur a 100 ?",
      options: [
        "if nombre > 100 then ...",
        "if nombre >= 100 then ...",
        "if nombre < 100 then ...",
        "if nombre = 100 then ...",
      ],
      answerIndex: 0,
        explanation: "Le symbole \">\" signifie strictement superieur.",
      ),
      Question(
        question: "Quel message afficher si le nombre est superieur a 100 ?",
      options: [
        "write(\"Superieur a 100\");",
        "writeln(\"Superieur a 100\");",
        "writeln(\"Superieur a 100\")",
        "write(\"Superieur a 100\")",
      ],
      answerIndex: 1,
        explanation: "writeln est recommande pour un message sur une ligne.",
      ),
      Question(
        question: "Comment faire pour afficher \"Inferieur ou egal a 100\" dans le cas contraire ?",
      options: [
        "if nombre > 100 then writeln(\"Inferieur\") else writeln(\"Superieur\");",
        "if nombre > 100 then writeln(\"Superieur\"); else writeln(\"Inferieur ou egal\");",
        "if nombre > 100 then writeln(\"Superieur\") else writeln(\"Inferieur ou egal\");",
        "if nombre > 100 then writeln(\"Superieur\"); else writeln(\"Inferieur ou egal\");",
      ],
      answerIndex: 2,
        explanation: "On utilise else pour le cas complementaire.",
      ),
      Question(
        question: "Quelle est la condition pour tester si un nombre n est pas superieur a 100 ?",
      options: [
        "if nombre < 100 then ...",
        "if nombre = 100 then ...",
        "if nombre <> 100 then ...",
        "if nombre <= 100 then ...",
      ],
      answerIndex: 3,
        explanation: "<= signifie \"inferieur ou egal\".",
      ),
      Question(
        question: "Que vaut l expression \"100 > 100\" ?",
      options: [
        "Faux",
        "Vrai",
        "Erreur",
        "Indefini",
      ],
      answerIndex: 0,
        explanation: "100 n\'est pas strictement superieur a 100.",
      ),
      Question(
        question: "Quel type de variable utiliser pour un nombre comme 150 ?",
      options: [
        "String",
        "Integer",
        "Boolean",
        "Char",
      ],
      answerIndex: 1,
        explanation: "Integer est adapte pour les nombres entiers.",
      ),
    ],
  ),
  Level(
    title: "Verifier si un mot est bonjour",
    levelNumber: 8,
    exercise: "Verifier si un mot est bonjour",
    explanation:
        "Ce niveau montre qu une condition peut aussi comparer du texte et pas seulement des nombres. Il renforce la notion d egalite.",
    questions: [
      Question(
        question: "En Pascal, comment comparer deux chaines de caracteres ?",
      options: [
        "if mot == \"bonjour\" then ...",
        "if mot := \"bonjour\" then ...",
        "if mot = \"bonjour\" then ...",
        "if mot eq \"bonjour\" then ...",
      ],
      answerIndex: 2,
        explanation: "L\'operateur \"=\" fonctionne aussi pour les chaines.",
      ),
      Question(
        question: "Quelle instruction lit un mot saisi par l utilisateur ?",
      options: [
        "writeln(mot);",
        "read(mot);",
        "mot := readln;",
        "readln(mot);",
      ],
      answerIndex: 3,
        explanation: "readln lit une ligne et la stocke dans la variable.",
      ),
      Question(
        question: "Comment declarer une variable \"mot\" de type chaine ?",
      options: [
        "var mot: String;",
        "var mot: string;",
        "mot: String;",
        "String mot;",
      ],
      answerIndex: 0,
        explanation: "La declaration complete est \"var mot: String;\"",
      ),
      Question(
        question: "Que fait le code : if mot = \"bonjour\" then writeln(\"Salut\") else writeln(\"Inconnu\"); ?",
      options: [
        "Affiche toujours \"Salut\"",
        "Affiche \"Salut\" si mot vaut \"bonjour\", sinon \"Inconnu\"",
        "Affiche toujours \"Inconnu\"",
        "Provoque une erreur de type",
      ],
      answerIndex: 1,
        explanation: "On compare le contenu de mot avec le texte litteral.",
      ),
      Question(
        question: "Peut-on comparer des chaines avec des accents en Pascal ?",
      options: [
        "Non, ce n est pas possible",
        "Oui, toujours sans probleme",
        "Oui, mais attention a l encodage",
        "Non, Pascal ne gere que les nombres",
      ],
      answerIndex: 2,
        explanation: "En principe oui, mais cela depend de l\'encodage du compilateur.",
      ),
      Question(
        question: "Quelle est la sortie si mot = \"Bonjour\" (avec B majuscule) et on teste mot = \"bonjour\" ?",
      options: [
        "Vrai (la casse est ignoree)",
        "Erreur de compilation",
        "Le programme plante",
        "Faux (les chaines sont sensibles a la casse)",
      ],
      answerIndex: 3,
        explanation: "En Pascal, les comparaisons sont sensibles a la casse.",
      ),
    ],
  ),
  Level(
    title: "Verifier si une annee est bissextile",
    levelNumber: 9,
    exercise: "Verifier si une annee est bissextile",
    explanation:
        "Ce niveau introduit une condition un peu plus riche autour des dates. L eleve comprend qu un test peut suivre une regle precise.",
    questions: [
      Question(
        question: "En Pascal, une annee est bissextile si divisible par 4 mais pas par 100, sauf si divisible par 400. Quelle expression correspond ?",
      options: [
        "if (annee mod 4 = 0) and ((annee mod 100 <> 0) or (annee mod 400 = 0)) then ...",
        "if (annee mod 4 = 0) and (annee mod 100 = 0) and (annee mod 400 = 0) then ...",
        "if (annee mod 4 = 0) or (annee mod 400 = 0) then ...",
        "if (annee mod 4 = 0) and (annee mod 100 <> 0) then ...",
      ],
      answerIndex: 0,
        explanation: "La regle complete combine et et ou.",
      ),
      Question(
        question: "Quel operateur logique utilise-t-on pour \"et\" ?",
      options: [
        "or",
        "and",
        "not",
        "xor",
      ],
      answerIndex: 1,
        explanation: "En Pascal, \"and\" represente le ET logique.",
      ),
      Question(
        question: "Que signifie \"annee mod 4 = 0\" ?",
      options: [
        "L annee est paire",
        "L annee est impaire",
        "L annee est divisible par 4",
        "L annee est multiple de 100",
      ],
      answerIndex: 2,
        explanation: "Le reste de la division par 4 est nul, donc divisible par 4.",
      ),
      Question(
        question: "Quelle est la sortie pour annee = 1900 (non bissextile) avec la regle complete ?",
      options: [
        "Vrai (bissextile)",
        "Erreur",
        "Indetermine",
        "Faux (non bissextile)",
      ],
      answerIndex: 3,
        explanation: "1900 est divisible par 100 mais pas par 400, donc non bissextile.",
      ),
      Question(
        question: "Quelle condition faut-il ecrire pour tester \"annee divisible par 400\" ?",
      options: [
        "annee mod 400 = 0",
        "annee / 400 = 0",
        "annee div 400 = 0",
        "annee % 400 = 0",
      ],
      answerIndex: 0,
        explanation: "On utilise mod pour le reste.",
      ),
      Question(
        question: "Quel est le role du \"or\" dans la regle ?",
      options: [
        "Permet de rejeter toutes les annees",
        "Permet d accepter les annees divisibles par 400 meme si divisibles par 100",
        "Permet de combiner deux conditions qui doivent etre toutes vraies",
        "Permet de verifier une seule condition",
      ],
      answerIndex: 1,
        explanation: "Le \"or\" permet de traiter l exception des siecles divisibles par 400.",
      ),
    ],
  ),
  Level(
    title: "Verifier si un nombre est divisible par 3",
    levelNumber: 10,
    exercise: "Verifier si un nombre est divisible par 3",
    explanation:
        "Ce niveau apprend a utiliser une condition avec une regle de divisibilite. Il renforce le lien entre calcul et decision.",
    questions: [
      Question(
        question: "En Pascal, comment tester si un nombre est divisible par 3 ?",
      options: [
        "if nombre div 3 = 0 then ...",
        "if nombre / 3 = 0 then ...",
        "if nombre mod 3 = 0 then ...",
        "if nombre % 3 = 0 then ...",
      ],
      answerIndex: 2,
        explanation: "L\'operateur \"mod\" donne le reste de la division par 3.",
      ),
      Question(
        question: "Quel est le reste de la division de 10 par 3 ?",
      options: [
        "2",
        "0",
        "3",
        "1",
      ],
      answerIndex: 3,
        explanation: "10 = 3*3 + 1, reste 1.",
      ),
      Question(
        question: "Que vaut l expression \"9 mod 3\" ?",
      options: [
        "0",
        "1",
        "2",
        "3",
      ],
      answerIndex: 0,
        explanation: "9 est divisible par 3, reste 0.",
      ),
      Question(
        question: "Quelle est la condition pour dire qu un nombre n est pas divisible par 3 ?",
      options: [
        "nombre mod 3 = 0",
        "nombre mod 3 <> 0",
        "nombre div 3 = 0",
        "nombre / 3 = 0",
      ],
      answerIndex: 1,
        explanation: "Si le reste est different de 0, il n\'est pas divisible.",
      ),
      Question(
        question: "Quel message afficher si le nombre est divisible par 3 ?",
      options: [
        "write(\"Divisible par 3\");",
        "writeln(\"Divisible par 3\")",
        "writeln(\"Divisible par 3\");",
        "write(\"Divisible par 3\")",
      ],
      answerIndex: 2,
        explanation: "writeln est la procedure d\'affichage standard.",
      ),
      Question(
        question: "Peut-on utiliser \"div\" pour tester la divisibilite ?",
      options: [
        "Oui, \"div\" fonctionne aussi",
        "Oui, mais seulement pour les nombres negatifs",
        "Non, \"div\" n\'existe pas en Pascal",
        "Non, \"div\" donne le quotient entier, pas le reste",
      ],
      answerIndex: 3,
        explanation: "\"div\" donne le quotient, pas le reste. Pour tester la divisibilite, on utilise \"mod\".",
      ),
    ],
  ),
  Level(
    title: "Verifier si un nombre est divisible par 5",
    levelNumber: 11,
    exercise: "Verifier si un nombre est divisible par 5",
    explanation:
        "Ce niveau reprend la logique de divisibilite avec une autre regle. Il aide a consolider les tests arithmetiques.",
    questions: [
      Question(
        question: "En Pascal, comment tester si un nombre est divisible par 5 ?",
      options: [
        "if nombre mod 5 = 0 then ...",
        "if nombre div 5 = 0 then ...",
        "if nombre / 5 = 0 then ...",
        "if nombre % 5 = 0 then ...",
      ],
      answerIndex: 0,
        explanation: "Le reste de la division par 5 doit etre nul.",
      ),
      Question(
        question: "Quel nombre n est pas divisible par 5 ?",
      options: [
        "20",
        "33",
        "25",
        "30",
      ],
      answerIndex: 1,
        explanation: "33 n\'est pas un multiple de 5.",
      ),
      Question(
        question: "Que vaut l expression \"17 mod 5\" ?",
      options: [
        "1",
        "3",
        "2",
        "4",
      ],
      answerIndex: 2,
        explanation: "17 = 5*3 + 2, reste 2.",
      ),
      Question(
        question: "Quel est le message pour un nombre divisible par 5 ?",
      options: [
        "write(\"Divisible par 5\");",
        "writeln(\"Divisible par 5\")",
        "write(\"Divisible par 5\")",
        "writeln(\"Divisible par 5\");",
      ],
      answerIndex: 3,
        explanation: "On utilise writeln pour un message sur une ligne.",
      ),
      Question(
        question: "Comment ecrire la condition \"nombre n est pas divisible par 5\" ?",
      options: [
        "if nombre mod 5 <> 0 then ...",
        "if nombre mod 5 = 0 then ...",
        "if nombre div 5 = 0 then ...",
        "if nombre / 5 = 0 then ...",
      ],
      answerIndex: 0,
        explanation: "L\'operateur \"<>\" signifie \"different de\".",
      ),
      Question(
        question: "Peut-on utiliser \"mod\" avec des nombres negatifs en Pascal ?",
      options: [
        "Non, cela provoque une erreur",
        "Oui, le resultat peut etre negatif",
        "Oui, mais le resultat est toujours positif",
        "Non, mod ne fonctionne qu avec des entiers positifs",
      ],
      answerIndex: 1,
        explanation: "Le comportement depend de l\'implementation, mais en general mod fonctionne avec des signes.",
      ),
    ],
  ),
  Level(
    title: "Classer une note A B C D",
    levelNumber: 12,
    exercise: "Classer une note A B C D",
    explanation:
        "Ce niveau montre qu une condition peut mener a plusieurs resultats possibles. L eleve commence a raisonner par classes ou categories.",
    questions: [
      Question(
        question: "En Pascal, comment classer une note (0-20) en A (>=16), B (14-15), C (12-13), D (<12) ?",
      options: [
        "if note >= 12 then writeln(\"C\") else if note >= 14 then writeln(\"B\") else if note >= 16 then writeln(\"A\") else writeln(\"D\");",
        "if note >= 16 then writeln(\"A\") else if note >= 14 then writeln(\"B\") else if note >= 12 then writeln(\"C\") else writeln(\"D\")",
        "if note >= 16 then writeln(\"A\") else if note >= 14 then writeln(\"B\") else if note >= 12 then writeln(\"C\") else writeln(\"D\");",
        "if note >= 16 then writeln(\"A\") else if note >= 14 then writeln(\"B\") else if note >= 12 then writeln(\"C\") else writeln(\"D\");",
      ],
      answerIndex: 2,
        explanation: "On utilise des if imbriques pour tester les seuils dans l ordre decroissant.",
      ),
      Question(
        question: "Que se passe-t-il si on teste d abord note >= 12 avant note >= 16 ?",
      options: [
        "Le programme plante",
        "Les notes sont correctement classees",
        "Il y a une erreur de compilation",
        "Toutes les notes >=12 deviendront \"C\" au lieu de \"A\" ou \"B\"",
      ],
      answerIndex: 3,
        explanation: "L\'ordre des tests est important pour ne pas confondre les categories.",
      ),
      Question(
        question: "Quelle structure permet de gerer plusieurs cas sans imbriquer trop de if ?",
      options: [
        "case ... of",
        "repeat ... until",
        "for ... do",
        "while ... do",
      ],
      answerIndex: 0,
        explanation: "Le \"case\" est ideal pour un nombre limite de valeurs discretes.",
      ),
      Question(
        question: "Comment afficher la mention en utilisant \"case\" ?",
      options: [
        "case note of 16..20: writeln(\"A\"); 14,15: writeln(\"B\"); 12,13: writeln(\"C\"); else writeln(\"D\"); end;",
        "case note of 16..20: writeln(\"A\"); 14..15: writeln(\"B\"); 12..13: writeln(\"C\"); else writeln(\"D\"); end;",
        "case note of >=16: writeln(\"A\"); >=14: writeln(\"B\"); >=12: writeln(\"C\"); else writeln(\"D\"); end;",
        "case note of 16..20 then writeln(\"A\"); 14,15 then writeln(\"B\"); 12,13 then writeln(\"C\"); else writeln(\"D\");",
      ],
      answerIndex: 1,
        explanation: "La syntaxe Pascal pour les intervalles est \"borne1..borne2\".",
      ),
      Question(
        question: "Que signifie \"..\" dans un case ?",
      options: [
        "Un operateur de concaténation",
        "Un commentaire",
        "Un intervalle de valeurs",
        "Une erreur de syntaxe",
      ],
      answerIndex: 2,
        explanation: "Il permet de specifier une plage de valeurs.",
      ),
      Question(
        question: "Quel est le resultat pour note = 15 avec le case ci-dessus ?",
      options: [
        "\"A\"",
        "\"C\"",
        "\"D\"",
        "\"B\"",
      ],
      answerIndex: 3,
        explanation: "15 est dans l intervalle 14..15, donc on affiche \"B\".",
      ),
    ],
  ),
  Level(
    title: "Dire si un nombre est entre 10 et 20",
    levelNumber: 13,
    exercise: "Dire si un nombre est entre 10 et 20",
    explanation:
        "Ce niveau apprend a verifier si une valeur appartient a un intervalle. Il renforce l idee de bornes minimum et maximum.",
    questions: [
      Question(
        question: "En Pascal, comment tester si un nombre est compris entre 10 et 20 (inclus) ?",
      options: [
        "if (nombre >= 10) and (nombre <= 20) then ...",
        "if (nombre >= 10) or (nombre <= 20) then ...",
        "if (nombre > 10) and (nombre < 20) then ...",
        "if (nombre > 10) or (nombre < 20) then ...",
      ],
      answerIndex: 0,
        explanation: "Il faut utiliser \"and\" pour les deux conditions simultanées.",
      ),
      Question(
        question: "Quel operateur logique permet de combiner deux conditions qui doivent etre vraies en meme temps ?",
      options: [
        "or",
        "and",
        "not",
        "xor",
      ],
      answerIndex: 1,
        explanation: "\"and\" signifie ET logique.",
      ),
      Question(
        question: "Que signifie \"nombre >= 10\" ?",
      options: [
        "nombre strictement superieur a 10",
        "nombre egal a 10",
        "nombre superieur ou egal a 10",
        "nombre inferieur a 10",
      ],
      answerIndex: 2,
        explanation: "\">=\" signifie superieur ou egal.",
      ),
      Question(
        question: "Comment afficher \"Dans l intervalle\" si le nombre est entre 10 et 20 ?",
      options: [
        "if (nombre >= 10) or (nombre <= 20) then writeln(\"Dans l intervalle\");",
        "if (nombre > 10) and (nombre < 20) then writeln(\"Dans l intervalle\");",
        "if (nombre > 10) or (nombre < 20) then writeln(\"Dans l intervalle\");",
        "if (nombre >= 10) and (nombre <= 20) then writeln(\"Dans l intervalle\");",
      ],
      answerIndex: 3,
        explanation: "La condition correcte utilise and et les bornes inclusives.",
      ),
      Question(
        question: "Que se passe-t-il pour nombre = 10 avec la condition (nombre > 10) and (nombre < 20) ?",
      options: [
        "La condition est fausse",
        "La condition est vraie",
        "Erreur de compilation",
        "Indetermine",
      ],
      answerIndex: 0,
        explanation: "10 n\'est pas strictement superieur a 10, donc faux.",
      ),
      Question(
        question: "Peut-on ecrire \"if 10 <= nombre <= 20 then ...\" en Pascal ?",
      options: [
        "Oui, c\'est possible",
        "Non, ce n\'est pas autorisé",
        "Oui, mais il faut des parentheses",
        "Non, car Pascal ne gere pas les comparaisons chainees",
      ],
      answerIndex: 1,
        explanation: "Pascal n\'accepte pas les comparaisons en chaine ; il faut utiliser and.",
      ),
    ],
  ),
  Level(
    title: "Verifier si un caractere est une voyelle",
    levelNumber: 14,
    exercise: "Verifier si un caractere est une voyelle",
    explanation:
        "Ce niveau montre qu une condition peut porter sur un caractere. Il aide a relier comparaison et categorie de lettres.",
    questions: [
      Question(
        question: "En Pascal, comment tester si un caractere est une voyelle (a, e, i, o, u, y) ?",
      options: [
        "if car in [\"a\",\"e\",\"i\",\"o\",\"u\",\"y\"] then ...",
        "if car = \"a\" and car = \"e\" and ... then ...",
        "if (car = \"a\") or (car = \"e\") or (car = \"i\") or (car = \"o\") or (car = \"u\") or (car = \"y\") then ...",
        "if car = \"a\" then ... else if car = \"e\" then ...",
      ],
      answerIndex: 2,
        explanation: "On doit tester chaque voyelle avec des \"or\".",
      ),
      Question(
        question: "Quelle instruction lit un seul caractere en Pascal ?",
      options: [
        "read(car);",
        "car := readln;",
        "car := read;",
        "readln(car);",
      ],
      answerIndex: 3,
        explanation: "readln lit une ligne ; pour un seul caractere, on peut aussi utiliser read.",
      ),
      Question(
        question: "Comment declarer une variable pour un caractere ?",
      options: [
        "var car: Char;",
        "var car: String;",
        "car: Char;",
        "var car: char;",
      ],
      answerIndex: 0,
        explanation: "Le type Char est dedie a un seul caractere.",
      ),
      Question(
        question: "Que vaut l expression \"ord(\"a\")\" ?",
      options: [
        "1",
        "97 (code ASCII)",
        "0",
        "a",
      ],
      answerIndex: 1,
        explanation: "La fonction ord retourne le code ASCII du caractere.",
      ),
      Question(
        question: "Comment afficher \"Voyelle\" si le caractere est une voyelle ?",
      options: [
        "if car in [\"a\",\"e\",\"i\",\"o\",\"u\",\"y\"] then writeln(\"Voyelle\");",
        "if car = \"a\" then writeln(\"Voyelle\") else if car = \"e\" then ...",
        "if (car = \"a\") or (car = \"e\") or ... then writeln(\"Voyelle\");",
        "if car = \"a\" and car = \"e\" then writeln(\"Voyelle\");",
      ],
      answerIndex: 2,
        explanation: "On utilise une serie de comparaisons avec \"or\".",
      ),
      Question(
        question: "Peut-on utiliser \"case\" pour tester les voyelles ?",
      options: [
        "Non, case ne fonctionne qu avec des nombres",
        "Oui, mais seulement avec des intervalles",
        "Non, car il faut des constantes de type char",
        "Oui, case car of \"a\",\"e\",\"i\",\"o\",\"u\",\"y\": writeln(\"Voyelle\"); end;",
      ],
      answerIndex: 3,
        explanation: "Le case peut utiliser des constantes char.",
      ),
    ],
  ),
  Level(
    title: "Comparer trois nombres et trouver le plus grand",
    levelNumber: 15,
    exercise: "Comparer trois nombres et trouver le plus grand",
    explanation:
        "Ce niveau ajoute une comparaison plus riche avec trois valeurs. Il demande de bien organiser les cas possibles.",
    questions: [
      Question(
        question: "En Pascal, comment trouver le plus grand de trois nombres a, b, c ?",
      options: [
        "Toutes les reponses sont correctes",
        "if a > b then if a > c then max := a else max := c else if b > c then max := b else max := c;",
        "max := a; if b > max then max := b; if c > max then max := c;",
        "if (a > b) and (a > c) then max := a else if (b > c) then max := b else max := c;",
      ],
      answerIndex: 0,
        explanation: "Il existe plusieurs facons : comparaison imbriquee ou sequence d affectations.",
      ),
      Question(
        question: "Que fait le code : max := a; if b > max then max := b; if c > max then max := c; ?",
      options: [
        "Il stocke la plus petite valeur dans max",
        "Il stocke la plus grande valeur dans max",
        "Il stocke toujours a",
        "Il stocke toujours c",
      ],
      answerIndex: 1,
        explanation: "On met a jour max si on trouve une valeur plus grande.",
      ),
      Question(
        question: "Quelle variable doit on declarer pour stocker le maximum ?",
      options: [
        "var max: Real;",
        "var max: String;",
        "var max: Integer;",
        "max: Integer;",
      ],
      answerIndex: 2,
        explanation: "Si les nombres sont entiers, on utilise Integer.",
      ),
      Question(
        question: "Comment afficher le resultat ?",
      options: [
        "write(\"Le plus grand est \", max);",
        "writeln(\"Le plus grand est \" + max);",
        "write(\"Le plus grand est \" + max);",
        "writeln(\"Le plus grand est \", max);",
      ],
      answerIndex: 3,
        explanation: "writeln avec virgule est standard.",
      ),
      Question(
        question: "Si a=5, b=10, c=7, que vaut max avec la sequence d affectations ?",
      options: [
        "10",
        "5",
        "7",
        "0",
      ],
      answerIndex: 0,
        explanation: "max devient 5, puis 10, puis reste 10.",
      ),
      Question(
        question: "Peut-on utiliser une seule instruction \"if\" pour trouver le maximum ?",
      options: [
        "Oui, avec une condition complexe",
        "Non, il faut au moins deux comparaisons",
        "Oui, avec une boucle",
        "Non, car trois nombres demandent trois tests",
      ],
      answerIndex: 1,
        explanation: "Pour comparer trois valeurs, on a besoin d\'au moins deux comparaisons.",
      ),
    ],
  ),
  Level(
    title: "Verifier si un nombre est negatif",
    levelNumber: 16,
    exercise: "Verifier si un nombre est negatif",
    explanation:
        "Ce niveau renforce la lecture du signe d un nombre avec un test direct. Il stabilise le reflexe de comparaison a zero.",
    questions: [
      Question(
        question: "En Pascal, comment tester si un nombre est negatif ?",
      options: [
        "if nombre <= 0 then ...",
        "if nombre = 0 then ...",
        "if nombre < 0 then ...",
        "if nombre > 0 then ...",
      ],
      answerIndex: 2,
        explanation: "Un nombre negatif est strictement inferieur a zero.",
      ),
      Question(
        question: "Que vaut l expression \" -5 < 0 \" ?",
      options: [
        "Faux",
        "Erreur",
        "Indefini",
        "Vrai",
      ],
      answerIndex: 3,
        explanation: "-5 est bien inferieur a 0.",
      ),
      Question(
        question: "Comment afficher \"Negatif\" si le nombre est negatif ?",
      options: [
        "if nombre < 0 then writeln(\"Negatif\");",
        "if nombre <= 0 then writeln(\"Negatif\");",
        "if nombre = 0 then writeln(\"Negatif\");",
        "if nombre > 0 then writeln(\"Negatif\");",
      ],
      answerIndex: 0,
        explanation: "On utilise la condition appropriee.",
      ),
      Question(
        question: "Quelle est la condition pour \"non negatif\" (positif ou nul) ?",
      options: [
        "if nombre > 0 then ...",
        "if nombre >= 0 then ...",
        "if nombre = 0 then ...",
        "if nombre < 0 then ...",
      ],
      answerIndex: 1,
        explanation: "\">=\" signifie superieur ou egal.",
      ),
      Question(
        question: "Que se passe-t-il si on teste \"if nombre <= 0 then writeln(\"Negatif\");\" pour nombre = 0 ?",
      options: [
        "N\'affiche rien",
        "Erreur de compilation",
        "Affiche \"Negatif\" (incorrect)",
        "Affiche \"Negatif\" et c\'est correct",
      ],
      answerIndex: 2,
        explanation: "Zero n\'est pas negatif, mais la condition le considere comme tel.",
      ),
      Question(
        question: "Quel type de variable pour un nombre pouvant etre negatif ?",
      options: [
        "String",
        "Boolean",
        "Char",
        "Integer",
      ],
      answerIndex: 3,
        explanation: "Integer accepte les valeurs negatives.",
      ),
    ],
  ),
  Level(
    title: "Dire si un mot contient plus de 5 lettres",
    levelNumber: 17,
    exercise: "Dire si un mot contient plus de 5 lettres",
    explanation:
        "Ce niveau apprend a prendre une decision a partir de la longueur d un mot. Il montre qu une condition peut utiliser une mesure.",
    questions: [
      Question(
        question: "En Pascal, comment obtenir la longueur d une chaine ?",
      options: [
        "length(chaine)",
        "len(chaine)",
        "strlen(chaine)",
        "chaine.length",
      ],
      answerIndex: 0,
        explanation: "La fonction standard est \"length\".",
      ),
      Question(
        question: "Comment tester si un mot a plus de 5 lettres ?",
      options: [
        "if length(mot) >= 5 then ...",
        "if length(mot) > 5 then ...",
        "if mot.length > 5 then ...",
        "if len(mot) > 5 then ...",
      ],
      answerIndex: 1,
        explanation: "On utilise la fonction length et la comparaison >.",
      ),
      Question(
        question: "Que vaut length(\"bonjour\") ?",
      options: [
        "6",
        "8",
        "7",
        "5",
      ],
      answerIndex: 2,
        explanation: "Le mot \"bonjour\" a 7 lettres.",
      ),
      Question(
        question: "Comment afficher \"Mot long\" si le mot a plus de 5 caracteres ?",
      options: [
        "if length(mot) >= 5 then writeln(\"Mot long\");",
        "if mot.length > 5 then writeln(\"Mot long\");",
        "if length(mot) > 5 then write(\"Mot long\");",
        "if length(mot) > 5 then writeln(\"Mot long\");",
      ],
      answerIndex: 3,
        explanation: "La condition correcte utilise >.",
      ),
      Question(
        question: "Quel type de variable utiliser pour stocker la longueur ?",
      options: [
        "Integer",
        "String",
        "Real",
        "Boolean",
      ],
      answerIndex: 0,
        explanation: "La longueur est un nombre entier.",
      ),
      Question(
        question: "Peut-on utiliser \"length\" avec une variable de type Char ?",
      options: [
        "Oui, un caractere a toujours une longueur de 1",
        "Non, length attend une chaine",
        "Oui, mais il faut convertir",
        "Non, Char n\'est pas une chaine",
      ],
      answerIndex: 1,
        explanation: "length n\'est definie que pour les chaines (String).",
      ),
    ],
  ),
  Level(
    title: "Verifier si un nombre est premier simple",
    levelNumber: 18,
    exercise: "Verifier si un nombre est premier simple",
    explanation:
        "Ce niveau introduit un test plus riche sur un nombre. Il montre qu une decision peut demander plusieurs verifications.",
    questions: [
      Question(
        question: "En Pascal, comment tester si un nombre est premier (avec une boucle) ?",
      options: [
        "i := 2; while (i*i <= n) and (n mod i <> 0) do i := i+1; if i*i > n then writeln(\"Premier\");",
        "for i := 2 to n-1 do if n mod i = 0 then writeln(\"Non premier\");",
        "Toutes les reponses sont des approches possibles",
        "if n mod 2 = 0 then ...",
      ],
      answerIndex: 2,
        explanation: "Plusieurs algorithmes existent, mais la boucle while est efficace.",
      ),
      Question(
        question: "Quel operateur permet de tester la divisibilite ?",
      options: [
        "div",
        "/",
        "%",
        "mod",
      ],
      answerIndex: 3,
        explanation: "mod donne le reste.",
      ),
      Question(
        question: "Pourquoi tester seulement jusqu a la racine carree ?",
      options: [
        "Car si un nombre a un diviseur > racine, l autre diviseur est plus petit",
        "Car les diviseurs sont toujours inferieurs a la racine",
        "Parce que c est une regle mathematique",
        "Pour des raisons de performance",
      ],
      answerIndex: 0,
        explanation: "C\'est une optimisation courante pour les tests de primalite.",
      ),
      Question(
        question: "Que fait la condition \"n mod i = 0\" ?",
      options: [
        "Teste si n est pair",
        "Teste si i divise n",
        "Teste si i est superieur a n",
        "Teste si n est plus grand que i",
      ],
      answerIndex: 1,
        explanation: "Si le reste est 0, i est un diviseur.",
      ),
      Question(
        question: "Quel message afficher si le nombre est premier ?",
      options: [
        "writeln(\"Non premier\");",
        "writeln(\"Pair\");",
        "writeln(\"Premier\");",
        "writeln(\"Impair\");",
      ],
      answerIndex: 2,
        explanation: "On informe l utilisateur.",
      ),
      Question(
        question: "Que faut-il faire avant la boucle pour les petits nombres (0,1) ?",
      options: [
        "Rien, la boucle fonctionne",
        "Les declarer premiers",
        "Provoquer une erreur",
        "Les traiter a part car ils ne sont pas premiers",
      ],
      answerIndex: 3,
        explanation: "0 et 1 ne sont pas premiers, il faut les traiter avant.",
      ),
    ],
  ),
  Level(
    title: "Dire si une personne peut conduire age >= 18",
    levelNumber: 19,
    exercise: "Dire si une personne peut conduire age >= 18",
    explanation:
        "Ce niveau reprend l idee du seuil d age avec une decision pratique. Il renforce la comparaison par limite.",
    questions: [
      Question(
        question: "En Pascal, comment tester si une personne peut conduire (age >= 18) ?",
      options: [
        "if age >= 18 then writeln(\"Peut conduire\");",
        "if age > 18 then writeln(\"Peut conduire\");",
        "if age = 18 then writeln(\"Peut conduire\");",
        "if age <= 18 then writeln(\"Peut conduire\");",
      ],
      answerIndex: 0,
        explanation: "La condition d\'age legal est souvent >= 18.",
      ),
      Question(
        question: "Que faire si l age est inferieur a 18 ?",
      options: [
        "Afficher \"Peut conduire\"",
        "Afficher \"Ne peut pas conduire\"",
        "Ne rien afficher",
        "Demander un autre age",
      ],
      answerIndex: 1,
        explanation: "On informe que la personne est trop jeune.",
      ),
      Question(
        question: "Comment afficher un message dans les deux cas ?",
      options: [
        "if age >= 18 then writeln(\"Peut conduire\") else writeln(\"Ne peut pas conduire\");",
        "if age >= 18 then writeln(\"Peut conduire\"); if age < 18 then writeln(\"Ne peut pas conduire\");",
        "Toutes les reponses sont valables",
        "if age >= 18 then writeln(\"Peut conduire\") else writeln(\"Ne peut pas conduire\");",
      ],
      answerIndex: 2,
        explanation: "On peut utiliser else ou deux if separes.",
      ),
      Question(
        question: "Quelle est la sortie pour age = 17 avec le code ci-dessus ?",
      options: [
        "\"Peut conduire\"",
        "Aucun affichage",
        "Erreur",
        "\"Ne peut pas conduire\"",
      ],
      answerIndex: 3,
        explanation: "17 n\'est pas >= 18, donc on execute le else.",
      ),
      Question(
        question: "Quel type de variable utiliser pour l age ?",
      options: [
        "Integer",
        "Real",
        "String",
        "Boolean",
      ],
      answerIndex: 0,
        explanation: "L\'age est un nombre entier.",
      ),
      Question(
        question: "Peut-on utiliser \"if age >= 18 then ... else if age < 18 then ...\" ?",
      options: [
        "Non, else ne peut pas etre suivi d\'un if",
        "Oui, c\'est correct",
        "Oui, mais il faut mettre un then apres le else",
        "Non, il faut utiliser un case",
      ],
      answerIndex: 1,
        explanation: "On peut ecrire \"else if\" en Pascal.",
      ),
    ],
  ),
  Level(
    title: "Verifier si un nombre est multiple de 10",
    levelNumber: 20,
    exercise: "Verifier si un nombre est multiple de 10",
    explanation:
        "Ce niveau travaille une regle numerique simple pour reconnaitre certains nombres. Il consolide les conditions de divisibilite.",
    questions: [
      Question(
        question: "En Pascal, comment tester si un nombre est multiple de 10 ?",
      options: [
        "if nombre div 10 = 0 then ...",
        "if nombre / 10 = 0 then ...",
        "if nombre mod 10 = 0 then ...",
        "if nombre % 10 = 0 then ...",
      ],
      answerIndex: 2,
        explanation: "Le reste de la division par 10 doit etre nul.",
      ),
      Question(
        question: "Quel est le reste de 25 mod 10 ?",
      options: [
        "2",
        "0",
        "10",
        "5",
      ],
      answerIndex: 3,
        explanation: "25 = 2*10 + 5, reste 5.",
      ),
      Question(
        question: "Quel nombre n est pas multiple de 10 ?",
      options: [
        "55",
        "30",
        "40",
        "50",
      ],
      answerIndex: 0,
        explanation: "55 n\'est pas divisible par 10.",
      ),
      Question(
        question: "Comment afficher \"Multiple de 10\" si la condition est vraie ?",
      options: [
        "write(\"Multiple de 10\");",
        "writeln(\"Multiple de 10\");",
        "writeln(\"Multiple de 10\")",
        "write(\"Multiple de 10\")",
      ],
      answerIndex: 1,
        explanation: "writeln est la procedure standard.",
      ),
      Question(
        question: "Quelle condition utiliser pour \"non multiple de 10\" ?",
      options: [
        "if nombre mod 10 = 0 then ...",
        "if nombre div 10 = 0 then ...",
        "if nombre mod 10 <> 0 then ...",
        "if nombre / 10 = 0 then ...",
      ],
      answerIndex: 2,
        explanation: "L\'operateur \"<>\" signifie different de.",
      ),
      Question(
        question: "Peut-on utiliser \"if nombre mod 10 = 0 then\" avec un nombre negatif ?",
      options: [
        "Non, cela provoque une erreur",
        "Oui, mais le resultat est toujours positif",
        "Non, mod ne fonctionne pas avec les negatifs",
        "Oui, -20 mod 10 = 0",
      ],
      answerIndex: 3,
        explanation: "En Pascal, mod fonctionne avec les negatifs (le signe suit le dividende).",
      ),
    ],
  ),
  Level(
    title: "Afficher le signe d un nombre",
    levelNumber: 21,
    exercise: "Afficher le signe d un nombre",
    explanation:
        "Ce niveau apprend a choisir un affichage selon le signe du nombre. Il lie test et message adapte.",
    questions: [
      Question(
        question: "En Pascal, comment afficher \"Positif\", \"Negatif\" ou \"Nul\" selon le signe ?",
      options: [
        "if nombre > 0 then writeln(\"Positif\") else if nombre < 0 then writeln(\"Negatif\") else writeln(\"Nul\");",
        "if nombre >= 0 then writeln(\"Positif\") else writeln(\"Negatif\");",
        "if nombre = 0 then writeln(\"Nul\") else writeln(\"Non nul\");",
        "if nombre <> 0 then writeln(\"Non nul\") else writeln(\"Nul\");",
      ],
      answerIndex: 0,
        explanation: "On utilise deux tests pour distinguer les trois cas.",
      ),
      Question(
        question: "Quelle structure permet de traiter trois cas differents ?",
      options: [
        "case",
        "if..then..else if..then..else",
        "repeat..until",
        "for..do",
      ],
      answerIndex: 1,
        explanation: "On peut imbriquer des if..else pour gerer plusieurs branches.",
      ),
      Question(
        question: "Que se passe-t-il si on oublie le \"else\" pour le cas nul ?",
      options: [
        "Le programme affiche \"Positif\" pour 0",
        "Le programme affiche \"Negatif\" pour 0",
        "Le programme n affiche rien pour nombre = 0",
        "Erreur de compilation",
      ],
      answerIndex: 2,
        explanation: "Sans else, rien ne s\'affiche quand les conditions sont fausses.",
      ),
      Question(
        question: "Comment afficher \"Positif\" pour un nombre strictement superieur a 0 ?",
      options: [
        "if nombre >= 0 then writeln(\"Positif\");",
        "if nombre = 0 then writeln(\"Positif\");",
        "if nombre < 0 then writeln(\"Positif\");",
        "if nombre > 0 then writeln(\"Positif\");",
      ],
      answerIndex: 3,
        explanation: ">0 est la condition correcte.",
      ),
      Question(
        question: "Quelle est la sortie pour nombre = -5 avec le code ci-dessus ?",
      options: [
        "\"Negatif\"",
        "\"Positif\"",
        "\"Nul\"",
        "Aucun affichage",
      ],
      answerIndex: 0,
        explanation: "-5 < 0, donc on entre dans la branche \"Negatif\".",
      ),
      Question(
        question: "Peut-on utiliser \"case\" pour le signe d un nombre ?",
      options: [
        "Oui, avec des intervalles",
        "Non, car il y a une infinite de valeurs",
        "Oui, mais seulement pour les entiers",
        "Non, case ne gere pas les conditions",
      ],
      answerIndex: 1,
        explanation: "Le signe peut etre traite par case avec des intervalles (ex: 1..maxint).",
      ),
    ],
  ),
  Level(
    title: "Verifier si une temperature est froide < 15",
    levelNumber: 22,
    exercise: "Verifier si une temperature est froide < 15",
    explanation:
        "Ce niveau montre comment une condition peut s appuyer sur un seuil de temperature. Il aide a comprendre les comparaisons simples.",
    questions: [
      Question(
        question: "En Pascal, comment tester si une temperature est froide (<15) ?",
      options: [
        "if temp <= 15 then writeln(\"Froide\");",
        "if temp > 15 then writeln(\"Froide\");",
        "if temp < 15 then writeln(\"Froide\");",
        "if temp >= 15 then writeln(\"Froide\");",
      ],
      answerIndex: 2,
        explanation: "On utilise \"<\" pour strictement inferieur.",
      ),
      Question(
        question: "Que faire si la temperature n est pas froide ?",
      options: [
        "Rien du tout",
        "Afficher \"Froide\" aussi",
        "Recommencer la saisie",
        "Afficher \"Pas froide\" ou rien",
      ],
      answerIndex: 3,
        explanation: "On peut ajouter un else pour le cas contraire.",
      ),
      Question(
        question: "Quel type de variable pour une temperature (reelle) ?",
      options: [
        "Real",
        "Integer",
        "String",
        "Boolean",
      ],
      answerIndex: 0,
        explanation: "Les temperatures peuvent avoir des decimales, donc Real.",
      ),
      Question(
        question: "Comment afficher \"Froide\" si temp < 15, sinon \"Chaude\" ?",
      options: [
        "if temp < 15 then writeln(\"Froide\"); else writeln(\"Chaude\");",
        "if temp < 15 then writeln(\"Froide\") else writeln(\"Chaude\");",
        "if temp < 15 then writeln(\"Froide\") else writeln(\"Chaude\")",
        "if temp < 15 then writeln(\"Froide\") else writeln(\"Chaude\");",
      ],
      answerIndex: 1,
        explanation: "La syntaxe correcte utilise \"else\" sans point-virgule avant.",
      ),
      Question(
        question: "Que vaut l expression \"10 < 15\" ?",
      options: [
        "Faux",
        "Erreur",
        "Vrai",
        "Indefini",
      ],
      answerIndex: 2,
        explanation: "10 est bien inferieur a 15.",
      ),
      Question(
        question: "Peut-on utiliser \"readln(temp)\" avec un type Real ?",
      options: [
        "Non, il faut utiliser read",
        "Oui, mais seulement avec des entiers",
        "Non, Real ne peut pas etre lu",
        "Oui, readln fonctionne pour Real",
      ],
      answerIndex: 3,
        explanation: "readln accepte les variables de type Real.",
      ),
    ],
  ),
  Level(
    title: "Verifier si un nombre est dans 1 a 100",
    levelNumber: 23,
    exercise: "Verifier si un nombre est dans 1 a 100",
    explanation:
        "Ce niveau renforce le test d appartenance a un intervalle. L eleve comprend qu une valeur peut devoir respecter deux bornes.",
    questions: [
      Question(
        question: "En Pascal, comment tester si un nombre est compris entre 1 et 100 (inclus) ?",
      options: [
        "if (nombre >= 1) and (nombre <= 100) then ...",
        "if (nombre > 1) and (nombre < 100) then ...",
        "if (nombre >= 1) or (nombre <= 100) then ...",
        "if (nombre >= 1) and (nombre <= 100) then ...",
      ],
      answerIndex: 0,
        explanation: "On utilise \"and\" pour combiner les deux conditions.",
      ),
      Question(
        question: "Quelle est la condition pour \"nombre est inferieur a 1 ou superieur a 100\" ?",
      options: [
        "if (nombre < 1) and (nombre > 100) then ...",
        "if (nombre < 1) or (nombre > 100) then ...",
        "if not ((nombre >= 1) and (nombre <= 100)) then ...",
        "if (nombre <= 1) or (nombre >= 100) then ...",
      ],
      answerIndex: 1,
        explanation: "On utilise \"or\" pour l\'union des deux intervalles.",
      ),
      Question(
        question: "Que fait le code suivant : if (nombre >= 1) and (nombre <= 100) then writeln(\"OK\") else writeln(\"Hors borne\"); ?",
      options: [
        "Affiche toujours \"OK\"",
        "Affiche toujours \"Hors borne\"",
        "Affiche \"OK\" si le nombre est entre 1 et 100",
        "Erreur de compilation",
      ],
      answerIndex: 2,
        explanation: "Le test combine les deux bornes.",
      ),
      Question(
        question: "Quel est le resultat pour nombre = 0 ?",
      options: [
        "\"OK\"",
        "Aucun affichage",
        "Erreur",
        "\"Hors borne\"",
      ],
      answerIndex: 3,
        explanation: "0 n\'est pas entre 1 et 100.",
      ),
      Question(
        question: "Quelle structure pourrait remplacer le test d intervalle ?",
      options: [
        "if (nombre >= 1) and (nombre <= 100) then ...",
        "if nombre in [1..100] then ...",
        "if nombre between 1 and 100 then ...",
        "if (nombre = 1) or (nombre = 100) then ...",
      ],
      answerIndex: 0,
        explanation: "En Pascal, il n\'y a pas d\'operateur \"in\" pour les entiers (sauf pour les ensembles), donc on utilise \"and\".",
      ),
      Question(
        question: "Que signifie \"..\" dans un ensemble ?",
      options: [
        "Une liste",
        "Un intervalle",
        "Un operateur de concatenation",
        "Un commentaire",
      ],
      answerIndex: 1,
        explanation: "Dans un ensemble, \"..\" definit une plage de valeurs.",
      ),
    ],
  ),
  Level(
    title: "Dire si deux nombres sont egaux",
    levelNumber: 24,
    exercise: "Dire si deux nombres sont egaux",
    explanation:
        "Ce niveau travaille la comparaison directe de deux valeurs. Il montre comment une condition peut verifier une egalite simple.",
    questions: [
      Question(
        question: "En Pascal, comment tester si deux nombres sont egaux ?",
      options: [
        "if a == b then ...",
        "if a := b then ...",
        "if a = b then ...",
        "if a eq b then ...",
      ],
      answerIndex: 2,
        explanation: "L\'operateur d\'egalite est \"=\".",
      ),
      Question(
        question: "Que signifie \"a = b\" en Pascal ?",
      options: [
        "Affecte b a a",
        "Teste si a est different de b",
        "Compare les adresses",
        "Teste si a et b sont egaux",
      ],
      answerIndex: 3,
        explanation: "C\'est une expression booleenne.",
      ),
      Question(
        question: "Quelle est la sortie pour a=5, b=5 avec \"if a = b then writeln(\"Egaux\") else writeln(\"Differents\");\" ?",
      options: [
        "\"Egaux\"",
        "\"Differents\"",
        "Aucun affichage",
        "Erreur",
      ],
      answerIndex: 0,
        explanation: "Les deux sont egaux, donc la condition est vraie.",
      ),
      Question(
        question: "Comment afficher \"Egaux\" si a et b sont egaux ?",
      options: [
        "if a <> b then writeln(\"Egaux\");",
        "if a = b then writeln(\"Egaux\");",
        "if a = b then write(\"Egaux\");",
        "if a = b then writeln(\"Egaux\")",
      ],
      answerIndex: 1,
        explanation: "On utilise writeln pour un message clair.",
      ),
      Question(
        question: "Quel operateur teste l\'inegalite ?",
      options: [
        "!=",
        "not =",
        "<>",
        "><",
      ],
      answerIndex: 2,
        explanation: "L\'operateur standard est \"<>\".",
      ),
      Question(
        question: "Peut-on comparer des reels avec \"=\" ?",
      options: [
        "Non, il faut utiliser une fonction",
        "Oui, toujours fiable",
        "Non, les reels ne sont pas comparables",
        "Oui, mais attention aux erreurs d arrondi",
      ],
      answerIndex: 3,
        explanation: "Les calculs flottants peuvent donner des approximations, donc on compare souvent avec une tolerance.",
      ),
    ],
  ),
  Level(
    title: "Donner la mention selon une note",
    levelNumber: 25,
    exercise: "Donner la mention selon une note",
    explanation:
        "Ce niveau apprend a choisir un resultat parmi plusieurs cas selon une note. Il prepare les conditions a plusieurs branches.",
    questions: [
      Question(
        question: "En Pascal, comment donner une mention (A, B, C, D) selon une note sur 20 ?",
      options: [
        "if note >= 16 then writeln(\"A\") else if note >= 14 then writeln(\"B\") else if note >= 12 then writeln(\"C\") else writeln(\"D\");",
        "if note >= 12 then writeln(\"C\") else if note >= 14 then writeln(\"B\") else if note >= 16 then writeln(\"A\") else writeln(\"D\");",
        "if note >= 16 then writeln(\"A\") else if note >= 14 then writeln(\"B\") else if note >= 12 then writeln(\"C\") else writeln(\"D\")",
        "if note >= 16 then writeln(\"A\") else if note >= 14 then writeln(\"B\") else if note >= 12 then writeln(\"C\") else writeln(\"D\");",
      ],
      answerIndex: 0,
        explanation: "On teste dans l\'ordre decroissant des seuils.",
      ),
      Question(
        question: "Pourquoi tester d abord les notes les plus elevees ?",
      options: [
        "Parce que c est plus rapide",
        "Pour eviter qu une note >=16 ne soit prise pour B ou C",
        "Parce que c est la seule facon",
        "Pour eviter les erreurs de compilation",
      ],
      answerIndex: 1,
        explanation: "Si on testait note >=12 d abord, toutes les notes >=12 deviendraient C.",
      ),
      Question(
        question: "Quelle structure alternative pourrait etre utilisee ?",
      options: [
        "if note in [16..20] then writeln(\"A\") else if note in [14,15] then ...",
        "if note = 16..20 then writeln(\"A\")",
        "case note of 16..20: writeln(\"A\"); 14,15: writeln(\"B\"); 12,13: writeln(\"C\"); else writeln(\"D\"); end;",
        "Toutes les reponses",
      ],
      answerIndex: 2,
        explanation: "Le case avec intervalles est une bonne alternative.",
      ),
      Question(
        question: "Que vaut la mention pour note = 15 ?",
      options: [
        "A",
        "C",
        "D",
        "B",
      ],
      answerIndex: 3,
        explanation: "15 est >=14 mais <16, donc B.",
      ),
      Question(
        question: "Que vaut la mention pour note = 11 ?",
      options: [
        "D",
        "C",
        "B",
        "A",
      ],
      answerIndex: 0,
        explanation: "11 <12, donc D.",
      ),
      Question(
        question: "Peut-on utiliser \"else if\" autant de fois qu on veut ?",
      options: [
        "Non, au maximum deux branches",
        "Oui, c est une structure valide",
        "Oui, mais il faut eviter de trop imbriquer",
        "Non, il faut utiliser case",
      ],
      answerIndex: 1,
        explanation: "On peut enchaîner autant de \"else if\" que necessaire.",
      ),
    ],
  ),
  Level(
    title: "Dire si un nombre est positif negatif ou nul",
    levelNumber: 26,
    exercise: "Dire si un nombre est positif negatif ou nul",
    explanation:
        "Ce niveau enrichit le test du signe avec trois cas possibles. Il apprend a bien separer positif, negatif et zero.",
    questions: [
      Question(
        question: "En Pascal, comment afficher le signe d un nombre (positif, negatif, nul) ?",
      options: [
        "if nombre > 0 then writeln(\"Positif\") else if nombre < 0 then writeln(\"Negatif\") else writeln(\"Nul\");",
        "if nombre >= 0 then writeln(\"Positif\") else writeln(\"Negatif\");",
        "Toutes les reponses sont correctes",
        "if nombre = 0 then writeln(\"Nul\") else if nombre > 0 then writeln(\"Positif\") else writeln(\"Negatif\");",
      ],
      answerIndex: 2,
        explanation: "Plusieurs ordres sont possibles tant que les trois cas sont couverts.",
      ),
      Question(
        question: "Combien de tests faut-il au minimum ?",
      options: [
        "1",
        "3",
        "0",
        "2",
      ],
      answerIndex: 3,
        explanation: "Deux comparaisons suffisent (ex: >0 puis <0).",
      ),
      Question(
        question: "Que se passe-t-il si on teste d abord \"if nombre > 0 then ... else if nombre >= 0 then ...\" ?",
      options: [
        "Le cas nul ne sera jamais atteint",
        "Le programme fonctionne normalement",
        "Erreur de compilation",
        "Le cas positif ne sera jamais atteint",
      ],
      answerIndex: 0,
        explanation: "Si nombre = 0, la premiere condition est fausse, puis la seconde (>=0) est vraie, donc il serait traite comme positif.",
      ),
      Question(
        question: "Quel message pour nombre = 0 avec le premier code ?",
      options: [
        "Positif",
        "Nul",
        "Negatif",
        "Aucun",
      ],
      answerIndex: 1,
        explanation: "0 n\'est ni >0 ni <0, donc on va dans le else final.",
      ),
      Question(
        question: "Peut-on utiliser \"case\" pour le signe ?",
      options: [
        "Oui, avec des intervalles",
        "Oui, mais seulement pour les entiers",
        "Non, case ne permet pas les conditions",
        "Non, car il y a une infinite de valeurs",
      ],
      answerIndex: 2,
        explanation: "Case ne fonctionne qu\'avec des valeurs discretes, pas avec des conditions comme >0.",
      ),
      Question(
        question: "Quel est l avantage d utiliser \"else if\" plutot que deux \"if\" separes ?",
      options: [
        "C est plus lisible",
        "C est obligatoire pour trois cas",
        "Aucun, c est pareil",
        "Evite de refaire des tests inutiles",
      ],
      answerIndex: 3,
        explanation: "Avec des if separes, on pourrait executer plusieurs branches. Avec else if, une seule branche est executee.",
      ),
    ],
  ),
  Level(
    title: "Verifier si un nombre est divisible par 2 et par 3",
    levelNumber: 27,
    exercise: "Verifier si un nombre est divisible par 2 et par 3",
    explanation:
        "Ce niveau introduit une condition composee avec deux criteres. Il apprend a verifier que deux tests sont vrais en meme temps.",
    questions: [
      Question(
        question: "En Pascal, comment tester si un nombre est divisible par 2 ET par 3 ?",
      options: [
        "if nombre mod 6 = 0 then ...",
        "if (nombre mod 2 = 0) and (nombre mod 3 = 0) then ...",
        "if (nombre mod 2 = 0) or (nombre mod 3 = 0) then ...",
        "if (nombre mod 2 = 0) and (nombre mod 3 = 0) then ...",
      ],
      answerIndex: 0,
        explanation: "Les deux conditions sont equivalentes (divisible par 6).",
      ),
      Question(
        question: "Quel operateur logique utilise-t-on pour \"et\" ?",
      options: [
        "or",
        "and",
        "not",
        "xor",
      ],
      answerIndex: 1,
        explanation: "\"and\" est le ET logique.",
      ),
      Question(
        question: "Que vaut l expression \"6 mod 2 = 0 and 6 mod 3 = 0\" ?",
      options: [
        "Faux",
        "Erreur",
        "Vrai",
        "Indefini",
      ],
      answerIndex: 2,
        explanation: "6 est divisible par 2 et par 3.",
      ),
      Question(
        question: "Quelle est la sortie pour nombre = 12 ?",
      options: [
        "Faux (non divisible)",
        "Erreur",
        "Indetermine",
        "Vrai (divisible)",
      ],
      answerIndex: 3,
        explanation: "12 est divisible par 2 et par 3.",
      ),
      Question(
        question: "Peut-on remplacer \"and\" par \"or\" dans ce test ?",
      options: [
        "Non, car il faudrait que l une des conditions soit vraie",
        "Oui, c est equivalent",
        "Oui, mais avec des parentheses",
        "Non, car \"or\" est plus lent",
      ],
      answerIndex: 0,
        explanation: "Le \"ou\" accepterait les nombres divisibles seulement par 2 ou seulement par 3.",
      ),
      Question(
        question: "Quel est l avantage de tester directement nombre mod 6 = 0 ?",
      options: [
        "C est moins fiable",
        "C est plus simple et plus efficace",
        "C est plus long a ecrire",
        "Cela ne fonctionne que pour 2 et 3",
      ],
      answerIndex: 1,
        explanation: "Un seul test suffit.",
      ),
    ],
  ),
  Level(
    title: "Trouver le plus grand de trois nombres",
    levelNumber: 28,
    exercise: "Trouver le plus grand de trois nombres",
    explanation:
        "Ce niveau etend la comparaison a trois valeurs. Il aide a organiser les tests pour garder la plus grande valeur.",
    questions: [
      Question(
        question: "En Pascal, comment trouver le maximum de trois nombres a, b, c ?",
      options: [
        "max := a; if b > max then max := b; if c > max then max := c;",
        "if a > b then if a > c then max := a else max := c else if b > c then max := b else max := c;",
        "Toutes les reponses sont correctes",
        "max := a; if b > max then max := b; if c > max then max := c;",
      ],
      answerIndex: 2,
        explanation: "Les deux approches sont valides.",
      ),
      Question(
        question: "Que fait la sequence \"max := a; if b > max then max := b; if c > max then max := c;\" ?",
      options: [
        "Met a jour max avec la plus petite",
        "Ne change jamais max",
        "Provoque une erreur",
        "Met a jour max avec la plus grande valeur",
      ],
      answerIndex: 3,
        explanation: "On compare successivement b et c avec le max actuel.",
      ),
      Question(
        question: "Quelle variable doit etre declaree pour le maximum ?",
      options: [
        "var max: Integer;",
        "var max: Real;",
        "var max: String;",
        "max: Integer;",
      ],
      answerIndex: 0,
        explanation: "Selon le type des nombres, on utilise Integer ou Real.",
      ),
      Question(
        question: "Si a=3, b=7, c=5, que vaut max apres la sequence ?",
      options: [
        "3",
        "7",
        "5",
        "0",
      ],
      answerIndex: 1,
        explanation: "max devient 3, puis 7, puis reste 7.",
      ),
      Question(
        question: "Quel est l avantage de la methode avec affectations successives ?",
      options: [
        "Elle utilise moins de tests",
        "Elle est plus rapide",
        "Elle est plus facile a generaliser a N nombres",
        "Elle est plus lisible",
      ],
      answerIndex: 2,
        explanation: "On peut facilement l\'etendre en ajoutant une ligne par nombre.",
      ),
      Question(
        question: "Peut-on utiliser une boucle pour trouver le maximum d un tableau ?",
      options: [
        "Non, il faut des if imbriques",
        "Oui, mais seulement avec un tableau predefini",
        "Non, Pascal ne le permet pas",
        "Oui, avec une boucle for",
      ],
      answerIndex: 3,
        explanation: "Une boucle for est souvent utilisee pour parcourir un tableau.",
      ),
    ],
  ),
  Level(
    title: "Verifier si un age est entre 13 et 19",
    levelNumber: 29,
    exercise: "Verifier si un age est entre 13 et 19",
    explanation:
        "Ce niveau apprend a tester un intervalle avec deux bornes. Il montre qu une condition peut verifier une plage de valeurs.",
    questions: [
      Question(
        question: "En Pascal, comment tester si un age est compris entre 13 et 19 (inclus) ?",
      options: [
        "if (age >= 13) and (age <= 19) then ...",
        "if (age > 13) and (age < 19) then ...",
        "if (age >= 13) or (age <= 19) then ...",
        "if (age >= 13) and (age <= 19) then ...",
      ],
      answerIndex: 0,
        explanation: "On utilise \"and\" pour combiner les deux bornes.",
      ),
      Question(
        question: "Que signifie \"age >= 13\" ?",
      options: [
        "age strictement superieur a 13",
        "age superieur ou egal a 13",
        "age egal a 13",
        "age inferieur a 13",
      ],
      answerIndex: 1,
        explanation: "\">=\" signifie superieur ou egal.",
      ),
      Question(
        question: "Quel operateur logique relie les deux conditions ?",
      options: [
        "or",
        "not",
        "and",
        "xor",
      ],
      answerIndex: 2,
        explanation: "Les deux doivent etre vraies.",
      ),
      Question(
        question: "Quelle est la sortie pour age = 12 ?",
      options: [
        "Vrai (dans intervalle)",
        "Erreur",
        "Indefini",
        "Faux (hors intervalle)",
      ],
      answerIndex: 3,
        explanation: "12 n\'est pas >=13.",
      ),
      Question(
        question: "Peut-on ecrire \"if 13 <= age <= 19 then ...\" en Pascal ?",
      options: [
        "Non, ce n\'est pas autorise",
        "Oui, c est possible",
        "Oui, mais avec des parentheses",
        "Non, car Pascal ne gere pas les comparaisons chainees",
      ],
      answerIndex: 0,
        explanation: "Il faut utiliser \"and\".",
      ),
      Question(
        question: "Que vaut l expression pour age = 18 ?",
      options: [
        "Faux",
        "Vrai",
        "Erreur",
        "Indefini",
      ],
      answerIndex: 1,
        explanation: "18 est bien entre 13 et 19.",
      ),
    ],
  ),
  Level(
    title: "Dire si une note est valide entre 0 et 20",
    levelNumber: 30,
    exercise: "Dire si une note est valide entre 0 et 20",
    explanation:
        "Ce niveau fait travailler une verification de validite. Il apprend a tester si une valeur respecte un domaine autorise.",
    questions: [
      Question(
        question: "En Pascal, comment verifier si une note est valide (entre 0 et 20) ?",
      options: [
        "if (note > 0) and (note < 20) then writeln(\"Valide\") else writeln(\"Invalide\");",
        "if (note >= 0) or (note <= 20) then writeln(\"Valide\") else writeln(\"Invalide\");",
        "if (note >= 0) and (note <= 20) then writeln(\"Valide\") else writeln(\"Invalide\");",
        "if (note >= 0) and (note <= 20) then writeln(\"Valide\") else writeln(\"Invalide\");",
      ],
      answerIndex: 2,
        explanation: "Les bornes sont inclusives.",
      ),
      Question(
        question: "Que signifie \"note <= 20\" ?",
      options: [
        "note strictement inferieur a 20",
        "note egal a 20",
        "note superieur a 20",
        "note inferieur ou egal a 20",
      ],
      answerIndex: 3,
        explanation: "\"<=\" signifie inferieur ou egal.",
      ),
      Question(
        question: "Quel message pour note = -1 ?",
      options: [
        "\"Invalide\"",
        "\"Valide\"",
        "Aucun message",
        "Erreur",
      ],
      answerIndex: 0,
        explanation: "-1 n\'est pas >=0.",
      ),
      Question(
        question: "Quel message pour note = 20 ?",
      options: [
        "\"Invalide\"",
        "\"Valide\"",
        "Aucun",
        "Erreur",
      ],
      answerIndex: 1,
        explanation: "20 est <=20, donc valide.",
      ),
      Question(
        question: "Peut-on utiliser \"if note in [0..20] then ...\" ?",
      options: [
        "Non, les ensembles ne supportent que les sous-ensembles",
        "Oui, mais seulement dans certaines versions",
        "Oui, si note est de type entier et qu on utilise un ensemble",
        "Non, il faut utiliser \"and\"",
      ],
      answerIndex: 2,
        explanation: "En Pascal, on peut utiliser \"in\" avec des ensembles (set).",
      ),
      Question(
        question: "Quel est l interet de ce test ?",
      options: [
        "Afficher un message",
        "Trier les notes",
        "Calculer une moyenne",
        "Eviter les valeurs incorrectes",
      ],
      answerIndex: 3,
        explanation: "C\'est une verification de validite.",
      ),
    ],
  ),
  Level(
    title: "Verifier si un nombre est multiple de 2 ou de 5",
    levelNumber: 31,
    exercise: "Verifier si un nombre est multiple de 2 ou de 5",
    explanation:
        "Ce niveau introduit une condition composee avec le ou logique. Il montre qu un seul des deux tests peut suffire.",
    questions: [
      Question(
        question: "En Pascal, comment tester si un nombre est multiple de 2 ou de 5 ?",
      options: [
        "if (nombre mod 2 = 0) or (nombre mod 5 = 0) then ...",
        "if (nombre mod 2 = 0) and (nombre mod 5 = 0) then ...",
        "if (nombre mod 2 = 0) xor (nombre mod 5 = 0) then ...",
        "if (nombre mod 2 = 0) or (nombre mod 5 = 0) then ...",
      ],
      answerIndex: 0,
        explanation: "On utilise \"or\" pour accepter l\'un ou l\'autre.",
      ),
      Question(
        question: "Quel operateur logique signifie \"ou\" ?",
      options: [
        "and",
        "or",
        "not",
        "xor",
      ],
      answerIndex: 1,
        explanation: "\"or\" est le OU logique.",
      ),
      Question(
        question: "Que vaut l expression pour nombre = 10 ?",
      options: [
        "Faux",
        "Erreur",
        "Vrai",
        "Indefini",
      ],
      answerIndex: 2,
        explanation: "10 est multiple de 2 et de 5, donc vrai.",
      ),
      Question(
        question: "Que vaut l expression pour nombre = 3 ?",
      options: [
        "Vrai",
        "Erreur",
        "Indefini",
        "Faux",
      ],
      answerIndex: 3,
        explanation: "3 n\'est multiple ni de 2 ni de 5.",
      ),
      Question(
        question: "Quelle est la sortie pour nombre = 5 ?",
      options: [
        "Vrai",
        "Faux",
        "Erreur",
        "Indefini",
      ],
      answerIndex: 0,
        explanation: "5 est multiple de 5.",
      ),
      Question(
        question: "Peut-on remplacer \"or\" par \"and\" ?",
      options: [
        "Oui, c est equivalent",
        "Non, car cela exigerait que les deux conditions soient vraies",
        "Oui, mais avec des parentheses",
        "Non, car \"and\" est plus lent",
      ],
      answerIndex: 1,
        explanation: "\"and\" est plus restrictif.",
      ),
    ],
  ),
  Level(
    title: "Dire si un mot commence par une voyelle",
    levelNumber: 32,
    exercise: "Dire si un mot commence par une voyelle",
    explanation:
        "Ce niveau applique une condition a une donnee textuelle. Il aide a comprendre qu on peut aussi tester des caracteres et non seulement des nombres.",
    questions: [
      Question(
        question: "En Pascal, comment tester si un mot commence par une voyelle ?",
      options: [
        "if (mot[1] = \"a\") or (mot[1] = \"e\") or ... then ...",
        "if mot[1] in [\"a\",\"e\",\"i\",\"o\",\"u\",\"y\"] then ...",
        "Toutes les reponses sont valides",
        "if mot[1] = \"a\" then ... else if mot[1] = \"e\" then ...",
      ],
      answerIndex: 2,
        explanation: "On peut utiliser \"or\", un ensemble, ou des if imbriques.",
      ),
      Question(
        question: "Comment acceder au premier caractere d une chaine ?",
      options: [
        "chaine[0]",
        "chaine.first",
        "chaine.charAt(0)",
        "chaine[1]",
      ],
      answerIndex: 3,
        explanation: "En Pascal, les chaines sont indexees a partir de 1.",
      ),
      Question(
        question: "Que vaut l expression \"Bonjour\"[1] ?",
      options: [
        "\"B\"",
        "\"o\"",
        "Erreur",
        "\"Bonjour\"",
      ],
      answerIndex: 0,
        explanation: "Le premier caractere est \"B\".",
      ),
      Question(
        question: "Comment declarer une variable pour stocker le premier caractere ?",
      options: [
        "var premiereLettre: String;",
        "var premiereLettre: Char;",
        "premiereLettre: Char;",
        "var premiereLettre: char;",
      ],
      answerIndex: 1,
        explanation: "Char est le type pour un seul caractere.",
      ),
      Question(
        question: "Quel est le resultat pour \"orange\" ?",
      options: [
        "Faux",
        "Erreur",
        "Vrai (commence par o)",
        "Indefini",
      ],
      answerIndex: 2,
        explanation: "o est une voyelle.",
      ),
      Question(
        question: "Faut-il gerer les majuscules ?",
      options: [
        "Oui, car la comparaison est sensible a la casse",
        "Non, Pascal ignore la casse",
        "Non, les voyelles sont toujours minuscules",
        "Oui, mais on peut convertir avec UpCase",
      ],
      answerIndex: 3,
        explanation: "On peut utiliser UpCase pour ignorer la casse.",
      ),
    ],
  ),
  Level(
    title: "Verifier si un nombre est entre deux bornes donnees",
    levelNumber: 33,
    exercise: "Verifier si un nombre est entre deux bornes donnees",
    explanation:
        "Ce niveau generalise les tests d intervalle. Il apprend a verifier une valeur entre une borne basse et une borne haute.",
    questions: [
      Question(
        question: "En Pascal, comment tester si un nombre est compris entre deux bornes (borneMin, borneMax) ?",
      options: [
        "if (nombre >= borneMin) and (nombre <= borneMax) then ...",
        "if (nombre >= borneMin) or (nombre <= borneMax) then ...",
        "if (nombre > borneMin) and (nombre < borneMax) then ...",
        "if (nombre >= borneMin) and (nombre <= borneMax) then ...",
      ],
      answerIndex: 0,
        explanation: "On utilise \"and\" pour combiner les deux bornes.",
      ),
      Question(
        question: "Que signifie \"borneMin\" et \"borneMax\" ?",
      options: [
        "Les deux nombres a comparer",
        "Les bornes de l intervalle",
        "Les limites de la boucle",
        "Les valeurs par defaut",
      ],
      answerIndex: 1,
        explanation: "Ce sont les bornes inferieure et superieure.",
      ),
      Question(
        question: "Quel operateur logique faut-il utiliser ?",
      options: [
        "or",
        "not",
        "and",
        "xor",
      ],
      answerIndex: 2,
        explanation: "Les deux conditions doivent etre vraies.",
      ),
      Question(
        question: "Que vaut le test pour nombre = 15, borneMin=10, borneMax=20 ?",
      options: [
        "Faux",
        "Erreur",
        "Indefini",
        "Vrai",
      ],
      answerIndex: 3,
        explanation: "15 est entre 10 et 20.",
      ),
      Question(
        question: "Que vaut le test pour nombre = 5 ?",
      options: [
        "Faux",
        "Vrai",
        "Erreur",
        "Indefini",
      ],
      answerIndex: 0,
        explanation: "5 est <10.",
      ),
      Question(
        question: "Peut-on ecrire une fonction generique pour ce test ?",
      options: [
        "Non, il faut recopier le code",
        "Oui, avec des parametres",
        "Oui, mais seulement pour les entiers",
        "Non, les fonctions n acceptent pas les comparaisons",
      ],
      answerIndex: 1,
        explanation: "On peut ecrire une fonction EstEntre(valeur, min, max: Integer): Boolean;",
      ),
    ],
  ),
  Level(
    title: "Dire si trois longueurs peuvent former un triangle",
    levelNumber: 34,
    exercise: "Dire si trois longueurs peuvent former un triangle",
    explanation:
        "Ce niveau introduit une condition basee sur plusieurs regles en meme temps. Il montre qu on peut verifier la validite d une situation geometrique simple.",
    questions: [
      Question(
        question: "En Pascal, comment tester si trois longueurs a, b, c peuvent former un triangle ?",
      options: [
        "if (a + b > c) or (a + c > b) or (b + c > a) then ...",
        "if (a + b > c) then ... else ...",
        "if (a + b > c) and (a + c > b) and (b + c > a) then writeln(\"Triangle\") else writeln(\"Impossible\");",
        "if (a > 0) and (b > 0) and (c > 0) then ...",
      ],
      answerIndex: 2,
        explanation: "Il faut que chaque somme de deux cotes soit superieure au troisieme.",
      ),
      Question(
        question: "Quel operateur logique relie les trois conditions ?",
      options: [
        "or",
        "not",
        "xor",
        "and",
      ],
      answerIndex: 3,
        explanation: "Toutes les conditions doivent etre vraies.",
      ),
      Question(
        question: "Que vaut le test pour a=3, b=4, c=5 ?",
      options: [
        "Vrai (triangle rectangle)",
        "Faux",
        "Erreur",
        "Indefini",
      ],
      answerIndex: 0,
        explanation: "3+4>5, 3+5>4, 4+5>3, donc vrai.",
      ),
      Question(
        question: "Que vaut le test pour a=1, b=1, c=3 ?",
      options: [
        "Vrai",
        "Faux",
        "Erreur",
        "Indefini",
      ],
      answerIndex: 1,
        explanation: "1+1 n\'est pas > 3.",
      ),
      Question(
        question: "Pourquoi cette condition est-elle necessaire ?",
      options: [
        "Pour que les longueurs soient positives",
        "Pour que les cotes soient entiers",
        "Pour respecter l inegalite triangulaire",
        "Pour que le triangle soit rectangle",
      ],
      answerIndex: 2,
        explanation: "C\'est la condition fondamentale d\'existence d\'un triangle.",
      ),
      Question(
        question: "Faut-il aussi verifier que les longueurs sont positives ?",
      options: [
        "Non, l inegalite triangulaire l implique",
        "Non, car Pascal accepte les nombres negatifs",
        "Oui, mais c est facultatif",
        "Oui, car une longueur negative n a pas de sens",
      ],
      answerIndex: 3,
        explanation: "En pratique, on verifie souvent que les cotes sont positifs.",
      ),
    ],
  ),
  Level(
    title: "Verifier si un caractere est une lettre",
    levelNumber: 35,
    exercise: "Verifier si un caractere est une lettre",
    explanation:
        "Ce niveau applique un test logique a un seul caractere. Il permet de raisonner sur des symboles simples et leurs categories.",
    questions: [
      Question(
        question: "En Pascal, comment tester si un caractere est une lettre (majuscule ou minuscule) ?",
      options: [
        "Toutes les reponses sont valides",
        "if (car >= \"A\") and (car <= \"Z\") or (car >= \"a\") and (car <= \"z\") then ...",
        "if (car in [\"A\"..\"Z\",\"a\"..\"z\"]) then ...",
        "if UpCase(car) in [\"A\"..\"Z\"] then ...",
      ],
      answerIndex: 0,
        explanation: "On peut utiliser des comparaisons, des ensembles ou UpCase.",
      ),
      Question(
        question: "Quel est le code ASCII de \"A\" ?",
      options: [
        "97",
        "65",
        "32",
        "0",
      ],
      answerIndex: 1,
        explanation: "Le code ASCII de \"A\" est 65.",
      ),
      Question(
        question: "Comment tester si un caractere est une majuscule ?",
      options: [
        "if (car >= \"a\") and (car <= \"z\") then ...",
        "if UpCase(car) = car then ...",
        "if (car >= \"A\") and (car <= \"Z\") then ...",
        "if car in [\"A\"..\"Z\"] then ...",
      ],
      answerIndex: 2,
        explanation: "L\'intervalle des majuscules va de \"A\" a \"Z\".",
      ),
      Question(
        question: "Que fait la fonction UpCase ?",
      options: [
        "Convertit une lettre en minuscule",
        "Teste si c est une majuscule",
        "Donne le code ASCII",
        "Convertit une lettre en majuscule",
      ],
      answerIndex: 3,
        explanation: "UpCase retourne la majuscule du caractere.",
      ),
      Question(
        question: "Quel est le resultat pour car = \"5\" ?",
      options: [
        "Faux (ce n est pas une lettre)",
        "Vrai",
        "Erreur",
        "Indefini",
      ],
      answerIndex: 0,
        explanation: "Le chiffre 5 n\'est pas une lettre.",
      ),
      Question(
        question: "Peut-on utiliser un ensemble pour tester ?",
      options: [
        "Non, les ensembles ne supportent pas les caracteres",
        "Oui, avec un ensemble de caracteres",
        "Oui, mais seulement avec des lettres",
        "Non, il faut utiliser des comparaisons",
      ],
      answerIndex: 1,
        explanation: "En Pascal, on peut utiliser \"car in [\"A\"..\"Z\",\"a\"..\"z\"]\".",
      ),
    ],
  ),
  Level(
    title: "Dire si une heure est le matin ou l apres midi",
    levelNumber: 36,
    exercise: "Dire si une heure est le matin ou l apres midi",
    explanation:
        "Ce niveau apprend a classer une valeur selon un seuil. Il montre comment un test simple peut separer deux grandes categories.",
    questions: [
      Question(
        question: "En Pascal, comment afficher \"Matin\" si l heure est < 12, sinon \"Apres-midi\" ?",
      options: [
        "if heure <= 12 then writeln(\"Matin\") else writeln(\"Apres-midi\");",
        "if heure >= 12 then writeln(\"Matin\") else writeln(\"Apres-midi\");",
        "if heure < 12 then writeln(\"Matin\") else writeln(\"Apres-midi\");",
        "if heure > 12 then writeln(\"Matin\") else writeln(\"Apres-midi\");",
      ],
      answerIndex: 2,
        explanation: "On utilise un seuil a 12 (exclu).",
      ),
      Question(
        question: "Que faire pour traiter 12 comme \"Midi\" ?",
      options: [
        "C est deja inclus dans \"Apres-midi\"",
        "On ne peut pas",
        "Changer le seuil",
        "Ajouter une condition supplementaire",
      ],
      answerIndex: 3,
        explanation: "On peut faire \"if heure < 12 then ... else if heure = 12 then ... else ...\".",
      ),
      Question(
        question: "Quel type de variable pour l heure ?",
      options: [
        "Integer",
        "Real",
        "String",
        "Boolean",
      ],
      answerIndex: 0,
        explanation: "L\'heure est souvent un entier (0-23).",
      ),
      Question(
        question: "Que vaut la sortie pour heure = 10 ?",
      options: [
        "\"Apres-midi\"",
        "\"Matin\"",
        "Aucun",
        "Erreur",
      ],
      answerIndex: 1,
        explanation: "10 < 12, donc Matin.",
      ),
      Question(
        question: "Que vaut la sortie pour heure = 15 ?",
      options: [
        "\"Matin\"",
        "Aucun",
        "\"Apres-midi\"",
        "Erreur",
      ],
      answerIndex: 2,
        explanation: "15 >= 12, donc Apres-midi.",
      ),
      Question(
        question: "Peut-on utiliser \"if heure in [0..11] then ...\" ?",
      options: [
        "Non, car l intervalle n est pas un ensemble",
        "Oui, mais seulement pour les entiers",
        "Non, il faut utiliser \"and\"",
        "Oui, avec un ensemble",
      ],
      answerIndex: 3,
        explanation: "On peut utiliser un ensemble de valeurs discretes.",
      ),
    ],
  ),
  Level(
    title: "Verifier si un nombre est divisible par 2 3 et 5",
    levelNumber: 37,
    exercise: "Verifier si un nombre est divisible par 2 3 et 5",
    explanation:
        "Ce niveau pousse plus loin les conditions composees. Il demande de verifier trois criteres de divisibilite en meme temps.",
    questions: [
      Question(
        question: "En Pascal, comment tester si un nombre est divisible par 2, 3 et 5 ?",
      options: [
        "if (nombre mod 30 = 0) then ...",
        "if (nombre mod 2 = 0) and (nombre mod 3 = 0) and (nombre mod 5 = 0) then ...",
        "if (nombre mod 2 = 0) or (nombre mod 3 = 0) or (nombre mod 5 = 0) then ...",
        "if nombre mod (2*3*5) = 0 then ...",
      ],
      answerIndex: 0,
        explanation: "C\'est equivalent a etre divisible par 30.",
      ),
      Question(
        question: "Quel operateur logique relie les trois conditions ?",
      options: [
        "or",
        "and",
        "not",
        "xor",
      ],
      answerIndex: 1,
        explanation: "Toutes doivent etre vraies.",
      ),
      Question(
        question: "Que vaut le test pour nombre = 30 ?",
      options: [
        "Faux",
        "Erreur",
        "Vrai",
        "Indefini",
      ],
      answerIndex: 2,
        explanation: "30 est divisible par 2,3,5.",
      ),
      Question(
        question: "Que vaut le test pour nombre = 10 ?",
      options: [
        "Vrai",
        "Erreur",
        "Indefini",
        "Faux",
      ],
      answerIndex: 3,
        explanation: "10 n\'est pas divisible par 3.",
      ),
      Question(
        question: "Peut-on ecrire \"if nombre mod 30 = 0 then ...\" ?",
      options: [
        "Oui, c est equivalent et plus simple",
        "Non, il faut tester chaque diviseur",
        "Oui, mais seulement si les diviseurs sont premiers entre eux",
        "Non, car 30 n est pas le produit",
      ],
      answerIndex: 0,
        explanation: "Le produit 2*3*5=30 est correct car ils sont premiers entre eux.",
      ),
      Question(
        question: "Pourquoi cette condition est-elle interessante ?",
      options: [
        "Elle est inutile",
        "Elle combine plusieurs regles",
        "Elle est toujours fausse",
        "Elle est toujours vraie",
      ],
      answerIndex: 1,
        explanation: "C\'est un bon exemple de condition composee.",
      ),
    ],
  ),
  Level(
    title: "Comparer deux mots et dire s ils sont identiques",
    levelNumber: 38,
    exercise: "Comparer deux mots et dire s ils sont identiques",
    explanation:
        "Ce niveau applique une comparaison simple a deux donnees textuelles. Il montre qu une condition peut aussi servir a verifier l egalite entre chaines.",
    questions: [
      Question(
        question: "En Pascal, comment tester si deux chaines sont identiques ?",
      options: [
        "if mot1 == mot2 then ...",
        "if strcomp(mot1, mot2) = 0 then ...",
        "if mot1 = mot2 then ...",
        "if mot1 eq mot2 then ...",
      ],
      answerIndex: 2,
        explanation: "L\'operateur \"=\" fonctionne pour les chaines.",
      ),
      Question(
        question: "Quelle instruction permet de lire deux mots ?",
      options: [
        "read(mot1, mot2);",
        "mot1 := readln; mot2 := readln;",
        "read(mot1); read(mot2);",
        "readln(mot1); readln(mot2);",
      ],
      answerIndex: 3,
        explanation: "On peut lire deux lignes successives avec readln.",
      ),
      Question(
        question: "Que vaut l expression \"Pascal\" = \"Pascal\" ?",
      options: [
        "Vrai",
        "Faux",
        "Erreur",
        "Indefini",
      ],
      answerIndex: 0,
        explanation: "Les chaines sont identiques.",
      ),
      Question(
        question: "Que vaut l expression \"Pascal\" = \"pascal\" ?",
      options: [
        "Vrai",
        "Faux",
        "Erreur",
        "Indefini",
      ],
      answerIndex: 1,
        explanation: "La comparaison est sensible a la casse.",
      ),
      Question(
        question: "Comment ignorer la casse lors de la comparaison ?",
      options: [
        "Utiliser LowerCase",
        "Utiliser une fonction speciale",
        "Utiliser UpCase sur chaque chaine",
        "On ne peut pas",
      ],
      answerIndex: 2,
        explanation: "On peut convertir les deux chaines en majuscules avant comparaison.",
      ),
      Question(
        question: "Quel message afficher si les mots sont identiques ?",
      options: [
        "write(\"Identiques\");",
        "writeln(\"Identiques\")",
        "write(\"Identiques\")",
        "writeln(\"Identiques\");",
      ],
      answerIndex: 3,
        explanation: "On utilise writeln pour un message sur une ligne.",
      ),
    ],
  ),
  Level(
    title: "Dire si un nombre est dans l intervalle moins 10 a 10",
    levelNumber: 39,
    exercise: "Dire si un nombre est dans l intervalle moins 10 a 10",
    explanation:
        "Ce niveau renforce encore les tests d intervalle avec des bornes negatives et positives. Il aide a raisonner proprement autour de zero.",
    questions: [
      Question(
        question: "En Pascal, comment tester si un nombre est compris entre -10 et 10 (inclus) ?",
      options: [
        "if (nombre >= -10) and (nombre <= 10) then ...",
        "if (nombre >= -10) or (nombre <= 10) then ...",
        "if (nombre > -10) and (nombre < 10) then ...",
        "if (nombre >= -10) and (nombre <= 10) then ...",
      ],
      answerIndex: 0,
        explanation: "On utilise \"and\" avec les bornes inclusives.",
      ),
      Question(
        question: "Que signifie \"nombre >= -10\" ?",
      options: [
        "nombre strictement superieur a -10",
        "nombre superieur ou egal a -10",
        "nombre egal a -10",
        "nombre inferieur a -10",
      ],
      answerIndex: 1,
        explanation: "\">=\" signifie superieur ou egal.",
      ),
      Question(
        question: "Quel est le resultat pour nombre = -5 ?",
      options: [
        "Faux",
        "Erreur",
        "Vrai",
        "Indefini",
      ],
      answerIndex: 2,
        explanation: "-5 est entre -10 et 10.",
      ),
      Question(
        question: "Quel est le resultat pour nombre = -15 ?",
      options: [
        "Vrai",
        "Erreur",
        "Indefini",
        "Faux",
      ],
      answerIndex: 3,
        explanation: "-15 < -10, donc hors intervalle.",
      ),
      Question(
        question: "Peut-on ecrire \"if abs(nombre) <= 10 then ...\" ?",
      options: [
        "Oui, c est equivalent et plus simple",
        "Non, abs ne fonctionne que pour les reels",
        "Oui, mais seulement pour les nombres positifs",
        "Non, il faut utiliser \"and\"",
      ],
      answerIndex: 0,
        explanation: "abs(n) <= 10 signifie que n est entre -10 et 10.",
      ),
      Question(
        question: "Quelle fonction calcule la valeur absolue ?",
      options: [
        "absolue",
        "abs",
        "absolute",
        "| |",
      ],
      answerIndex: 1,
        explanation: "La fonction standard est \"abs\".",
      ),
    ],
  ),
  Level(
    title: "Donner une appreciation selon une moyenne simple",
    levelNumber: 40,
    exercise: "Donner une appreciation selon une moyenne simple",
    explanation:
        "Ce niveau cloture la serie en classant une valeur selon plusieurs cas. Il renforce la logique des categories et des intervalles.",
    questions: [
      Question(
        question: "En Pascal, comment afficher une appreciation selon une moyenne (0-20) : \"Tres bien\" (>=16), \"Bien\" (14-15), \"Passable\" (12-13), \"Insuffisant\" (<12) ?",
      options: [
        "if moyenne >= 12 then writeln(\"Passable\") else if moyenne >= 14 then writeln(\"Bien\") else if moyenne >= 16 then writeln(\"Tres bien\") else writeln(\"Insuffisant\");",
        "if moyenne >= 16 then writeln(\"Tres bien\") else if moyenne >= 14 then writeln(\"Bien\") else if moyenne >= 12 then writeln(\"Passable\") else writeln(\"Insuffisant\")",
        "if moyenne >= 16 then writeln(\"Tres bien\") else if moyenne >= 14 then writeln(\"Bien\") else if moyenne >= 12 then writeln(\"Passable\") else writeln(\"Insuffisant\");",
        "if moyenne >= 16 then writeln(\"Tres bien\") else if moyenne >= 14 then writeln(\"Bien\") else if moyenne >= 12 then writeln(\"Passable\") else writeln(\"Insuffisant\");",
      ],
      answerIndex: 2,
        explanation: "On teste dans l\'ordre decroissant pour eviter les confusions.",
      ),
      Question(
        question: "Que vaut l appreciation pour moyenne = 15 ?",
      options: [
        "Tres bien",
        "Passable",
        "Insuffisant",
        "Bien",
      ],
      answerIndex: 3,
        explanation: "15 est >=14 mais <16, donc Bien.",
      ),
      Question(
        question: "Que vaut l appreciation pour moyenne = 11 ?",
      options: [
        "Insuffisant",
        "Passable",
        "Bien",
        "Tres bien",
      ],
      answerIndex: 0,
        explanation: "11 <12, donc Insuffisant.",
      ),
      Question(
        question: "Quelle structure alternative pourrait etre utilisee ?",
      options: [
        "case moyenne of 16..20: writeln(\"Tres bien\"); 14,15: writeln(\"Bien\"); 12,13: writeln(\"Passable\"); else writeln(\"Insuffisant\"); end;",
        "Toutes les reponses",
        "if moyenne in [16..20] then ... else if ...",
        "if moyenne >= 16 then ... else if moyenne >= 14 then ...",
      ],
      answerIndex: 1,
        explanation: "Case avec intervalles est une alternative.",
      ),
      Question(
        question: "Pourquoi l ordre des tests est-il important ?",
      options: [
        "Parce que c est plus rapide",
        "Parce que c est la seule facon",
        "Pour que les categories plus elevees ne soient pas prises par les plus basses",
        "Pour eviter les erreurs de syntaxe",
      ],
      answerIndex: 2,
        explanation: "Si on testait d abord moyenne >=12, une note de 18 serait classee \"Passable\".",
      ),
      Question(
        question: "Peut-on utiliser des intervalles dans un \"case\" ?",
      options: [
        "Non, le case ne supporte que des valeurs discretes",
        "Oui, mais seulement dans les versions modernes",
        "Non, il faut utiliser des if",
        "Oui, avec \"..\"",
      ],
      answerIndex: 3,
        explanation: "En Pascal, on peut ecrire \"case moyenne of 16..20: ...\".",
      ),
    ],
  ),
];