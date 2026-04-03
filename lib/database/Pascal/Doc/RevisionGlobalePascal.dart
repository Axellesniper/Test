import 'package:learning/database/models/Docmodel.dart';
import 'package:learning/database/models/Question.dart';

final List<Docmodel> RevisionGlobalePascallist = [
  Docmodel(
    titre: 'Relire un programme complet',
    developpement:
        "La revision globale commence par la lecture d un programme entier. "
        "Il faut savoir reperer les declarations, comprendre l ordre des instructions et identifier le schema entree, traitement, sortie. "
        "Cette competence permet deja de juger si la logique generale est saine.",
    exemple:
        "program BilanSimple;\n"
        "var\n"
        "  n1, n2, moyenne : real;\n"
        "begin\n"
        "  readln(n1);\n"
        "  readln(n2);\n"
        "  moyenne := (n1 + n2) / 2;\n"
        "  writeln(moyenne);\n"
        "end.",
    questions: [
      Question(
        question:
            "Quelle est la premiere chose utile a verifier dans ce programme ?",
        options: [
          "Les donnees lues, le calcul puis l affichage final",
          "Le nombre de commentaires",
          "La presence d une procedure",
          "La taille d un tableau",
        ],
        answerIndex: 0,
        explanation:
            "Sur un programme simple, la lecture entree / traitement / sortie donne tres vite une vue d ensemble correcte.",
      ),
      Question(
        question:
            "Pourquoi moyenne est-elle de type real ?",
        options: [
          "Parce qu une moyenne doit etre une string",
          "Parce que le resultat d une moyenne peut avoir une partie decimale",
          "Parce qu elle est affichee",
          "Parce que n1 et n2 sont obligatoirement boolean",
        ],
        answerIndex: 1,
        explanation:
            "Une moyenne comme 13.5 doit pouvoir etre representee sans perte, d ou le choix du type real.",
      ),
      Question(
        question:
            "Quel est le traitement central du programme ?",
        options: [
          "readln(n1);",
          "readln(n2);",
          "moyenne := (n1 + n2) / 2;",
          "end.",
        ],
        answerIndex: 2,
        explanation:
            "Cette ligne transforme les entrees en un resultat calcule.",
      ),
      Question(
        question:
            "Pourquoi ce programme est-il un bon exemple de base complete ?",
        options: [
          "Parce qu il contient toutes les notions du langage",
          "Parce qu il remplace les conditions",
          "Parce qu il n utilise aucune variable",
          "Parce qu il montre les trois etapes classiques d un petit programme",
        ],
        answerIndex: 3,
        explanation:
            "Il condense en quelques lignes la logique la plus frequente des premiers exercices.",
      ),
      Question(
        question:
            "Quel reflexe faut-il retenir ici ?",
        options: [
          "Chercher d abord le fil logique general avant les details",
          "Commencer toujours par la derniere ligne",
          "Ignorer les declarations",
          "Chercher une recursion meme si elle n existe pas",
        ],
        answerIndex: 0,
        explanation:
            "La comprehension globale vient avant la micro-correction des details.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Choisir la bonne structure pour le bon probleme',
    developpement:
        "La revision finale doit permettre de choisir l outil adapte sans hesitation. "
        "Selon le probleme, on aura besoin d un simple calcul, d une condition, d une boucle, d un tableau ou d un sous-programme. "
        "Un bon programme est souvent celui qui choisit la structure la plus simple possible.",
    exemple:
        "program ChoixStructures;\n"
        "type\n"
        "  TNotes = array[1..3] of real;\n"
        "var\n"
        "  i, n : integer;\n"
        "  notes : TNotes;\n"
        "\n"
        "function carre(x : real) : real;\n"
        "begin\n"
        "  carre := x * x;\n"
        "end;\n"
        "\n"
        "begin\n"
        "  for i := 1 to 3 do\n"
        "    readln(notes[i]);\n"
        "  readln(n);\n"
        "  if n mod 2 = 0 then\n"
        "    writeln('Pair')\n"
        "  else\n"
        "    writeln('Impair');\n"
        "  writeln(carre(notes[1]));\n"
        "end.",
    questions: [
      Question(
        question:
            "Quel choix semble le plus logique pour verifier si un nombre est pair ?",
        options: [
          "Un tableau",
          "Une condition",
          "Une procedure vide",
          "Une constante",
        ],
        answerIndex: 1,
        explanation:
            "On doit prendre une decision a partir de la valeur du nombre. La condition est donc l outil central.",
      ),
      Question(
        question:
            "Quel choix semble naturel pour afficher les nombres de 1 a 100 ?",
        options: [
          "Une constante",
          "Une fonction recursive obligatoire",
          "Une boucle",
          "Un tableau vide",
        ],
        answerIndex: 2,
        explanation:
            "Il s agit d une repetition connue. Une boucle est donc la meilleure structure.",
      ),
      Question(
        question:
            "Quand un tableau devient-il utile ?",
        options: [
          "Quand on veut seulement afficher Bonjour",
          "Quand on remplace le bloc var",
          "Quand on n a aucune donnee",
          "Quand on doit stocker plusieurs valeurs du meme type",
        ],
        answerIndex: 3,
        explanation:
            "Le tableau sert avant tout a organiser une collection de donnees semblables.",
      ),
      Question(
        question:
            "Quand pense-t-on naturellement a une fonction ?",
        options: [
          "Quand on veut produire une valeur reutilisable",
          "Quand on veut seulement fermer le programme",
          "Quand on n a pas de calcul",
          "Quand on veut toujours afficher",
        ],
        answerIndex: 0,
        explanation:
            "Une fonction prend tout son sens quand son resultat doit etre reutilise ailleurs dans le code.",
      ),
      Question(
        question:
            "Quelle idee generale faut-il garder ?",
        options: [
          "Il faut toujours tout melanger",
          "Le bon outil depend du vrai besoin du probleme",
          "Une boucle suffit a tout",
          "Une fonction remplace toutes les autres structures",
        ],
        answerIndex: 1,
        explanation:
            "Choisir une structure adaptee rend le programme plus simple, plus juste et plus lisible.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Reperer les erreurs logiques globales',
    developpement:
        "Dans un programme complet, les erreurs les plus dangereuses sont souvent logiques. "
        "Le code peut compiler tout en donnant un mauvais resultat. "
        "La revision globale apprend donc a verifier l ordre, les bornes, les cas limites et les retours de fonction.",
    exemple:
        "program ErreurGlobale;\n"
        "var\n"
        "  a, b, moyenne : real;\n"
        "begin\n"
        "  readln(a);\n"
        "  moyenne := (a + b) / 2;\n"
        "  readln(b);\n"
        "  writeln(moyenne);\n"
        "end.",
    questions: [
      Question(
        question:
            "Quel est le vrai defaut de ce programme ?",
        options: [
          "Il utilise des reels",
          "Il affiche un resultat",
          "Il calcule moyenne avant d avoir lu b",
          "Il declare trop peu de variables",
        ],
        answerIndex: 2,
        explanation:
            "Le probleme n est pas la syntaxe mais l ordre logique des instructions.",
      ),
      Question(
        question:
            "Pourquoi ce type d erreur est-il trompeur ?",
        options: [
          "Parce qu elle empeche toujours la compilation",
          "Parce qu elle change les types automatiquement",
          "Parce qu elle supprime les saisies",
          "Parce qu elle peut sembler correcte a l oeil rapide alors que le raisonnement est faux",
        ],
        answerIndex: 3,
        explanation:
            "Une erreur logique est souvent discrete : le code ressemble a une solution, mais le resultat sera faux.",
      ),
      Question(
        question:
            "Quelle correction minimale faut-il faire ici ?",
        options: [
          "Lire b avant de calculer moyenne",
          "Mettre moyenne en integer",
          "Supprimer writeln",
          "Enlever le mot program",
        ],
        answerIndex: 0,
        explanation:
            "Le calcul doit arriver apres la lecture complete des donnees necessaires.",
      ),
      Question(
        question:
            "Quelle methode aide a detecter rapidement ce genre de bug ?",
        options: [
          "Changer tous les noms",
          "Tracer les valeurs des variables ligne par ligne",
          "Ajouter une boucle",
          "Supprimer les types",
        ],
        answerIndex: 1,
        explanation:
            "La trace manuelle montre vite qu une variable est utilisee avant d avoir recu une vraie valeur.",
      ),
      Question(
        question:
            "Que faut-il retenir ici ?",
        options: [
          "La syntaxe suffit toujours a garantir le bon resultat",
          "Les erreurs logiques n existent pas",
          "Un code presque juste peut rester faux si l ordre logique est mauvais",
          "Il faut toujours recommencer de zero",
        ],
        answerIndex: 2,
        explanation:
            "La logique du programme vaut autant que sa syntaxe. Les deux doivent etre correctes.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Revision d un programme avec boucle et condition',
    developpement:
        "Les exercices les plus courants combinent repetition et choix. "
        "Cette revision globale rappelle comment une boucle peut parcourir plusieurs valeurs et une condition filtrer certains cas. "
        "Comprendre cette combinaison est essentiel pour les exercices reels.",
    exemple:
        "program Positifs;\n"
        "var\n"
        "  i, nbPos : integer;\n"
        "  x : real;\n"
        "begin\n"
        "  nbPos := 0;\n"
        "  for i := 1 to 5 do\n"
        "  begin\n"
        "    readln(x);\n"
        "    if x > 0 then\n"
        "      nbPos := nbPos + 1;\n"
        "  end;\n"
        "  writeln(nbPos);\n"
        "end.",
    questions: [
      Question(
        question:
            "Quel est le role principal de la boucle dans ce programme ?",
        options: [
          "Calculer une moyenne",
          "Declarer les variables",
          "Remplacer la condition",
          "Repeter la lecture et le test sur plusieurs valeurs",
        ],
        answerIndex: 3,
        explanation:
            "La boucle fait repasser le programme cinq fois par la meme sequence : lire puis tester.",
      ),
      Question(
        question:
            "Quel est le role principal de la condition x > 0 ?",
        options: [
          "Selectionner seulement les valeurs positives",
          "Arreter la boucle",
          "Changer le type de x",
          "Afficher toutes les valeurs",
        ],
        answerIndex: 0,
        explanation:
            "La condition sert a filtrer les valeurs qui doivent etre comptees dans nbPos.",
      ),
      Question(
        question:
            "Pourquoi nbPos est-il initialise a 0 ?",
        options: [
          "Parce qu il ne doit jamais changer",
          "Parce qu aucun positif n a encore ete compte au debut",
          "Parce que x vaut 0",
          "Parce que la boucle l exige",
        ],
        answerIndex: 1,
        explanation:
            "Comme tout compteur, nbPos part de zero avant de rencontrer les cas a compter.",
      ),
      Question(
        question:
            "Quel schema complet retrouve-t-on ici ?",
        options: [
          "Tableau + recursion + procedure",
          "Const + case + string",
          "Boucle + condition + compteur",
          "Programme sans traitement",
        ],
        answerIndex: 2,
        explanation:
            "C est l un des schemas les plus frequents des exercices d algorithmique et de Pascal.",
      ),
      Question(
        question:
            "Que doit retenir un eleve de cette combinaison ?",
        options: [
          "Une boucle remplace la condition",
          "Un compteur remplace le tableau",
          "La condition doit toujours etre a l exterieur",
          "Une boucle parcourt, une condition selectionne, un compteur mesure",
        ],
        answerIndex: 3,
        explanation:
            "Chaque outil garde son role propre, et leur combinaison construit un programme plus riche.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Revision d un programme modulaire',
    developpement:
        "Un bon programme final peut etre decoupe en plusieurs sous-programmes. "
        "Cette organisation devient importante des que les traitements se repetent ou que le code grandit. "
        "La revision globale verifie qu on comprend le role de chaque unite dans l ensemble.",
    exemple:
        "program Modularite;\n"
        "type\n"
        "  TNotes = array[1..4] of real;\n"
        "var\n"
        "  notes : TNotes;\n"
        "  m : real;\n"
        "\n"
        "procedure lireNotes(var t : TNotes);\n"
        "var\n"
        "  i : integer;\n"
        "begin\n"
        "  for i := 1 to 4 do\n"
        "    readln(t[i]);\n"
        "end;\n"
        "\n"
        "function moyenne(t : TNotes) : real;\n"
        "var\n"
        "  i : integer;\n"
        "  somme : real;\n"
        "begin\n"
        "  somme := 0;\n"
        "  for i := 1 to 4 do\n"
        "    somme := somme + t[i];\n"
        "  moyenne := somme / 4;\n"
        "end;\n"
        "\n"
        "begin\n"
        "  lireNotes(notes);\n"
        "  m := moyenne(notes);\n"
        "  writeln(m);\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi lireNotes est-elle une procedure dans cette organisation ?",
        options: [
          "Parce qu elle agit sur le tableau a remplir",
          "Parce qu elle retourne une moyenne",
          "Parce qu elle ne peut pas avoir de parametres",
          "Parce qu elle remplace le programme principal",
        ],
        answerIndex: 0,
        explanation:
            "Son role est une action de saisie et non le renvoi d une valeur numerique autonome.",
      ),
      Question(
        question:
            "Pourquoi moyenne est-elle une fonction ?",
        options: [
          "Parce qu elle affiche des lignes",
          "Parce qu elle doit fournir une valeur calculee",
          "Parce qu elle modifie le tableau directement",
          "Parce qu elle n a pas de boucle",
        ],
        answerIndex: 1,
        explanation:
            "La moyenne est un resultat que le programme principal pourra reutiliser, afficher ou comparer.",
      ),
      Question(
        question:
            "Quel benefice principal apporte cette modularite ?",
        options: [
          "Les variables ne servent plus",
          "Les tableaux disparaissent",
          "Chaque bloc a un role clair et le programme principal devient plus simple",
          "On n a plus besoin de tests",
        ],
        answerIndex: 2,
        explanation:
            "Un gros programme devient plus lisible quand il est decoupe en unites simples et bien nommees.",
      ),
      Question(
        question:
            "Que doit-on verifier en relisant un programme modulaire ?",
        options: [
          "Seulement la longueur des noms",
          "Seulement la premiere procedure",
          "Uniquement la derniere ligne",
          "Le role de chaque sous-programme et la facon dont ils cooperent",
        ],
        answerIndex: 3,
        explanation:
            "Comprendre l architecture globale est aussi important que comprendre chaque ligne localement.",
      ),
      Question(
        question:
            "Quel message final en tirer ?",
        options: [
          "La modularite rend les programmes Pascal plus clairs, plus testables et plus maintenables",
          "Elle complique toujours le code",
          "Elle n est utile qu avec les tableaux",
          "Elle remplace l algorithmique",
        ],
        answerIndex: 0,
        explanation:
            "Une bonne decoupe du code est un vrai signe de maturite dans la construction d un programme.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Bilan final et methode de relecture',
    developpement:
        "La revision globale se termine par une methode simple pour relire n importe quel programme Pascal. "
        "Il faut verifier les types, les declarations, l ordre logique, les structures de controle, les sous-programmes et les cas limites. "
        "Cette habitude de relecture fait gagner beaucoup de temps au moment des exercices et des corrections.",
    exemple:
        "program Relecture;\n"
        "var\n"
        "  i, nbPairs : integer;\n"
        "  t : array[1..4] of integer;\n"
        "\n"
        "function estPair(x : integer) : boolean;\n"
        "begin\n"
        "  estPair := x mod 2 = 0;\n"
        "end;\n"
        "\n"
        "begin\n"
        "  nbPairs := 0;\n"
        "  for i := 1 to 4 do\n"
        "  begin\n"
        "    readln(t[i]);\n"
        "    if estPair(t[i]) then\n"
        "      nbPairs := nbPairs + 1;\n"
        "  end;\n"
        "  writeln(nbPairs);\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi commencer une relecture par les entrees du programme ?",
        options: [
          "Parce qu elles suffisent a corriger tous les bugs",
          "Parce qu elles definissent les donnees sur lesquelles tout le reste repose",
          "Parce qu elles remplacent les calculs",
          "Parce que end. en depend",
        ],
        answerIndex: 1,
        explanation:
            "Si les donnees lues sont mal comprises ou mal preparees, tout le raisonnement suivant peut etre faux.",
      ),
      Question(
        question:
            "Pourquoi faut-il verifier les cas limites en fin de relecture ?",
        options: [
          "Parce qu ils sont decoratifs",
          "Parce qu ils remplacent les tests",
          "Parce qu ils revelent souvent les erreurs de conditions ou de bornes",
          "Parce qu ils ne concernent que les tableaux",
        ],
        answerIndex: 2,
        explanation:
            "Les valeurs limites sont celles qui mettent le plus vite en evidence les oublis ou les comparateurs mal choisis.",
      ),
      Question(
        question:
            "Quel bon reflexe garde-t-on pour les fonctions ?",
        options: [
          "Verifier seulement leur nom",
          "Eviter de les relire",
          "Les remplacer par des procedures",
          "Verifier qu elles recoivent les bons parametres et renvoient bien une valeur",
        ],
        answerIndex: 3,
        explanation:
            "Une fonction mal parametree ou sans retour correct devient inutile ou fausse meme si sa structure semble bonne.",
      ),
      Question(
        question:
            "Quel bon reflexe garde-t-on pour les boucles et les tableaux ?",
        options: [
          "Verifier les bornes, les indices et les initialisations",
          "Changer une boucle sans verifier la logique",
          "Utiliser seulement le premier element",
          "Eviter les compteurs",
        ],
        answerIndex: 0,
        explanation:
            "Ce sont les points qui causent le plus souvent des erreurs de logique dans les parcours et les statistiques.",
      ),
      Question(
        question:
            "Que doit retenir l eleve de tout le cours Pascal ?",
        options: [
          "La syntaxe seule suffit",
          "Un programme juste nait d une logique claire, d une bonne structure et d une relecture rigoureuse",
          "Les exemples remplacent la comprehension",
          "Il faut memoriser sans raisonner",
        ],
        answerIndex: 1,
        explanation:
            "La vraie maitrise ne vient pas seulement de la memoire, mais de la capacite a relire, comprendre et justifier chaque partie du programme.",
      ),
    ],
  ),
];
