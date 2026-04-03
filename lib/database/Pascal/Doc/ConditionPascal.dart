import 'package:learning/database/models/Docmodel.dart';
import 'package:learning/database/models/Question.dart';

final List<Docmodel> ConditionPascallist = [
  Docmodel(
    titre: 'La condition simple if...then',
    developpement:
        "Une condition simple permet d executer une action seulement si un test est vrai. "
        "Elle est utile quand on ne veut rien faire dans le cas contraire. "
        "Le bloc if...then introduit la logique de decision dans un programme.",
    exemple:
        "program AdmissionSimple;\n"
        "var\n"
        "  note : real;\n"
        "begin\n"
        "  readln(note);\n"
        "  if note >= 10 then\n"
        "  begin\n"
        "    writeln('Admis');\n"
        "  end;\n"
        "end.",
    questions: [
      Question(
        question:
            "Karim entre 12 dans ce programme. Pourquoi Admis s affiche-t-il ?",
        options: [
          "Parce que 12 verifie la condition note >= 10",
          "Parce que if n execute pas toujours son bloc",
          "Parce que 12 est un integer",
          "Parce que le mot-cle end n inverse pas la condition",
        ],
        answerIndex: 0,
        explanation:
            "Le bloc execute apres then se lance seulement quand la condition est vraie. Avec 12, le test est bien verifie.",
      ),
      Question(
        question:
            "Moussa entre 8. Que se passe-t-il dans cette version simple ?",
        options: [
          "Le programme affiche Admis puis s arrete",
          "Le programme n affiche rien dans le bloc conditionnel",
          "Le programme affiche automatiquement Echoue",
          "Le programme transforme 8 en 10",
        ],
        answerIndex: 1,
        explanation:
            "Comme il n y a pas de else, le programme saute simplement le bloc conditionnel quand le test est faux.",
      ),
      Question(
        question:
            "Pourquoi cette structure est-elle utile meme sans else ?",
        options: [
          "Parce qu elle remplace toujours les boucles",
          "Parce qu elle evite les variables",
          "Parce qu on veut parfois agir seulement dans un cas precis",
          "Parce qu elle fonctionne sans test",
        ],
        answerIndex: 2,
        explanation:
            "Il existe des situations ou seule la condition vraie demande une action. Dans ce cas, un if simple suffit.",
      ),
      Question(
        question:
            "Issa oublie end apres le bloc. Quel probleme apparait ?",
        options: [
          "Le programme devient une procedure",
          "La note change de type",
          "Aucun, end est facultatif",
          "Une erreur de syntaxe de fermeture de la condition",
        ],
        answerIndex: 3,
        explanation:
            "En Pascal, chaque structure doit etre correctement fermee. end marque la fin du bloc conditionnel.",
      ),
      Question(
        question:
            "Que represente surtout l expression note >= 10 ?",
        options: [
          "Un test qui produit vrai ou faux",
          "Un calcul arithmetique",
          "Une affectation",
          "Une declaration de variable",
        ],
        answerIndex: 0,
        explanation:
            "Une condition compare des valeurs et produit un resultat boolean : vrai ou faux.",
      ),
    ],
  ),
  Docmodel(
    titre: 'La structure if...then...else',
    developpement:
        "Quand on veut une action si le test est vrai et une autre si le test est faux, on utilise if...then...else. "
        "Cette structure garantit qu un seul des deux blocs sera execute. "
        "Elle est tres utile pour les choix binaires comme pair ou impair, admis ou echoue.",
    exemple:
        "program PairImpair;\n"
        "var\n"
        "  n : integer;\n"
        "begin\n"
        "  readln(n);\n"
        "  if n mod 2 = 0 then\n"
        "    writeln('Pair');\n"
        "  else\n"
        "    writeln('Impair');\n"
        "end.",
    questions: [
      Question(
        question:
            "Fatou entre 6. Pourquoi Pair s affiche-t-il ?",
        options: [
          "Parce que 6 est plus grand que 2",
          "Parce que 6 mod 2 vaut 0",
          "Parce que else s execute toujours en premier",
          "Parce que 6 est une string",
        ],
        answerIndex: 1,
        explanation:
            "Un nombre pair laisse un reste de 0 quand on le divise par 2. Le test est donc vrai.",
      ),
      Question(
        question:
            "Ali entre 7. Quel bloc sera execute ?",
        options: [
          "Le bloc then",
          "Les deux blocs",
          "Le bloc else",
          "Aucun bloc",
        ],
        answerIndex: 2,
        explanation:
            "Quand la condition est fausse, Pascal saute le bloc then et execute le bloc else.",
      ),
      Question(
        question:
            "Pourquoi if...then...else est-il plus adapte ici qu un if simple ?",
        options: [
          "Parce qu il remplace mod",
          "Parce qu il supprime la variable n",
          "Parce qu il fonctionne sans comparaison",
          "Parce qu on veut traiter les deux cas possibles",
        ],
        answerIndex: 3,
        explanation:
            "L enonce demande un resultat dans les deux cas : pair ou impair. Il faut donc deux branches explicites.",
      ),
      Question(
        question:
            "Moussa ecrit n := n mod 2 = 0. Pourquoi cette ligne est-elle mauvaise ?",
        options: [
          "Parce qu il melange une affectation et un test logique",
          "Parce que mod ne fonctionne pas avec des real",
          "Parce que n devrait etre une constante",
          "Parce que pair secrit avec un accent",
        ],
        answerIndex: 0,
        explanation:
            "La comparaison n mod 2 = 0 sert a tester une condition, pas a donner directement une valeur entiere a n.",
      ),
      Question(
        question:
            "Que montre surtout cette structure a un debutant ?",
        options: [
          "Que chaque programme a besoin d un tableau",
          "Que le programme peut choisir entre deux chemins",
          "Que else remplace begin",
          "Que pair et impair sont des types",
        ],
        answerIndex: 1,
        explanation:
            "La condition introduit une idee essentielle : le programme ne suit pas toujours le meme chemin selon les donnees.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Conditions multiples et intervalles',
    developpement:
        "Certains problemes demandent plus de deux cas. "
        "On construit alors une chaine de decisions en testant les intervalles dans le bon ordre. "
        "L ordre des tests est important, surtout quand plusieurs conditions peuvent sembler se recouvrir.",
    exemple:
        "program CategorieAge;\n"
        "var\n"
        "  age : integer;\n"
        "begin\n"
        "  readln(age);\n"
        "  if age <= 12 then\n"
        "    writeln('Enfant');\n"
        "  else if age <= 17 then\n"
        "    writeln('Adolescent');\n"
        "  else if age <= 59 then\n"
        "    writeln('Adulte');\n"
        "  else\n"
        "    writeln('Senior');\n"
        "end.",
    questions: [
      Question(
        question:
            "Karim entre 15. Pourquoi le programme affiche-t-il Adolescent ?",
        options: [
          "Parce que 15 est superieur a 59",
          "Parce qu il ne verifie plus rien apres le premier test",
          "Parce que 15 ne passe pas le premier test mais verifie age <= 17",
          "Parce que Senior est le cas par defaut",
        ],
        answerIndex: 2,
        explanation:
            "Le programme teste les cas dans l ordre. 15 n est pas <= 12, mais il est <= 17, donc la deuxieme branche est choisie.",
      ),
      Question(
        question:
            "Pourquoi l ordre des tests compte-t-il dans ce genre de programme ?",
        options: [
          "Parce que Pascal lit du bas vers le haut",
          "Parce que else if ne fonctionne pas seulement avec les real",
          "Parce que l age doit toujours etre negatif",
          "Parce qu une branche correcte peut etre captee trop tot par un test plus large",
        ],
        answerIndex: 3,
        explanation:
            "Si on teste une grande plage trop tot, les cas plus precis suivants ne seront jamais atteints.",
      ),
      Question(
        question:
            "Fatou remplace le premier test par if age < 60 then Adulte. Quelle consequence apparait ?",
        options: [
          "Les categories Enfant et Adolescent ne pourront plus etre atteintes",
          "Senior s affichera toujours",
          "Le programme devient plus precis",
          "Aucune, c est equivalent",
        ],
        answerIndex: 0,
        explanation:
            "Un test trop large en tete capture presque tous les cas et empeche les distinctions plus fines ensuite.",
      ),
      Question(
        question:
            "Pourquoi la branche else finale reste-t-elle utile ici ?",
        options: [
          "Pour refaire toutes les comparaisons",
          "Pour couvrir le dernier cas non capture par les tests precedents",
          "Pour declarer une nouvelle variable",
          "Pour transformer l age en string",
        ],
        answerIndex: 1,
        explanation:
            "La branche else sert de cas restant quand aucun des tests precedents n est vrai.",
      ),
      Question(
        question:
            "Que doit surtout verifier un eleve dans une chaine de conditions ?",
        options: [
          "Que toutes les branches affichent le meme texte",
          "Que chaque test contient mod",
          "Que tous les cas possibles sont couverts clairement",
          "Que else est toujours en premier",
        ],
        answerIndex: 2,
        explanation:
            "Un bon programme de classification doit traiter tous les cas sans trou ni recouvrement incoherent.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Operateurs logiques et conditions composees',
    developpement:
        "Une condition peut combiner plusieurs tests avec and, or et not. "
        "Ces operateurs permettent d exprimer des regles plus proches du raisonnement humain. "
        "Il faut cependant bien comprendre leur sens pour eviter des erreurs logiques discretes.",
    exemple:
        "program Intervalle;\n"
        "var\n"
        "  x : integer;\n"
        "begin\n"
        "  readln(x);\n"
        "  if (x >= 10) and (x <= 20) then\n"
        "    writeln('Dans l intervalle');\n"
        "  else\n"
        "    writeln('Hors intervalle');\n"
        "end.",
    questions: [
      Question(
        question:
            "Issa veut verifier que x est entre 10 et 20. Pourquoi utilise-t-il et ici ?",
        options: [
          "Parce qu une seule suffit",
          "Parce que et sert a additionner",
          "Parce que or est reserve aux string",
          "Parce que les deux conditions doivent etre vraies en meme temps",
        ],
        answerIndex: 3,
        explanation:
            "Pour etre dans [10,20], x doit etre a la fois plus grand ou egal a 10 et plus petit ou egal a 20.",
      ),
      Question(
        question:
            "Karim veut verifier que x est hors de [10,20]. Quelle ecriture est la plus logique ?",
        options: [
          "(x < 10) ou (x > 20)",
          "(x < 10) et (x > 20)",
          "non x",
          "x mod 10 = 20",
        ],
        answerIndex: 0,
        explanation:
            "Un nombre hors de l intervalle est soit trop petit, soit trop grand. Les deux cas sont separes par ou.",
      ),
      Question(
        question:
            "Pourquoi la condition (x < 10) et (x > 20) est-elle impossible ?",
        options: [
          "Parce que et ne fonctionne pas avec < et >",
          "Parce qu un meme nombre ne peut pas verifier ces deux tests en meme temps",
          "Parce que x doit etre boolean",
          "Parce que 10 et 20 sont des constantes interdites",
        ],
        answerIndex: 1,
        explanation:
            "Aucun nombre ne peut etre a la fois plus petit que 10 et plus grand que 20 au meme moment.",
      ),
      Question(
        question:
            "Fatou ecrit non (x = 0). Que signifie cette expression ?",
        options: [
          "x vaut toujours 0",
          "x devient boolean",
          "x est different de 0",
          "x doit etre dans un tableau",
        ],
        answerIndex: 2,
        explanation:
            "L operateur non inverse le resultat du test. Si x = 0 est faux, non (x = 0) devient vrai.",
      ),
      Question(
        question:
            "Quel est le vrai danger avec les conditions composees ?",
        options: [
          "Ne plus pouvoir utiliser readln",
          "Perdre toutes les variables",
          "Forcer l usage de tableaux",
          "Croire qu elles sont vraies sans analyser chaque partie",
        ],
        answerIndex: 3,
        explanation:
            "Avec and, or et not, il faut examiner chaque sous-condition pour verifier que la regle ecrite correspond vraiment au probleme.",
      ),
    ],
  ),
  Docmodel(
    titre: 'La structure case pour les cas distincts',
    developpement:
        "Quand on compare une meme variable a plusieurs valeurs precises, case peut etre plus lisible qu une longue suite de if. "
        "Cette structure est utile pour les menus, les jours de la semaine ou des codes numeriques. "
        "Elle sert surtout aux egalites simples, pas aux grands intervalles.",
    exemple:
        "program JourSemaine;\n"
        "var\n"
        "  numero : integer;\n"
        "begin\n"
        "  readln(numero);\n"
        "  case numero of\n"
        "    1 : writeln('Lundi');\n"
        "    2 : writeln('Mardi');\n"
        "    3 : writeln('Mercredi');\n"
        "    4 : writeln('Jeudi');\n"
        "    5 : writeln('Vendredi');\n"
        "    6 : writeln('Samedi');\n"
        "    7 : writeln('Dimanche');\n"
        "  end;\n"
        "end.",
    questions: [
      Question(
        question:
            "Pourquoi case est-il pratique dans cet exemple ?",
        options: [
          "Parce qu on compare une meme variable a plusieurs valeurs exactes",
          "Parce qu il remplace tous les calculs",
          "Parce qu il sait tester des intervalles tout seul",
          "Parce qu il elimine les variables",
        ],
        answerIndex: 0,
        explanation:
            "La structure case rend la lecture tres claire quand on veut traiter des valeurs distinctes d une meme variable.",
      ),
      Question(
        question:
            "Moussa veut utiliser case pour tester si note >= 10. Pourquoi ce n est pas le meilleur choix ?",
        options: [
          "Parce que case ne sert pas a tester des inegalites",
          "Parce que case est surtout adapte aux valeurs exactes, pas aux inegalites",
          "Parce que case ne remplace pas begin",
          "Parce que note doit etre boolean",
        ],
        answerIndex: 1,
        explanation:
            "Pour des comparaisons d intervalles ou d inegalites, if...then...else reste plus naturel et plus clair.",
      ),
      Question(
        question:
            "Fatou construit un menu 1, 2, 3, 4. Quelle structure semblera souvent la plus lisible ?",
        options: [
          "while",
          "repeat...until",
          "case",
          "div",
        ],
        answerIndex: 2,
        explanation:
            "Un menu numerique avec des choix precis est un bon cas d utilisation de case.",
      ),
      Question(
        question:
            "Que faut-il verifier dans un case bien construit ?",
        options: [
          "Que toutes les lignes utilisent mod",
          "Que la variable change de type dans chaque cas",
          "Que le programme n a plus besoin de end.",
          "Que chaque valeur attendue correspond a une action claire",
        ],
        answerIndex: 3,
        explanation:
            "L objectif principal est d associer proprement chaque valeur attendue a son traitement.",
      ),
      Question(
        question:
            "Quel raisonnement aide a choisir entre if et case ?",
        options: [
          "Se demander si on teste des valeurs exactes ou des conditions plus larges",
          "Choisir toujours case parce qu il est plus court",
          "Eviter if dans tous les cas",
          "Regarder seulement le nombre de variables",
        ],
        answerIndex: 0,
        explanation:
            "if sert aux tests logiques generaux, tandis que case est tres fort pour des correspondances valeur-action.",
      ),
    ],
  ),
  Docmodel(
    titre: 'Erreurs classiques dans les programmes conditionnels',
    developpement:
        "Les conditions donnent souvent des erreurs de logique plus que des erreurs de syntaxe. "
        "Un mauvais operateur, un cas oublie ou un ordre de tests mal choisi peuvent produire un programme faux sans message clair. "
        "Il faut donc apprendre a relire les cas limites avec attention.",
    exemple:
        "program Signe;\n"
        "var\n"
        "  n : integer;\n"
        "begin\n"
        "  readln(n);\n"
        "  if n > 0 then\n"
        "    writeln('Positif');\n"
        "  else if n < 0 then\n"
        "    writeln('Negatif');\n"
        "end.",
    questions: [
      Question(
        question:
            "Quel cas a ete oublie dans ce programme sur le signe ?",
        options: [
          "Le cas n = 1",
          "Le cas n = 0",
          "Le cas n = 10",
          "Aucun cas",
        ],
        answerIndex: 1,
        explanation:
            "Le programme traite les nombres positifs et negatifs, mais oublie le zero. Il faut donc ajouter un cas pour cette valeur.",
      ),
      Question(
        question:
            "Pourquoi les valeurs limites sont-elles importantes dans les conditions ?",
        options: [
          "Parce qu elles accelerent toujours le programme",
          "Parce qu elles remplacent les variables",
          "Parce qu elles revelent souvent les cas oublies ou mal classes",
          "Parce qu elles empechent toute erreur",
        ],
        answerIndex: 2,
        explanation:
            "Les frontieres comme 0, 10, 20 ou 60 sont justement les valeurs qui mettent en evidence les erreurs de comparaison.",
      ),
      Question(
        question:
            "Karim teste d abord si note >= 10 puis ensuite si note >= 14 pour donner une mention. Quel probleme peut apparaitre ?",
        options: [
          "Le programme ne compilera jamais",
          "Les notes deviendront des string",
          "else cessera de fonctionner",
          "Le test note >= 14 peut devenir inutile si le premier capture deja le cas",
        ],
        answerIndex: 3,
        explanation:
            "Dans une chaine de conditions, un test trop large place trop tot peut empecher les cas plus precis d etre atteints.",
      ),
      Question(
        question:
            "Quelle bonne pratique aide a corriger ce genre de programme ?",
        options: [
          "Tester quelques valeurs typiques et quelques valeurs limites",
          "Supprimer toutes les branches else",
          "Mettre toutes les variables en real",
          "Eviter les comparaisons",
        ],
        answerIndex: 0,
        explanation:
            "Essayer des cas centraux et des cas limites permet de voir vite si les branches sont bien construites.",
      ),
      Question(
        question:
            "Que doit retenir un debutant a la fin de cette lecon sur les conditions ?",
        options: [
          "Une condition remplace toujours les boucles",
          "Un programme conditionnel doit couvrir les cas utiles dans le bon ordre",
          "Il ne faut pas toujours utiliser case",
          "Les cas faux sont sans importance",
        ],
        answerIndex: 1,
        explanation:
            "Le vrai coeur d un bon programme conditionnel est la couverture logique des cas, pas seulement la syntaxe.",
      ),
    ],
  ),
];

