import 'package:learning/database/models/Docmodel.dart';
import 'package:learning/database/models/Question.dart';

List<Docmodel> Methodelist = [
  Docmodel(
    titre: "Lire l'énoncé sans chercher la solution",
    developpement:
        "La première lecture d'un énoncé doit être passive. "
        "Tu lis pour comprendre la situation, pas pour trouver une solution. "
        "Beaucoup d'élèves paniquent dès qu'ils voient un mot technique "
        "et arrêtent de lire. C'est une erreur — lis jusqu'au bout avant de juger la difficulté. "
        "À la fin de cette première lecture, tu dois pouvoir dire de quoi parle le problème, "
        "pas comment le résoudre.",
    exemple:
        "Énoncé : 'On te donne une liste de transactions bancaires. "
        "Calcule le solde final en partant de 0.'\n"
        "Première lecture : je comprends qu'il s'agit d'argent, de transactions, et d'un calcul final.\n"
        "Ce que je ne fais pas encore : chercher comment additionner ou soustraire.\n\n"
        "Énoncé 2 : 'Un élève a des notes dans plusieurs matières. "
        "Dis dans quelle matière il est le plus faible.'\n"
        "Première lecture : je comprends qu'il y a des notes et plusieurs matières.",
    questions: [
      Question(
        question:
            "Tu lis un énoncé et dès la deuxième ligne tu commences à réfléchir "
            "à comment le coder. Qu'as-tu raté ?",
        options: [
          "Tu n'as pas fini de lire — tu risques de manquer des informations importantes",
          "Rien, réfléchir tôt est un avantage",
          "Tu aurais dû dessiner un schéma d'abord",
          "Tu aurais dû relire depuis le début",
        ],
        answerIndex: 0,
        explanation:
            "Réfléchir à la solution avant de finir de lire l'énoncé "
            "te fait manquer des contraintes ou des informations clés.",
      ),
      Question(
        question:
            "Un élève lit un énoncé avec le mot 'récursif' qu'il ne connaît pas. "
            "Il s'arrête et dit : 'Je ne comprends pas, c'est trop difficile.' "
            "Qu'aurait-il dû faire ?",
        options: [
          "Abandonner le problème",
          "Chercher immédiatement la définition de récursif",
          "Continuer à lire jusqu'au bout — le contexte peut éclaircir le sens",
          "Demander la solution au professeur",
        ],
        answerIndex: 2,
        explanation:
            "Un mot inconnu ne signifie pas que le problème est incompréhensible. "
            "Lire la suite permet souvent de comprendre le contexte sans connaître le terme.",
      ),
      Question(
        question:
            "Après une première lecture, un élève peut décrire le problème en une phrase. "
            "Qu'est-ce que cela signifie ?",
        options: [
          "Qu'il est prêt à coder",
          "Qu'il a bien compris le contexte général — il peut maintenant analyser les détails",
          "Qu'il a trouvé la solution",
          "Qu'il peut ignorer le reste de l'énoncé",
        ],
        answerIndex: 1,
        explanation:
            "Décrire le problème en une phrase montre qu'on a saisi le contexte. "
            "L'analyse détaillée vient ensuite — ce n'est pas encore le moment de coder.",
      ),
      Question(
        question:
            "Énoncé long de 10 lignes. Un élève lit seulement les 3 premières et commence. "
            "Les 7 lignes restantes contenaient des contraintes importantes. "
            "Quel est le résultat probable ?",
        options: [
          "Son programme sera correct par chance",
          "Il finira plus vite que les autres",
          "Le programme plantera à la compilation",
          "Son programme ignorera les contraintes et donnera un résultat incomplet ou faux",
        ],
        answerIndex: 3,
        explanation:
            "Les contraintes sont souvent placées après la description principale. "
            "Ne pas lire jusqu'au bout garantit presque toujours une solution incomplète.",
      ),
      Question(
        question:
            "Quelle est la bonne attitude lors de la première lecture d'un énoncé ?",
        options: [
          "Souligner chaque mot et chercher sa signification immédiatement",
          "Lire calmement jusqu'au bout pour saisir le contexte général sans chercher de solution",
          "Écrire le code mentalement pendant la lecture",
          "Lire seulement la première et la dernière phrase",
        ],
        answerIndex: 1,
        explanation:
            "La première lecture est une mise en contexte. "
            "On cherche à comprendre la situation globale, "
            "pas à résoudre ou à analyser chaque mot.",
      ),
    ],
  ),

  Docmodel(
    titre: "Souligner les mots clés",
    developpement:
        "Lors de la deuxième lecture, tu identifies et soulignes les mots qui portent "
        "le sens du problème. Ce sont les verbes d'action ('calcule', 'trouve', 'affiche', 'trie'), "
        "les types de données ('liste', 'nombre', 'mot', 'tableau') "
        "et les contraintes ('strictement', 'au moins', 'sans répétition', 'dans l'ordre'). "
        "Ces mots définissent exactement ce qu'on te demande et comment.",
    exemple:
        "Énoncé : 'On te donne une liste de nombres entiers. "
        "Retourne uniquement les nombres pairs, dans l'ordre croissant, sans doublons.'\n\n"
        "Mots clés :\n"
        "- 'liste de nombres entiers' → type de l'entrée\n"
        "- 'retourne' → type de sortie (pas afficher, retourner)\n"
        "- 'uniquement les pairs' → condition de filtrage\n"
        "- 'ordre croissant' → contrainte de tri\n"
        "- 'sans doublons' → contrainte de suppression",
    questions: [
      Question(
        question:
            "Énoncé : 'Affiche les 3 premières lettres de chaque mot d'une phrase.' "
            "Un élève souligne uniquement 'lettres' et 'mot'. "
            "Quel mot clé important a-t-il raté ?",
        options: [
          "'Phrase'",
          "'Affiche'",
          "'Chaque'",
          "'3 premières' — une contrainte de quantité et de position",
        ],
        answerIndex: 3,
        explanation:
            "'3 premières' est une contrainte précise. "
            "L'ignorer mènerait à afficher toutes les lettres au lieu des 3 premières.",
      ),
      Question(
        question:
            "Deux élèves lisent : 'Trie la liste dans l'ordre décroissant.' "
            "Élève A souligne 'trie'. Élève B souligne 'trie' et 'décroissant'. "
            "Lequel a mieux identifié les mots clés ?",
        options: [
          "Élève B, car 'décroissant' est une contrainte qui change tout",
          "Élève A, 'trie' suffit",
          "Les deux sont équivalents",
          "Aucun des deux n'a bien travaillé",
        ],
        answerIndex: 0,
        explanation:
            "Trier dans l'ordre croissant ou décroissant sont deux résultats opposés. "
            "'Décroissant' est un mot clé qui définit la sortie — l'ignorer donne le mauvais résultat.",
      ),
      Question(
        question:
            "Énoncé : 'Retourne le premier élément pair d'une liste.' "
            "Un élève retourne tous les éléments pairs. Quel mot clé a-t-il ignoré ?",
        options: [
          "'Pair'",
          "'Liste'",
          "'Premier' — une contrainte de position qui limite la sortie à un seul élément",
          "'Retourne'",
        ],
        answerIndex: 2,
        explanation:
            "'Premier' signifie qu'on s'arrête dès qu'on en trouve un. "
            "Retourner tous les éléments pairs est une réponse à une autre question.",
      ),
      Question(
        question:
            "Quelle catégorie de mots clés est la plus souvent ignorée par les débutants ?",
        options: [
          "Les verbes d'action comme 'calcule' ou 'affiche'",
          "Les types de données comme 'liste' ou 'nombre'",
          "Les noms de variables",
          "Les contraintes comme 'strictement', 'sans répétition', 'au moins'",
        ],
        answerIndex: 3,
        explanation:
            "Les contraintes sont discrètes mais critiques. "
            "Un élève qui lit vite voit le verbe et le type de donnée mais "
            "rate souvent 'strictement supérieur', 'sans répétition' ou 'au moins deux fois'.",
      ),
      Question(
        question:
            "Énoncé : 'Calcule la somme des nombres strictement positifs et inférieurs à 100.' "
            "Un élève calcule la somme de tous les nombres positifs. "
            "Combien de mots clés a-t-il ignorés ?",
        options: [
          "Deux : 'strictement' et 'inférieurs à 100'",
          "Aucun",
          "Un seul : 'strictement'",
          "Un seul : 'inférieurs à 100'",
        ],
        answerIndex: 0,
        explanation:
            "'Strictement positifs' exclut 0. 'Inférieurs à 100' exclut 100 et au-dessus. "
            "Ignorer ces deux contraintes donne un résultat faux sur plusieurs cas.",
      ),
    ],
  ),

  Docmodel(
    titre: "Décomposer l'énoncé en sous-questions",
    developpement:
        "Un problème complexe est toujours un ensemble de problèmes simples liés entre eux. "
        "La méthode consiste à découper l'énoncé en petites questions indépendantes "
        "que tu peux résoudre une par une. "
        "Chaque sous-question a sa propre entrée et sa propre sortie. "
        "Une fois toutes les sous-questions résolues, tu assembles les réponses.",
    exemple:
        "Énoncé : 'On te donne une liste de mots. Retourne le mot le plus long "
        "qui contient la lettre e.'\n\n"
        "Sous-question 1 : Comment filtrer les mots qui contiennent 'e' ?\n"
        "Entrée : liste de mots. Sortie : liste filtrée.\n\n"
        "Sous-question 2 : Parmi cette liste filtrée, comment trouver le plus long ?\n"
        "Entrée : liste filtrée. Sortie : un seul mot.\n\n"
        "Résultat : on enchaîne les deux.",
    questions: [
      Question(
        question:
            "Énoncé : 'Calcule la moyenne des notes supérieures à 10.' "
            "Un élève essaie de tout résoudre en une seule étape et se perd. "
            "En combien de sous-questions peut-on décomposer ce problème ?",
        options: [
          "Une seule, c'est simple",
          "Deux : d'abord filtrer les notes supérieures à 10, ensuite calculer leur moyenne",
          "Trois : trier, filtrer, puis calculer",
          "Quatre étapes minimum",
        ],
        answerIndex: 1,
        explanation:
            "Deux sous-questions suffisent : filtrer puis calculer. "
            "Décomposer simplifie chaque étape et rend le problème abordable.",
      ),
      Question(
        question:
            "Un élève décompose un problème en 5 sous-questions. "
            "Il résout les 4 premières correctement mais la 5ème dépend d'une erreur "
            "dans la 3ème. Quel est l'avantage de la décomposition ici ?",
        options: [
          "Aucun, l'erreur se propage quand même",
          "Il aurait dû tout faire en une fois",
          "Il peut identifier et corriger uniquement la 3ème sous-question sans tout reprendre",
          "Il doit recommencer depuis le début",
        ],
        answerIndex: 2,
        explanation:
            "La décomposition permet d'isoler les erreurs. "
            "Corriger une sous-question n'impacte pas celles qui sont déjà correctes.",
      ),
      Question(
        question:
            "Énoncé : 'On te donne deux listes. Retourne les éléments présents dans les deux listes, "
            "triés dans l'ordre croissant.' "
            "Quelle est la bonne décomposition ?",
        options: [
          "Deux étapes : trouver les éléments communs, puis trier le résultat",
          "Une seule étape : comparer et trier en même temps",
          "Trois étapes : trier les deux listes, puis comparer, puis retrier",
          "La décomposition n'est pas utile ici",
        ],
        answerIndex: 0,
        explanation:
            "Trouver les communs puis trier est la décomposition naturelle. "
            "Chaque étape a une responsabilité claire et une sortie définie.",
      ),
      Question(
        question:
            "Un élève dit : 'Je décompose toujours en 3 sous-questions, pas plus, pas moins.' "
            "Cette approche est-elle correcte ?",
        options: [
          "Oui, 3 est le bon nombre pour tout problème",
          "Oui, plus de 3 sous-questions rend le code trop long",
          "Non, le nombre de sous-questions dépend de la complexité du problème",
          "Non, il faut toujours une seule sous-question",
        ],
        answerIndex: 2,
        explanation:
            "Il n'y a pas de nombre fixe. Un problème simple peut avoir 2 sous-questions, "
            "un problème complexe peut en avoir 6. L'objectif est la clarté, pas le nombre.",
      ),
      Question(
        question:
            "Quelle est la règle de base pour relier les sous-questions entre elles ?",
        options: [
          "Chaque sous-question doit être indépendante et ne jamais communiquer",
          "La sortie d'une sous-question devient l'entrée de la suivante",
          "On résout toutes les sous-questions en parallèle",
          "La première sous-question donne directement la réponse finale",
        ],
        answerIndex: 1,
        explanation:
            "Les sous-questions s'enchaînent : ce que produit l'une "
            "devient ce que reçoit la suivante. C'est ce qui forme un algorithme cohérent.",
      ),
    ],
  ),

  Docmodel(
    titre: "Vérifier les contraintes avant de commencer",
    developpement:
        "Une contrainte est une règle que ta solution doit respecter en plus de produire "
        "le bon résultat. Les contraintes peuvent porter sur la performance, "
        "le format de la sortie, les valeurs autorisées en entrée, ou la méthode à utiliser. "
        "Les ignorer produit une solution qui répond partiellement au problème. "
        "Lis toujours la totalité de l'énoncé pour ne manquer aucune contrainte.",
    exemple:
        "Énoncé : 'Trie une liste de nombres sans utiliser de fonction de tri intégrée. "
        "La liste peut contenir jusqu'à 10 000 éléments.'\n\n"
        "Contrainte 1 : pas de fonction de tri intégrée → je dois écrire mon propre algorithme.\n"
        "Contrainte 2 : jusqu'à 10 000 éléments → ma solution doit être suffisamment efficace.\n\n"
        "Un élève qui ignore la contrainte 1 utilisera directement list.sort() "
        "et sa réponse sera invalide même si le résultat est correct.",
    questions: [
      Question(
        question:
            "Énoncé : 'Trouve le maximum d'une liste sans utiliser de boucle.' "
            "Un élève écrit une boucle for et trouve le bon résultat. Sa solution est-elle correcte ?",
        options: [
          "Oui, le résultat est correct donc c'est bon",
          "Oui, la contrainte n'était qu'une suggestion",
          "Ça dépend du langage utilisé",
          "Non, il a violé la contrainte — la méthode utilisée était interdite",
        ],
        answerIndex: 3,
        explanation:
            "Le résultat correct ne suffit pas si la contrainte de méthode est violée. "
            "En algorithmique, comment on résout est aussi important que ce qu'on trouve.",
      ),
      Question(
        question:
            "Énoncé : 'Retourne une liste de nombres sans doublons.' "
            "Un élève retourne [1, 2, 2, 3]. A-t-il respecté la contrainte ?",
        options: [
          "Oui, il a retourné une liste",
          "Non, 'sans doublons' est une contrainte qu'il a ignorée — 2 apparaît deux fois",
          "Oui, les doublons ne changeaient pas le résultat principal",
          "On ne peut pas savoir sans voir son code",
        ],
        answerIndex: 1,
        explanation:
            "'Sans doublons' est une contrainte sur le format de la sortie. "
            "La violer signifie que la solution est incorrecte, peu importe le reste.",
      ),
      Question(
        question:
            "Comment s'assurer de ne rater aucune contrainte dans un énoncé long ?",
        options: [
          "Lire seulement la première phrase",
          "Deviner les contraintes en fonction du type de problème",
          "Demander au professeur quelles contraintes sont importantes",
          "Lire l'énoncé jusqu'au bout et noter chaque contrainte séparément",
        ],
        answerIndex: 3,
        explanation:
            "Les contraintes sont dispersées dans l'énoncé. "
            "Les noter séparément pendant la lecture garantit qu'aucune ne sera oubliée.",
      ),
      Question(
        question:
            "Énoncé : 'Calcule la somme d'une liste. La liste contient toujours au moins un élément.' "
            "Cette dernière phrase est-elle une contrainte utile ?",
        options: [
          "Oui, elle indique qu'on n'a pas besoin de gérer le cas de la liste vide",
          "Non, c'est une information inutile",
          "Non, on doit toujours gérer la liste vide",
          "Oui, elle signifie que la liste peut être infinie",
        ],
        answerIndex: 0,
        explanation:
            "Une contrainte peut simplifier le problème. "
            "Ici, elle indique explicitement qu'on n'a pas à gérer la liste vide — "
            "c'est une information précieuse pour ne pas surcompliquer la solution.",
      ),
      Question(
        question:
            "Un élève résout un problème correctement mais sa solution utilise "
            "10 fois plus de mémoire que nécessaire. L'énoncé précisait 'utilise le moins de mémoire possible'. "
            "Sa solution est-elle acceptable ?",
        options: [
          "Oui, le résultat est correct",
          "Oui, les contraintes de performance ne comptent pas pour les débutants",
          "Non, la contrainte de mémoire est violée",
          "Ça dépend si le programme plante ou non",
        ],
        answerIndex: 2,
        explanation:
            "Les contraintes de performance font partie de la solution attendue. "
            "Un bon algorithme produit le bon résultat ET respecte toutes les contraintes.",
      ),
    ],
  ),

  Docmodel(
    titre: "Reformuler l'énoncé dans ses propres mots",
    developpement:
        "Après avoir lu, souligné les mots clés et identifié les contraintes, "
        "tu reformules l'énoncé entier dans tes propres mots — à l'oral ou par écrit. "
        "Cette reformulation doit inclure : l'entrée précise, la sortie attendue, "
        "les contraintes à respecter et les cas limites. "
        "Si tu bloques sur un point, c'est exactement là qu'est ton manque de compréhension.",
    exemple:
        "Énoncé : 'On te donne une liste de mots. Retourne le mot le plus long "
        "qui contient au moins une voyelle, sans tenir compte de la casse.'\n\n"
        "Reformulation : 'Je reçois une liste de mots (chaînes de caractères). "
        "Je dois trouver parmi eux le mot le plus long qui contient au moins une voyelle "
        "(a, e, i, o, u, peu importe majuscule ou minuscule). "
        "Si plusieurs mots ont la même longueur, je prends le premier trouvé. "
        "Si aucun mot ne contient de voyelle, je signale qu'il n'y a pas de résultat. "
        "Si la liste est vide, même chose.'",
    questions: [
      Question(
        question:
            "Un élève reformule un problème et réalise qu'il ne sait pas "
            "quoi dire pour la partie 'cas limites'. Que doit-il faire ?",
        options: [
          "Ignorer les cas limites dans sa reformulation",
          "Commencer à coder et gérer les cas limites plus tard",
          "Écrire 'aucun cas limite' et passer à la suite",
          "Revenir à l'énoncé et se demander : que se passe-t-il si l'entrée est vide ou minimale ?",
        ],
        answerIndex: 3,
        explanation:
            "Bloquer sur les cas limites est un signal. "
            "Il faut retourner à l'énoncé et poser activement la question "
            "pour chaque type de donnée reçue.",
      ),
      Question(
        question:
            "Un élève reformule : 'Je reçois une liste et je retourne quelque chose.' "
            "Cette reformulation est-elle suffisante ?",
        options: [
          "Non, elle est trop vague — elle ne précise ni le type, ni la sortie exacte, ni les contraintes",
          "Oui, c'est un bon début",
          "Oui, les détails viendront pendant le codage",
          "Non, mais seulement parce qu'elle est trop courte",
        ],
        answerIndex: 0,
        explanation:
            "Une reformulation vague révèle une compréhension vague. "
            "Elle doit être assez précise pour qu'une autre personne comprenne "
            "exactement le problème sans lire l'énoncé original.",
      ),
      Question(
        question:
            "Pourquoi reformuler à l'oral est parfois plus efficace qu'à l'écrit ?",
        options: [
          "Parce que l'oral est plus rapide",
          "Parce qu'on détecte plus facilement les hésitations, qui révèlent les points flous",
          "Parce que l'écrit prend trop de temps",
          "Il n'y a aucune différence",
        ],
        answerIndex: 1,
        explanation:
            "En parlant à voix haute, une hésitation ou un silence "
            "indique immédiatement qu'on ne maîtrise pas encore ce point. "
            "C'est un retour direct sur sa propre compréhension.",
      ),
      Question(
        question:
            "Un élève reformule parfaitement le problème mais ajoute "
            "une contrainte qui n'existe pas dans l'énoncé. "
            "Quel risque cela crée-t-il ?",
        options: [
          "Aucun, une contrainte supplémentaire améliore toujours la solution",
          "Sa solution sera toujours correcte car elle couvre plus de cas",
          "Il va surcompliquer sa solution en résolvant un problème plus difficile que celui posé",
          "Il obtiendra une meilleure note",
        ],
        answerIndex: 2,
        explanation:
            "Ajouter des contraintes inexistantes rend le problème plus difficile inutilement. "
            "La reformulation doit être fidèle — ni moins, ni plus.",
      ),
      Question(
        question:
            "Deux élèves reformulent le même problème. "
            "Élève A met 2 minutes et sa reformulation est complète. "
            "Élève B met 30 secondes et sa reformulation est vague. "
            "Lequel sera probablement plus efficace pour coder la solution ?",
        options: [
          "Élève A, car une reformulation complète évite les allers-retours pendant le codage",
          "Élève B, il ira plus vite",
          "Les deux seront aussi efficaces",
          "Ça dépend de leur niveau en programmation",
        ],
        answerIndex: 0,
        explanation:
            "Le temps passé à bien comprendre est récupéré pendant le codage. "
            "Une reformulation complète évite de reprendre le code plusieurs fois "
            "à cause d'une mauvaise compréhension initiale.",
      ),
    ],
  ),

  Docmodel(
    titre: "Synthèse — Appliquer la méthode complète",
    developpement:
        "La méthode complète de lecture et d'analyse se déroule en 5 étapes dans l'ordre :\n\n"
        "1. Lire l'énoncé jusqu'au bout sans chercher de solution\n"
        "2. Souligner les mots clés : verbes, types, contraintes\n"
        "3. Décomposer en sous-questions indépendantes\n"
        "4. Vérifier et lister toutes les contraintes\n"
        "5. Reformuler l'ensemble dans ses propres mots\n\n"
        "Chaque étape prépare la suivante. Sauter une étape crée des angles morts "
        "qui réapparaissent comme des bugs ou des erreurs de logique.",
    exemple:
        "Énoncé : 'On te donne une liste de phrases. "
        "Retourne uniquement celles qui contiennent plus de 3 mots, "
        "en les triant par ordre alphabétique, sans tenir compte de la casse.'\n\n"
        "Étape 1 — Lecture : il s'agit de filtrer et trier des phrases.\n"
        "Étape 2 — Mots clés : 'plus de 3 mots', 'ordre alphabétique', 'sans tenir compte de la casse'.\n"
        "Étape 3 — Décomposition : filtrer → trier.\n"
        "Étape 4 — Contraintes : casse ignorée, seuil strictement supérieur à 3.\n"
        "Étape 5 — Reformulation : 'Je reçois une liste de phrases. "
        "Je garde celles qui ont plus de 3 mots. Je les trie alphabétiquement "
        "en ignorant les majuscules. Si la liste est vide ou qu'aucune phrase "
        "ne dépasse 3 mots, je retourne une liste vide.'",
    questions: [
      Question(
        question:
            "Un élève applique les étapes 1, 2, 4 et 5 mais saute l'étape 3 (décomposition). "
            "Il se retrouve bloqué devant un problème complexe. Pourquoi ?",
        options: [
          "Parce qu'il n'a pas bien lu",
          "Parce que ses mots clés étaient faux",
          "Parce que sans décomposition, il essaie de tout résoudre d'un coup et se perd",
          "Parce qu'il a mal reformulé",
        ],
        answerIndex: 2,
        explanation:
            "La décomposition transforme un problème complexe en étapes simples. "
            "Sans elle, la complexité est abordée d'un bloc — ce qui mène souvent au blocage.",
      ),
      Question(
        question:
            "Énoncé : 'Retourne la liste des élèves ayant une moyenne supérieure à 12, "
            "triés par moyenne décroissante, avec au maximum 5 résultats.' "
            "Combien de contraintes contient cet énoncé ?",
        options: [
          "Une seule : la moyenne supérieure à 12",
          "Trois : moyenne supérieure à 12, tri décroissant, et maximum 5 résultats",
          "Deux : moyenne supérieure à 12 et tri décroissant",
          "Aucune contrainte",
        ],
        answerIndex: 1,
        explanation:
            "Les trois éléments sont des contraintes : le seuil de filtrage, "
            "l'ordre du tri et la limite du nombre de résultats. "
            "Ignorer l'une des trois donne une solution incomplète.",
      ),
      Question(
        question:
            "Un élève très rapide saute les 5 étapes et code directement. "
            "Il finit en 5 minutes mais doit recommencer 3 fois à cause d'erreurs de compréhension. "
            "Un autre élève suit les 5 étapes en 10 minutes et code correctement du premier coup. "
            "Qui a été plus efficace ?",
        options: [
          "Le premier, il a codé plus vite",
          "Les deux sont équivalents",
          "Ça dépend de la difficulté du problème",
          "Le second, car le temps total incluant les corrections est plus court",
        ],
        answerIndex: 3,
        explanation:
            "La méthode ralentit au départ mais accélère au total. "
            "Chaque recommencement coûte plus de temps que les 5 étapes d'analyse.",
      ),
      Question(
        question:
            "À quelle étape de la méthode détecte-t-on le plus souvent "
            "qu'on n'a pas bien compris ?",
        options: [
          "À l'étape 1 — lecture",
          "À l'étape 5 — reformulation, car c'est là qu'on essaie de tout assembler",
          "À l'étape 2 — mots clés",
          "À l'étape 3 — décomposition",
        ],
        answerIndex: 1,
        explanation:
            "La reformulation est le test final. C'est en essayant de tout assembler "
            "qu'on réalise qu'un point n'est pas clair. C'est précisément son rôle.",
      ),
      Question(
        question:
            "Énoncé : 'On te donne une note entre 0 et 20. Affiche la mention correspondante.' "
            "Un élève applique la méthode et identifie comme cas limite : note = 20. "
            "Un autre identifie : note négative ou supérieure à 20. "
            "Qui a mieux travaillé ?",
        options: [
          "Le premier, 20 est suffisant",
          "Les deux sont équivalents",
          "Aucun des deux n'a identifié le bon cas limite",
          "Le second, car il anticipe les entrées invalides hors de la plage autorisée",
        ],
        answerIndex: 3,
        explanation:
            "L'énoncé dit 'entre 0 et 20' mais rien n'empêche un utilisateur "
            "de saisir -5 ou 25. Anticiper les entrées invalides est une marque "
            "d'une analyse complète.",
      ),
    ],
  ),
];