import 'package:learning/database/models/Docmodel.dart';
import 'package:learning/database/models/Question.dart';

final List<Docmodel> ProcedurePascallist = [
  Docmodel(
    titre: 'Qu est-ce qu une procedure ?',
    developpement:
        "Une procedure est un bloc d instructions nomme qui effectue une action sans retourner de valeur. "
        "Elle est utile pour afficher, saisir, modifier des variables ou organiser un programme en taches claires. "
        "La procedure agit, alors que la fonction calcule et renvoie un resultat.",
    exemple:
        "program TestProcedure;\n"
        "\n"
        "procedure afficherTitre();\n"
        "begin\n"
        "  writeln('=== Gestion des notes ===');\n"
        "end;\n"
        "\n"
        "begin\n"
        "  afficherTitre();\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi afficherTitre est-elle une procedure et non une fonction ?",
        options: [
          "Parce qu elle effectue un affichage sans retourner de valeur",
          "Parce qu elle ne peut pas avoir de nom",
          "Parce qu elle remplace le programme principal",
          "Parce qu une fonction ne peut rien afficher",
        ],
        answerIndex: 0,
        explanation:
            "Le but de cette unite est d agir sur l affichage. Aucun resultat numerique ou logique n est renvoye.",
      ),
      Question(
        question:
            "Quel avantage apporte une procedure comme afficherTitre dans un projet plus long ?",
        options: [
          "Elle remplace toutes les variables",
          "Elle evite de reecrire plusieurs fois le meme bloc d affichage",
          "Elle transforme le texte en boolean",
          "Elle rend les fonctions inutiles",
        ],
        answerIndex: 1,
        explanation:
            "Factoriser une action dans une procedure rend le programme plus lisible et plus simple a maintenir.",
      ),
      Question(
        question:
            "Peut-on appeler plusieurs fois une procedure dans un meme programme ?",
        options: [
          "Non, une seule fois",
          "Oui, mais seulement dans les boucles",
          "Oui, autant de fois que necessaire",
          "Non, sauf si elle est vide",
        ],
        answerIndex: 2,
        explanation:
            "Comme une fonction, une procedure peut etre reutilisee partout ou son action est utile.",
      ),
      Question(
        question:
            "Quelle phrase resume le mieux la difference avec une fonction ?",
        options: [
          "La procedure calcule mieux",
          "La fonction ne peut pas avoir de parametres",
          "Il n y a aucune difference",
          "La procedure agit, la fonction retourne une valeur",
        ],
        answerIndex: 3,
        explanation:
            "C est la distinction la plus importante a memoriser entre les deux notions.",
      ),
      Question(
        question:
            "Pourquoi une procedure peut-elle deja etre tres utile meme sans calcul ?",
        options: [
          "Parce qu un programme a aussi besoin d afficher, saisir ou organiser ses actions",
          "Parce qu elle remplace automatiquement les conditions",
          "Parce qu elle peut changer les types",
          "Parce qu elle supprime le besoin de commentaires",
        ],
        answerIndex: 0,
        explanation:
            "Tous les sous-programmes ne servent pas a calculer. Beaucoup servent simplement a clarifier des actions recurrentes.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Procedures avec parametres',
    developpement:
        "Une procedure peut recevoir des parametres pour agir sur des donnees variables. "
        "Cela permet de reutiliser la meme action dans des contextes differents. "
        "Comme pour les fonctions, il faut respecter le nombre, l ordre et le type des parametres.",
    exemple:
        "program TestProduit;\n"
        "\n"
        "procedure afficherProduit(nom : string; prix : real);\n"
        "begin\n"
        "  writeln('Produit : ', nom, ' / Prix : ', prix);\n"
        "end;\n"
        "\n"
        "begin\n"
        "  afficherProduit('Stylo', 250.0);\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi cette procedure a-t-elle deux parametres ?",
        options: [
          "Parce qu une procedure exige toujours deux parametres",
          "Parce qu elle doit afficher deux informations variables",
          "Parce qu elle retourne deux valeurs",
          "Parce que nom et prix sont des constantes",
        ],
        answerIndex: 1,
        explanation:
            "Les parametres correspondent aux donnees dont la procedure a besoin pour accomplir son action.",
      ),
      Question(
        question:
            "Karim appelle afficherProduit('Stylo'). Quel probleme apparait ?",
        options: [
          "Le mot Stylo devrait etre un integer",
          "Une procedure ne peut pas recevoir de string",
          "Il manque le prix demande par la procedure",
          "Aucun probleme",
        ],
        answerIndex: 2,
        explanation:
            "La definition attend deux parametres. Il faut donc fournir a la fois le nom et le prix.",
      ),
      Question(
        question:
            "Que gagne-t-on a parametrer la procedure plutot qu a y ecrire un produit fixe ?",
        options: [
          "On n a plus besoin de programme principal",
          "Le prix devient toujours real",
          "La procedure devient une fonction",
          "On peut l utiliser pour plusieurs produits differents",
        ],
        answerIndex: 3,
        explanation:
            "Les parametres rendent la procedure generique et reutilisable sur des valeurs variees.",
      ),
      Question(
        question:
            "Pourquoi le type du parametre prix est-il important ?",
        options: [
          "Parce que la procedure doit savoir manipuler correctement la valeur recue",
          "Parce que seuls les reels peuvent etre affiches",
          "Parce que tous les prix sont entiers",
          "Parce que le type ne sert qu aux fonctions",
        ],
        answerIndex: 0,
        explanation:
            "Le type precise la nature de la donnee attendue. Cela rend l appel et le traitement coherents.",
      ),
      Question(
        question:
            "Quelle bonne pratique vaut autant pour les procedures que pour les fonctions ?",
        options: [
          "Multiplier les parametres meme inutiles",
          "Donner des parametres clairs et utiles seulement",
          "Eviter tous les noms explicites",
          "Changer le type a chaque appel",
        ],
        answerIndex: 1,
        explanation:
            "Des parametres bien choisis rendent le sous-programme plus simple a comprendre et a reutiliser.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Passage par valeur et par reference',
    developpement:
        "Certaines procedures travaillent sur une copie de la donnee recue, d autres modifient directement la variable originale. "
        "Le passage par valeur protege la variable d origine. "
        "Le passage par reference est utile quand la procedure doit modifier la variable appelee.",
    exemple:
        "program TestEchange;\n"
        "var\n"
        "  x, y : integer;\n"
        "\n"
        "procedure echanger(var a : integer; var b : integer);\n"
        "var\n"
        "  temp : integer;\n"
        "begin\n"
        "  temp := a;\n"
        "  a := b;\n"
        "  b := temp;\n"
        "end;\n"
        "\n"
        "begin\n"
        "  readln(x);\n"
        "  readln(y);\n"
        "  echanger(x, y);\n"
        "  writeln(x, ' ', y);\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi echanger utilise-t-elle des parametres par reference ?",
        options: [
          "Parce qu elle retourne une valeur",
          "Parce qu elle ne contient pas de temp",
          "Parce qu elle doit modifier les variables d origine",
          "Parce que integer oblige la reference",
        ],
        answerIndex: 2,
        explanation:
            "Si on veut voir le changement a l exterieur de la procedure, il faut agir sur les vraies variables et pas sur une simple copie.",
      ),
      Question(
        question:
            "Que se passerait-il si a et b etaient passes seulement par valeur ?",
        options: [
          "Le programme irait plus vite et ce serait equivalent",
          "temp deviendrait inutile",
          "La procedure se transformerait en fonction",
          "L echange se ferait dans la procedure mais pas dans les variables appelees",
        ],
        answerIndex: 3,
        explanation:
            "Avec une copie locale, les modifications restent internes a la procedure et ne changent pas les vraies variables du programme principal.",
      ),
      Question(
        question:
            "Quel est le bon cas d usage du passage par valeur ?",
        options: [
          "Quand la procedure a seulement besoin de lire la donnee",
          "Quand on veut modifier absolument l original",
          "Quand il n y a pas de parametres",
          "Quand la variable est boolean",
        ],
        answerIndex: 0,
        explanation:
            "Le passage par valeur convient bien quand la procedure utilise la donnee sans vouloir la changer a l exterieur.",
      ),
      Question(
        question:
            "Pourquoi ce sujet est-il important dans un grand programme ?",
        options: [
          "Parce qu il remplace les conditions",
          "Parce qu il permet de savoir si une procedure doit ou non changer les donnees appelees",
          "Parce qu il supprime les fonctions",
          "Parce qu il sert seulement aux tableaux",
        ],
        answerIndex: 1,
        explanation:
            "Comprendre ce point evite beaucoup d erreurs ou de surprises quand une procedure modifie des valeurs du programme principal.",
      ),
      Question(
        question:
            "Quel reflexe de lecture faut-il adopter devant var dans les parametres ?",
        options: [
          "Comprendre que la procedure retournera un real",
          "Comprendre que le parametre est une constante",
          "Comprendre que la procedure peut modifier la variable d origine",
          "Comprendre que le programme est fini",
        ],
        answerIndex: 2,
        explanation:
            "La presence de var signale une action directe sur la variable fournie a l appel.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Procedures de saisie et d affichage',
    developpement:
        "Les procedures sont tres utiles pour regrouper les parties repetitives d interaction avec l utilisateur. "
        "On peut creer une procedure pour demander une valeur, afficher un menu ou presenter un resultat. "
        "Cela rend le programme principal plus court et plus lisible.",
    exemple:
        "program TestMenu;\n"
        "\n"
        "procedure afficherMenu();\n"
        "begin\n"
        "  writeln('1. Ajouter');\n"
        "  writeln('2. Rechercher');\n"
        "  writeln('3. Quitter');\n"
        "end;\n"
        "\n"
        "begin\n"
        "  afficherMenu();\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi afficherMenu est-elle une bonne procedure d organisation ?",
        options: [
          "Parce qu elle calcule le choix de l utilisateur",
          "Parce qu elle retourne un integer",
          "Parce qu elle remplace le menu lui-meme",
          "Parce qu elle regroupe un bloc d affichage repetitif dans une unite claire",
        ],
        answerIndex: 3,
        explanation:
            "Ce type de procedure evite de reecrire le meme affichage dans plusieurs endroits du programme.",
      ),
      Question(
        question:
            "Quel est l avantage sur le programme principal quand on extrait ce bloc dans une procedure ?",
        options: [
          "Le programme principal devient plus lisible",
          "Il n y a plus besoin de variables",
          "Les conditions disparaissent",
          "Le menu devient une fonction boolean",
        ],
        answerIndex: 0,
        explanation:
            "Le principal peut alors se concentrer sur l enchainement general plutot que sur le detail de chaque affichage.",
      ),
      Question(
        question:
            "Dans quel cas ce genre de procedure devient-il vraiment utile ?",
        options: [
          "Seulement dans un programme tres court",
          "Quand le meme affichage ou la meme saisie est reutilise plusieurs fois",
          "Seulement quand il n y a aucun utilisateur",
          "Quand on veut eviter tout sous-programme",
        ],
        answerIndex: 1,
        explanation:
            "La reutilisation est l un des plus grands interets de la modularisation.",
      ),
      Question(
        question:
            "Pourquoi cette procedure ne doit-elle pas etre forcement transformee en fonction ?",
        options: [
          "Parce qu une fonction ne peut pas ecrire",
          "Parce que les menus interdisent les fonctions",
          "Parce que son role principal est d afficher, pas de retourner une valeur",
          "Parce que toutes les procedures sont superieures aux fonctions",
        ],
        answerIndex: 2,
        explanation:
            "Le choix procedure ou fonction depend du but principal : agir ou renvoyer une valeur.",
      ),
      Question(
        question:
            "Quelle idee pedagogique importante voit-on ici ?",
        options: [
          "Il faut tout garder dans le programme principal",
          "Les procedures servent seulement aux tableaux",
          "Un menu doit toujours etre une boucle",
          "Un programme propre est souvent decoupe en petites actions nommees",
        ],
        answerIndex: 3,
        explanation:
            "Decouper un programme en unites simples facilite la lecture, la correction et la maintenance.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Organiser un programme avec fonctions et procedures',
    developpement:
        "Dans un programme bien decoupe, chaque sous-programme a une responsabilite simple. "
        "Les procedures gerent les actions, les fonctions calculent les resultats. "
        "Cette separation rend les gros programmes plus clairs et plus faciles a tester.",
    exemple:
        "program GestionNote;\n"
        "var\n"
        "  note : real;\n"
        "\n"
        "procedure lireNote(var note : real);\n"
        "begin\n"
        "  readln(note);\n"
        "end;\n"
        "\n"
        "function estValide(note : real) : boolean;\n"
        "begin\n"
        "  estValide := (note >= 0) and (note <= 20);\n"
        "end;\n"
        "\n"
        "begin\n"
        "  lireNote(note);\n"
        "  if estValide(note) then\n"
        "    writeln('Valide')\n"
        "  else\n"
        "    writeln('Invalide');\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi lireNote est-elle plutot une procedure ?",
        options: [
          "Parce qu elle agit sur une variable recue sans retourner de valeur propre",
          "Parce qu elle contient readln",
          "Parce qu elle utilise un real",
          "Parce qu elle est courte",
        ],
        answerIndex: 0,
        explanation:
            "Le but principal de lireNote est une action de saisie. Elle ne fournit pas une valeur calculee autonome comme une fonction.",
      ),
      Question(
        question:
            "Pourquoi estValide est-elle une fonction ?",
        options: [
          "Parce qu elle affiche un message",
          "Parce qu elle retourne un boolean reutilisable",
          "Parce qu elle modifie toujours une variable",
          "Parce qu elle n a pas de parametres",
        ],
        answerIndex: 1,
        explanation:
            "Le programme a besoin d un resultat logique qu il pourra utiliser dans un if ou ailleurs.",
      ),
      Question(
        question:
            "Quel benefice obtient-on en separant ainsi les roles ?",
        options: [
          "On n a plus besoin de types",
          "Le programme n utilise plus de variables",
          "Chaque bloc devient plus simple a comprendre et a tester",
          "Toutes les erreurs disparaissent",
        ],
        answerIndex: 2,
        explanation:
            "La modularite reduit la complexite en donnant a chaque unite un objectif bien limite.",
      ),
      Question(
        question:
            "Que doit-on regarder d abord pour savoir si on cree une fonction ou une procedure ?",
        options: [
          "Sa longueur en lignes",
          "Le nombre de voyelles dans son nom",
          "Le type du programme principal",
          "Si le bloc doit surtout retourner une valeur ou surtout agir",
        ],
        answerIndex: 3,
        explanation:
            "Le critere principal reste le role logique du sous-programme.",
      ),
      Question(
        question:
            "Pourquoi cette organisation aide-t-elle dans les projets longs ?",
        options: [
          "Parce qu on retrouve plus vite ou readln, ou calculer, ou verifier",
          "Parce qu elle supprime les conditions",
          "Parce qu elle remplace les boucles",
          "Parce qu elle interdit les erreurs de syntaxe",
        ],
        answerIndex: 0,
        explanation:
            "Quand les responsabilites sont bien separees, la maintenance devient beaucoup plus simple.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Choisir entre fonction et procedure',
    developpement:
        "Le choix entre fonction et procedure est un vrai reflexe de conception. "
        "Si l on veut un resultat a reutiliser, la fonction est naturelle. "
        "Si l on veut surtout executer une action, une procedure est souvent plus claire.",
    exemple:
        "program TestTVA;\n"
        "var\n"
        "  prix : real;\n"
        "\n"
        "function calculerTVA(prix : real) : real;\n"
        "begin\n"
        "  calculerTVA := prix * 0.19;\n"
        "end;\n"
        "\n"
        "procedure afficherTVA(prix : real);\n"
        "begin\n"
        "  writeln(calculerTVA(prix));\n"
        "end;\n"
        "\n"
        "begin\n"
        "  readln(prix);\n"
        "  afficherTVA(prix);\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi calculerTVA est-elle une fonction ?",
        options: [
          "Parce qu elle affiche toujours quelque chose",
          "Parce qu on veut recuperer la valeur de TVA pour l utiliser",
          "Parce qu elle ne contient aucun calcul",
          "Parce qu elle ne prend pas de parametre",
        ],
        answerIndex: 1,
        explanation:
            "Le resultat du calcul peut servir dans d autres operations. La fonction est donc le meilleur choix.",
      ),
      Question(
        question:
            "Pourquoi afficherTVA est-elle une procedure ?",
        options: [
          "Parce qu elle retourne une string",
          "Parce qu elle est plus importante que la fonction",
          "Parce que son role principal est l affichage",
          "Parce qu une procedure peut seule appeler une fonction",
        ],
        answerIndex: 2,
        explanation:
            "Cette unite agit sur l affichage a l ecran. Elle n a pas besoin de retourner une nouvelle valeur.",
      ),
      Question(
        question:
            "Si l on remplace toutes les procedures par des fonctions bidon, quel risque apparait ?",
        options: [
          "Le programme devient toujours meilleur",
          "Les variables disparaissent",
          "Les affichages sont interdits",
          "Le role des sous-programmes devient moins clair",
        ],
        answerIndex: 3,
        explanation:
            "Retourner une valeur inutile brouille le sens du code. Il vaut mieux choisir la forme qui correspond vraiment au besoin.",
      ),
      Question(
        question:
            "Quel bon reflexe doit avoir un eleve avant d ecrire un sous-programme ?",
        options: [
          "Se demander si le programme attend une valeur ou une action",
          "Compter le nombre de lignes",
          "Supprimer les parametres",
          "Commencer par end;",
        ],
        answerIndex: 0,
        explanation:
            "Cette simple question oriente souvent vers le bon choix entre fonction et procedure.",
      ),
      Question(
        question:
            "Quelle idee generale faut-il retenir de toute cette partie ?",
        options: [
          "Il faut toujours choisir la fonction",
          "Fonction et procedure sont complementaires pour organiser proprement un programme",
          "Il faut toujours choisir la procedure",
          "Les deux servent exactement a la meme chose",
        ],
        answerIndex: 1,
        explanation:
            "Les deux outils sont utiles, a condition de les employer au bon endroit selon le besoin du programme.",
      ),
    ],
  ),
];
