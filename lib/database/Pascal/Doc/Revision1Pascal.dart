import 'package:learning/database/models/Docmodel.dart';
import 'package:learning/database/models/Question.dart';

final List<Docmodel> Revision1Pascallist = [
  Docmodel(
    titre: 'Revision des types et des variables',
    developpement:
        "Cette revision rassemble les bases sur les types de donnees et les declarations. "
        "Avant d aller plus loin, il faut savoir choisir entre integer, real, string, char et boolean. "
        "Une bonne variable commence toujours par un type adapte et un nom clair.",
    exemple:
        "program RevisionTypes;\n"
        "var\n"
        "  age : integer;\n"
        "  moyenne : real;\n"
        "  nom : string;\n"
        "  admis : boolean;\n"
        "begin\n"
        "  age := 17;\n"
        "  moyenne := 13.5;\n"
        "  nom := 'Yacine';\n"
        "  admis := True;\n"
        "end.",
    questions: [
      Question(
        question:
            "Quel type faut-il privilegier pour stocker une note 14.75 ?",
        options: [
          "real",
          "integer",
          "boolean",
          "char",
        ],
        answerIndex: 0,
        explanation:
            "Une valeur avec partie decimale doit etre stockee dans un real pour ne pas perdre l information apres la virgule.",
      ),
      Question(
        question:
            "Pourquoi le nom d une variable comme moyenneGenerale est-il plus utile que x ?",
        options: [
          "Parce qu il accelere l execution",
          "Parce qu il explique mieux le role de la variable",
          "Parce qu il supprime le type",
          "Parce qu il remplace les commentaires",
        ],
        answerIndex: 1,
        explanation:
            "Un nom explicite facilite la lecture et le debogage. On comprend tout de suite ce que contient la variable.",
      ),
      Question(
        question:
            "Quel type conviendrait le mieux pour stocker vrai ou faux ?",
        options: [
          "string",
          "integer",
          "boolean",
          "real",
        ],
        answerIndex: 2,
        explanation:
            "Quand une information est purement logique, le type boolean est le plus naturel.",
      ),
      Question(
        question:
            "Quel est le probleme si Moussa declare note : integer puis stocke 12.5 ?",
        options: [
          "La note devient automatiquement boolean",
          "Il n y a aucun probleme",
          "Le programme se transforme en fonction",
          "La valeur ne correspond pas au type choisi",
        ],
        answerIndex: 3,
        explanation:
            "Un integer ne garde pas la partie decimale. Le type choisi ne convient donc pas a cette valeur.",
      ),
      Question(
        question:
            "Que doit-on retenir de cette premiere revision ?",
        options: [
          "Un bon type et un bon nom rendent le programme plus juste et plus lisible",
          "Le type ne sert qu a l affichage",
          "Les variables peuvent etre declarees n importe ou",
          "Tous les types se valent",
        ],
        answerIndex: 0,
        explanation:
            "Les bases d un bon programme commencent par des declarations coherentes et parlantes.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Revision des declarations et des constantes',
    developpement:
        "Les declarations se placent avant begin pour preparer les donnees du programme. "
        "Les constantes servent a nommer des valeurs fixes qu on ne veut pas modifier. "
        "Cette separation entre ce qui varie et ce qui reste fixe est fondamentale.",
    exemple:
        "program RevisionConstantes;\n"
        "const\n"
        "  TVA = 19;\n"
        "var\n"
        "  prixHT, prixTTC : real;\n"
        "begin\n"
        "  prixHT := 100;\n"
        "  prixTTC := prixHT + prixHT * TVA / 100;\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi TVA a-t-elle plus de sens comme constante que comme variable ?",
        options: [
          "Parce qu une constante est toujours plus rapide",
          "Parce que cette valeur est supposee rester fixe dans le programme",
          "Parce que TVA n a pas besoin d etre une valeur variable",
          "Parce que les variables sont interdites",
        ],
        answerIndex: 1,
        explanation:
            "Une valeur de reference qui ne change pas gagne a etre declaree comme constante pour proteger le code et clarifier son sens.",
      ),
      Question(
        question:
            "Ou place-t-on en general les blocs const et var ?",
        options: [
          "Apres fin.",
          "A l interieur du premier write",
          "Avant begin",
          "Uniquement dans les fonctions",
        ],
        answerIndex: 2,
        explanation:
            "Le compilateur doit connaitre les donnees et les noms avant d executer les instructions.",
      ),
      Question(
        question:
            "Que risque un eleve s il met une constante dans var ?",
        options: [
          "Elle deviendra forcement boolean",
          "Elle ne pourra plus jamais etre lue",
          "Le programme ne pourra plus afficher",
          "Elle pourra etre modifiee par erreur",
        ],
        answerIndex: 3,
        explanation:
            "Le bloc var ne protege pas une valeur fixe. On risque donc de la changer accidentellement.",
      ),
      Question(
        question:
            "Pourquoi les declarations avant begin rendent-elles le programme plus clair ?",
        options: [
          "Parce qu on voit d un coup les donnees du programme avant les actions",
          "Parce qu elles evitent toutes les erreurs logiques",
          "Parce qu elles remplacent les calculs",
          "Parce qu elles font disparaitre les boucles",
        ],
        answerIndex: 0,
        explanation:
            "Cette organisation permet au lecteur de comprendre quels objets existent avant de suivre le deroulement du programme.",
      ),
      Question(
        question:
            "Quel est le bon reflexe a retenir ici ?",
        options: [
          "Mettre toutes les valeurs dans var",
          "Separer clairement ce qui est fixe et ce qui peut changer",
          "Eviter le bloc const",
          "Changer les constantes a chaque execution",
        ],
        answerIndex: 1,
        explanation:
            "Un programme bien structure distingue nettement les donnees stables des donnees variables.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Revision de l affectation et des calculs',
    developpement:
        "L affectation avec := permet de donner ou de mettre a jour une valeur. "
        "Les expressions suivent aussi des priorites d operateurs qu il faut respecter. "
        "Une erreur frequente vient de la confusion entre comparaison et affectation.",
    exemple:
        "program RevisionCalculs;\n"
        "var\n"
        "  a, b, res : integer;\n"
        "begin\n"
        "  a := 2;\n"
        "  b := 3;\n"
        "  res := a + b * 4;\n"
        "  writeln(res);\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi res vaut-il 14 et non 20 dans cet exemple ?",
        options: [
          "Parce que l addition est faite deux fois",
          "Parce que res est une string",
          "Parce que la multiplication est prioritaire sur l addition",
          "Parce que b vaut 4",
        ],
        answerIndex: 2,
        explanation:
            "Le calcul suit les priorites classiques : 3 * 4 est effectue avant l addition avec a.",
      ),
      Question(
        question:
            "Quel symbole faut-il utiliser pour stocker une valeur dans une variable ?",
        options: [
          "=",
          ">=",
          "<>",
          ":=",
        ],
        answerIndex: 3,
        explanation:
            "En Pascal, := est le symbole d affectation. Le signe = sert aux comparaisons logiques.",
      ),
      Question(
        question:
            "Que se passe-t-il si on ecrit res = a + b ?",
        options: [
          "On exprime un test ou une ecriture incorrecte a la place d une affectation",
          "On fait une affectation normale",
          "On declare une constante",
          "On convertit res en boolean automatiquement",
        ],
        answerIndex: 0,
        explanation:
            "L eleve melange deux notions. L affectation attend :=, pas le symbole de comparaison.",
      ),
      Question(
        question:
            "Pourquoi les parentheses sont-elles parfois utiles dans un calcul ?",
        options: [
          "Pour affecter une valeur a une variable",
          "Pour imposer un ordre de calcul quand on le souhaite",
          "Pour remplacer le mot begin",
          "Pour transformer un integer en string",
        ],
        answerIndex: 1,
        explanation:
            "Les parentheses permettent de rendre l intention du calcul plus claire et d eviter les erreurs de priorite.",
      ),
      Question(
        question:
            "Que retient-on de cette revision sur l affectation ?",
        options: [
          "Les deux symboles sont interchangeables",
          "Une affectation ne change jamais une variable",
          "Il faut distinguer clairement stocker une valeur et tester une egalite",
          "Les calculs n ont pas de priorites",
        ],
        answerIndex: 2,
        explanation:
            "Cette distinction est une base absolue pour lire et ecrire correctement un programme Pascal.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Revision de readln, write et writeln',
    developpement:
        "Les operations d entree et de sortie servent a faire dialoguer le programme avec l utilisateur. "
        "Il faut savoir quand afficher une consigne, quand utiliser readln sur une variable et quand passer a la ligne. "
        "Un programme interactif clair guide toujours bien la saisie.",
    exemple:
        "program RevisionIO;\n"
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
            "Pourquoi la consigne Nom : est-elle affichee avant readln(nom) ?",
        options: [
          "Pour changer le type de nom",
          "Pour fermer la lecture",
          "Parce que readln n affiche pas une consigne tout seul",
          "Pour que l utilisateur sache quoi saisir",
        ],
        answerIndex: 3,
        explanation:
            "Une bonne interface de saisie commence par expliquer ce que le programme attend de l utilisateur.",
      ),
      Question(
        question:
            "Quelle difference principale existe entre write et writeln ?",
        options: [
          "writeln ajoute un retour a la ligne",
          "write n est pas reserve aux nombres",
          "writeln n effectue pas de lecture",
          "Il n y a aucune difference",
        ],
        answerIndex: 0,
        explanation:
            "writeln affiche puis saute a la ligne suivante, ce qui rend souvent la sortie plus lisible.",
      ),
      Question(
        question:
            "Pourquoi readln(nom) attend-il une variable et non un texte entre guillemets ?",
        options: [
          "Parce que les chaines sont interdites",
          "Parce qu il doit remplir une variable existante",
          "Parce que readln sert a lire",
          "Parce que nom est une constante",
        ],
        answerIndex: 1,
        explanation:
            "La lecture a besoin d une vraie variable pour ranger ce que l utilisateur entre au clavier.",
      ),
      Question(
        question:
            "Quel est le probleme si le programme lit sans afficher de consigne ?",
        options: [
          "Le clavier se bloque toujours",
          "Le programme devient faux mathematiquement",
          "La saisie devient confuse pour l utilisateur",
          "nom devient integer",
        ],
        answerIndex: 2,
        explanation:
            "Sans indication visible, l utilisateur ne sait pas quelle information il doit entrer.",
      ),
      Question(
        question:
            "Que doit retenir un debutant sur les entrees et sorties ?",
        options: [
          "Il faut toujours tout lire en une seule fois",
          "write ne remplace pas readln",
          "Les sorties ne servent pas dans les petits programmes",
          "Un bon programme explique la saisie puis affiche clairement le resultat",
        ],
        answerIndex: 3,
        explanation:
            "La clarte du dialogue utilisateur est une part importante de la qualite d un programme.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Revision de la structure generale d un programme',
    developpement:
        "Le programme principal garde un ordre tres important : program, declarations, puis bloc begin...end. "
        "Cette structure permet de distinguer ce qui est prepare de ce qui est execute. "
        "Une bonne revision consiste a savoir reconnaitre rapidement chaque partie.",
    exemple:
        "program RevisionStructure;\n"
        "var\n"
        "  age : integer;\n"
        "begin\n"
        "  readln(age);\n"
        "  writeln(age);\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi age est-il declare avant begin ?",
        options: [
          "Parce que le programme doit connaitre la variable avant de l utiliser",
          "Parce que begin n est pas la section des declarations",
          "Parce qu une lecture suffit a declarer",
          "Parce que var doit apparaitre avant le bloc principal",
        ],
        answerIndex: 0,
        explanation:
            "La declaration annonce l existence et le type de la variable avant les instructions qui vont l exploiter.",
      ),
      Question(
        question:
            "Que se trouve-t-il dans le bloc begin...end ?",
        options: [
          "Seulement les noms des variables",
          "Les instructions executees par le programme",
          "Les commentaires obligatoires",
          "Les types de donnees du langage",
        ],
        answerIndex: 1,
        explanation:
            "Le bloc principal rassemble les actions reelles : readln, calculer, tester, afficher.",
      ),
      Question(
        question:
            "Pourquoi fin. reste-t-il important ?",
        options: [
          "Parce qu il change le type des variables",
          "Parce qu il lance l execution",
          "Parce qu il marque la vraie fin du programme principal",
          "Parce qu il remplace begin",
        ],
        answerIndex: 2,
        explanation:
            "Le point final fait partie de la fermeture correcte du programme en style Pascal.",
      ),
      Question(
        question:
            "Quel benefice apporte cette structure au lecteur ?",
        options: [
          "Elle supprime tous les bugs",
          "Elle remplace les fonctions",
          "Elle efface les calculs inutiles",
          "Elle rend le programme plus facile a parcourir et a verifier",
        ],
        answerIndex: 3,
        explanation:
            "Quand chaque element est a sa place, la lecture logique du programme devient beaucoup plus simple.",
      ),
      Question(
        question:
            "Quel est le meilleur reflexe devant un nouveau programme Pascal ?",
        options: [
          "Identifier d abord l en tete, les declarations et le bloc principal",
          "Commencer par la derniere ligne uniquement",
          "Ignorer les declarations",
          "Chercher une boucle meme s il n y en a pas",
        ],
        answerIndex: 0,
        explanation:
            "Ce decoupage donne tout de suite une vision d ensemble du code.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Revision par analyse d un petit programme',
    developpement:
        "Une bonne revision ne consiste pas seulement a memoriser des regles, mais a lire un programme et a comprendre ce qu il fait. "
        "La trace manuelle reste une excellente methode pour cela. "
        "Elle oblige a suivre l ordre exact des instructions et la valeur des variables.",
    exemple:
        "program Trace;\n"
        "var\n"
        "  a, b, c : integer;\n"
        "begin\n"
        "  a := 4;\n"
        "  b := 6;\n"
        "  c := a + b;\n"
        "  a := c - 3;\n"
        "  writeln(a);\n"
        "  writeln(c);\n"
        "end.",
    questions: [
      Question(
        question:
            "Quelle valeur prend c apres c := a + b ?",
        options: [
          "4",
          "10",
          "6",
          "7",
        ],
        answerIndex: 1,
        explanation:
            "Au moment du calcul, a vaut 4 et b vaut 6. Leur somme donne donc 10.",
      ),
      Question(
        question:
            "Quelle valeur prend a apres a := c - 3 ?",
        options: [
          "3",
          "10",
          "7",
          "13",
        ],
        answerIndex: 2,
        explanation:
            "Comme c vaut 10, la nouvelle valeur de a devient 10 - 3, donc 7.",
      ),
      Question(
        question:
            "Pourquoi la trace doit-elle respecter strictement l ordre des lignes ?",
        options: [
          "Parce que toutes les lignes sont independantes",
          "Parce que l ordre ne compte qu avec les boucles",
          "Parce que seul writeln compte",
          "Parce qu une nouvelle affectation peut changer la valeur utilisee plus loin",
        ],
        answerIndex: 3,
        explanation:
            "Dans un programme, une variable peut etre modifiee plusieurs fois. Sauter une ligne casse alors le raisonnement.",
      ),
      Question(
        question:
            "Que montre cet exemple sur les affectations successives ?",
        options: [
          "Une variable peut changer de valeur plusieurs fois au cours du programme",
          "Une variable garde toujours sa premiere valeur",
          "Une variable ne peut etre affichee qu une fois",
          "Une variable devient constante apres calcul",
        ],
        answerIndex: 0,
        explanation:
            "Comprendre qu une variable evolue dans le temps est essentiel pour lire correctement un programme.",
      ),
      Question(
        question:
            "Quelle competence cette revision cherche-t-elle surtout a renforcer ?",
        options: [
          "Reciter les mots reserves sans exemple",
          "Lire, suivre et expliquer la logique d un programme pas a pas",
          "Transformer toute procedure en fonction",
          "Eviter les calculs simples",
        ],
        answerIndex: 1,
        explanation:
            "L analyse pas a pas est une competence centrale pour comprendre, verifier et corriger un code.",
      ),
    ],
  ),
];

