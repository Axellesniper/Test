import 'package:learning/database/models/Docmodel.dart';
import 'package:learning/database/models/Question.dart';

final List<Docmodel> Revision2Pascallist = [
  Docmodel(
    titre: 'Revision des choix simples avec if',
    developpement:
        "Cette revision revient sur les decisions elementaires dans un programme. "
        "Il faut savoir distinguer un if simple, utile pour agir dans un seul cas, et un if...then...else, utile pour couvrir deux cas. "
        "Le plus important reste de lire clairement ce que demande l enonce.",
    exemple:
        "program RevisionSi;\n"
        "var\n"
        "  age : integer;\n"
        "begin\n"
        "  readln(age);\n"
        "  if age >= 18 then\n"
        "    writeln('Majeur');\n"
        "  else\n"
        "    writeln('Mineur');\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi if...then...else est-il bien choisi ici ?",
        options: [
          "Parce qu il faut traiter deux cas opposes : majeur ou mineur",
          "Parce qu une boucle est interdite",
          "Parce que age est un real",
          "Parce qu il n y a qu un seul cas possible",
        ],
        answerIndex: 0,
        explanation:
            "L enonce demande un resultat dans tous les cas. Il faut donc une branche pour vrai et une autre pour faux.",
      ),
      Question(
        question:
            "Que se passe-t-il si age vaut 18 ?",
        options: [
          "Mineur",
          "Majeur",
          "Aucun message",
          "Erreur",
        ],
        answerIndex: 1,
        explanation:
            "La condition utilise >= 18, donc la valeur limite 18 fait bien partie du cas majeur.",
      ),
      Question(
        question:
            "Pourquoi les valeurs limites sont-elles importantes dans ce type d exercice ?",
        options: [
          "Parce qu elles remplacent les boucles",
          "Parce qu elles ne changent jamais le resultat",
          "Parce qu elles montrent si l operateur > ou >= a ete bien choisi",
          "Parce qu elles sont inutiles",
        ],
        answerIndex: 2,
        explanation:
            "Les frontieres comme 18 permettent de verifier si la condition correspond exactement a la regle voulue.",
      ),
      Question(
        question:
            "Quel serait l effet d un if simple sans else dans ce cas ?",
        options: [
          "Le programme deviendrait plus complet",
          "Il afficherait toujours Majeur",
          "Il lirait deux fois age",
          "Le programme oublierait le message pour les mineurs",
        ],
        answerIndex: 3,
        explanation:
            "Sans else, le cas faux ne serait pas pris en charge alors que l enonce demande une reponse dans les deux cas.",
      ),
      Question(
        question:
            "Quel reflexe faut-il garder pour ce type de programme ?",
        options: [
          "Verifier les deux branches et les valeurs limites",
          "Commencer toujours par une boucle",
          "Supprimer tous les comparateurs",
          "Utiliser seulement case",
        ],
        answerIndex: 0,
        explanation:
            "Un bon programme conditionnel se verifie surtout sur ses cas frontieres et ses deux chemins possibles.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Revision des intervalles et des conditions composees',
    developpement:
        "Quand un probleme parle d intervalle ou de plusieurs criteres, il faut combiner les tests avec soin. "
        "Les operateurs and, or et not aident a traduire une regle logique plus riche. "
        "Le plus grand danger est de croire qu une formule logique est juste sans la verifier sur quelques cas concrets.",
    exemple:
        "program RevisionIntervalle;\n"
        "var\n"
        "  note : real;\n"
        "begin\n"
        "  readln(note);\n"
        "  if (note >= 0) and (note <= 20) then\n"
        "    writeln('Note valide');\n"
        "  else\n"
        "    writeln('Note invalide');\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi utilise-t-on and dans cette condition ?",
        options: [
          "Parce qu une seule borne suffit",
          "Parce que la note doit verifier les deux bornes en meme temps",
          "Parce que and remplace <= ",
          "Parce que note est real",
        ],
        answerIndex: 1,
        explanation:
            "Pour etre valide, une note doit etre a la fois au moins egale a 0 et au plus egale a 20.",
      ),
      Question(
        question:
            "Que se passerait-il si on ecrivait (note >= 0) ou (note <= 20) ?",
        options: [
          "La condition deviendrait plus stricte",
          "Elle serait equivalente",
          "La condition deviendrait presque toujours vraie",
          "Le programme ne compilerait pas",
        ],
        answerIndex: 2,
        explanation:
            "Avec or, presque toute valeur verifierait au moins une partie du test. On ne filtrerait donc plus correctement les notes invalides.",
      ),
      Question(
        question:
            "Quel type d erreur logique faut-il redouter ici ?",
        options: [
          "Utiliser une variable real",
          "Afficher un message",
          "Mettre end.",
          "Choisir le mauvais connecteur logique",
        ],
        answerIndex: 3,
        explanation:
            "Le probleme principal des conditions composees est souvent un mauvais choix entre et, ou et non.",
      ),
      Question(
        question:
            "Pourquoi tester quelques valeurs comme -2, 10 et 25 est-il utile ?",
        options: [
          "Parce que cela permet de valider la logique de la condition",
          "Parce que cela remplace le code",
          "Parce que seuls trois cas suffisent a tous les programmes",
          "Parce que les real l exigent",
        ],
        answerIndex: 0,
        explanation:
            "Des exemples concrets aident a verifier vite si la formule logique accepte et refuse les bonnes valeurs.",
      ),
      Question(
        question:
            "Que faut-il retenir de cette revision ?",
        options: [
          "or est toujours meilleur que and",
          "Une bonne condition composee doit traduire exactement la regle du probleme",
          "Les intervalles ne servent qu avec les tableaux",
          "Il faut toujours eviter les parentheses",
        ],
        answerIndex: 1,
        explanation:
            "Le but n est pas d ecrire une formule compliquee, mais une formule juste et lisible.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Revision du choix entre for, while et repeat...until',
    developpement:
        "Bien choisir une boucle reste un reflexe majeur. "
        "for sert aux repetitions connues, while aux repetitions guidees par une condition testee au debut, et repeat...until aux saisies ou actions qui doivent se faire au moins une fois. "
        "Cette revision doit rendre ce choix presque automatique.",
    exemple:
        "program RevisionBoucles;\n"
        "begin\n"
        "  writeln('1 a 10 -> for');\n"
        "  writeln('jusqu a valeur speciale -> while ou repeat...until');\n"
        "end.",
    questions: [
      Question(
        question:
            "Quel est le meilleur choix pour afficher 20 fois le mot Bonjour ?",
        options: [
          "while",
          "repeat...until",
          "for",
          "if",
        ],
        answerIndex: 2,
        explanation:
            "Le nombre de repetitions est connu d avance. for est donc la solution la plus claire.",
      ),
      Question(
        question:
            "Quel choix semble le plus logique pour lire des notes jusqu a la saisie de -1 ?",
        options: [
          "for",
          "case",
          "aucune boucle",
          "while ou repeat...until",
        ],
        answerIndex: 3,
        explanation:
            "Le nombre de lectures n est pas connu a l avance. L arret depend d une condition speciale.",
      ),
      Question(
        question:
            "Pourquoi repeat...until est-il souvent pratique pour une validation de saisie ?",
        options: [
          "Parce qu il garantit au moins une execution du bloc",
          "Parce qu il fixe le nombre de tours",
          "Parce qu il n utilise pas de condition",
          "Parce qu il remplace for dans tous les cas",
        ],
        answerIndex: 0,
        explanation:
            "Dans une saisie a verifier, on doit de toute facon poser la question une premiere fois.",
      ),
      Question(
        question:
            "Quel signe montre qu une boucle while est mal concue ?",
        options: [
          "Il y a une seule variable",
          "La variable de controle ne change jamais dans le bloc",
          "Le programme affiche un resultat",
          "La boucle a un nom clair",
        ],
        answerIndex: 1,
        explanation:
            "Si la condition reste toujours vraie, la boucle risque de tourner sans fin.",
      ),
      Question(
        question:
            "Quel bon reflexe garde-t-on ici ?",
        options: [
          "Choisir toujours for",
          "Choisir toujours repeat...until",
          "Se demander d abord si le nombre de repetitions est connu ou non",
          "Eviter toutes les boucles",
        ],
        answerIndex: 2,
        explanation:
            "Le bon choix vient d une analyse simple du probleme : repetitions fixes ou repetitions conditionnelles.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Revision des compteurs et accumulateurs',
    developpement:
        "Les boucles servent tres souvent a cumuler une somme ou a compter des cas. "
        "Cette revision rappelle qu il faut bien initialiser avant la boucle et mettre a jour au bon moment. "
        "Une erreur d initialisation suffit a fausser tout le resultat final.",
    exemple:
        "program RevisionCompteur;\n"
        "var\n"
        "  i, nbPairs : integer;\n"
        "begin\n"
        "  nbPairs := 0;\n"
        "  for i := 1 to 10 do\n"
        "  begin\n"
        "    if i mod 2 = 0 then\n"
        "      nbPairs := nbPairs + 1;\n"
        "  end;\n"
        "  writeln(nbPairs);\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi nbPairs commence-t-il a 0 ?",
        options: [
          "Parce que tous les compteurs finissent a 0",
          "Parce que i commence a 0",
          "Parce que mod a besoin de 0",
          "Parce qu on n a encore compte aucun nombre pair",
        ],
        answerIndex: 3,
        explanation:
            "On part d un total nul avant de compter les cas qui verifient la condition.",
      ),
      Question(
        question:
            "Quand le compteur augmente-t-il dans cet exemple ?",
        options: [
          "Seulement quand i est pair",
          "A chaque tour",
          "Seulement quand i vaut 10",
          "Jamais",
        ],
        answerIndex: 0,
        explanation:
            "Le compteur doit augmenter uniquement dans les cas qui nous interessent.",
      ),
      Question(
        question:
            "Quel est le resultat attendu entre 1 et 10 ?",
        options: [
          "3",
          "5",
          "4",
          "6",
        ],
        answerIndex: 1,
        explanation:
            "Les nombres pairs de 1 a 10 sont 2, 4, 6, 8 et 10. Il y en a donc 5.",
      ),
      Question(
        question:
            "Quel piege apparait si on oublie nbPairs := 0 ?",
        options: [
          "La boucle s arrete plus vite",
          "Le modulo devient faux",
          "Le compteur peut partir d une mauvaise valeur",
          "Le programme devient une fonction",
        ],
        answerIndex: 2,
        explanation:
            "Sans initialisation, le calcul n a pas de point de depart fiable. Le resultat risque donc d etre faux.",
      ),
      Question(
        question:
            "Que faut-il retenir sur les compteurs et accumulateurs ?",
        options: [
          "Ils remplacent les conditions",
          "Ils doivent toujours etre real",
          "Ils fonctionnent sans boucle",
          "Ils demandent une initialisation propre et une mise a jour exacte dans la boucle",
        ],
        answerIndex: 3,
        explanation:
            "Le principe est simple mais exige de la rigueur : partir de la bonne valeur et mettre a jour au bon moment.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Revision des conditions a l interieur des boucles',
    developpement:
        "Beaucoup d exercices combinent repetition et decision. "
        "On parcourt des valeurs, puis on teste a chaque tour si elles verifient une certaine propriete. "
        "C est ainsi qu on compte, filtre, cherche ou affiche seulement certains cas.",
    exemple:
        "program RevisionFiltre;\n"
        "var\n"
        "  i : integer;\n"
        "begin\n"
        "  for i := 1 to 12 do\n"
        "  begin\n"
        "    if i mod 3 = 0 then\n"
        "      writeln(i);\n"
        "  end;\n"
        "end.",
    questions: [
      Question(
        question:
            "Quel type de nombres ce programme affiche-t-il ?",
        options: [
          "Les multiples de 3 entre 1 et 12",
          "Les nombres pairs",
          "Tous les nombres",
          "Les nombres negatifs",
        ],
        answerIndex: 0,
        explanation:
            "La condition i mod 3 = 0 selectionne exactement les nombres divisibles par 3.",
      ),
      Question(
        question:
            "Pourquoi la condition est-elle placee a l interieur de la boucle ?",
        options: [
          "Parce qu elle remplace la borne de la boucle",
          "Parce qu elle doit etre verifiee pour chaque valeur de i",
          "Parce qu une boucle ne peut pas fonctionner seule",
          "Parce qu elle doit etre executee une seule fois",
        ],
        answerIndex: 1,
        explanation:
            "Chaque tour donne une nouvelle valeur a i. Il faut donc tester la condition a chaque passage.",
      ),
      Question(
        question:
            "Quel schema logique reconnait-on ici ?",
        options: [
          "Lire puis afficher seulement",
          "Recursion puis tableau",
          "Parcourir puis filtrer",
          "Procedure puis constante",
        ],
        answerIndex: 2,
        explanation:
            "On examine une serie de valeurs et on conserve seulement celles qui verifient une regle.",
      ),
      Question(
        question:
            "Comment adapter ce schema pour afficher les nombres pairs ?",
        options: [
          "Supprimer la boucle",
          "Remplacer for par var",
          "Mettre i en string",
          "Changer la condition en i mod 2 = 0",
        ],
        answerIndex: 3,
        explanation:
            "Le moteur du programme reste identique. Seule la regle de selection change.",
      ),
      Question(
        question:
            "Que doit retenir un eleve de cette revision ?",
        options: [
          "Les conditions dans les boucles servent a selectionner ou compter certains cas",
          "Une boucle ne doit jamais contenir de si",
          "Le modulo sert seulement aux procedures",
          "Les boucles et les conditions ne se combinent pas",
        ],
        answerIndex: 0,
        explanation:
            "L association boucle + condition est l une des structures les plus frequentes en algorithmique reelle.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Revision des erreurs logiques sur conditions et boucles',
    developpement:
        "Cette derniere revision rassemble les pieges les plus courants : mauvais comparateur, borne oubliee, condition impossible, compteur mal initialise. "
        "Le programme peut avoir une syntaxe correcte tout en donnant un faux resultat. "
        "L objectif est d apprendre a relire la logique avant d executer.",
    exemple:
        "program RevisionErreurs;\n"
        "var\n"
        "  i, somme : integer;\n"
        "begin\n"
        "  somme := 0;\n"
        "  for i := 1 to 9 do\n"
        "  begin\n"
        "    somme := somme + i;\n"
        "  end;\n"
        "  if somme = 55 then\n"
        "    writeln('Correct');\n"
        "  else\n"
        "    writeln('Faux');\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi ce programme affiche-t-il Faux ?",
        options: [
          "Parce que somme commence a 0",
          "Parce que la boucle s arrete a 9 et pas a 10",
          "Parce que le si est interdit",
          "Parce que 55 est un real",
        ],
        answerIndex: 1,
        explanation:
            "La somme de 1 a 9 vaut 45. Le programme n atteint donc jamais 55.",
      ),
      Question(
        question:
            "Quel type d erreur voit-on ici ?",
        options: [
          "Une erreur de type",
          "Une erreur de fonction",
          "Une erreur de borne dans la boucle",
          "Une erreur de constante",
        ],
        answerIndex: 2,
        explanation:
            "Une mauvaise limite dans la boucle suffit a changer tout le resultat final.",
      ),
      Question(
        question:
            "Quelle correction minimale faut-il appliquer ?",
        options: [
          "Supprimer le si",
          "Mettre somme en real",
          "Changer i en boolean",
          "Passer la borne finale de 9 a 10",
        ],
        answerIndex: 3,
        explanation:
            "Si on veut la somme de 1 a 10, la boucle doit aller jusqu a 10 inclus.",
      ),
      Question(
        question:
            "Pourquoi ce genre d erreur est-il frequent chez les debutants ?",
        options: [
          "Parce qu une petite difference de borne peut sembler anodine mais change tout",
          "Parce que les boucles ne servent a rien",
          "Parce que les conditions sont toujours fausses",
          "Parce que les entiers sont difficiles a lire",
        ],
        answerIndex: 0,
        explanation:
            "Les erreurs de logique sont souvent petites visuellement, mais ont un grand impact sur le resultat.",
      ),
      Question(
        question:
            "Quel bon reflexe final faut-il garder pour Revision 2 ?",
        options: [
          "Changer de structure au hasard",
          "Verifier les cas limites, les bornes et les conditions une par une",
          "Supprimer les compteurs",
          "Eviter toute lecture manuelle",
        ],
        answerIndex: 1,
        explanation:
            "Une relecture logique calme vaut souvent autant qu une execution pour detecter les erreurs simples.",
      ),
    ],
  ),
];

