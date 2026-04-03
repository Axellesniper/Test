import 'package:learning/database/models/Docmodel.dart';
import 'package:learning/database/models/Question.dart';

final List<Docmodel> FonctionPascallist = [
  Docmodel(
    titre: 'Qu est-ce qu une fonction en Pascal ?',
    developpement:
        "Une fonction est un bloc nomme qui recoit des donnees, fait un travail et retourne une valeur. "
        "Elle permet d eviter de recopier le meme calcul plusieurs fois. "
        "Une bonne fonction a un role clair et un nom qui exprime ce qu elle calcule.",
    exemple:
        "program TestCarre;\n"
        "var\n"
        "  n, resultat : real;\n"
        "\n"
        "function carre(x : real) : real;\n"
        "begin\n"
        "  carre := x * x;\n"
        "end;\n"
        "\n"
        "begin\n"
        "  readln(n);\n"
        "  resultat := carre(n);\n"
        "  writeln(resultat);\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi creer une fonction carre plutot que reecrire x * x partout ?",
        options: [
          "Parce qu on centralise le calcul dans un seul endroit",
          "Parce qu une fonction remplace les variables",
          "Parce qu elle evite toute saisie",
          "Parce qu elle transforme les real en integer",
        ],
        answerIndex: 0,
        explanation:
            "Si le calcul change plus tard, une seule modification dans la fonction suffit au lieu de corriger toutes les copies.",
      ),
      Question(
        question:
            "Quelle est la particularite essentielle d une fonction ?",
        options: [
          "Elle affiche toujours quelque chose",
          "Elle retourne une valeur reutilisable",
          "Elle remplace le programme principal",
          "Elle execute forcement une boucle",
        ],
        answerIndex: 1,
        explanation:
            "La grande difference d une fonction est qu on l appelle pour obtenir un resultat.",
      ),
      Question(
        question:
            "Dans resultat := carre(n), quel est le role de carre(n) ?",
        options: [
          "C est une nouvelle declaration de variable",
          "C est une condition logique",
          "C est une valeur calculee par la fonction",
          "C est le nom du programme principal",
        ],
        answerIndex: 2,
        explanation:
            "L appel de fonction produit un resultat que l on peut stocker dans une variable ou utiliser dans un calcul.",
      ),
      Question(
        question:
            "Pourquoi le nom carre est-il meilleur que faireCalcul ?",
        options: [
          "Parce qu il est plus court",
          "Parce qu une fonction doit avoir un nom mathematique",
          "Parce que faireCalcul est un mot reserve",
          "Parce qu il indique tout de suite ce que la fonction retourne",
        ],
        answerIndex: 3,
        explanation:
            "Un bon nom sert de documentation. Il aide le lecteur a comprendre le role de la fonction sans effort.",
      ),
      Question(
        question:
            "Un eleve appelle la fonction mais n utilise pas son resultat. Quel probleme logique apparait ?",
        options: [
          "Le calcul est fait, mais sa valeur n est pas exploitee",
          "La fonction devient une procedure",
          "Le programme se bloque",
          "La variable n disparait",
        ],
        answerIndex: 0,
        explanation:
            "Une fonction sert justement a produire une valeur. Si on ignore cette valeur, son interet est tres reduit.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Parametres d une fonction',
    developpement:
        "Les parametres sont les informations que la fonction recoit pour travailler. "
        "Ils rendent la fonction reutilisable sur des donnees differentes. "
        "Il faut respecter l ordre et le type des parametres au moment de l appel.",
    exemple:
        "program TestMax;\n"
        "var\n"
        "  x, y, m : integer;\n"
        "\n"
        "function max2(a : integer; b : integer) : integer;\n"
        "begin\n"
        "  if a > b then\n"
        "    max2 := a\n"
        "  else\n"
        "    max2 := b;\n"
        "end;\n"
        "\n"
        "begin\n"
        "  readln(x);\n"
        "  readln(y);\n"
        "  m := max2(x, y);\n"
        "  writeln(m);\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi max2 a-t-elle besoin de deux parametres ?",
        options: [
          "Parce qu une fonction en a toujours deux",
          "Parce qu elle doit comparer deux valeurs",
          "Parce qu elle retourne un boolean",
          "Parce que x et y sont obligatoires en Pascal",
        ],
        answerIndex: 1,
        explanation:
            "Le nombre de parametres depend du probleme. Ici, pour chercher le plus grand de deux nombres, il faut bien recevoir deux valeurs.",
      ),
      Question(
        question:
            "Karim appelle max2(4). Quel est le probleme ?",
        options: [
          "4 est trop petit",
          "Une fonction ne peut pas recevoir de nombres",
          "Il manque un parametre par rapport a la definition",
          "Il faut toujours trois parametres",
        ],
        answerIndex: 2,
        explanation:
            "La signature de la fonction impose deux parametres. Un appel incomplet ne correspond pas a ce qui a ete defini.",
      ),
      Question(
        question:
            "Pourquoi le type des parametres compte-t-il aussi ?",
        options: [
          "Parce que le type ne compte jamais",
          "Parce qu il change automatiquement a chaque appel",
          "Parce que seuls les real sont acceptes",
          "Parce que la fonction est ecrite pour manipuler un certain type de donnees",
        ],
        answerIndex: 3,
        explanation:
            "Les operations realisees dans la fonction supposent des types compatibles. Sinon, le programme devient ambigu ou faux.",
      ),
      Question(
        question:
            "Dans max2(x, y), que deviennent x et y a l interieur de la fonction ?",
        options: [
          "Ils alimentent les parametres a et b",
          "Ils remplacent le nom de la fonction",
          "Ils ferment la fonction",
          "Ils deviennent des constantes globales",
        ],
        answerIndex: 0,
        explanation:
            "Les valeurs passees a l appel sont recues dans les parametres definis par la fonction.",
      ),
      Question(
        question:
            "Quelle bonne habitude aide a concevoir une fonction utile ?",
        options: [
          "Ajouter un maximum de parametres meme inutiles",
          "Donner seulement les parametres necessaires au calcul",
          "Eviter les types",
          "Toujours utiliser des string",
        ],
        answerIndex: 1,
        explanation:
            "Une fonction claire recoit juste les informations dont elle a vraiment besoin. Cela la rend plus simple et plus lisible.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Retourner correctement une valeur',
    developpement:
        "Une fonction n est complete que si elle fixe clairement sa valeur de retour. "
        "En Pascal, on assigne souvent le resultat au nom de la fonction. "
        "Oublier cette etape laisse la fonction sans resultat exploitable.",
    exemple:
        "program TestMoyenne2;\n"
        "var\n"
        "  a, b, total : real;\n"
        "\n"
        "function moyenne2(n1 : real; n2 : real) : real;\n"
        "begin\n"
        "  moyenne2 := (n1 + n2) / 2;\n"
        "end;\n"
        "\n"
        "begin\n"
        "  readln(a);\n"
        "  readln(b);\n"
        "  total := moyenne2(a, b);\n"
        "  writeln(total);\n"
        "end.",
    questions: [
      Question(
        question:
            "Que represente moyenne2 := (n1 + n2) / 2; dans cette fonction ?",
        options: [
          "Une simple comparaison",
          "Une declaration locale",
          "L affectation de la valeur retournee par la fonction",
          "Une boucle cachee",
        ],
        answerIndex: 2,
        explanation:
            "Dans ce style de Pascal, on donne la valeur retournee en affectant directement le nom de la fonction.",
      ),
      Question(
        question:
            "Moussa ecrit le calcul mais oublie moyenne2 := ... Quel souci apparait ?",
        options: [
          "Le programme devient un tableau",
          "Les parametres changent de type",
          "Aucun, la derniere ligne est toujours retournee automatiquement",
          "La fonction ne fournit pas clairement son resultat",
        ],
        answerIndex: 3,
        explanation:
            "Sans affectation au nom de la fonction, le programme ne sait pas quelle valeur doit etre renvoyee.",
      ),
      Question(
        question:
            "Pourquoi une fonction peut-elle etre utilisee dans une expression comme total := moyenne2(a, b) + 3 ?",
        options: [
          "Parce qu elle produit une valeur comme n importe quelle autre expression",
          "Parce qu elle remplace le signe +",
          "Parce qu elle execute toujours deux fois",
          "Parce que total devient une procedure",
        ],
        answerIndex: 0,
        explanation:
            "Une fonction se comporte comme une source de valeur. On peut donc l inserer dans des calculs plus larges.",
      ),
      Question(
        question:
            "Quel reflet pedagogique est important ici ?",
        options: [
          "Une fonction ne doit jamais calculer",
          "Une fonction est faite pour rendre un resultat reutilisable",
          "Une fonction doit toujours afficher",
          "Une fonction ne peut pas utiliser des real",
        ],
        answerIndex: 1,
        explanation:
            "Le but central d une fonction est de produire une valeur precise que le programme pourra reutiliser.",
      ),
      Question(
        question:
            "Quand faut-il tester le resultat d une fonction ?",
        options: [
          "Jamais, une fonction est toujours correcte",
          "Seulement a la fin du projet",
          "Des qu on ecrit son premier exemple ou cas pratique",
          "Uniquement avec des string",
        ],
        answerIndex: 2,
        explanation:
            "Essayer quelques appels simples permet de confirmer tres tot que la valeur retournee correspond bien a ce qu on attend.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Fonctions boolean et tests logiques',
    developpement:
        "Une fonction peut aussi retourner une valeur de type boolean. "
        "C est tres pratique pour encapsuler un test logique et le reutiliser dans plusieurs conditions. "
        "Une fonction boolean rend souvent le programme principal plus lisible.",
    exemple:
        "program TestPair;\n"
        "var\n"
        "  x : integer;\n"
        "\n"
        "function estPair(n : integer) : boolean;\n"
        "begin\n"
        "  estPair := (n mod 2 = 0);\n"
        "end;\n"
        "\n"
        "begin\n"
        "  readln(x);\n"
        "  if estPair(x) then\n"
        "    writeln('Pair')\n"
        "  else\n"
        "    writeln('Impair');\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi estPair est-elle une bonne candidate comme fonction booleenne ?",
        options: [
          "Parce qu elle calcule une moyenne",
          "Parce qu elle modifie plusieurs variables",
          "Parce qu elle remplace tous les if",
          "Parce qu elle repond a une question de type vrai ou faux",
        ],
        answerIndex: 3,
        explanation:
            "La parite est bien un test logique. La fonction peut donc retourner un boolean directement.",
      ),
      Question(
        question:
            "Que gagne-t-on a ecrire if estPair(x) then plutot que retaper x mod 2 = 0 partout ?",
        options: [
          "Le programme principal devient plus lisible",
          "Le modulo disparait du langage",
          "Les integer deviennent real",
          "Il n y a aucun avantage",
        ],
        answerIndex: 0,
        explanation:
            "Le nom de la fonction traduit le sens du test et evite de repeter une meme logique a plusieurs endroits.",
      ),
      Question(
        question:
            "Karim appelle estPair(6). Quel type de resultat doit-il attendre ?",
        options: [
          "integer",
          "boolean",
          "string",
          "real",
        ],
        answerIndex: 1,
        explanation:
            "La signature annonce clairement un resultat boolean. La fonction renvoie donc vrai ou faux.",
      ),
      Question(
        question:
            "Pourquoi peut-on utiliser directement estPair(x) dans un if ?",
        options: [
          "Parce que toutes les fonctions valent vrai",
          "Parce que if convertit tout en boolean",
          "Parce qu un if attend justement une expression boolean",
          "Parce qu une fonction boolean ne calcule rien",
        ],
        answerIndex: 2,
        explanation:
            "Une condition a besoin d un resultat vrai ou faux. C est exactement ce que fournit une fonction booleenne.",
      ),
      Question(
        question:
            "Quel bon reflexe peut-on prendre avec ce type de fonction ?",
        options: [
          "Toujours afficher a l interieur",
          "Utiliser seulement des reels",
          "Eviter les parametres",
          "Donner un nom qui ressemble a une question logique",
        ],
        answerIndex: 3,
        explanation:
            "Des noms comme estPair, estValide ou peutConduire rendent le code tres naturel a lire.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Variables locales et portee dans une fonction',
    developpement:
        "Une fonction peut declarer ses propres variables internes. "
        "Ces variables n existent que pendant l execution de la fonction et restent invisibles depuis l exterieur. "
        "Cette portee locale aide a isoler le calcul et a eviter les confusions.",
    exemple:
        "program TestSommeCarres;\n"
        "var\n"
        "  a, b, resultat : real;\n"
        "\n"
        "function sommeCarres(a : real; b : real) : real;\n"
        "var\n"
        "  s1, s2 : real;\n"
        "begin\n"
        "  s1 := a * a;\n"
        "  s2 := b * b;\n"
        "  sommeCarres := s1 + s2;\n"
        "end;\n"
        "\n"
        "begin\n"
        "  readln(a);\n"
        "  readln(b);\n"
        "  resultat := sommeCarres(a, b);\n"
        "  writeln(resultat);\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi s1 et s2 sont-elles declarees dans la fonction et pas dans le programme principal ?",
        options: [
          "Parce qu elles servent seulement au calcul interne de la fonction",
          "Parce que le programme principal ne peut pas avoir de real",
          "Parce que les fonctions interdisent les parametres",
          "Parce qu une fonction doit avoir exactement deux variables locales",
        ],
        answerIndex: 0,
        explanation:
            "Quand une variable n est utile que pour un calcul local, il vaut mieux la garder dans la fonction concernee.",
      ),
      Question(
        question:
            "Le programme principal peut-il utiliser directement s1 apres l appel de la fonction ?",
        options: [
          "Oui, si on ecrit writeln(s1)",
          "Non, car s1 est locale a la fonction",
          "Oui, mais seulement une fois",
          "Non, sauf si s1 etait une variable globale",
        ],
        answerIndex: 1,
        explanation:
            "Une variable locale n existe que dans le sous-programme ou elle est declaree. Elle n est pas visible ailleurs.",
      ),
      Question(
        question:
            "Quel avantage principal apporte cette portee locale ?",
        options: [
          "Elle rend la fonction plus longue",
          "Elle supprime les parametres",
          "Elle evite de polluer le reste du programme avec des variables temporaires",
          "Elle transforme la fonction en procedure",
        ],
        answerIndex: 2,
        explanation:
            "La localite rend les sous-programmes plus propres et plus independants.",
      ),
      Question(
        question:
            "Karim donne le meme nom temp dans deux fonctions differentes. Est-ce forcement un conflit ?",
        options: [
          "Oui, le programme ne compilera jamais",
          "Oui, sauf si temp etait une variable globale partagee",
          "Non, mais seulement si temp est global",
          "Non, chaque fonction a son propre espace local",
        ],
        answerIndex: 3,
        explanation:
            "Des variables locales de meme nom peuvent coexister dans des fonctions differentes sans se melanger.",
      ),
      Question(
        question:
            "Que faut-il retenir de la portee des variables dans une fonction ?",
        options: [
          "Locale signifie utile ici seulement, pas partout",
          "Locale signifie toujours visible dans le programme principal",
          "Locale signifie constante",
          "Locale signifie globale mais plus rapide",
        ],
        answerIndex: 0,
        explanation:
            "Comprendre la portee aide beaucoup a lire les programmes modulaires et a eviter les erreurs de confusion entre variables.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Introduction a la recursion',
    developpement:
        "Une fonction recursive s appelle elle-meme pour resoudre une version plus petite du meme probleme. "
        "Elle doit toujours avoir un cas de base qui arrete les appels. "
        "Sans cas d arret clair, la recursion continue indefiniment.",
    exemple:
        "program TestFactorielle;\n"
        "var\n"
        "  n : integer;\n"
        "\n"
        "function factorielle(n : integer) : integer;\n"
        "begin\n"
        "  if n <= 1 then\n"
        "    factorielle := 1\n"
        "  else\n"
        "    factorielle := n * factorielle(n - 1);\n"
        "end;\n"
        "\n"
        "begin\n"
        "  readln(n);\n"
        "  writeln(factorielle(n));\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi le test n <= 1 est-il essentiel ici ?",
        options: [
          "Parce qu il calcule le produit complet",
          "Parce qu il sert de cas de base pour arreter les appels",
          "Parce qu il remplace la multiplication",
          "Parce qu il transforme n en boolean",
        ],
        answerIndex: 1,
        explanation:
            "Le cas de base empeche la fonction de s appeler sans fin. C est la cle de toute recursion correcte.",
      ),
      Question(
        question:
            "Que fait la partie factorielle := n * factorielle(n - 1) ?",
        options: [
          "Elle termine immediatement le programme",
          "Elle cree une boucle pour",
          "Elle reduit le probleme en rappelant la fonction sur une valeur plus petite",
          "Elle efface n",
        ],
        answerIndex: 2,
        explanation:
            "La recursion avance en appelant la meme fonction sur un cas plus simple, ici n - 1.",
      ),
      Question(
        question:
            "Que risque-t-on si on oublie le cas de base ?",
        options: [
          "La fonction devient plus rapide",
          "Le resultat est toujours 1",
          "La fonction devient une procedure",
          "Les appels peuvent continuer sans fin jusqu a l erreur",
        ],
        answerIndex: 3,
        explanation:
            "Sans condition d arret, la fonction n a jamais de raison de cesser de s appeler elle-meme.",
      ),
      Question(
        question:
            "Pourquoi la recursion est-elle souvent plus difficile a lire pour un debutant ?",
        options: [
          "Parce qu il faut imaginer plusieurs appels emboites",
          "Parce qu elle interdit les variables",
          "Parce qu elle n utilise pas de calcul",
          "Parce qu elle remplace toutes les conditions",
        ],
        answerIndex: 0,
        explanation:
            "Comprendre la recursion demande de suivre la descente des appels puis la remontee des resultats.",
      ),
      Question(
        question:
            "Quel conseil simple aide a verifier une fonction recursive ?",
        options: [
          "Supprimer les parametres",
          "Identifier clairement le cas de base et le cas recursif",
          "Ne jamais tester avec de petites valeurs",
          "Toujours ajouter une boucle",
        ],
        answerIndex: 1,
        explanation:
            "Une fonction recursive se comprend bien quand on sait quand elle s arrete et comment elle reduit le probleme.",
      ),
    ],
  ),
];
