import 'package:learning/database/models/Docmodel.dart';
import 'package:learning/database/models/Question.dart';

final List<Docmodel> ProgrammeBasePascallist = [
  Docmodel(
    titre: 'Le plus petit programme complet',
    developpement:
        "Un vrai programme Pascal a besoin d une structure minimale claire. "
        "On ecrit le nom du programme, puis le bloc begin...end avec les instructions. "
        "Meme un affichage tres simple suit deja cette logique complete.",
    exemple:
        "program Bonjour;\n"
        "begin\n"
        "  writeln('Bonjour');\n"
        "end.",
    questions: [
      Question(
        question:
            "Ali veut juste afficher Bonjour. Doit-il quand meme ecrire program et begin...end ?",
        options: [
          "Oui, car meme un petit programme a besoin de sa structure",
          "Non, writeln seul ne suffit pas a former tout le programme",
          "Non, mais seulement si le texte est court",
          "Oui, seulement si on utilise des variables",
        ],
        answerIndex: 0,
        explanation:
            "Le programme le plus simple garde quand meme la structure generale du langage. Cela aide a savoir ou commence et ou se termine l execution.",
      ),
      Question(
        question:
            "Pourquoi ce programme n a-t-il pas besoin du bloc var ?",
        options: [
          "Parce qu il n affiche rien",
          "Parce qu aucune valeur n est stockee dans une variable",
          "Parce que var n est pas necessaire ici",
          "Parce que Bonjour est un integer",
        ],
        answerIndex: 1,
        explanation:
            "Ici le message est fixe. Comme on ne memorise aucune donnee, aucune variable n est necessaire.",
      ),
      Question(
        question:
            "Moussa ecrit fin sans point final. Quel est le probleme principal ?",
        options: [
          "Le programme devient une procedure",
          "Le texte Bonjour ne pourra pas s afficher",
          "Le compilateur ne voit pas correctement la fin du programme principal",
          "Le mot begin devient inutile",
        ],
        answerIndex: 2,
        explanation:
            "Le point final apres fin fait partie de la fermeture normale du programme principal.",
      ),
      Question(
        question:
            "Dans ce petit programme, quelle instruction produit le resultat visible ?",
        options: [
          "program Bonjour;",
          "begin",
          "end.",
          "writeln('Bonjour');",
        ],
        answerIndex: 3,
        explanation:
            "L instruction writeln est celle qui envoie reellement le message a l ecran.",
      ),
      Question(
        question:
            "Fatou veut renommer le programme Bonjour par TestAffichage. Qu est-ce que cela change surtout ?",
        options: [
          "Le role du programme devient plus clair pour le lecteur",
          "Le texte affiche change automatiquement",
          "Le programme a besoin d une variable",
          "Le compilateur passe en mode real",
        ],
        answerIndex: 0,
        explanation:
            "Le nom du programme sert d abord a identifier le but du code. Un nom clair aide a la lecture.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Lire puis afficher une information',
    developpement:
        "Un programme interactif commence souvent par demander une information, la lire, puis l afficher. "
        "Cette structure simple installe deja la logique entree puis sortie. "
        "L utilisateur doit toujours comprendre ce qu il doit saisir.",
    exemple:
        "program NomUtilisateur;\n"
        "var\n"
        "  nom : string;\n"
        "begin\n"
        "  write('Entrez votre nom : ');\n"
        "  readln(nom);\n"
        "  writeln('Bonjour ', nom);\n"
        "end.",
    questions: [
      Question(
        question:
            "Karim oublie write('Entrez votre nom : ') avant readln(nom). Quel effet cela produit-il ?",
        options: [
          "Aucun, readln n affiche pas la question automatiquement",
          "L utilisateur doit saisir sans consigne claire",
          "Le nom devient toujours vide",
          "Le programme se bloque definitivement",
        ],
        answerIndex: 1,
        explanation:
            "Sans message avant la lecture, l utilisateur ne sait pas exactement ce qui est attendu.",
      ),
      Question(
        question:
            "Pourquoi la variable nom est-elle necessaire dans cet exemple ?",
        options: [
          "Pour remplacer writeln",
          "Pour fermer le programme",
          "Pour memoriser la valeur saisie avant de l afficher",
          "Pour transformer le texte en real",
        ],
        answerIndex: 2,
        explanation:
            "La valeur entree par l utilisateur doit etre stockee quelque part avant d etre reutilisee dans l affichage.",
      ),
      Question(
        question:
            "Issa ecrit readln('nom'); au lieu de readln(nom). Quelle est l erreur de logique ?",
        options: [
          "Il devrait utiliser mod",
          "Il oublie le mot programme",
          "Il declare trop de variables",
          "Il lit un texte fixe au lieu de remplir la variable nom",
        ],
        answerIndex: 3,
        explanation:
            "La lecture doit viser une variable. Ecrire 'nom' entre guillemets designe juste un texte, pas un emplacement de stockage.",
      ),
      Question(
        question:
            "Quel est l ordre le plus logique dans ce programme ?",
        options: [
          "declarer, demander, readln, afficher",
          "readln, write, var",
          "afficher, end, readln, begin",
          "var, afficher, program, readln",
        ],
        answerIndex: 0,
        explanation:
            "On declare la variable, on annonce la saisie, on lit la valeur, puis on affiche le resultat.",
      ),
      Question(
        question:
            "Pourquoi nom doit-il etre de type string dans ce cas ?",
        options: [
          "Parce qu un nom doit toujours etre boolean",
          "Parce qu un nom est du texte",
          "Parce qu une string peut contenir plusieurs caracteres",
          "Parce que readln ne choisit pas le type a ta place",
        ],
        answerIndex: 1,
        explanation:
            "Un nom est compose de lettres. Le type string est donc le plus adapte pour le stocker.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Calculer avec plusieurs variables',
    developpement:
        "Un programme complet ne se limite pas a lire et afficher. "
        "Il peut aussi faire un traitement entre l entree et la sortie, comme une addition. "
        "On retrouve alors tres clairement les trois temps : entree, calcul, affichage.",
    exemple:
        "program SommeDeuxNombres;\n"
        "var\n"
        "  a, b, somme : integer;\n"
        "begin\n"
        "  write('Premier nombre : ');\n"
        "  readln(a);\n"
        "  write('Deuxieme nombre : ');\n"
        "  readln(b);\n"
        "  somme := a + b;\n"
        "  writeln('Somme = ', somme);\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi utilise-t-on souvent une variable somme au lieu d afficher directement a + b ?",
        options: [
          "Parce que writeln peut afficher un calcul, mais stocker le resultat reste plus lisible",
          "Parce qu un programme doit toujours avoir trois variables",
          "Pour pouvoir garder et reutiliser le resultat",
          "Parce que a + b donne un texte",
        ],
        answerIndex: 2,
        explanation:
            "Stocker le resultat dans somme rend le programme plus lisible et permet de reutiliser cette valeur ensuite si besoin.",
      ),
      Question(
        question:
            "Moussa place somme := a + b avant les deux lire. Quel risque apparait ?",
        options: [
          "Aucun, la machine devine les valeurs",
          "Le programme affiche automatiquement 0",
          "La variable somme change de type",
          "Le calcul se fait avant que a et b aient des valeurs utiles",
        ],
        answerIndex: 3,
        explanation:
            "Une variable doit etre lue ou affectee avant d entrer dans un calcul. Sinon le resultat devient faux.",
      ),
      Question(
        question:
            "Fatou lit a et b, puis affiche seulement a. Quelle etape manque-t-il pour respecter l enonce ?",
        options: [
          "Le calcul de la somme puis son affichage",
          "Une boucle",
          "Une comparaison",
          "Une constante",
        ],
        answerIndex: 0,
        explanation:
            "L enonce demande un traitement precis : additionner deux nombres et afficher le resultat.",
      ),
      Question(
        question:
            "Si l enonce devient Demander deux real et afficher leur somme, quelle modification devient importante ?",
        options: [
          "Supprimer writeln",
          "Changer le type des variables vers real",
          "Mettre a et b en boolean",
          "Enlever la variable somme",
        ],
        answerIndex: 1,
        explanation:
            "Si les valeurs peuvent avoir une virgule, les variables doivent etre declarees avec un type real.",
      ),
      Question(
        question:
            "Quelle phrase resume le mieux ce programme ?",
        options: [
          "Je compare deux nombres puis j efface la memoire",
          "Je repete une action dix fois",
          "Je lis deux nombres, je les additionne, puis j affiche le resultat",
          "Je teste si un nombre est pair",
        ],
        answerIndex: 2,
        explanation:
            "Cette reformulation suit exactement la logique du programme : entree, traitement, sortie.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Organiser entree, traitement et sortie',
    developpement:
        "Beaucoup de programmes de base suivent le meme schema. "
        "D abord on recupere les informations, ensuite on les traite, enfin on affiche le resultat. "
        "Comprendre ce schema aide a lire un enonce et a construire un programme propre.",
    exemple:
        "program MoyenneDeuxNotes;\n"
        "var\n"
        "  n1, n2, moyenne : real;\n"
        "begin\n"
        "  write('Note 1 : ');\n"
        "  readln(n1);\n"
        "  write('Note 2 : ');\n"
        "  readln(n2);\n"
        "  moyenne := (n1 + n2) / 2;\n"
        "  writeln('Moyenne = ', moyenne);\n"
        "end.",
    questions: [
      Question(
        question:
            "Dans cet exemple, quelles lignes correspondent surtout a l entree ?",
        options: [
          "Les lignes avec moyenne := ...",
          "La ligne end.",
          "Le nom du programme seulement",
          "Les lignes avec write et readln des notes",
        ],
        answerIndex: 3,
        explanation:
            "L entree correspond aux informations recuperees aupres de l utilisateur, ici les deux notes.",
      ),
      Question(
        question:
            "Quelle ligne correspond au traitement principal ?",
        options: [
          "moyenne := (n1 + n2) / 2;",
          "write('Note 1 : ');",
          "readln(n2);",
          "end.",
        ],
        answerIndex: 0,
        explanation:
            "Le traitement est l operation qui transforme les donnees d entree en resultat.",
      ),
      Question(
        question:
            "Que represente la sortie dans ce programme ?",
        options: [
          "Le moment ou on declare les variables",
          "L affichage de la moyenne",
          "La formule de calcul",
          "Le nom MoyenneDeuxNotes",
        ],
        answerIndex: 1,
        explanation:
            "La sortie est le resultat visible a la fin du travail, ici l affichage de la moyenne.",
      ),
      Question(
        question:
            "Karim veut comprendre un nouvel enonce. Quelle methode est la plus utile ?",
        options: [
          "Chercher d abord la boucle cachee",
          "Remplacer toutes les variables par x",
          "Separer entree, traitement et sortie",
          "Ecrire directement le code final",
        ],
        answerIndex: 2,
        explanation:
            "Decouper l enonce en entree, traitement et sortie aide a clarifier la logique avant meme l ecriture du programme.",
      ),
      Question(
        question:
            "Pourquoi ce type de programme est-il pedagogiquement important ?",
        options: [
          "Parce qu il remplace toutes les conditions",
          "Parce qu il n utilise jamais de real",
          "Parce qu il interdit les erreurs",
          "Parce qu il montre la forme de base de nombreux exercices",
        ],
        answerIndex: 3,
        explanation:
            "Beaucoup d exercices scolaires reprennent exactement ce schema. Le maitriser donne une base solide.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Un programme avec plusieurs informations',
    developpement:
        "Quand un programme lit plusieurs donnees de types differents, il faut bien preparer les declarations et garder un ordre clair. "
        "Chaque variable doit representer une information precise. "
        "L affichage final peut ensuite combiner toutes ces informations dans une phrase coherente.",
    exemple:
        "program Profil;\n"
        "var\n"
        "  nom : string;\n"
        "  age : integer;\n"
        "  ville : string;\n"
        "begin\n"
        "  write('Nom : ');\n"
        "  readln(nom);\n"
        "  write('Age : ');\n"
        "  readln(age);\n"
        "  write('Ville : ');\n"
        "  readln(ville);\n"
        "  writeln('Je m appelle ', nom, ', j ai ', age, ' ans et je viens de ', ville);\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi age n est-il pas declare comme string dans cet exemple ?",
        options: [
          "Parce qu un age est une information numerique",
          "Parce que readln prefere toujours integer",
          "Parce que age doit servir de nom de programme",
          "Parce qu une string ne serait pas le type numerique le plus logique ici",
        ],
        answerIndex: 0,
        explanation:
            "Un age represente une valeur numerique. Le type integer est donc plus logique pour les futurs calculs ou comparaisons.",
      ),
      Question(
        question:
            "Issa inverse les lectures de age et ville mais garde les memes variables. Quel type de probleme peut apparaitre ?",
        options: [
          "Le programme deviendra une boucle",
          "Les informations seront rangees dans les mauvaises variables",
          "Le mot variable disparaitra",
          "Aucun, l ordre ne compte jamais",
        ],
        answerIndex: 1,
        explanation:
            "Si l on pose une question puis qu on lit dans la mauvaise variable, la logique du programme devient incoherente.",
      ),
      Question(
        question:
            "Que gagne-t-on a donner des noms clairs comme nom, age et ville ?",
        options: [
          "Le programme va plus vite",
          "On n a plus besoin de declarations",
          "Le programme se lit plus facilement",
          "Les chaines deviennent des entiers",
        ],
        answerIndex: 2,
        explanation:
            "Des noms explicites rendent le code plus simple a comprendre et a corriger.",
      ),
      Question(
        question:
            "Dans la phrase finale, quel est le role principal de writeln ?",
        options: [
          "Faire les calculs a la place des variables",
          "Lire automatiquement la ville",
          "Transformer le nom en boolean",
          "Assembler et afficher les informations lues",
        ],
        answerIndex: 3,
        explanation:
            "L affichage final sert a presenter ensemble les valeurs deja stockees dans les variables.",
      ),
      Question(
        question:
            "Quelle competence ce programme renforce surtout ?",
        options: [
          "La gestion de plusieurs entrees coherentes dans un meme programme",
          "Les tableaux a deux dimensions",
          "La recursion",
          "Les procedures par reference",
        ],
        answerIndex: 0,
        explanation:
            "Ce type d exercice apprend a structurer plusieurs informations sans se perdre dans les types ni dans l ordre des etapes.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Verifier et corriger un petit programme',
    developpement:
        "Lire un programme pas a pas est aussi important que l ecrire. "
        "Beaucoup d erreurs de debutant viennent d un mauvais ordre, d une variable oubliee ou d un type mal choisi. "
        "Prendre le temps de verifier chaque ligne aide a corriger rapidement.",
    exemple:
        "program Correction;\n"
        "var\n"
        "  a, b : integer;\n"
        "  moyenne : real;\n"
        "begin\n"
        "  write('A : ');\n"
        "  readln(a);\n"
        "  moyenne := (a + b) / 2;\n"
        "  write('B : ');\n"
        "  readln(b);\n"
        "  writeln(moyenne);\n"
        "end.",
    questions: [
      Question(
        question:
            "Quel est le defaut principal de ce programme de correction ?",
        options: [
          "Il utilise trop de variables",
          "Il calcule moyenne avant de lire b",
          "Il ne contient pas de writeln",
          "Il declare moyenne en real",
        ],
        answerIndex: 1,
        explanation:
            "Le calcul arrive trop tot. La variable b n a pas encore recu de valeur au moment ou moyenne est calculee.",
      ),
      Question(
        question:
            "Quelle correction simple faut-il appliquer d abord ?",
        options: [
          "Supprimer a",
          "Mettre moyenne en integer",
          "Lire b avant de calculer moyenne",
          "Remplacer readln par writeln",
        ],
        answerIndex: 2,
        explanation:
            "Pour calculer une moyenne correcte, les deux valeurs doivent etre deja connues.",
      ),
      Question(
        question:
            "Pourquoi le type real pour moyenne reste-t-il une bonne idee ici ?",
        options: [
          "Parce qu un real lit plus vite",
          "Parce que a et b sont entiers",
          "Parce qu un real ne remplace pas write",
          "Parce qu une moyenne peut avoir une partie decimale",
        ],
        answerIndex: 3,
        explanation:
            "Meme si a et b sont entiers, leur moyenne peut contenir une virgule, par exemple 13.5.",
      ),
      Question(
        question:
            "Que montre surtout cet exemple a un debutant ?",
        options: [
          "Qu il faut verifier l ordre logique des instructions",
          "Qu un programme n a jamais besoin de lire",
          "Qu il faut toujours utiliser une constante",
          "Qu une moyenne est une boucle",
        ],
        answerIndex: 0,
        explanation:
            "Un programme peut etre syntaxiquement proche du bon resultat, mais rester faux si l ordre des etapes ne respecte pas la logique.",
      ),
      Question(
        question:
            "Quelle bonne habitude aide a detecter ce type d erreur avant execution ?",
        options: [
          "Remplacer toutes les variables par 0",
          "Faire une petite trace manuelle des valeurs",
          "Supprimer end.",
          "Ne lire que la premiere ligne",
        ],
        answerIndex: 1,
        explanation:
            "Une trace permet de voir a quel moment chaque variable recoit une valeur et ou le raisonnement se casse.",
      ),
    ],
  ),
];
