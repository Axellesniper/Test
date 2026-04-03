import 'package:learning/database/models/Docmodel.dart';
import 'package:learning/database/models/Question.dart';

final List<Docmodel> BouclePascallist = [
  Docmodel(
    titre: 'La boucle for et les repetitions connues',
    developpement:
        "La boucle for sert quand on connait a l avance le nombre de repetitions. "
        "Elle est ideale pour compter, afficher une suite ou repeter une action un nombre fixe de fois. "
        "La variable de boucle prend successivement les valeurs de debut jusqu a la fin. "
        "L exercice type de cette boucle est la table de multiplication, car on sait des le depart combien de lignes doivent etre produites.",
    exemple:
        "program TableDeux;\n"
        "var\n"
        "  i : integer;\n"
        "begin\n"
        "  for i := 1 to 10 do\n"
        "  begin\n"
        "    writeln('2 x ', i, ' = ', 2 * i);\n"
        "  end;\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi la boucle for est-elle adaptee a cet exemple de table ?",
        options: [
          "Parce qu on sait qu il faut exactement 10 repetitions",
          "Parce qu on ne connait pas la fin",
          "Parce qu elle remplace la multiplication",
          "Parce qu elle sert seulement aux string",
        ],
        answerIndex: 0,
        explanation:
            "La table de 1 a 10 impose un nombre d iterations connu a l avance. C est le cas ideal pour for.",
      ),
      Question(
        question:
            "Quel role joue i dans cette boucle ?",
        options: [
          "C est le resultat final de la table",
          "C est la variable qui compte les tours",
          "C est une constante cachee",
          "C est une valeur de type string",
        ],
        answerIndex: 1,
        explanation:
            "La variable i prend les valeurs 1, 2, 3... jusqu a 10 et permet de repeter le calcul avec chaque valeur.",
      ),
      Question(
        question:
            "Moussa ecrit for i := 1 to 10 do puis oublie end. Quel est le probleme ?",
        options: [
          "La variable i devient real",
          "Le programme passe en condition",
          "La boucle n est pas correctement fermee",
          "Aucun, end est facultatif",
        ],
        answerIndex: 2,
        explanation:
            "Comme pour tout bloc begin...end, la structure doit etre fermee proprement. end marque ici la fin du bloc repete.",
      ),
      Question(
        question:
            "Si Karim veut afficher les nombres de 1 a 100, quelle partie change surtout ?",
        options: [
          "Le mot for",
          "Le mot do",
          "Le type de i devient string",
          "La borne finale de la boucle",
        ],
        answerIndex: 3,
        explanation:
            "La structure reste la meme. On adapte seulement les bornes selon le besoin du probleme.",
      ),
      Question(
        question:
            "Que montre principalement cette boucle a un debutant ?",
        options: [
          "Comment repeter un meme schema d action avec des valeurs successives",
          "Comment remplacer toutes les variables",
          "Comment tester pair ou impair",
          "Comment lire sans afficher",
        ],
        answerIndex: 0,
        explanation:
            "Une boucle for repete une logique simple sans reecrire dix fois le meme bloc.",
      ),
    ],
  ),
  Docmodel(
    titre: 'La boucle while pour les repetitions conditionnelles',
    developpement:
        "La boucle while repete des instructions tant qu une condition reste vraie. "
        "Elle est utile quand on ne connait pas d avance le nombre exact de repetitions. "
        "Il faut penser a faire evoluer la condition, sinon on cree une boucle infinie. "
        "L exercice type de cette boucle est un compte a rebours ou une repetition qui s arrete seulement quand une condition cesse d etre vraie.",
    exemple:
        "program CompteRebours;\n"
        "var\n"
        "  compteur : integer;\n"
        "begin\n"
        "  compteur := 5;\n"
        "  while compteur > 0 do\n"
        "  begin\n"
        "    writeln(compteur);\n"
        "    compteur := compteur - 1;\n"
        "  end;\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi while est-il coherent dans cet exemple ?",
        options: [
          "Parce qu il y a forcement 100 tours",
          "Parce que la repetition depend d une condition sur compteur",
          "Parce que while ne remplace pas writeln",
          "Parce que compteur est une string",
        ],
        answerIndex: 1,
        explanation:
            "La boucle continue tant que compteur reste strictement positif. C est bien une repetition pilotee par condition.",
      ),
      Question(
        question:
            "Que se passerait-il si on oubliait compteur := compteur - 1 ?",
        options: [
          "Le programme afficherait 0 directement",
          "La boucle se transformerait en for",
          "La condition resterait vraie et la boucle pourrait ne jamais finir",
          "Aucun effet particulier",
        ],
        answerIndex: 2,
        explanation:
            "Sans mise a jour de la variable de controle, la condition ne change pas. On risque alors une boucle infinie.",
      ),
      Question(
        question:
            "Ali initialise compteur a 0 avant la boucle. Que se passe-t-il ?",
        options: [
          "La boucle s execute une fois",
          "Le programme affiche 5",
          "La boucle devient infinie",
          "Le corps de la boucle ne s execute pas",
        ],
        answerIndex: 3,
        explanation:
            "La condition compteur > 0 est deja fausse au debut. Avec while, on verifie avant d entrer dans la boucle.",
      ),
      Question(
        question:
            "Quelle idee doit-on toujours verifier avec while ?",
        options: [
          "La condition de depart et la facon dont elle evolue",
          "Le nombre exact de tableaux",
          "Le type boolean du programme principal",
          "La presence obligatoire de case",
        ],
        answerIndex: 0,
        explanation:
            "Une bonne boucle while a besoin d une condition initiale correcte et d une mise a jour qui finira par l arreter.",
      ),
      Question(
        question:
            "Quand choisit-on plus volontiers while que for ?",
        options: [
          "Quand on veut toujours 10 iterations",
          "Quand la fin depend d une condition et pas d un nombre fixe de tours",
          "Quand on n utilise aucune variable",
          "Quand on veut remplacer if",
        ],
        answerIndex: 1,
        explanation:
            "while est plus souple quand le nombre de repetitions n est pas connu a l avance.",
      ),
    ],
  ),
  Docmodel(
    titre: 'La boucle repeat...until',
    developpement:
        "La boucle repeat...until teste la condition a la fin du bloc. "
        "Cela garantit qu au moins une execution aura lieu. "
        "Elle est tres utile pour les saisies qu on veut obligatoirement verifier une premiere fois. "
        "L exercice type de cette boucle est la saisie controlee d une note, d un age ou d une valeur qui doit respecter un intervalle.",
    exemple:
        "program NoteValide;\n"
        "var\n"
        "  note : real;\n"
        "begin\n"
        "  repeat\n"
        "    write('Entrez une note entre 0 et 20 : ');\n"
        "    readln(note);\n"
        "  until (note >= 0) and (note <= 20);\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi repeat...until est-il bien adapte a cette saisie de note ?",
        options: [
          "Parce qu on connait deja le nombre exact de tours",
          "Parce qu il remplace tous les tests",
          "Parce qu on doit demander au moins une fois la note",
          "Parce que note est une string",
        ],
        answerIndex: 2,
        explanation:
            "Le programme doit au moins poser la question une premiere fois. repeat...until est parfait pour ce cas.",
      ),
      Question(
        question:
            "Quelle difference essentielle existe entre while et repeat...until ?",
        options: [
          "repeat...until utilise bien une condition",
          "while n execute pas toujours au moins une fois",
          "Il n y a aucune difference",
          "repeat...until verifie la condition apres le bloc",
        ],
        answerIndex: 3,
        explanation:
            "Avec repeat...until, on entre d abord dans le bloc puis on teste la sortie. Avec while, on teste avant d entrer.",
      ),
      Question(
        question:
            "Fatou saisit 18 du premier coup. Combien de fois le bloc s execute-t-il ?",
        options: [
          "1 fois",
          "0 fois",
          "2 fois",
          "18 fois",
        ],
        answerIndex: 0,
        explanation:
            "Le bloc repeat s execute d abord une fois, puis la condition de sortie est verifiee. Comme 18 est valide, on s arrete.",
      ),
      Question(
        question:
            "Karim remplace until par while sans changer le raisonnement. Quel risque existe ?",
        options: [
          "Le programme devient automatiquement faux",
          "Le comportement peut changer car la condition n est plus testee au meme moment",
          "La variable note disparait",
          "Les real deviennent des integer",
        ],
        answerIndex: 1,
        explanation:
            "Les deux structures ne testent pas au meme moment. Il faut donc adapter la logique quand on les remplace.",
      ),
      Question(
        question:
            "Quelle idee retient-on surtout de repeat...until ?",
        options: [
          "Le bloc n est execute que si la condition est deja vraie",
          "Il sert seulement pour les calculs de moyenne",
          "Le bloc est execute au moins une fois avant le test final",
          "Il ne remplace pas var",
        ],
        answerIndex: 2,
        explanation:
            "C est la caracteristique principale de cette structure : une premiere execution garantie.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Comparer les differents types de boucle',
    developpement:
        "Une bonne programmation ne consiste pas seulement a connaitre les boucles, mais a choisir la plus adaptee. "
        "Quand le nombre de tours est fixe, for est souvent le plus clair. "
        "Quand la repetition depend d une condition, while ou repeat...until peuvent etre meilleurs selon le moment du test. "
        "Comparer ces trois formes aide a comprendre quel type de boucle utiliser selon l exercice demande.",
    exemple:
        "program ChoixBoucle;\n"
        "begin\n"
        "  writeln('Exemple 1 : afficher 1 a 10 -> for');\n"
        "  writeln('Exemple 2 : compter tant que compteur > 0 -> while');\n"
        "  writeln('Exemple 3 : saisir une note jusqu a ce qu elle soit valide -> repeat...until');\n"
        "end.",
    questions: [
      Question(
        question:
            "Quel est le meilleur choix pour afficher les nombres de 1 a 20 ?",
        options: [
          "while uniquement",
          "repeat...until uniquement",
          "case",
          "for",
        ],
        answerIndex: 3,
        explanation:
            "Le nombre de repetitions est connu d avance. for est donc la structure la plus naturelle.",
      ),
      Question(
        question:
            "Quel type de boucle semble plus adapte pour lire des valeurs jusqu a ce que l utilisateur tape -1 ?",
        options: [
          "while ou repeat...until",
          "for",
          "case",
          "aucune",
        ],
        answerIndex: 0,
        explanation:
            "Le nombre de valeurs n est pas connu. L arret depend d une condition de sortie.",
      ),
      Question(
        question:
            "Pourquoi for reste souvent plus lisible quand on connait le nombre de tours ?",
        options: [
          "Parce qu il supprime les calculs",
          "Parce qu il montre tout de suite les bornes de repetition",
          "Parce qu il execute toujours moins vite",
          "Parce qu il n utilise pas de variable",
        ],
        answerIndex: 1,
        explanation:
            "Les bornes visibles dans la boucle rendent l intention du programme immediate pour le lecteur.",
      ),
      Question(
        question:
            "Dans quel cas repeat...until est-il souvent preferable a while ?",
        options: [
          "Quand on veut absolument zero execution possible",
          "Quand le nombre de tours est fixe a 10",
          "Quand on veut executer le bloc au moins une fois avant de verifier",
          "Quand on n a aucune variable",
        ],
        answerIndex: 2,
        explanation:
            "repeat...until est tres utile pour les saisies validees, car il force une premiere tentative avant le test.",
      ),
      Question(
        question:
            "Quelle bonne habitude faut-il prendre avant d ecrire une boucle ?",
        options: [
          "Ecrire d abord end",
          "Supprimer toutes les variables",
          "Commencer par un tableau",
          "Se demander combien de fois et jusqu a quelle condition on repete",
        ],
        answerIndex: 3,
        explanation:
            "Le choix de la boucle devient simple quand on sait si la repetition est fixee ou conditionnelle.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Compteurs, sommes et autres accumulateurs',
    developpement:
        "Beaucoup d algorithmes en boucle ont besoin de memoriser un total ou un nombre de cas rencontres. "
        "On utilise alors des accumulateurs comme somme et des compteurs comme nbPairs. "
        "Il faut les initialiser correctement avant la boucle, sinon tout le resultat est faux.",
    exemple:
        "program SommeUnAN;\n"
        "var\n"
        "  i, n, somme : integer;\n"
        "begin\n"
        "  readln(n);\n"
        "  somme := 0;\n"
        "  for i := 1 to n do\n"
        "  begin\n"
        "    somme := somme + i;\n"
        "  end;\n"
        "  writeln(somme);\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi initialise-t-on somme a 0 avant la boucle ?",
        options: [
          "Parce qu on part d un total vide avant d ajouter des valeurs",
          "Parce que 0 est plus rapide",
          "Parce qu une somme doit toujours rester nulle",
          "Parce que l accumulateur commence naturellement a 0",
        ],
        answerIndex: 0,
        explanation:
            "Un accumulateur commence a une valeur neutre. Pour une addition, cette valeur de depart est 0.",
      ),
      Question(
        question:
            "Karim oublie somme := 0. Quel risque logique apparait ?",
        options: [
          "La boucle devient une condition",
          "Le total peut partir d une valeur indeterminee",
          "n change automatiquement",
          "La somme devient une string",
        ],
        answerIndex: 1,
        explanation:
            "Sans initialisation, on ne sait pas quelle valeur sert de point de depart au calcul. Le resultat final peut alors etre faux.",
      ),
      Question(
        question:
            "Si n vaut 4, quelle somme finale attend-on ?",
        options: [
          "4",
          "6",
          "10",
          "16",
        ],
        answerIndex: 2,
        explanation:
            "La boucle additionne 1 + 2 + 3 + 4, ce qui donne 10.",
      ),
      Question(
        question:
            "Quelle difference existe entre un compteur et un accumulateur ?",
        options: [
          "Il n y a aucune difference",
          "Le compteur sert seulement aux tableaux",
          "L accumulateur est toujours boolean",
          "Le compteur compte des cas, l accumulateur additionne ou combine des valeurs",
        ],
        answerIndex: 3,
        explanation:
            "Un compteur augmente souvent de 1, tandis qu un accumulateur integre une valeur variable dans un total.",
      ),
      Question(
        question:
            "Pourquoi ces variables sont-elles tres frequentes dans les boucles ?",
        options: [
          "Parce que beaucoup de problemes demandent de compter ou de cumuler au fil des tours",
          "Parce qu elles remplacent toutes les conditions",
          "Parce qu elles evitent les lectures",
          "Parce qu elles ne changent jamais",
        ],
        answerIndex: 0,
        explanation:
            "Les boucles servent souvent a traiter plusieurs valeurs. On a donc besoin de suivre une quantite ou un total pendant tout le parcours.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Erreurs courantes avec les boucles',
    developpement:
        "Les boucles posent souvent des erreurs de logique tres classiques : oubli d initialisation, borne incorrecte, boucle infinie ou condition mal placee. "
        "Ces erreurs ne sont pas toujours visibles a la simple lecture rapide. "
        "Apprendre a les reconnaitre rend les programmes beaucoup plus fiables.",
    exemple:
        "program ErreurBoucle;\n"
        "var\n"
        "  i, somme : integer;\n"
        "begin\n"
        "  somme := 0;\n"
        "  for i := 1 to 9 do\n"
        "  begin\n"
        "    somme := somme + i;\n"
        "  end;\n"
        "  writeln(somme);\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi ce programme ne calcule-t-il pas la somme de 1 a 10 ?",
        options: [
          "Parce que somme vaut 0",
          "Parce que la borne finale s arrete a 9",
          "Parce que i doit etre real",
          "Parce que la boucle ne parcourt pas la bonne borne",
        ],
        answerIndex: 1,
        explanation:
            "Une erreur de borne change tout le resultat. Ici la valeur 10 n est jamais ajoutee.",
      ),
      Question(
        question:
            "Quel type d erreur represente ce cas sur 1 a 9 au lieu de 1 a 10 ?",
        options: [
          "Une erreur de type",
          "Une erreur de mot reserve",
          "Une erreur de limite ou de borne",
          "Une erreur de constante",
        ],
        answerIndex: 2,
        explanation:
            "C est un piege tres courant dans les boucles : on ne parcourt pas exactement le bon intervalle.",
      ),
      Question(
        question:
            "Dans une boucle while, quel est le piege le plus dangereux ?",
        options: [
          "Afficher a l interieur",
          "Utiliser un integer",
          "Avoir une seule variable",
          "Oublier de faire evoluer la variable de controle",
        ],
        answerIndex: 3,
        explanation:
            "Si la condition reste toujours vraie, la boucle ne s arrete plus. C est le cas typique de la boucle infinie.",
      ),
      Question(
        question:
            "Quelle methode aide a corriger une boucle qui donne un mauvais resultat ?",
        options: [
          "Tracer quelques iterations une par une",
          "Supprimer toutes les affectations",
          "Changer toutes les variables en string",
          "Ne plus utiliser de borne",
        ],
        answerIndex: 0,
        explanation:
            "Faire une petite trace permet de voir a quel tour la logique diverge ou quelle valeur n est pas comptee.",
      ),
      Question(
        question:
            "Que doit retenir un debutant sur les boucles apres cette partie ?",
        options: [
          "Une boucle fonctionne toujours du premier coup",
          "Bien choisir la structure, bien initialiser, et bien verifier les bornes",
          "for ne suffit pas a tous les problemes",
          "Les boucles remplacent les conditions",
        ],
        answerIndex: 1,
        explanation:
            "Le succes d une boucle depend souvent de trois points simples : la bonne structure, le bon depart, et la bonne condition d arret.",
      ),
    ],
  ),
];

