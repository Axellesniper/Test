import 'package:learning/database/models/Docmodel.dart';
import 'package:learning/database/models/Question.dart';

final List<Docmodel> TableauxPascallist = [
  Docmodel(
    titre: 'Declarer un tableau et comprendre son role',
    developpement:
        "Un tableau sert a stocker plusieurs valeurs du meme type sous un seul nom. "
        "Chaque case du tableau est reperee par un indice. "
        "Le tableau est tres utile quand on doit traiter une serie de notes, de nombres ou de mots.",
    exemple:
        "program Notes;\n"
        "var\n"
        "  notes : array[1..6] of real;\n"
        "begin\n"
        "  notes[1] := 12;\n"
        "  notes[2] := 15;\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi utilise-t-on un tableau pour les notes de plusieurs eleves ?",
        options: [
          "Parce qu il regroupe plusieurs valeurs du meme type sous une meme structure",
          "Parce qu il remplace les boucles",
          "Parce qu il evite toute variable",
          "Parce qu il ne contient qu une seule note",
        ],
        answerIndex: 0,
        explanation:
            "Au lieu de creer note1, note2, note3, on peut ranger toutes les notes dans une structure commune et plus claire.",
      ),
      Question(
        question:
            "Que represente notes[2] dans cet exemple ?",
        options: [
          "Le nombre total de notes",
          "La deuxieme case du tableau notes",
          "Une procedure",
          "Le type du tableau",
        ],
        answerIndex: 1,
        explanation:
            "L indice entre crochets designe une case precise du tableau.",
      ),
      Question(
        question:
            "Pourquoi toutes les cases d un meme tableau ont-elles le meme type ?",
        options: [
          "Parce que le langage interdit les reels",
          "Parce que chaque case doit etre booleenne",
          "Parce qu un tableau est defini pour une seule nature de donnees",
          "Parce qu un tableau n a pas d indices",
        ],
        answerIndex: 2,
        explanation:
            "Le type unique rend le tableau coherent et permet de traiter toutes les cases de la meme maniere.",
      ),
      Question(
        question:
            "Quel est l interet principal de l indice ?",
        options: [
          "Il remplace le nom du tableau",
          "Il sert a fermer le programme",
          "Il change le type de la valeur",
          "Il permet d acceder a une valeur precise parmi plusieurs",
        ],
        answerIndex: 3,
        explanation:
            "Sans indice, on ne pourrait pas distinguer les differentes cases stockees dans le tableau.",
      ),
      Question(
        question:
            "Quelle competence de base commence ici ?",
        options: [
          "Organiser plusieurs donnees semblables dans une structure unique",
          "Faire une recursion",
          "Creer une procedure par reference",
          "Remplacer les fonctions",
        ],
        answerIndex: 0,
        explanation:
            "Le tableau est d abord un outil d organisation des donnees, avant meme d etre un outil de calcul.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Remplir et parcourir un tableau',
    developpement:
        "Un tableau devient vraiment utile quand on le combine avec une boucle. "
        "On peut alors remplir toutes ses cases ou les parcourir pour les afficher. "
        "La variable de boucle sert souvent d indice pendant le parcours.",
    exemple:
        "program RemplirAfficher;\n"
        "var\n"
        "  i : integer;\n"
        "  notes : array[1..5] of real;\n"
        "begin\n"
        "  for i := 1 to 5 do\n"
        "  begin\n"
        "    readln(notes[i]);\n"
        "  end;\n"
        "  for i := 1 to 5 do\n"
        "  begin\n"
        "    writeln(notes[i]);\n"
        "  end;\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi utilise-t-on une boucle pour remplir ce tableau ?",
        options: [
          "Parce qu un tableau ne peut pas etre lu sans boucle",
          "Parce qu on repete la meme action de lecture sur plusieurs cases",
          "Parce que lire remplace pour",
          "Parce qu il y a deux tableaux caches",
        ],
        answerIndex: 1,
        explanation:
            "Le tableau contient plusieurs cases semblables. Une boucle evite de reecrire cinq fois la meme instruction.",
      ),
      Question(
        question:
            "Quel role joue i dans notes[i] ?",
        options: [
          "Il stocke la moyenne finale",
          "Il remplace le tableau",
          "Il sert d indice pour viser successivement chaque case",
          "Il devient une constante",
        ],
        answerIndex: 2,
        explanation:
            "La boucle fait varier i, ce qui permet d acceder a notes[1], puis notes[2], puis notes[3], etc.",
      ),
      Question(
        question:
            "Pourquoi a-t-on ici une premiere boucle de lecture puis une deuxieme boucle d affichage ?",
        options: [
          "Parce qu une seule boucle est interdite",
          "Parce que les tableaux ne peuvent pas etre affiches directement",
          "Parce que i doit changer de type entre les deux",
          "Parce qu on separe clairement le remplissage et le parcours d affichage",
        ],
        answerIndex: 3,
        explanation:
            "Les deux boucles ont des roles differents : la premiere remplit, la seconde exploite les valeurs stockees.",
      ),
      Question(
        question:
            "Karim ecrit notes[0] alors que le tableau va de 1 a 5. Quel type de probleme est-ce ?",
        options: [
          "Un acces hors des bornes du tableau",
          "Un probleme de type real",
          "Une erreur de procedure",
          "Aucun, 0 est toujours accepte",
        ],
        answerIndex: 0,
        explanation:
            "Un tableau ne doit etre accede qu avec des indices prevus dans sa declaration.",
      ),
      Question(
        question:
            "Que faut-il surtout retenir d un premier parcours de tableau ?",
        options: [
          "Il faut une fonction recursive",
          "Un indice et une boucle permettent de visiter toutes les cases une a une",
          "Chaque case doit avoir un nom different",
          "Le tableau remplace la variable i",
        ],
        answerIndex: 1,
        explanation:
            "Le couple boucle + indice est la base de presque tous les traitements sur tableau.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Somme et moyenne des elements',
    developpement:
        "Un tableau permet de faire des calculs globaux sur un ensemble de valeurs. "
        "Pour calculer une somme, on utilise un accumulateur. "
        "Pour la moyenne, on divise ensuite cette somme par le nombre d elements traites.",
    exemple:
        "program MoyenneClasse;\n"
        "var\n"
        "  i : integer;\n"
        "  somme, moyenne : real;\n"
        "  notes : array[1..6] of real;\n"
        "begin\n"
        "  somme := 0;\n"
        "  for i := 1 to 6 do\n"
        "  begin\n"
        "    readln(notes[i]);\n"
        "    somme := somme + notes[i];\n"
        "  end;\n"
        "  moyenne := somme / 6;\n"
        "  writeln(moyenne);\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi somme doit-elle etre initialisee a 0 avant la boucle ?",
        options: [
          "Parce qu une somme doit rester nulle",
          "Parce que 0 est une borne du tableau",
          "Parce qu elle va accumuler les notes a partir d un total vide",
          "Parce que moyenne ne peut pas etre calculee sinon",
        ],
        answerIndex: 2,
        explanation:
            "Comme dans les autres accumulations, on part d une valeur neutre avant d ajouter les elements du tableau.",
      ),
      Question(
        question:
            "Pourquoi ajoute-t-on notes[i] a chaque tour ?",
        options: [
          "Pour changer la taille du tableau",
          "Pour transformer les notes en entiers",
          "Pour fermer la boucle",
          "Pour integrer chaque case du tableau dans le total",
        ],
        answerIndex: 3,
        explanation:
            "Chaque tour traite une nouvelle case. L accumulateur construit donc progressivement la somme totale.",
      ),
      Question(
        question:
            "Quand faut-il calculer la moyenne dans cet exemple ?",
        options: [
          "Apres la boucle, quand toutes les notes ont ete ajoutees",
          "Avant de lire le tableau",
          "Au premier tour seulement",
          "Dans la declaration des variables",
        ],
        answerIndex: 0,
        explanation:
            "La moyenne ne peut etre correcte que lorsque la somme complete de toutes les notes est connue.",
      ),
      Question(
        question:
            "Quel est le vrai lien entre somme et moyenne ici ?",
        options: [
          "La somme depend de la moyenne",
          "La moyenne est calculee a partir de la somme totale",
          "Les deux sont sans rapport",
          "La moyenne remplace le tableau",
        ],
        answerIndex: 1,
        explanation:
            "La moyenne est une seconde etape de calcul construite sur le total accumule dans somme.",
      ),
      Question(
        question:
            "Que montre surtout cet exercice sur les tableaux ?",
        options: [
          "Qu un tableau ne sert qu a afficher",
          "Qu un tableau remplace les boucles",
          "Qu un tableau permet de produire des statistiques simples sur plusieurs valeurs",
          "Qu il faut toujours deux tableaux",
        ],
        answerIndex: 2,
        explanation:
            "Le tableau sert ici a stocker une serie complete de valeurs qu on peut ensuite analyser globalement.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Chercher un maximum, un minimum ou une valeur',
    developpement:
        "Les tableaux servent souvent a la recherche d une information particuliere. "
        "On peut y chercher la plus grande valeur, la plus petite, ou verifier si une valeur donnee existe. "
        "Ces traitements demandent une lecture attentive de chaque case.",
    exemple:
        "program Maximum;\n"
        "var\n"
        "  i : integer;\n"
        "  max : real;\n"
        "  notes : array[1..6] of real;\n"
        "begin\n"
        "  for i := 1 to 6 do\n"
        "  begin\n"
        "    readln(notes[i]);\n"
        "  end;\n"
        "  max := notes[1];\n"
        "  for i := 2 to 6 do\n"
        "  begin\n"
        "    if notes[i] > max then\n"
        "      max := notes[i];\n"
        "  end;\n"
        "  writeln(max);\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi initialise-t-on max avec notes[1] et pas toujours avec 0 ?",
        options: [
          "Parce que 0 est interdit dans les tableaux",
          "Parce que max doit etre une string",
          "Parce que notes[1] vaut toujours le maximum",
          "Parce que 0 serait faux si toutes les valeurs etaient negatives",
        ],
        answerIndex: 3,
        explanation:
            "Prendre la premiere vraie valeur du tableau comme point de depart rend l algorithme correct dans plus de cas.",
      ),
      Question(
        question:
            "Pourquoi la deuxieme boucle commence-t-elle a 2 ?",
        options: [
          "Parce que la case 1 a deja servi a initialiser max",
          "Parce que la case 1 est vide",
          "Parce que les tableaux commencent toujours a 2",
          "Parce que i = 1 est reserve",
        ],
        answerIndex: 0,
        explanation:
            "Une fois max initialise avec notes[1], il suffit de comparer les autres cases restantes.",
      ),
      Question(
        question:
            "Quel est le role du test notes[i] > max ?",
        options: [
          "Additionner les notes",
          "Verifier si la case courante depasse le maximum connu",
          "Chercher le minimum",
          "Verifier la taille du tableau",
        ],
        answerIndex: 1,
        explanation:
            "Le programme garde en memoire le meilleur maximum trouve jusque-la et le met a jour si besoin.",
      ),
      Question(
        question:
            "Comment adapter ce schema pour chercher un minimum ?",
        options: [
          "Garder max et ajouter toutes les notes",
          "Supprimer la boucle",
          "Initialiser avec la premiere case puis inverser le sens de la comparaison",
          "Mettre toutes les valeurs a 0",
        ],
        answerIndex: 2,
        explanation:
            "La logique est presque identique : seule la comparaison change pour viser la plus petite valeur.",
      ),
      Question(
        question:
            "Que doit retenir un eleve de cette recherche dans un tableau ?",
        options: [
          "La premiere case est toujours la bonne reponse",
          "Un tableau trouve le maximum tout seul",
          "Il faut toujours trois boucles",
          "Chaque case doit etre comparee avec une reference actuelle",
        ],
        answerIndex: 3,
        explanation:
            "Le parcours d un tableau consiste a examiner une a une les cases et a mettre a jour une information de reference.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Compter des cas dans un tableau',
    developpement:
        "On peut aussi utiliser un tableau pour compter combien de valeurs verifient une certaine condition. "
        "Le principe est simple : parcourir toutes les cases et incrementer un compteur quand le test est vrai. "
        "C est un schema tres courant dans les programmes de statistiques simples.",
    exemple:
        "program CompterAdmis;\n"
        "var\n"
        "  i, nbAdmis : integer;\n"
        "  notes : array[1..6] of real;\n"
        "begin\n"
        "  nbAdmis := 0;\n"
        "  for i := 1 to 6 do\n"
        "  begin\n"
        "    readln(notes[i]);\n"
        "    if notes[i] >= 10 then\n"
        "      nbAdmis := nbAdmis + 1;\n"
        "  end;\n"
        "  writeln(nbAdmis);\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi nbAdmis commence-t-il a 0 ?",
        options: [
          "Parce qu on n a encore compte aucun eleve admis",
          "Parce qu un compteur doit finir a 0",
          "Parce que 0 est la premiere note",
          "Parce que le tableau a six cases",
        ],
        answerIndex: 0,
        explanation:
            "Comme pour toute quantite comptee, on part de zero avant de rencontrer des cas verifiant la condition.",
      ),
      Question(
        question:
            "Quand nbAdmis augmente-t-il ?",
        options: [
          "A chaque tour de boucle",
          "Seulement quand la note courante est au moins egale a 10",
          "Seulement pour la premiere case",
          "Jamais, car il est integer",
        ],
        answerIndex: 1,
        explanation:
            "Le compteur n augmente que dans le cas voulu, ici quand la note correspond a un eleve admis.",
      ),
      Question(
        question:
            "Quel type de logique voit-on ici dans la boucle ?",
        options: [
          "Une recursion sur les indices",
          "Une procedure sans parametre",
          "Une condition a l interieur d un parcours de tableau",
          "Une declaration de fonction",
        ],
        answerIndex: 2,
        explanation:
            "Ce schema melange parcours et test logique pour extraire une statistique precise du tableau.",
      ),
      Question(
        question:
            "Si on veut compter les notes negatives, que faut-il surtout changer ?",
        options: [
          "Le nom du tableau seulement",
          "La taille du tableau obligatoirement",
          "Le mot for en while",
          "La condition testee dans le si",
        ],
        answerIndex: 3,
        explanation:
            "Le mecanisme de comptage reste le meme. Seule la regle de selection change.",
      ),
      Question(
        question:
            "Que montre cet exercice a propos des tableaux ?",
        options: [
          "Ils permettent aussi de produire des comptes et filtrages simples",
          "Ils ne servent qu a memoriser",
          "Ils interdisent les conditions",
          "Ils obligent a utiliser des procedures",
        ],
        answerIndex: 0,
        explanation:
            "Un tableau n est pas seulement un stockage : c est aussi une base pour extraire des informations utiles.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Erreurs classiques avec les tableaux',
    developpement:
        "Les tableaux demandent de la rigueur sur les indices, les bornes et l initialisation. "
        "Une erreur de case ou de boucle peut fausser tout le traitement. "
        "Les erreurs les plus courantes viennent d un indice hors borne ou d un parcours incomplet.",
    exemple:
        "program ErreurTableau;\n"
        "var\n"
        "  i : integer;\n"
        "  t : array[1..5] of integer;\n"
        "begin\n"
        "  for i := 1 to 6 do\n"
        "  begin\n"
        "    readln(t[i]);\n"
        "  end;\n"
        "end.",
    questions: [
      Question(
        question:
            "Quelle est l erreur principale de cette boucle sur t ?",
        options: [
          "Elle lit des entiers",
          "Elle va jusqu a 6 alors que le tableau va seulement jusqu a 5",
          "Elle utilise pour",
          "Elle oublie la variable i",
        ],
        answerIndex: 1,
        explanation:
            "La boucle tente d acceder a t[6], qui n existe pas dans un tableau declare de 1 a 5.",
      ),
      Question(
        question:
            "Pourquoi ce genre d erreur est-il dangereux ?",
        options: [
          "Parce qu un tableau accepte toujours n importe quel indice",
          "Parce qu elle change le type des cases",
          "Parce qu on sort des bornes prevues du tableau",
          "Parce qu elle supprime la boucle",
        ],
        answerIndex: 2,
        explanation:
            "Un acces hors borne casse la logique de memoire du tableau et rend le comportement du programme incorrect.",
      ),
      Question(
        question:
            "Quelle bonne habitude aide a eviter cette erreur ?",
        options: [
          "Toujours commencer a 0",
          "Eviter les indices",
          "Utiliser seulement des reels",
          "Aligner les bornes de la boucle sur celles de la declaration du tableau",
        ],
        answerIndex: 3,
        explanation:
            "Les indices parcourus par la boucle doivent rester dans la plage declaree pour le tableau.",
      ),
      Question(
        question:
            "Karim saute une case pendant le parcours. Quel autre type d erreur apparait alors ?",
        options: [
          "Un parcours incomplet du tableau",
          "Une recursion involontaire",
          "Une fonction booleenne cachee",
          "Un changement de type",
        ],
        answerIndex: 0,
        explanation:
            "Si toutes les cases ne sont pas traitees comme prevu, les resultats finaux comme somme, max ou moyenne deviennent faux.",
      ),
      Question(
        question:
            "Que faut-il retenir en conclusion sur les tableaux ?",
        options: [
          "Les tableaux se corrigent tout seuls",
          "Un bon tableau demande une declaration claire, de bons indices et un parcours rigoureux",
          "Ils remplacent les conditions et les boucles",
          "Ils doivent toujours commencer a 0",
        ],
        answerIndex: 1,
        explanation:
            "Le vrai secret des tableaux est la rigueur sur la structure et sur les parcours.",
      ),
    ],
  ),
];
