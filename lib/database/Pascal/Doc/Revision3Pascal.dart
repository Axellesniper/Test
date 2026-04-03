import 'package:learning/database/models/Docmodel.dart';
import 'package:learning/database/models/Question.dart';

final List<Docmodel> Revision3Pascallist = [
  Docmodel(
    titre: 'Revision de la difference fonction / procedure',
    developpement:
        "Cette revision revient sur la distinction la plus importante des sous-programmes. "
        "Une fonction retourne une valeur que le programme peut reutiliser. "
        "Une procedure execute surtout une action, comme afficher, lire avec readln ou modifier une donnee.",
    exemple:
        "program RevisionSousProgrammes;\n"
        "var\n"
        "  x : real;\n"
        "\n"
        "function carre(x : real) : real;\n"
        "begin\n"
        "  carre := x * x;\n"
        "end;\n"
        "\n"
        "procedure afficherCarre(x : real);\n"
        "begin\n"
        "  writeln(carre(x));\n"
        "end;\n"
        "\n"
        "begin\n"
        "  readln(x);\n"
        "  afficherCarre(x);\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi carre est-elle une fonction ?",
        options: [
          "Parce qu elle fournit une valeur numerique reutilisable",
          "Parce qu elle affiche directement",
          "Parce qu elle n a pas de parametre",
          "Parce qu elle est plus courte",
        ],
        answerIndex: 0,
        explanation:
            "Le role principal de carre est de calculer puis retourner une valeur.",
      ),
      Question(
        question:
            "Pourquoi afficherCarre est-elle plutot une procedure ?",
        options: [
          "Parce qu elle ne contient aucun calcul",
          "Parce que son role principal est l affichage",
          "Parce qu elle remplace la fonction",
          "Parce qu une procedure doit toujours appeler une fonction",
        ],
        answerIndex: 1,
        explanation:
            "Cette unite sert avant tout a produire un effet visible a l ecran, pas a renvoyer une nouvelle valeur.",
      ),
      Question(
        question:
            "Quel bon reflexe aide a choisir entre les deux ?",
        options: [
          "Compter le nombre de lignes",
          "Regarder si le nom est long",
          "Se demander si le resultat doit etre reutilise comme valeur",
          "Toujours choisir fonction",
        ],
        answerIndex: 2,
        explanation:
            "Si le programme a besoin d une valeur, on pense fonction. Si le but est une action, on pense procedure.",
      ),
      Question(
        question:
            "Pourquoi ces deux outils sont-ils complementaires ?",
        options: [
          "Parce qu ils font exactement la meme chose",
          "Parce qu il faut toujours les utiliser ensemble",
          "Parce qu ils remplacent les tableaux",
          "Parce qu un programme complet a besoin a la fois d actions et de calculs",
        ],
        answerIndex: 3,
        explanation:
            "Un bon programme alterne souvent des phases d interaction et des phases de calcul. Les deux types de sous-programmes sont donc utiles.",
      ),
      Question(
        question:
            "Que doit retenir l eleve ici ?",
        options: [
          "Le choix doit suivre le role logique du bloc",
          "Une fonction est toujours meilleure",
          "Une procedure est toujours meilleure",
          "Le choix est purement decoratif",
        ],
        answerIndex: 0,
        explanation:
            "La meilleure structure est celle qui exprime clairement l intention du code.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Revision des parametres et de la portee',
    developpement:
        "Les parametres rendent les sous-programmes reutilisables et les variables locales evitent de melanger les calculs. "
        "Cette revision verifie que l eleve sait distinguer ce qui est fourni a l appel et ce qui n existe qu a l interieur. "
        "Comprendre cela aide beaucoup a lire les programmes modulaires.",
    exemple:
        "program RevisionPortee;\n"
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
            "Quel role jouent a et b dans cette fonction ?",
        options: [
          "Ce sont des constantes du programme",
          "Ce sont les parametres recus a l appel",
          "Ce sont des variables globales obligatoires",
          "Ce sont les resultats finaux",
        ],
        answerIndex: 1,
        explanation:
            "La fonction recoit a et b comme donnees d entree pour realiser son calcul.",
      ),
      Question(
        question:
            "Pourquoi s1 et s2 sont-elles locales a la fonction ?",
        options: [
          "Parce qu elles doivent etre visibles partout",
          "Parce que les fonctions ne peuvent pas avoir de parametres",
          "Parce qu elles servent seulement au calcul interne",
          "Parce qu elles remplacent a et b",
        ],
        answerIndex: 2,
        explanation:
            "Ces variables sont juste des outils temporaires du calcul. Elles n ont pas besoin d exister ailleurs.",
      ),
      Question(
        question:
            "Le programme principal peut-il afficher s1 directement ?",
        options: [
          "Oui, toujours",
          "Oui, mais une seule fois",
          "Seulement si s1 etait globale",
          "Non, car s1 n existe qu a l interieur de la fonction",
        ],
        answerIndex: 3,
        explanation:
            "Une variable locale n est visible que dans le sous-programme ou elle est declaree.",
      ),
      Question(
        question:
            "Quel avantage gagne-t-on avec cette separation ?",
        options: [
          "Le code devient plus propre et les calculs moins confus",
          "Le programme n a plus besoin de variables",
          "Les parametres deviennent inutiles",
          "La fonction s execute sans appel",
        ],
        answerIndex: 0,
        explanation:
            "La portee locale aide a limiter chaque nom a son vrai contexte d utilisation.",
      ),
      Question(
        question:
            "Que faut-il retenir de cette revision ?",
        options: [
          "Tous les noms doivent etre globaux",
          "Parametres et variables locales n ont pas le meme role",
          "Les sous-programmes n ont pas besoin de variables internes",
          "La portee ne change rien",
        ],
        answerIndex: 1,
        explanation:
            "Les parametres alimentent le sous-programme, tandis que les variables locales servent son calcul interne.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Revision des tableaux et des parcours',
    developpement:
        "Les tableaux restent inseparables des boucles. "
        "Cette revision rappelle qu un indice et un parcours bien borne permettent de lire, afficher et traiter toutes les cases. "
        "Une seule erreur de borne suffit a casser tout le traitement.",
    exemple:
        "program RevisionTableau;\n"
        "var\n"
        "  i : integer;\n"
        "  t : array[1..4] of integer;\n"
        "begin\n"
        "  for i := 1 to 4 do\n"
        "  begin\n"
        "    readln(t[i]);\n"
        "  end;\n"
        "  for i := 1 to 4 do\n"
        "  begin\n"
        "    writeln(t[i]);\n"
        "  end;\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi i est-il indispensable ici ?",
        options: [
          "Parce qu il stocke le tableau entier",
          "Parce qu il remplace readln",
          "Parce qu il sert a parcourir successivement toutes les cases",
          "Parce qu il remplace end.",
        ],
        answerIndex: 2,
        explanation:
            "L indice variable permet de viser t[1], t[2], t[3] puis t[4] sans recopier chaque ligne.",
      ),
      Question(
        question:
            "Quel est le risque si la boucle d affichage allait de 1 a 5 ?",
        options: [
          "L affichage serait plus rapide",
          "Le tableau changerait de taille",
          "Aucun risque",
          "Un acces hors borne a une case inexistante",
        ],
        answerIndex: 3,
        explanation:
            "Le tableau est declare de 1 a 4. Une boucle a 5 forcerait l acces a t[5], qui n existe pas.",
      ),
      Question(
        question:
            "Pourquoi separe-t-on ici lecture et affichage en deux parcours ?",
        options: [
          "Parce que chaque parcours a un but bien distinct",
          "Parce qu un tableau ne peut pas etre lu et affiche dans une meme boucle",
          "Parce que i doit etre redeclare",
          "Parce que end ne ferme pas correctement la boucle si la structure est mal ecrite",
        ],
        answerIndex: 0,
        explanation:
            "On peut techniquement melanger, mais separer les objectifs rend souvent la lecture du programme plus claire.",
      ),
      Question(
        question:
            "Quel est le coeur d un parcours de tableau ?",
        options: [
          "Une recursion obligatoire",
          "Une boucle correctement bornee et un indice bien utilise",
          "Une constante par case",
          "Une procedure sans parametre",
        ],
        answerIndex: 1,
        explanation:
            "Toute la logique du traitement repose sur ces deux elements simples mais essentiels.",
      ),
      Question(
        question:
            "Que faut-il retenir pour les tableaux ?",
        options: [
          "Les tableaux sont autonomes",
          "Les boucles sont inutiles avec eux",
          "La rigueur sur les bornes et les indices est indispensable",
          "Ils remplacent les fonctions",
        ],
        answerIndex: 2,
        explanation:
            "Le moindre decalage d indice peut produire un resultat faux ou un acces invalide.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Revision des statistiques simples sur tableau',
    developpement:
        "Dans un vrai exercice, on ne se contente pas de stocker un tableau. "
        "On calcule souvent une moyenne, un maximum, un minimum ou un compteur de cas particuliers. "
        "Cette revision rassemble ces traitements de base.",
    exemple:
        "program RevisionStats;\n"
        "var\n"
        "  i, nbSup10 : integer;\n"
        "  somme, moyenne, max : real;\n"
        "  notes : array[1..6] of real;\n"
        "begin\n"
        "  somme := 0;\n"
        "  nbSup10 := 0;\n"
        "  for i := 1 to 6 do\n"
        "  begin\n"
        "    readln(notes[i]);\n"
        "    somme := somme + notes[i];\n"
        "    if notes[i] > 10 then\n"
        "      nbSup10 := nbSup10 + 1;\n"
        "  end;\n"
        "  moyenne := somme / 6;\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi somme et nbSup10 sont-ils initialises avant la boucle ?",
        options: [
          "Parce qu ils doivent rester nuls jusqu a la fin",
          "Parce que le tableau l exige",
          "Parce qu une boucle ne peut pas demarrer sans variable",
          "Parce qu ils servent d accumulateur et de compteur pendant le parcours",
        ],
        answerIndex: 3,
        explanation:
            "Ces variables se construisent progressivement au fil des tours. Elles ont donc besoin d un point de depart propre.",
      ),
      Question(
        question:
            "Quel schema logique combine ce programme ?",
        options: [
          "Parcours de tableau + calcul + condition",
          "Recursion + procedure",
          "Selon + constante",
          "Lecture sans traitement",
        ],
        answerIndex: 0,
        explanation:
            "Ce cas montre bien comment plusieurs structures de base cooperent dans un meme exercice realiste.",
      ),
      Question(
        question:
            "Pourquoi la moyenne est-elle calculee apres la boucle ?",
        options: [
          "Parce que la moyenne est une procedure",
          "Parce qu il faut attendre la somme complete",
          "Parce que les notes ne sont pas encore lues",
          "Parce que 6 est une constante",
        ],
        answerIndex: 1,
        explanation:
            "Sans le total complet, la moyenne ne peut pas etre juste.",
      ),
      Question(
        question:
            "Que fait la condition notes[i] > 10 dans cette boucle ?",
        options: [
          "Elle calcule la moyenne",
          "Elle change la taille du tableau",
          "Elle selectionne les notes qui doivent etre comptees dans nbSup10",
          "Elle cherche le maximum",
        ],
        answerIndex: 2,
        explanation:
            "Le compteur nbSup10 augmente seulement pour les notes qui verifient cette regle.",
      ),
      Question(
        question:
            "Que doit retenir l eleve de cette revision ?",
        options: [
          "Un tableau ne sert qu au stockage",
          "Il faut toujours trois tableaux",
          "On ne peut pas melanger condition et tableau",
          "Un tableau peut servir a produire plusieurs informations en un seul parcours",
        ],
        answerIndex: 3,
        explanation:
            "Un meme parcours peut lire, cumuler, compter et preparer plusieurs resultats utiles.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Revision des tableaux avec fonctions et procedures',
    developpement:
        "Quand les programmes grandissent, on peut confier certaines taches sur tableau a des sous-programmes. "
        "Une fonction peut calculer une information, tandis qu une procedure peut remplir ou afficher le tableau. "
        "Cette modularite rend les gros exercices plus faciles a lire.",
    exemple:
        "program RevisionTableauxSousProgrammes;\n"
        "type\n"
        "  TNotes = array[1..6] of real;\n"
        "var\n"
        "  notes : TNotes;\n"
        "\n"
        "procedure lireNotes(var notes : TNotes);\n"
        "var\n"
        "  i : integer;\n"
        "begin\n"
        "  for i := 1 to 6 do\n"
        "  begin\n"
        "    readln(notes[i]);\n"
        "  end;\n"
        "end;\n"
        "\n"
        "function moyenneNotes(notes : TNotes) : real;\n"
        "var\n"
        "  i : integer;\n"
        "  somme : real;\n"
        "begin\n"
        "  somme := 0;\n"
        "  for i := 1 to 6 do\n"
        "    somme := somme + notes[i];\n"
        "  moyenneNotes := somme / 6;\n"
        "end;\n"
        "\n"
        "begin\n"
        "  lireNotes(notes);\n"
        "  writeln(moyenneNotes(notes));\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi lireNotes est-elle plutot une procedure ?",
        options: [
          "Parce qu elle agit sur le tableau a remplir",
          "Parce qu elle retourne une moyenne",
          "Parce qu elle est plus longue",
          "Parce qu elle n utilise pas de boucle",
        ],
        answerIndex: 0,
        explanation:
            "Son role principal est l action de saisie et de remplissage du tableau, pas le retour d une valeur autonome.",
      ),
      Question(
        question:
            "Pourquoi moyenneNotes est-elle plutot une fonction ?",
        options: [
          "Parce qu elle affiche les notes",
          "Parce qu on attend une valeur numerique a reutiliser",
          "Parce qu elle modifie toujours le tableau",
          "Parce qu elle n a pas de parametres",
        ],
        answerIndex: 1,
        explanation:
            "La moyenne est un resultat de calcul. Il est donc logique de le renvoyer via une fonction.",
      ),
      Question(
        question:
            "Quel benefice principal apporte cette decomposition ?",
        options: [
          "Le tableau n a plus besoin d indices",
          "Les boucles disparaissent",
          "Le programme principal devient plus clair et chaque bloc a un role simple",
          "Les conditions deviennent inutiles",
        ],
        answerIndex: 2,
        explanation:
            "On isole les taches : lire, calculer, afficher. Cela facilite la lecture et la maintenance.",
      ),
      Question(
        question:
            "Quel sujet commun reunit ici tableaux et sous-programmes ?",
        options: [
          "La suppression des variables",
          "La fin des boucles",
          "Le remplacement des parametres",
          "L organisation propre d un programme plus grand",
        ],
        answerIndex: 3,
        explanation:
            "Quand les donnees et les traitements grandissent, l organisation devient un enjeu aussi important que le calcul lui-meme.",
      ),
      Question(
        question:
            "Que faut-il retenir de cette revision ?",
        options: [
          "Tableaux, fonctions et procedures se combinent naturellement dans les exercices reels",
          "Il faut eviter de les melanger",
          "Un tableau doit rester dans le programme principal",
          "Les fonctions ne servent jamais avec les tableaux",
        ],
        answerIndex: 0,
        explanation:
            "La modularite n est pas separee des tableaux : elle permet au contraire de mieux les exploiter.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Revision des pieges frequents',
    developpement:
        "Cette derniere revision rassemble plusieurs erreurs que l on retrouve souvent dans les gros exercices. "
        "On y retrouve l oubli du retour d une fonction, un mauvais indice de tableau, ou le mauvais choix entre procedure et fonction. "
        "Le but est de prendre l habitude de verifier la logique globale du code.",
    exemple:
        "program RevisionPieges;\n"
        "type\n"
        "  TEntiers = array[1..4] of integer;\n"
        "var\n"
        "  t : TEntiers;\n"
        "  i : integer;\n"
        "\n"
        "function maxTableau(t : TEntiers) : integer;\n"
        "var\n"
        "  i, max : integer;\n"
        "begin\n"
        "  max := 0;\n"
        "  for i := 1 to 4 do\n"
        "  begin\n"
        "    if t[i] > max then\n"
        "      max := t[i];\n"
        "  end;\n"
        "end;\n"
        "\n"
        "begin\n"
        "  for i := 1 to 4 do\n"
        "    readln(t[i]);\n"
        "  writeln(maxTableau(t));\n"
        "end.",
    questions: [
      Question(
        question:
            "Quelle premiere erreur logique peut apparaitre si tous les elements du tableau sont negatifs ?",
        options: [
          "Le tableau devient vide",
          "max reste a 0 alors que 0 n est pas dans le tableau",
          "La boucle ne s execute pas",
          "La fonction affiche automatiquement le bon resultat",
        ],
        answerIndex: 1,
        explanation:
            "Initialiser max a 0 est dangereux si le tableau peut contenir seulement des valeurs inferieures a 0.",
      ),
      Question(
        question:
            "Quelle correction classique est plus sure ?",
        options: [
          "Initialiser max avec 1000",
          "Supprimer la boucle",
          "Initialiser max avec t[1] puis parcourir a partir de 2",
          "Mettre le tableau en real",
        ],
        answerIndex: 2,
        explanation:
            "La premiere case reelle du tableau constitue une base fiable pour la recherche du maximum.",
      ),
      Question(
        question:
            "Quelle autre erreur importante voit-on dans cette fonction ?",
        options: [
          "Le tableau a trop de cases",
          "Le mot if est mal place",
          "Le type integer n est pas interdit",
          "La fonction n affecte jamais son resultat a maxTableau",
        ],
        answerIndex: 3,
        explanation:
            "Une fonction doit donner explicitement sa valeur de retour. Ici le maximum est calcule mais jamais renvoye.",
      ),
      Question(
        question:
            "Pourquoi ce petit exemple est-il pedagogiquement riche ?",
        options: [
          "Parce qu il montre que plusieurs erreurs logiques peuvent coexister dans un meme code",
          "Parce qu il n y a aucune erreur",
          "Parce qu il remplace tout le cours",
          "Parce qu il supprime le besoin de tester",
        ],
        answerIndex: 0,
        explanation:
            "Les vrais bugs viennent souvent d une combinaison de petites erreurs, pas d un seul probleme evident.",
      ),
      Question(
        question:
            "Que doit retenir l eleve a la fin de Revision 3 ?",
        options: [
          "Les tableaux et fonctions sont independants",
          "Verifier a la fois le role du sous-programme, ses retours et la logique du tableau",
          "Les procedures suffisent a tout faire",
          "Les indices sont secondaires",
        ],
        answerIndex: 1,
        explanation:
            "Une bonne relecture modulaire regarde en meme temps la structure du sous-programme et le traitement des donnees.",
      ),
    ],
  ),
];
