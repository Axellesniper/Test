 import 'package:learning/database/models/Docmodel.dart';
import 'package:learning/database/models/Question.dart';

List<Docmodel> Conditionlist = [
  Docmodel(
    titre: "Qu'est-ce qu'une condition ?",
    developpement:
        "Une condition est une expression qui s'évalue à Vrai ou Faux. "
        "Elle permet au programme de choisir entre deux chemins d'exécution. "
        "Sans conditions, un programme fait toujours la même chose — "
        "il ne peut pas s'adapter aux données qu'il reçoit. "
        "La structure de base est : SI condition ALORS instructions FIN SI.",
    exemple:
        "SI age >= 18 ALORS\n"
        "  ECRIRE('Vous êtes majeur')\n"
        "FIN SI\n\n"
        "Si age vaut 20 : 20 >= 18 est Vrai → le message s'affiche.\n"
        "Si age vaut 15 : 15 >= 18 est Faux → rien ne s'affiche.",
    questions: [
      Question(
        question:
            "Un programme contient : SI score = 100 ALORS ECRIRE('Parfait') FIN SI. "
            "score vaut 99. Que s'affiche-t-il ?",
        options: [
          "Rien — la condition est Fausse",
          "'Parfait'",
          "Une erreur",
          "'99'",
        ],
        answerIndex: 0,
        explanation:
            "99 = 100 est Faux. Le bloc ALORS n'est pas exécuté. "
            "Rien ne s'affiche.",
      ),
      Question(
        question:
            "Un élève écrit une condition : SI note > 10 ET note > 12 ALORS. "
            "Peut-on simplifier cette condition ?",
        options: [
          "Non, les deux conditions sont nécessaires",
          "Non, il faut garder les deux pour la précision",
          "Oui : SI note > 12 ALORS — si note > 12, alors note > 10 est automatiquement vrai",
          "Oui : SI note > 10 ALORS",
        ],
        answerIndex: 2,
        explanation:
            "note > 12 implique automatiquement note > 10. "
            "La première condition est redondante — on garde seulement la plus restrictive.",
      ),
      Question(
        question:
            "Quelle est la valeur de : (10 > 5) ET (3 < 1) ?",
        options: [
          "Vrai",
          "Faux",
          "10",
          "Erreur",
        ],
        answerIndex: 1,
        explanation:
            "10 > 5 est Vrai. 3 < 1 est Faux. "
            "Vrai ET Faux = Faux. Le ET exige que les deux conditions soient Vraies.",
      ),
      Question(
        question:
            "Un élève veut que le code s'exécute si note < 0 OU note > 20. "
            "Il écrit : SI note < 0 ET note > 20 ALORS. "
            "Est-ce correct ?",
        options: [
          "Non, une note ne peut pas être simultanément < 0 ET > 20 —la condition ET sera toujours Fausse",
          "Oui, ET et OU sont équivalents ici",
          "Oui, car les deux conditions portent sur la même variable",
          "Ça dépend de la valeur de note",
        ],
        answerIndex: 3,
        explanation:
            "Une valeur ne peut pas être à la fois négative ET supérieure à 20. "
            "Il faut utiliser OU : SI note < 0 OU note > 20 ALORS.",
      ),
      Question(
        question:
            "Pourquoi une condition sans SINON peut-elle être insuffisante ?",
        options: [
          "Elle l'est toujours — SINON est obligatoire",
          "Si la condition est Fausse, aucune action n'est effectuée —certains cas ne sont jamais traités",
          "Elle n'est jamais insuffisante",
          "SINON ralentit le programme",
        ],
        answerIndex: 1,
        explanation:
            "Un SI sans SINON ignore tous les cas où la condition est Fausse. "
            "Si ces cas nécessitent un traitement, il faut ajouter SINON.",
      ),
    ],
  ),

  Docmodel(
    titre: "SI ALORS SINON",
    developpement:
        "La structure SI ALORS SINON permet de choisir entre deux blocs d'instructions. "
        "Si la condition est Vraie, le bloc ALORS s'exécute. "
        "Si elle est Fausse, le bloc SINON s'exécute. "
        "Les deux blocs sont mutuellement exclusifs — un seul s'exécute à chaque fois.",
    exemple:
        "SI temperature > 30 ALORS\n"
        "  ECRIRE('Il fait chaud')\n"
        "SINON\n"
        "  ECRIRE('Il fait frais')\n"
        "FIN SI\n\n"
        "temperature = 35 → 'Il fait chaud'\n"
        "temperature = 20 → 'Il fait frais'\n"
        "temperature = 30 → 30 > 30 est Faux → 'Il fait frais'",
    questions: [
      Question(
        question:
            "temperature = 30. La condition est : SI temperature > 30. "
            "Quel bloc s'exécute ?",
        options: [
          "ALORS — car 30 est une température élevée",
          "Les deux blocs s'exécutent",
          "Aucun bloc ne s'exécute",
          "SINON — car 30 > 30 est Faux",
        ],
        answerIndex: 3,
        explanation:
            "30 > 30 est strictement Faux. Le SINON s'exécute. "
            "Pour inclure 30, il faudrait écrire temperature >= 30.",
      ),
      Question(
        question:
            "Deux élèves lisent : 'Affiche Admis si note >= 10, sinon Recalé.' "
            "Élève A écrit : SI note >= 10 ALORS 'Admis' SINON 'Recalé'. "
            "Élève B écrit : SI note < 10 ALORS 'Recalé' SINON 'Admis'. "
            "Les deux sont-ils équivalents ?",
        options: [
          "Oui, les deux produisent le même résultat pour toutes les valeurs de note",
          "Non, les conditions sont opposées",
          "Non, Élève B gère moins de cas",
          "Ça dépend si note vaut exactement 10",
        ],
        answerIndex: 0,
        explanation:
            "Inverser la condition et échanger ALORS et SINON donne un algorithme équivalent. "
            "Le résultat est identique pour toutes les valeurs.",
      ),
      Question(
        question:
            "Un élève écrit deux SI séparés au lieu d'un SI SINON :\n"
            "SI note >= 10 ALORS ECRIRE('Admis') FIN SI\n"
            "SI note < 10 ALORS ECRIRE('Recalé') FIN SI\n"
            "Y a-t-il un problème ?",
        options: [
          "Oui, les deux conditions peuvent être Vraies en même temps",
          "Oui, le second SI est toujours ignoré",
          "Non, mais c'est moins efficace — si note >= 10, le second SI est évalué inutilement",
          "Aucun problème, les deux approches sont identiques",
        ],
        answerIndex: 2,
        explanation:
            "Deux SI séparés évaluent toujours les deux conditions. "
            "Avec SI SINON, si la première condition est Vraie, la seconde n'est jamais évaluée.",
      ),
      Question(
        question:
            "Un élève veut afficher 'Soir' uniquement entre 18h et 23h. "
            "Il écrit : SI heure > 18 ALORS ECRIRE('Soir') SINON ECRIRE('') FIN SI. "
            "Quel problème y a-t-il ?",
        options: [
          "La condition est correcte",
          "Le SINON est incorrect",
          "La condition devrait utiliser OU",
          "La borne supérieure 23h n'est pas gérée — 'Soir' s'affiche aussi après 23h",
        ],
        answerIndex: 3,
        explanation:
            "La condition correcte est : SI heure >= 18 ET heure <= 23. "
            "Une seule borne ne suffit pas pour définir un intervalle.",
      ),
      Question(
        question:
            "Peut-on imbriquer un SI SINON à l'intérieur du ALORS d'un autre SI ?",
        options: [
          "Oui, les conditions imbriquées permettent de gérer des cas plus complexes",
          "Non, les conditions ne peuvent pas être imbriquées",
          "Oui, mais seulement si les conditions sont du même type",
          "Non, il faut utiliser des ET et OU à la place",
        ],
        answerIndex: 0,
        explanation:
            "Les conditions imbriquées sont très courantes. "
            "Elles permettent de raffiner le traitement selon plusieurs critères successifs.",
      ),
    ],
  ),

  Docmodel(
    titre: "SI SINON SI — les conditions multiples",
    developpement:
        "Quand il y a plus de deux cas possibles, on utilise SI SINON SI. "
        "Les conditions sont évaluées dans l'ordre — dès qu'une est Vraie, "
        "son bloc s'exécute et on sort de la structure. "
        "Le SINON final (optionnel) gère tous les cas non couverts.",
    exemple:
        "SI note >= 16 ALORS\n"
        "  ECRIRE('Très Bien')\n"
        "SINON SI note >= 14 ALORS\n"
        "  ECRIRE('Bien')\n"
        "SINON SI note >= 10 ALORS\n"
        "  ECRIRE('Passable')\n"
        "SINON\n"
        "  ECRIRE('Insuffisant')\n"
        "FIN SI\n\n"
        "note = 15 : 15 >= 16 ? Non → 15 >= 14 ? Oui → 'Bien'",
    questions: [
      Question(
        question:
            "note = 14. Avec la structure ci-dessus, quelle mention s'affiche ?",
        options: [
          "'Très Bien'",
          "'Bien'",
          "'Passable'",
          "'Insuffisant'",
        ],
        answerIndex: 1,
        explanation:
            "14 >= 16 ? Non. 14 >= 14 ? Oui → 'Bien'. "
            "On s'arrête dès la première condition Vraie.",
      ),
      Question(
        question:
            "Un élève inverse l'ordre et met note >= 10 avant note >= 14. "
            "Que se passe-t-il pour note = 15 ?",
        options: [
          "Ça affiche toujours 'Bien'",
          "Ça affiche 'Très Bien'",
          "Vrai en premier et on s'arrête làUne erreur est levée",
          "Ça affiche 'Passable' — 15 >= 10 est",
        ],
        answerIndex: 2,
        explanation:
            "L'ordre des conditions dans SI SINON SI est crucial. "
            "Si la condition la moins restrictive vient en premier, "
            "elle 'attrape' toutes les valeurs avant les conditions plus restrictives.",
      ),
      Question(
        question:
            "Combien de blocs peuvent s'exécuter dans une structure SI SINON SI ?",
        options: [
          "Exactement un seul — dès qu'une condition est Vraie, les suivantes sont ignorées",
          "Tous les blocs dont la condition est Vraie",
          "Zéro ou plus selon les conditions",
          "Toujours deux blocs",
        ],
        answerIndex: 0,
        explanation:
            "SI SINON SI est une structure exclusive. "
            "Dès qu'une condition est Vraie, son bloc s'exécute et on sort de la structure entière.",
      ),
      Question(
        question:
            "Un élève oublie le SINON final dans une structure SI SINON SI pour les mentions. "
            "note = 5. Que se passe-t-il ?",
        options: [
          "Une erreur est levée",
          "La première mention s'affiche par défaut",
          "Aucune mention n'est affichée — le cas 'Insuffisant' n'est jamais traité",
          "Le programme recommence depuis le début",
        ],
        answerIndex: 2,
        explanation:
            "Sans SINON final, les valeurs qui ne correspondent à aucune condition "
            "passent à travers la structure sans traitement.",
      ),
      Question(
        question:
            "Une structure SI SINON SI a 5 conditions. "
            "La 3ème est Vraie. Les conditions 4 et 5 sont-elles évaluées ?",
        options: [
          "Oui, toutes les conditions sont toujours évaluées",
          "Non — dès que la 3ème est Vraie, son bloc s'exécute et on sort de la structure",
          "Oui, mais leurs blocs ne s'exécutent pas",
          "Ça dépend du contenu des blocs",
        ],
        answerIndex: 1,
        explanation:
            "C'est l'avantage de SI SINON SI : on s'arrête au premier succès. "
            "Les conditions suivantes ne sont jamais évaluées — ce qui est plus efficace.",
      ),
    ],
  ),

  Docmodel(
    titre: "Les conditions imbriquées",
    developpement:
        "Une condition imbriquée est un SI à l'intérieur d'un autre SI. "
        "On l'utilise quand une décision dépend d'une autre décision préalable. "
        "Les conditions imbriquées permettent de gérer des combinaisons complexes "
        "de critères sans surcharger une seule condition avec trop de ET/OU.",
    exemple:
        "SI age >= 18 ALORS\n"
        "  SI permis = Vrai ALORS\n"
        "    ECRIRE('Peut conduire')\n"
        "  SINON\n"
        "    ECRIRE('Majeur mais sans permis')\n"
        "  FIN SI\n"
        "SINON\n"
        "  ECRIRE('Mineur, ne peut pas conduire')\n"
        "FIN SI\n\n"
        "age=20, permis=Faux → 'Majeur mais sans permis'",
    questions: [
      Question(
        question:
            "age=16, permis=Vrai. Avec l'exemple ci-dessus, que s'affiche-t-il ?",
        options: [
          "'Peut conduire'",
          "'Majeur mais sans permis'",
          "Rien",
          "'Mineur, ne peut pas conduire'",
        ],
        answerIndex: 3,
        explanation:
            "age >= 18 ? 16 >= 18 est Faux → on va dans le SINON externe. "
            "La condition du permis n'est jamais évaluée.",
      ),
      Question(
        question:
            "Quand faut-il préférer des conditions imbriquées plutôt qu'un seul SI avec ET ?",
        options: [
          "Quand le second critère ne doit être évalué que si le premier est",
          "Vrai, Jamais, le ET est toujours suffisantToujours, les conditions imbriquées sont plus claires",
          "et que les cas intermédiaires nécessitent un traitement distinct",
          "Quand les variables sont de types différents",
        ],
        answerIndex: 1,
        explanation:
            "Le ET fonctionne pour deux conditions simples. "
            "Les conditions imbriquées permettent de traiter différemment "
            "chaque combinaison — avec des messages d'erreur distincts par exemple.",
      ),
      Question(
        question:
            "Un élève remplace les conditions imbriquées par : "
            "SI age >= 18 ET permis = Vrai ALORS ECRIRE('Peut conduire'). "
            "Que perd-il ?",
        options: [
          "Rien, les deux approches sont identiques",
          "La clarté du code",
          "La gestion du cas mineur",
          "Le traitement des cas intermédiaires — 'Majeur sans permis' n'est plus géré séparément",
        ],
        answerIndex: 3,
        explanation:
            "Le ET binaire ne gère que le cas 'peut conduire' et 'ne peut pas'. "
            "Il efface la distinction entre 'mineur' et 'majeur sans permis'.",
      ),
      Question(
        question:
            "Quel est le risque principal des conditions trop profondément imbriquées ?",
        options: [
          "Le code devient difficile à lire et à déboguer — on perd le fil des conditions",
          "Le programme sera plus lent",
          "Les conditions internes sont ignorées",
          "Les variables perdent leur valeur",
        ],
        answerIndex: 0,
        explanation:
            "Au-delà de 3 niveaux d'imbrication, le code devient très difficile à suivre. "
            "On préfère alors restructurer avec des fonctions ou des conditions combinées.",
      ),
      Question(
        question:
            "Un FIN SI manquant dans des conditions imbriquées crée quelle erreur ?",
        options: [
          "Une erreur logique silencieuse",
          "quelle condition se termine où",
          "Aucune erreur — le compilateur trouve automatiquement le bon FIN SIUne erreur de syntaxe — le compilateur ne peut pas déterminer",
          "Une erreur d'exécution",
        ],
        answerIndex: 2,
        explanation:
            "Chaque SI doit avoir son FIN SI correspondant. "
            "Un FIN SI manquant crée une ambiguïté structurelle que le compilateur signale.",
      ),
    ],
  ),

  Docmodel(
    titre: "Cas limites des conditions",
    developpement:
        "Les conditions ont leurs propres cas limites à anticiper :\n\n"
        "- Valeurs aux bornes : >= vs > fait toute la différence sur la limite\n"
        "- Conditions toujours Vraies ou toujours Fausses\n"
        "- Conditions contradictoires impossibles\n"
        "- Cas non couverts par les conditions\n\n"
        "Analyser les cas aux bornes est essentiel pour des conditions correctes.",
    exemple:
        "SI note >= 10 ET note <= 10 ALORS → uniquement si note = 10\n\n"
        "SI note > 0 ET note < 0 ALORS → impossible, toujours Faux\n\n"
        "SI age > 18 ALORS → exclut les personnes de 18 ans exactement\n"
        "SI age >= 18 ALORS → inclut les personnes de 18 ans",
    questions: [
      Question(
        question:
            "Un élève écrit : SI prix > 0 ET prix < 0 ALORS ECRIRE('Valide'). "
            "Ce bloc s'exécutera-t-il jamais ?",
        options: [
          "Oui, si prix vaut 0",
          "Oui, pour les nombres décimaux",
          "Ça dépend du type de prix",
          "Non, un nombre ne peut pas être simultanément positif ET négatif",
        ],
        answerIndex: 3,
        explanation:
            "Une condition qui ne peut jamais être Vraie est une erreur logique. "
            "Le bloc ALORS ne s'exécutera jamais — code mort.",
      ),
      Question(
        question:
            "La condition de majorité est SI age > 18. "
            "Un étudiant de 18 ans exact est-il considéré majeur ?",
        options: [
          "Faux — il faut écrire age >= 18",
          "Oui, car 18 est la limiteNon, car 18 > 18 est",
          "Oui, car 18 >= 18",
          "Ça dépend du pays",
        ],
        answerIndex: 0,
        explanation:
            "> exclut la borne. >= inclut la borne. "
            "18 > 18 est Faux. Pour inclure 18, il faut age >= 18.",
      ),
      Question(
        question:
            "Un élève écrit une structure SI SINON SI pour les notes de 0 à 20. "
            "Il couvre : note >= 16, note >= 14, note >= 10. "
            "Quel cas n'est pas couvert ?",
        options: [
          "note = 16",
          "notes de 0 à 9 — sans SINON final, elles passent sans traitement",
          "note = 10",
          "note = 20",
        ],
        answerIndex: 1,
        explanation:
            "Les notes inférieures à 10 ne correspondent à aucune des trois conditions. "
            "Sans SINON final, elles ne sont jamais traitées.",
      ),
      Question(
        question:
            "SI x >= 0 ET x <= 0 ALORS. Pour quelles valeurs de x ce bloc s'exécute-t-il ?",
        options: [
          "Jamais",
          "Pour toutes les valeurs positives",
          "Uniquement si x = 0",
          "Pour toutes les valeurs négatives",
        ],
        answerIndex: 2,
        explanation:
            "x >= 0 ET x <= 0 signifie x = 0. "
            "C'est la seule valeur qui satisfait simultanément les deux conditions.",
      ),
      Question(
        question:
            "Comment tester qu'une condition gère correctement les valeurs aux bornes ?",
        options: [
          "Tester avec la valeur exacte de la borne, la valeur juste en dessous Tester avec une valeur très grande",
          "et la valeur juste au-dessus",
          "Tester avec une valeur quelconque",
          "Les bornes n'ont pas besoin de test particulier",
        ],
        answerIndex: 0,
        explanation:
            "Tester borne-1, borne, borne+1 révèle les erreurs de > vs >= "
            "et les cas non couverts aux limites.",
      ),
    ],
  ),

  Docmodel(
    titre: "Synthèse — Conditions en pratique",
    developpement:
        "Les conditions permettent au programme de prendre des décisions. "
        "Règles essentielles :\n\n"
        "1. Choisir entre > et >= selon que la borne est incluse ou exclue\n"
        "2. Utiliser ET quand les deux conditions doivent être Vraies simultanément\n"
        "3. Utiliser OU quand au moins une condition doit être Vraie\n"
        "4. Ordonner les SI SINON SI du plus restrictif au moins restrictif\n"
        "5. Toujours prévoir un SINON pour les cas non couverts",
    exemple:
        "Problème : Valider une note entre 0 et 20 inclus.\n\n"
        "SI note >= 0 ET note <= 20 ALORS\n"
        "  ECRIRE('Note valide')\n"
        "SINON\n"
        "  ECRIRE('Note invalide')\n"
        "FIN SI\n\n"
        "Tests de borne : note=-1 → invalide ✓, note=0 → valide ✓, "
        "note=20 → valide ✓, note=21 → invalide ✓",
    questions: [
      Question(
        question:
            "Un élève écrit : SI x > 5 ET x < 5 ALORS. "
            "Combien de valeurs satisfont cette condition ?",
        options: [
          "Toutes les valeurs entre -5 et 5",
          "Seulement x = 5",
          "Aucune — aucune valeur ne peut être à la fois supérieure ET inférieure à 5",
          "Toutes les valeurs différentes de 5",
        ],
        answerIndex: 2,
        explanation:
            "x > 5 ET x < 5 est une contradiction logique. "
            "La condition est toujours Fausse — c'est du code mort.",
      ),
      Question(
        question:
            "Pour vérifier si un caractère est une voyelle (a, e, i, o, u), "
            "quel opérateur logique utiliser ?",
        options: [
          "ET — car la lettre doit être toutes les voyelles à la fois",
          "OU — car il suffit que la lettre soit l'une des voyelles",
          "NON",
          "Aucun opérateur logique n'est nécessaire",
        ],
        answerIndex: 1,
        explanation:
            "SI c = 'a' OU c = 'e' OU c = 'i' OU c = 'o' OU c = 'u'. "
            "Il suffit qu'une condition soit Vraie — c'est le rôle du OU.",
      ),
      Question(
        question:
            "Un programme doit afficher 'Week-end' si le jour est samedi OU dimanche. "
            "Un élève écrit : SI jour = 'samedi' ET jour = 'dimanche'. "
            "Quel est le problème ?",
        options: [
          "Les chaînes ne peuvent pas être comparées avec =",
          "La condition est correcte",
          "Il faut inverser les valeurs",
          "Une variable ne peut pas valoir 'samedi' ET 'dimanche' simultanément —il faut utiliser OU",
        ],
        answerIndex: 3,
        explanation:
            "La variable 'jour' contient une seule valeur à la fois. "
            "Elle ne peut pas être à la fois 'samedi' ET 'dimanche'. Il faut OU.",
      ),
      Question(
        question:
            "Pour les mentions scolaires, pourquoi faut-il placer "
            "note >= 16 avant note >= 14 dans un SI SINON SI ?",
        options: [
          "et sera classée 'Bien' au lieu de 'Très Bien'",
          "Si on met note >= 14 en premier, une note de 16 satisfait cette condition Par ordre alphabétique des mentions",
          "Pour que le programme soit plus rapide",
          "L'ordre n'a pas d'importance dans SI SINON SI",
        ],
        answerIndex: 1,
        explanation:
            "SI SINON SI s'arrête à la première condition Vraie. "
            "Du plus restrictif au moins restrictif garantit la classification correcte.",
      ),
      Question(
        question:
            "Un programme vérifie si un utilisateur peut accéder à une ressource : "
            "il doit être connecté ET avoir le rôle 'admin'. "
            "Un élève écrit : SI estConnecte OU estAdmin ALORS. "
            "Quel problème de sécurité cela crée-t-il ?",
        options: [
          "il faut utiliser ET",
          "Avec OU, personne ne peut accéder",
          "OU est plus sécurisé que ET",
          "Avec OU, un utilisateur connecté sans rôle admin peut accéder — Aucun, OU et ET sont équivalents ici",
        ],
        answerIndex: 3,
        explanation:
            "OU accorde l'accès si l'une OU l'autre condition est Vraie. "
            "ET exige les deux simultanément. "
            "Confondre OU et ET dans les conditions de sécurité est une faille critique.",
      ),
    ],
  ),
];