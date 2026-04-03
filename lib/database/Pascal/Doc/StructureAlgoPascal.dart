import 'package:learning/database/models/Docmodel.dart';
import 'package:learning/database/models/Question.dart';

final List<Docmodel> StructureAlgoPascallist = [
  Docmodel(
    titre: 'La structure generale d un programme Pascal',
    developpement:
        "Un programme Pascal suit un ordre precis : le nom du programme, puis les constantes et variables si elles existent, puis le bloc begin...end. "
        "Cette structure aide le compilateur a comprendre ce qui est declare et ce qui doit etre execute. "
        "Quand cet ordre est casse, des erreurs de syntaxe apparaissent rapidement.",
    exemple:
        "program Bonjour;\n"
        "var\n"
        "  nom : string;\n"
        "begin\n"
        "  write('Nom : ');\n"
        "  readln(nom);\n"
        "  writeln('Bonjour ', nom);\n"
        "end.",
    questions: [
      Question(
        question:
            "Karim place une instruction write avant le mot begin. Quel est le probleme ?",
        options: [
          "Les instructions doivent etre dans le bloc begin...end",
          "write doit toujours venir apres end",
          "Le nom du programme devient faux",
          "Le mot var devient facultatif",
        ],
        answerIndex: 0,
        explanation:
            "Le bloc begin...end contient les instructions executables. En dehors de lui, on place surtout les declarations.",
      ),
      Question(
        question:
            "Pourquoi le nom du programme est-il utile meme si l ordinateur peut compiler sans le comprendre humainement ?",
        options: [
          "Parce qu il remplace toutes les variables",
          "Parce qu il sert a identifier le but du programme",
          "Parce qu il devient une constante automatique",
          "Parce qu il choisit le type des calculs",
        ],
        answerIndex: 1,
        explanation:
            "Un nom clair aide l humain a comprendre le role du programme avant meme de lire les lignes suivantes.",
      ),
      Question(
        question:
            "Issa oublie le point final apres fin. Pourquoi cela peut poser un souci ?",
        options: [
          "Parce que le point transforme le programme en fonction",
          "Parce que le point declare une variable",
          "Parce que fin. marque la vraie fin du programme",
          "Parce que sans point on change de langage",
        ],
        answerIndex: 2,
        explanation:
            "En Pascal et dans beaucoup de variantes scolaires, fin. sert a fermer proprement le programme principal.",
      ),
      Question(
        question:
            "Moussa met le bloc var apres begin. Quel est le bon reflexe a avoir ?",
        options: [
          "Laisser ainsi, c est equivalent",
          "Transformer toutes les variables en constantes",
          "Supprimer le mot var",
          "Remonter les declarations avant begin",
        ],
        answerIndex: 3,
        explanation:
            "Les declarations doivent etre connues avant l execution des instructions. C est pour cela qu elles viennent avant begin.",
      ),
      Question(
        question:
            "Fatou veut savoir quelle partie du programme est l en tete. Quelle reponse est la plus juste ?",
        options: [
          "Le nom du programme et les blocs de declaration",
          "Seulement le premier write",
          "Le dernier calcul",
          "La boucle principale uniquement",
        ],
        answerIndex: 0,
        explanation:
            "L en tete regroupe surtout l identification du programme et ce qui prepare l execution, comme les declarations.",
      ),
    ],
  ),
  Docmodel(
    titre: 'L ordre des sections dans Pascal',
    developpement:
        "La structure ne repose pas seulement sur les mots cles, mais aussi sur leur ordre. "
        "On ne melange pas les declarations et les instructions. "
        "Quand l ordre est respecte, le programme devient plus facile a lire et a verifier.",
    exemple:
        "program OrdreSections;\n"
        "const\n"
        "  MAX = 10;\n"
        "var\n"
        "  i : integer;\n"
        "begin\n"
        "  i := 1;\n"
        "  writeln(i);\n"
        "end.",
    questions: [
      Question(
        question:
            "Quel bloc vient avant le bloc var quand on a des constantes a declarer ?",
        options: [
          "begin",
          "const",
          "procedure",
          "case",
        ],
        answerIndex: 1,
        explanation:
            "Quand un programme utilise des constantes, on les declare avant les variables car elles font partie de la preparation du programme.",
      ),
      Question(
        question:
            "Karim melange declarations et affectations dans le meme bloc. Pourquoi ce n est pas une bonne habitude ?",
        options: [
          "Parce que les affectations deviennent booleennes",
          "Parce que les constantes se changent toutes seules",
          "Parce que le programme devient moins lisible et plus fragile",
          "Parce que les boucles ne fonctionneront plus",
        ],
        answerIndex: 2,
        explanation:
            "Separer les declarations des instructions permet de comprendre rapidement ce que le programme prepare et ce qu il execute.",
      ),
      Question(
        question:
            "Issa lit un programme et veut reperer vite les variables disponibles. Ou doit-il regarder en premier ?",
        options: [
          "Dans les writeln",
          "Dans les commentaires finaux",
          "Dans le point final",
          "Dans le bloc var",
        ],
        answerIndex: 3,
        explanation:
            "Le bloc var rassemble les declarations et permet d identifier rapidement les donnees manipulees.",
      ),
      Question(
        question:
            "Fatou veut placer une procedure avant le bloc principal du programme. Est-ce coherent dans une organisation claire ?",
        options: [
          "Oui, les sous-programmes se placent avant le bloc principal",
          "Non, il faut les ecrire apres end.",
          "Non, une procedure ne se place pas dans var",
          "Oui, mais seulement apres la boucle principale",
        ],
        answerIndex: 0,
        explanation:
            "Dans une organisation classique, les sous-programmes sont declares avant le bloc principal pour etre connus au moment de l appel.",
      ),
      Question(
        question:
            "Pourquoi l ordre des sections aide-t-il aussi pendant le debogage ?",
        options: [
          "Parce qu il change les resultats des calculs",
          "Parce qu on sait ou chercher chaque type d information",
          "Parce qu il remplace les commentaires",
          "Parce qu il supprime les erreurs logiques",
        ],
        answerIndex: 1,
        explanation:
            "Quand chaque information a sa place, on retrouve plus vite les declarations, les calculs ou les appels de procedures.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Commentaires et lisibilite',
    developpement:
        "Un commentaire sert a expliquer une intention ou a clarifier une partie sensible du programme. "
        "Il ne remplace pas un bon nom de variable, mais il peut aider a comprendre un calcul ou une etape importante. "
        "Un code lisible combine donc structure claire, noms explicites et commentaires utiles.",
    exemple:
        "program Commentaires;\n"
        "var\n"
        "  somme, i : integer;\n"
        "begin\n"
        "  somme := 0; { initialise l accumulateur }\n"
        "  for i := 1 to 5 do\n"
        "  begin\n"
        "    somme := somme + i;\n"
        "  end;\n"
        "  writeln(somme);\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi commenter 'x := x + 1' sans expliquer le contexte est-il souvent inutile ?",
        options: [
          "Parce que les commentaires sont interdits",
          "Parce que cela transforme x en string",
          "Parce que le commentaire ne dit rien de plus que le code",
          "Parce que le compilateur ignore l instruction",
        ],
        answerIndex: 2,
        explanation:
            "Un bon commentaire doit apporter une information humaine. Redire simplement le code n aide pas vraiment le lecteur.",
      ),
      Question(
        question:
            "Karim veut expliquer pourquoi il initialise max avec la premiere note. Que doit faire son commentaire ?",
        options: [
          "Redire exactement max := note1",
          "Supprimer le nom max",
          "Mettre le commentaire dans le bloc var",
          "Expliquer la raison du choix, pas juste repeter l instruction",
        ],
        answerIndex: 3,
        explanation:
            "Le commentaire est utile quand il explique la logique derriere une decision de programmation.",
      ),
      Question(
        question:
            "Issa remplit son programme de commentaires sur chaque ligne. Quel risque apparait ?",
        options: [
          "Le code devient plus lourd a lire",
          "Le programme change de type",
          "Les variables deviennent constantes",
          "Les boucles s executent deux fois",
        ],
        answerIndex: 0,
        explanation:
            "Trop de commentaires fatiguent la lecture. Il faut commenter ce qui merite une explication, pas tout ce qui est deja evident.",
      ),
      Question(
        question:
            "Pourquoi un nom comme nombreEleves peut parfois eviter un commentaire ?",
        options: [
          "Parce qu il devient une constante",
          "Parce que le role de la variable est deja clair",
          "Parce qu il remplace rarement un commentaire",
          "Parce qu il empeche les erreurs de syntaxe",
        ],
        answerIndex: 1,
        explanation:
            "Quand le nom est explicite, le lecteur comprend deja l utilite de la variable sans commentaire supplementaire.",
      ),
      Question(
        question:
            "Fatou commente une ligne pour dire qu elle est provisoire et a verifier plus tard. Est-ce utile ?",
        options: [
          "Non, un commentaire ne doit jamais parler du travail a faire",
          "Non, car il faut toujours supprimer tous les commentaires",
          "Oui, si cela attire l attention sur un point encore fragile",
          "Oui, mais seulement dans les constantes",
        ],
        answerIndex: 2,
        explanation:
            "Un commentaire peut aussi servir de repere de travail quand il signale une verification ou une amelioration a faire.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Identificateurs et mots reserves',
    developpement:
        "Un identificateur est le nom choisi pour une variable, une constante, une fonction ou une procedure. "
        "Il doit respecter les regles du langage et surtout rester clair pour la lecture humaine. "
        "Les mots reserves appartiennent deja a Pascal et ne doivent pas etre reutilises comme noms.",
    exemple:
        "program Identificateurs;\n"
        "var\n"
        "  noteFinale : real;\n"
        "  nombre_notes : integer;\n"
        "begin\n"
        "  noteFinale := 14.25;\n"
        "  nombre_notes := 3;\n"
        "end.",
    questions: [
      Question(
        question:
            "Karim veut appeler une variable for. Pourquoi ce n est pas permis ?",
        options: [
          "Parce que les noms doivent commencer par une majuscule",
          "Parce que for n est pas un identificateur valide",
          "Parce que seules les fonctions peuvent porter ce nom",
          "Parce que for est un mot reserve du langage",
        ],
        answerIndex: 3,
        explanation:
            "Les mots comme for, if, begin ou end ont deja un role syntaxique et ne doivent pas etre reutilises.",
      ),
      Question(
        question:
            "Quel nom est le plus propre pour stocker le nombre de notes d un eleve ?",
        options: [
          "nombreNotes",
          "n",
          "abc",
          "valeur1",
        ],
        answerIndex: 0,
        explanation:
            "Un identificateur explicite rend le programme plus facile a comprendre et a maintenir.",
      ),
      Question(
        question:
            "Fatou ecrit NoteFinale puis plus bas notefinale. Dans un langage insensible a la casse, que faut-il retenir ?",
        options: [
          "Ce sont forcement deux variables differentes",
          "Les deux designent la meme variable",
          "La deuxieme devient une constante",
          "La premiere est ignoree",
        ],
        answerIndex: 1,
        explanation:
            "Dans beaucoup de variantes Pascal, la casse ne change pas l identificateur. Il faut donc rester coherent pour la lisibilite.",
      ),
      Question(
        question:
            "Issa choisit x1, y2 et z3 pour toutes ses variables. Quel est le principal defaut de cette habitude ?",
        options: [
          "Elle rend le programme plus rapide",
          "Elle transforme les real en integer",
          "Elle cache le sens reel des variables",
          "Elle bloque l affichage",
        ],
        answerIndex: 2,
        explanation:
            "Des noms trop abstraits obligent a relire le code pour comprendre chaque variable. Cela ralentit le travail humain.",
      ),
      Question(
        question:
            "Le nom note_1 est-il souvent plus lisible que n1 dans un programme scolaire ?",
        options: [
          "Non, parce qu un tiret bas est toujours interdit",
          "Non, parce que les noms courts sont obligatoires",
          "Oui, mais seulement pour les booleens",
          "Oui, parce qu il indique mieux le sens de la variable",
        ],
        answerIndex: 3,
        explanation:
            "Un nom un peu plus descriptif aide a comprendre l intention sans changer la logique du programme.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Erreurs de syntaxe, execution et logique',
    developpement:
        "Toutes les erreurs ne se ressemblent pas. "
        "Une erreur de syntaxe empeche la compilation, une erreur d execution apparait pendant le lancement, et une erreur logique donne un programme qui tourne mais produit un mauvais resultat. "
        "Bien distinguer ces familles aide a corriger plus vite.",
    exemple:
        "program Erreurs;\n"
        "var\n"
        "  a, b, moyenne : real;\n"
        "begin\n"
        "  a := 10;\n"
        "  b := 20;\n"
        "  moyenne := a + b / 2;\n"
        "  writeln(moyenne);\n"
        "end.\n"
        "{ le programme compile, mais la formule logique est mauvaise si on voulait (a + b) / 2 }",
    questions: [
      Question(
        question:
            "Karim oublie end dans une structure conditionnelle. De quel type d erreur s agit-il ?",
        options: [
          "Erreur de syntaxe",
          "Erreur logique",
          "Erreur d execution uniquement",
          "Aucune erreur",
        ],
        answerIndex: 0,
        explanation:
            "Quand un mot cle obligatoire manque, le programme ne respecte plus la grammaire du langage. C est donc une erreur de syntaxe.",
      ),
      Question(
        question:
            "Moussa divise par une variable qui vaut 0 au moment de l execution. Quel type d erreur est le plus probable ?",
        options: [
          "Erreur de commentaire",
          "Erreur d execution",
          "Erreur de nommage",
          "Erreur de declaration uniquement",
        ],
        answerIndex: 1,
        explanation:
            "Le programme peut compiler correctement mais echouer quand il execute une operation impossible comme une division par zero.",
      ),
      Question(
        question:
            "Fatou calcule une moyenne avec a + b / 2 au lieu de (a + b) / 2. Le programme tourne. Quel type d erreur a-t-elle commis ?",
        options: [
          "Erreur de syntaxe",
          "Erreur de declaration",
          "Erreur logique",
          "Erreur d affichage seulement",
        ],
        answerIndex: 2,
        explanation:
            "Le code est syntaxiquement correct, mais l expression ne traduit pas la vraie formule voulue. C est une erreur de logique.",
      ),
      Question(
        question:
            "Pourquoi est-il utile de tester un programme avec plusieurs exemples simples ?",
        options: [
          "Pour changer le type des variables",
          "Pour supprimer les commentaires",
          "Pour transformer une procedure en fonction",
          "Pour reveler les erreurs logiques et les cas limites",
        ],
        answerIndex: 3,
        explanation:
            "Des tests varies montrent vite si le programme produit des resultats coherents dans plusieurs situations.",
      ),
      Question(
        question:
            "Issa voit que son programme compile, mais le resultat affiche est faux. Quel reflexe doit-il avoir en premier ?",
        options: [
          "Verifier la logique des calculs et l ordre des instructions",
          "Renommer toutes les variables",
          "Supprimer le bloc variable",
          "Transformer tout en constantes",
        ],
        answerIndex: 0,
        explanation:
            "Quand le programme compile mais donne une mauvaise reponse, il faut verifier le raisonnement, les formules et les conditions.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Analyser pas a pas un programme',
    developpement:
        "Analyser un programme, c est suivre l evolution des variables ligne apres ligne. "
        "Cette habitude aide a comprendre un code ecrit par quelqu un d autre et a localiser les erreurs. "
        "Au lieu de deviner, on simule calmement les affectations et les affichages.",
    exemple:
        "program Trace;\n"
        "var\n"
        "  a, b, c : integer;\n"
        "begin\n"
        "  a := 2;\n"
        "  b := 5;\n"
        "  c := a + b;\n"
        "  a := c * 2;\n"
        "  writeln(a);\n"
        "end.",
    questions: [
      Question(
        question:
            "Dans l exemple, quelle est la valeur de c juste apres la ligne c := a + b ?",
        options: [
          "2",
          "7",
          "5",
          "10",
        ],
        answerIndex: 1,
        explanation:
            "A ce moment, a vaut 2 et b vaut 5. La variable c recoit donc 7.",
      ),
      Question(
        question:
            "Toujours dans l exemple, quelle valeur de a sera affichee a la fin ?",
        options: [
          "2",
          "7",
          "14",
          "10",
        ],
        answerIndex: 2,
        explanation:
            "Apres c := 7, la ligne a := c * 2 donne a = 14. C est donc 14 qui sera affiche.",
      ),
      Question(
        question:
            "Pourquoi une trace manuelle est-elle utile avant meme de lancer le programme ?",
        options: [
          "Parce qu elle remplace toutes les declarations",
          "Parce qu elle transforme le programme en constante",
          "Parce qu elle change automatiquement les types",
          "Parce qu elle permet de verifier le raisonnement ligne par ligne",
        ],
        answerIndex: 3,
        explanation:
            "La trace montre l effet concret de chaque instruction et aide a detecter une erreur de logique avant l execution.",
      ),
      Question(
        question:
            "Karim se trompe toujours parce qu il saute des lignes pendant sa lecture. Quelle methode doit-il adopter ?",
        options: [
          "Suivre les instructions dans l ordre exact",
          "Lire seulement les writeln",
          "Ignorer les affectations simples",
          "Commencer par fin.",
        ],
        answerIndex: 0,
        explanation:
            "Un programme se comprend dans l ordre de l execution. Sauter des lignes casse la logique de la trace.",
      ),
      Question(
        question:
            "Dans une trace, pourquoi faut-il reecrire la nouvelle valeur d une variable apres chaque affectation ?",
        options: [
          "Pour changer son type",
          "Pour ne pas confondre l ancienne et la nouvelle valeur",
          "Pour obliger le compilateur a fonctionner",
          "Pour supprimer les erreurs de syntaxe",
        ],
        answerIndex: 1,
        explanation:
            "Une variable peut changer plusieurs fois. Reecrire sa valeur a chaque etape evite les erreurs de lecture mentale.",
      ),
    ],
  ),
];

