import 'package:learning/database/models/Docmodel.dart';
import 'package:learning/database/models/Question.dart';

final List<Docmodel> VariablesPascallist = [
  Docmodel(
    titre: 'Les types de base en Pascal',
    developpement:
        "En Pascal, chaque variable doit avoir un type adapte a ce qu elle va stocker. "
        "Un integer garde des nombres sans virgule, un real garde des valeurs decimales, un string garde du texte, un char garde une seule lettre, et un boolean garde vrai ou faux. "
        "Choisir le bon type evite les erreurs de calcul et rend le programme plus clair.",
    exemple:
        "program TypesBase;\n"
        "var\n"
        "  age : integer;\n"
        "  moyenne : real;\n"
        "  nom : string;\n"
        "  lettre : char;\n"
        "  admis : boolean;\n"
        "begin\n"
        "  age := 17;\n"
        "  moyenne := 14.5;\n"
        "  nom := 'Ali';\n"
        "  lettre := 'A';\n"
        "  admis := True;\n"
        "end.",
    questions: [
      Question(
        question:
            "Karim veut stocker la moyenne 13.75 dans une variable. Quel type doit-il choisir ?",
        options: [
          "real",
          "integer",
          "boolean",
          "char",
        ],
        answerIndex: 0,
        explanation:
            "Une moyenne avec une partie decimale doit etre stockee dans un real. Un integer couperait la partie apres la virgule.",
      ),
      Question(
        question:
            "Moussa stocke le mot Bonjour dans une variable. Quel type correspond le mieux ?",
        options: [
          "char",
          "string",
          "integer",
          "real",
        ],
        answerIndex: 1,
        explanation:
            "Un mot complet est une string. Un char ne garde qu un seul symbole comme B.",
      ),
      Question(
        question:
            "Issa veut memoriser si un eleve est admis ou non. Quel type est le plus logique ?",
        options: [
          "real",
          "string",
          "boolean",
          "integer",
        ],
        answerIndex: 2,
        explanation:
            "Quand la reponse attendue est vrai ou faux, le type boolean est le plus adapte.",
      ),
      Question(
        question:
            "Fatou declare note : integer puis stocke 14.5 dedans. Quel probleme apparait ?",
        options: [
          "Aucun, integer accepte toutes les valeurs",
          "Le programme transforme automatiquement la valeur en string",
          "La variable devient boolean",
          "La valeur ne correspond pas au type attendu",
        ],
        answerIndex: 3,
        explanation:
            "Une variable integer attend une valeur sans partie decimale. 14.5 ne respecte pas ce type.",
      ),
      Question(
        question:
            "Un eleve hesite entre string et char pour stocker la reponse O. Quelle est la meilleure reponse ?",
        options: [
          "char, parce qu il y a un seul symbole",
          "string, parce qu une lettre est toujours une phrase",
          "integer, parce que O ressemble a 0",
          "boolean, parce que la reponse est courte",
        ],
        answerIndex: 0,
        explanation:
            "Quand on stocke un seul symbole, le type char est plus precis que string.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Declarer et nommer correctement les variables',
    developpement:
        "Avant d utiliser une variable, il faut la declarer dans le bloc var. "
        "Le nom choisi doit etre clair, eviter les mots reserves, et montrer le role de la variable dans le programme. "
        "Une bonne declaration rend la lecture et le debogage beaucoup plus faciles.",
    exemple:
        "program Declaration;\n"
        "var\n"
        "  nomEleve : string;\n"
        "  noteMath : real;\n"
        "  nombreAbsences : integer;\n"
        "begin\n"
        "  nomEleve := 'Sara';\n"
        "  noteMath := 15.5;\n"
        "  nombreAbsences := 2;\n"
        "end.",
    questions: [
      Question(
        question:
            "Ali ecrit var if : integer;. Pourquoi cette declaration pose probleme ?",
        options: [
          "Parce que integer ne peut pas etre utilise ici comme mot-cle",
          "Parce que if est un mot reserve",
          "Parce que var ne se place pas apres begin",
          "Parce que les noms doivent etre en anglais",
        ],
        answerIndex: 1,
        explanation:
            "Les mots reserves comme if, for ou begin appartiennent au langage. Ils ne doivent pas etre reutilises comme noms.",
      ),
      Question(
        question:
            "Quel nom est le plus clair pour stocker l age d un client ?",
        options: [
          "x",
          "a",
          "ageClient",
          "temp",
        ],
        answerIndex: 2,
        explanation:
            "Un nom explicite comme ageClient aide a comprendre le role de la variable sans commentaire supplementaire.",
      ),
      Question(
        question:
            "Karim place une declaration de variable apres begin. Quel est le souci ?",
        options: [
          "Aucun, on peut declarer partout",
          "Il faut declarer apres end",
          "Seules les string peuvent etre declarees avant begin",
          "Les declarations doivent etre dans le bloc var avant begin",
        ],
        answerIndex: 3,
        explanation:
            "En Pascal, les declarations se font avant le bloc d instructions. C est une partie obligatoire de la structure.",
      ),
      Question(
        question:
            "Fatou declare deux variables note1 et note2 du meme type. Quelle ecriture est correcte dans un style clair ?",
        options: [
          "var note1, note2 : real;",
          "begin note1, note2 : real;",
          "const note1, note2 : real;",
          "note1 et note2 : real;",
        ],
        answerIndex: 0,
        explanation:
            "Quand plusieurs variables ont le meme type, on peut les regrouper sur une meme declaration dans le bloc var.",
      ),
      Question(
        question:
            "Issa declare resultatFinal mais ne l utilise jamais. Pourquoi est-ce une mauvaise habitude ?",
        options: [
          "Parce qu une variable inutilisee devient automatiquement boolean",
          "Parce qu une variable inutilisee rend le programme moins lisible",
          "Parce qu elle empeche les autres variables de fonctionner",
          "Parce qu un programme ne peut avoir qu une seule variable",
        ],
        answerIndex: 1,
        explanation:
            "Une variable inutile encombre le programme et fait perdre du temps pendant la lecture ou la correction.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Affectation avec l operateur :=',
    developpement:
        "L affectation sert a donner une valeur a une variable ou a mettre a jour cette valeur. "
        "En Pascal, on utilise := et non = pour affecter. "
        "Il faut bien distinguer l affectation, qui change une variable, de la comparaison, qui verifie si deux valeurs sont egales.",
    exemple:
        "program Affectation;\n"
        "var\n"
        "  a, b, somme : integer;\n"
        "begin\n"
        "  a := 7;\n"
        "  b := 5;\n"
        "  somme := a + b;\n"
        "  writeln(somme);\n"
        "end.",
    questions: [
      Question(
        question:
            "Moussa ecrit a = 5 pour stocker 5 dans a. Pourquoi ce n est pas la bonne ecriture ?",
        options: [
          "Parce que 5 doit etre entre guillemets",
          "Parce que a devrait etre une string",
          "Parce que = sert a comparer, pas a affecter",
          "Parce que Pascal n accepte pas les nombres",
        ],
        answerIndex: 2,
        explanation:
            "En Pascal, := sert a placer une valeur dans une variable. Le symbole = est reserve aux comparaisons.",
      ),
      Question(
        question:
            "Si a vaut 3 et qu on ecrit a := a + 2, quelle sera la nouvelle valeur de a ?",
        options: [
          "1",
          "2",
          "32",
          "5",
        ],
        answerIndex: 3,
        explanation:
            "Le programme prend l ancienne valeur de a, ajoute 2, puis range le resultat dans a. On obtient 5.",
      ),
      Question(
        question:
            "Karim veut copier la valeur de note dans resultat. Quelle ecriture est correcte ?",
        options: [
          "resultat := note",
          "resultat = note",
          "note := resultat := ",
          "resultat : note",
        ],
        answerIndex: 0,
        explanation:
            "Pour copier une valeur dans une autre variable, on utilise l operateur d affectation :=.",
      ),
      Question(
        question:
            "Un eleve calcule prixFinal := prix - remise avant d initialiser remise. Quel risque existe ?",
        options: [
          "Aucun, remise vaut toujours 0",
          "Le calcul utilise une valeur non preparee",
          "prixFinal devient automatiquement integer",
          "Le programme inverse prix et remise",
        ],
        answerIndex: 1,
        explanation:
            "Une variable doit etre lue ou affectee avant d etre utilisee dans un calcul, sinon le resultat devient faux ou instable.",
      ),
      Question(
        question:
            "Fatou ecrit moyenne := 14 puis moyenne := 16. Que contient moyenne a la fin ?",
        options: [
          "14",
          "15",
          "16",
          "1416",
        ],
        answerIndex: 2,
        explanation:
            "Une nouvelle affectation remplace l ancienne valeur. La variable garde donc 16 a la fin.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Les operateurs arithmetiques div et mod',
    developpement:
        "Pascal propose des operateurs utiles pour les calculs entiers. "
        "div donne le quotient entier d une division, tandis que mod donne le reste. "
        "Ces deux operateurs sont tres utiles pour tester la parite, la divisibilite et certains traitements mathematiques de base.",
    exemple:
        "program Operateurs;\n"
        "var\n"
        "  quotient, reste : integer;\n"
        "begin\n"
        "  quotient := 17 div 5;\n"
        "  reste := 17 mod 5;\n"
        "  writeln(quotient);\n"
        "  writeln(reste);\n"
        "end.",
    questions: [
      Question(
        question:
            "Karim calcule 24 mod 6 pour verifier si 24 est divisible par 6. Quel resultat doit-il obtenir ?",
        options: [
          "6",
          "4",
          "1",
          "0",
        ],
        answerIndex: 3,
        explanation:
            "Quand le reste vaut 0, cela signifie que la division tombe juste. 24 est donc divisible par 6.",
      ),
      Question(
        question:
            "Moussa s attend a obtenir 3.4 en calculant 17 div 5. Pourquoi il obtient 3 ?",
        options: [
          "Parce que div garde seulement le quotient entier",
          "Parce que div donne le reste",
          "Parce que div transforme les nombres en chaines",
          "Parce que 17 ne peut pas etre divise par 5",
        ],
        answerIndex: 0,
        explanation:
            "L operateur div coupe la partie decimale. Il ne garde que la partie entiere du quotient.",
      ),
      Question(
        question:
            "Issa veut savoir si 7 est pair. Quelle condition est la plus juste ?",
        options: [
          "7 div 2 = 0",
          "7 mod 2 = 1",
          "7 mod 2 = 0",
          "7 / 2 = 0",
        ],
        answerIndex: 1,
        explanation:
            "Un nombre impair laisse un reste de 1 quand on le divise par 2. Pour 7, 7 mod 2 vaut 1.",
      ),
      Question(
        question:
            "Fatou veut extraire le chiffre des unites du nombre 58. Quel operateur l aide le plus ?",
        options: [
          "div",
          "non",
          "mod",
          "ou",
        ],
        answerIndex: 2,
        explanation:
            "Le reste de 58 par 10 vaut 8. L operateur mod permet donc d obtenir le dernier chiffre.",
      ),
      Question(
        question:
            "Un eleve ecrit quotient := 19 mod 4. Quelle erreur de raisonnement fait-il s il attend 4 ?",
        options: [
          "Il confond integer et real",
          "Il oublie les parentheses",
          "Il utilise un mot reserve",
          "Il confond le reste avec le quotient",
        ],
        answerIndex: 3,
        explanation:
            "mod donne le reste, pas le quotient. Ici le quotient entier est 4, mais le reste est 3.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Les constantes en Pascal',
    developpement:
        "Une constante garde une valeur fixe pendant toute l execution du programme. "
        "Elle sert a nommer clairement une valeur importante comme PI, TVA ou MAX. "
        "Utiliser une constante rend le code plus lisible et evite de repeter des nombres sans explication.",
    exemple:
        "program Constantes;\n"
        "const\n"
        "  TVA = 19;\n"
        "  PI = 3.14;\n"
        "var\n"
        "  prixHT, prixTTC : real;\n"
        "begin\n"
        "  prixHT := 100;\n"
        "  prixTTC := prixHT + prixHT * TVA / 100;\n"
        "  writeln(prixTTC);\n"
        "end.",
    questions: [
      Question(
        question:
            "Issa veut changer la valeur de TVA au milieu du programme. Pourquoi cela pose probleme ?",
        options: [
          "Parce qu une constante ne doit pas etre modifiee",
          "Parce que TVA devrait etre un integer negatif",
          "Parce que les constantes se declarent avant begin",
          "Parce qu une constante ne peut jamais etre utilisee dans un calcul",
        ],
        answerIndex: 0,
        explanation:
            "Une constante est faite pour rester fixe. Si la valeur doit changer, il faut utiliser une variable.",
      ),
      Question(
        question:
            "Pourquoi nommer 19 par TVA est-il souvent meilleur que reecrire 19 partout ?",
        options: [
          "Parce que 19 sera calcule plus vite",
          "Parce que le code devient plus comprensible",
          "Parce que TVA remplace tous les reels",
          "Parce que le compilateur l exige toujours",
        ],
        answerIndex: 1,
        explanation:
            "Un nom explicite montre le sens de la valeur. Cela rend aussi les modifications plus simples si le taux change plus tard.",
      ),
      Question(
        question:
            "Karim veut une valeur qui ne change jamais dans sa boucle. Que doit-il privilegier ?",
        options: [
          "Une string vide",
          "Un boolean",
          "Une constante",
          "Une variable locale inutile",
        ],
        answerIndex: 2,
        explanation:
            "Quand une valeur doit rester fixe, la constante exprime cette intention plus clairement qu une variable.",
      ),
      Question(
        question:
            "Fatou declare PI dans le bloc var au lieu du bloc const. Quel est l inconvenient principal ?",
        options: [
          "PI ne pourra pas etre utilise dans les calculs",
          "Le programme deviendra boolean",
          "Le compilateur transformera PI en integer",
          "PI pourra etre modifie par erreur",
        ],
        answerIndex: 3,
        explanation:
            "Une valeur mathematique fixe doit etre protegee. La mettre dans var permet une modification accidentelle.",
      ),
      Question(
        question:
            "Moussa lit un programme avec MAX = 100 puis var note : integer. Que comprend-il tout de suite ?",
        options: [
          "Que MAX est une limite fixe",
          "Que MAX sera modifie dans la boucle",
          "Que note est une string",
          "Que MAX est une procedure",
        ],
        answerIndex: 0,
        explanation:
            "Une constante nommee MAX indique clairement une borne ou une valeur de reference stable.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Lire et afficher en Pascal',
    developpement:
        "Pour communiquer avec l utilisateur, Pascal utilise surtout readln, write et writeln. "
        "readln recupere une saisie, write affiche sans retour a la ligne, et writeln affiche avec un retour a la ligne. "
        "Un bon programme montre clairement ce qu il attend avant de lancer la lecture.",
    exemple:
        "program EntreeSortie;\n"
        "var\n"
        "  nom : string;\n"
        "  age : integer;\n"
        "begin\n"
        "  write('Entrez votre nom : ');\n"
        "  readln(nom);\n"
        "  write('Entrez votre age : ');\n"
        "  readln(age);\n"
        "  writeln('Bonjour ', nom);\n"
        "  writeln('Vous avez ', age, ' ans.');\n"
        "end.",
    questions: [
      Question(
        question:
            "Karim utilise readln('Entrez votre age : ', age). Pourquoi cette ecriture est-elle maladroite ?",
        options: [
          "Parce que age devrait etre une string",
          "Parce que readln sert a recevoir la valeur, pas a afficher la consigne",
          "Parce que readln ne fonctionne pas seulement avec writeln",
          "Parce que les guillemets sont interdits en Pascal",
        ],
        answerIndex: 1,
        explanation:
            "On affiche d abord le message avec write ou writeln, puis on appelle readln avec seulement la variable a remplir.",
      ),
      Question(
        question:
            "Quelle difference principale existe entre write et writeln ?",
        options: [
          "write n est pas reserve aux nombres",
          "writeln peut aussi afficher du texte",
          "writeln ajoute un retour a la ligne",
          "Il n y a aucune difference",
        ],
        answerIndex: 2,
        explanation:
            "writeln termine l affichage en passant a la ligne suivante, alors que write reste sur la meme ligne.",
      ),
      Question(
        question:
            "Issa oublie d afficher la question avant readln(note). Quel effet cela produit-il ?",
        options: [
          "La variable note devient automatiquement 0",
          "Le programme se transforme en boucle",
          "La lecture se fait deux fois",
          "L utilisateur doit saisir sans savoir quoi entrer",
        ],
        answerIndex: 3,
        explanation:
            "Sans consigne visible, l utilisateur ne sait pas quelle information doit etre saisie.",
      ),
      Question(
        question:
            "Fatou veut afficher le resultat de 3 + 4 directement a l ecran. Est-ce possible avec writeln ?",
        options: [
          "Oui, writeln peut afficher directement une expression",
          "Non, il faut une boucle avant",
          "Non, il faut transformer le resultat en constante",
          "Oui, mais seulement avec des chaines",
        ],
        answerIndex: 0,
        explanation:
            "Pascal peut afficher une expression directement si celle-ci est correcte et compatible avec l affichage.",
      ),
      Question(
        question:
            "Moussa lit plusieurs valeurs dans le meme programme. Peut-il appeler readln plusieurs fois ?",
        options: [
          "Non, un seul appel a readln est possible",
          "Oui, autant de fois que necessaire",
          "Oui, mais seulement avec des chaines",
          "Non, il faut tout lire dans une constante",
        ],
        answerIndex: 1,
        explanation:
            "Chaque saisie importante peut avoir son propre readln. C est meme la pratique normale dans un programme interactif.",
      ),
    ],
  ),
];

