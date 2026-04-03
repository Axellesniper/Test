import 'package:learning/database/models/Docmodel.dart';
import 'package:learning/database/models/Question.dart';

List<Docmodel> Srflist = [
  Docmodel(
    titre: "Pourquoi organiser ses étapes avant de coder",
    developpement:
        "Coder sans organisation revient à construire une maison sans plan. "
        "Tu poses des briques sans savoir où tu vas et tu dois tout démolir quand tu te trompes. "
        "Organiser ses étapes avant de coder te permet de voir le chemin complet "
        "avant de commencer. Tu détectes les problèmes de logique sur papier, "
        "pas dans le code — ce qui est beaucoup plus rapide à corriger.",
    exemple:
        "Sans organisation : un élève commence à coder, il oublie de gérer "
        "le cas où la liste est vide, il rajoute du code au milieu, "
        "son programme devient illisible et il passe 30 minutes à chercher son bug.\n\n"
        "Avec organisation : le même élève note ses étapes en 3 minutes. "
        "Il voit tout de suite qu'il faut d'abord vérifier si la liste est vide. "
        "Son code est écrit proprement du premier coup.",
    questions: [
      Question(
        question:
            "Un élève code directement et réalise à mi-parcours "
            "que son approche est fondamentalement incorrecte. "
            "Que doit-il faire ?",
        options: [
          "Tout arrêter, organiser ses étapes sur papier, puis recommencer correctement",
          "Continuer et corriger les erreurs à la fin",
          "Chercher la solution sur internet",
          "Ajouter des conditions pour corriger le tir",
        ],
        answerIndex: 0,
        explanation:
            "Continuer dans une mauvaise direction coûte plus de temps. "
            "Il vaut mieux s'arrêter, planifier correctement et repartir sur de bonnes bases.",
      ),
      Question(
        question:
            "Deux élèves résolvent le même problème. "
            "Élève A passe 5 min à organiser puis 10 min à coder. "
            "Élève B code directement pendant 25 min avec 3 recommencements. "
            "Que montre cet exemple ?",
        options: [
          "Qu'Élève B est plus persévérant",
          "Qu'Élève A a eu de la chance",
          "Que le temps d'organisation est récupéré pendant le codage",
          "Que les deux méthodes sont équivalentes",
        ],
        answerIndex: 2,
        explanation:
            "L'organisation en amont réduit les erreurs de logique. "
            "Le temps investi en planification est toujours récupéré pendant l'implémentation.",
      ),
      Question(
        question:
            "Pourquoi organiser ses étapes sur papier plutôt que directement dans le code ?",
        options: [
          "Parce qu'on peut corriger une logique fausse en quelques secondes sur papier, Parce que le papier est plus rapide à écrire",
          "contre plusieurs minutes dans le code",
          "Parce que le professeur l'exige",
          "Il n'y a aucune différence",
        ],
        answerIndex: 1,
        explanation:
            "Rayer une ligne sur papier prend une seconde. "
            "Supprimer et réécrire une fonction dans le code prend plusieurs minutes "
            "et crée souvent de nouveaux bugs.",
      ),
      Question(
        question:
            "Un élève dit : 'J'organise mes étapes dans ma tête, pas besoin de les écrire.' "
            "Quel risque prend-il ?",
        options: [
          "Aucun, si sa mémoire est bonne",
          "Son code sera moins lisible mais correct",
          "Il ira plus vite que les autres",
          "Il risque d'oublier des étapes ou de mélanger l'ordre en codant",
        ],
        answerIndex: 3,
        explanation:
            "La mémoire de travail est limitée. Dès qu'on commence à coder, "
            "l'attention se concentre sur la syntaxe — et les étapes mentales s'effacent.",
      ),
      Question(
        question:
            "Quelle est la principale différence entre un algorithme organisé "
            "et du code écrit en improvisant ?",
        options: [
          "L'algorithme organisé est toujours plus court",
          "L'algorithme organisé suit une logique claire et vérifiable avant d'être codé",
          "Le code improvisé est toujours plus rapide",
          "Il n'y a pas de différence si le résultat est correct",
        ],
        answerIndex: 1,
        explanation:
            "Un algorithme organisé peut être lu, vérifié et corrigé "
            "avant même d'écrire une ligne de code. "
            "Le code improvisé cache ses erreurs jusqu'à l'exécution.",
      ),
    ],
  ),

  Docmodel(
    titre: "Écrire les étapes en langage naturel",
    developpement:
        "Avant d'écrire du code, décris chaque étape de ta solution en français simple. "
        "Ce texte s'appelle du pseudocode ou un algorithme en langage naturel. "
        "Il ne suit pas la syntaxe d'un langage de programmation — "
        "il exprime uniquement la logique. "
        "L'avantage : n'importe qui peut le lire et vérifier si la logique est correcte, "
        "même sans connaître le langage de programmation utilisé.",
    exemple:
        "Problème : trouver le maximum d'une liste.\n\n"
        "En langage naturel :\n"
        "1. Si la liste est vide, signaler qu'il n'y a pas de maximum.\n"
        "2. Poser que le maximum actuel est le premier élément de la liste.\n"
        "3. Pour chaque élément suivant de la liste :\n"
        "   - Si cet élément est plus grand que le maximum actuel,\n"
        "     remplacer le maximum actuel par cet élément.\n"
        "4. Retourner le maximum actuel.",
    questions: [
      Question(
        question:
            "Un élève écrit ses étapes directement en code Flutter. "
            "Son camarade ne connaît pas Flutter et ne peut pas vérifier la logique. "
            "Quel aurait été l'avantage d'écrire en langage naturel ?",
        options: [
          "Aucun, le code est plus précis",
          "Le code en Flutter est toujours plus lisible",
          "Le langage naturel est trop imprécis pour être utile",
          "N'importe qui aurait pu vérifier la logique sans connaître le langage",
        ],
        answerIndex: 3,
        explanation:
            "Le langage naturel sépare la logique de la syntaxe. "
            "La logique peut être vérifiée par n'importe qui — "
            "c'est son avantage principal.",
      ),
      Question(
        question:
            "Un élève écrit : 'Je compare les éléments et je garde le bon.' "
            "Est-ce un bon langage naturel ?",
        options: [
          "Non, 'le bon' est vague — il faut préciser la condition de comparaison",
          "Oui, c'est clair et concis",
          "Oui, les détails viendront dans le code",
          "Ça dépend du problème",
        ],
        answerIndex: 0,
        explanation:
            "Le langage naturel doit être précis sur la logique, "
            "même s'il n'utilise pas de syntaxe de code. "
            "'Je garde l'élément si il est supérieur au maximum actuel' est correct.",
      ),
      Question(
        question:
            "Quelle est la différence entre pseudocode et code réel ?",
        options: [
          "Le pseudocode utilise un autre langage de programmation",
          "Le pseudocode est plus rapide à exécuter",
          "Le pseudocode exprime la logique sans respecter la syntaxe d'un langage — il ne s'exécute pas",
          "Il n'y a aucune différence",
        ],
        answerIndex: 2,
        explanation:
            "Le pseudocode décrit ce que le programme doit faire, "
            "pas comment l'écrire dans un langage précis. "
            "Il ne peut pas être exécuté — c'est un outil de réflexion.",
      ),
      Question(
        question:
            "Un élève écrit ses étapes en langage naturel et réalise "
            "que l'étape 3 n'a aucun sens sans l'étape 4. "
            "Qu'a-t-il découvert grâce à cet exercice ?",
        options: [
          "Qu'il faut supprimer l'étape 3",
          "Que son problème est trop difficile",
          "Que l'étape 4 est inutile",
          "Une erreur de logique dans son organisation — détectée avant de coder",
        ],
        answerIndex: 3,
        explanation:
            "C'est exactement le but du langage naturel. "
            "Corriger une dépendance logique sur papier prend quelques secondes — "
            "dans le code, ça peut prendre des heures.",
      ),
      Question(
        question:
            "À quel moment doit-on convertir le langage naturel en code ?",
        options: [
          "Uniquement quand chaque étape est logiquement correcte et dans le bon ordre",
          "Avant même de finir de rédiger les étapes",
          "Après avoir soumis le langage naturel au professeur",
          "Le langage naturel et le code s'écrivent en même temps",
        ],
        answerIndex: 0,
        explanation:
            "On convertit uniquement quand la logique est validée. "
            "Convertir trop tôt transporte les erreurs de logique dans le code "
            "où elles sont plus difficiles à voir.",
      ),
    ],
  ),

  Docmodel(
    titre: "Identifier les structures nécessaires",
    developpement:
        "Avant de coder, tu identifies quelles structures tu vas avoir besoin : "
        "une boucle ? une condition ? une variable de stockage ? une liste temporaire ? "
        "Cette identification se fait en lisant tes étapes en langage naturel. "
        "Chaque mot clé de logique correspond à une structure : "
        "'pour chaque' → boucle, 'si' → condition, 'retenir' → variable, "
        "'stocker plusieurs' → liste.",
    exemple:
        "Problème : compter combien de nombres pairs sont dans une liste.\n\n"
        "Étapes en langage naturel :\n"
        "1. Créer un compteur à 0. → variable\n"
        "2. Pour chaque nombre de la liste → boucle\n"
        "3. Si le nombre est pair → condition\n"
        "4. Ajouter 1 au compteur → opération sur variable\n"
        "5. Retourner le compteur → sortie\n\n"
        "Structures identifiées : 1 variable (compteur), 1 boucle, 1 condition.",
    questions: [
      Question(
        question:
            "Un élève lit son étape : 'Pour chaque élève de la classe, vérifier sa note.' "
            "Quelle structure cela implique-t-il ?",
        options: [
          "Une condition",
          "Une boucle qui parcourt la liste des élèves",
          "Une variable",
          "Une liste temporaire",
        ],
        answerIndex: 1,
        explanation:
            "'Pour chaque' est le mot clé des boucles. "
            "Dès qu'on répète une action sur plusieurs éléments, c'est une boucle.",
      ),
      Question(
        question:
            "Étape : 'Si le score est supérieur à 50, afficher Réussi, sinon afficher Échoué.' "
            "Quelle structure est nécessaire ?",
        options: [
          "Une boucle",
          "Une liste",
          "Une condition if/else",
          "Une variable de comptage",
        ],
        answerIndex: 2,
        explanation:
            "'Si... sinon' est le mot clé des conditions. "
            "Chaque fois qu'on choisit entre deux chemins selon une règle, c'est une condition.",
      ),
      Question(
        question:
            "Étape : 'Retenir le maximum trouvé jusqu'ici pour le comparer avec le suivant.' "
            "Quelle structure est nécessaire ?",
        options: [
          "Une variable pour stocker le maximum temporaire",
          "Une boucle",
          "Une condition",
          "Une liste",
        ],
        answerIndex: 0,
        explanation:
            "Retenir une valeur entre deux étapes nécessite une variable. "
            "C'est le rôle des variables : mémoriser un état pour le réutiliser.",
      ),
      Question(
        question:
            "Un élève identifie qu'il a besoin d'une boucle dans une boucle. "
            "Que doit-il vérifier avant de coder ?",
        options: [
          "Que son langage supporte les boucles imbriquées",
          "Que le problème n'est pas trop difficile",
          "Que la logique de chaque boucle est claire et qu'il sait ce qu'elles parcourent",
          "Rien, les boucles imbriquées sont toujours simples",
        ],
        answerIndex: 2,
        explanation:
            "Des boucles imbriquées mal comprises créent des bugs difficiles à trouver. "
            "Avant de coder, il faut savoir précisément ce que chaque boucle parcourt.",
      ),
      Question(
        question:
            "Pourquoi identifier les structures avant de coder est-il utile ?",
        options: [
          "Pour rendre le code plus long",
          "Pour anticiper les outils nécessaires et éviter de tout réécrire en découvrant qu'une structure manque",
          "Pour impressionner le professeur",
          "Ça n'est pas utile pour les problèmes simples",
        ],
        answerIndex: 1,
        explanation:
            "Découvrir qu'on a besoin d'une structure en plein milieu du code "
            "oblige souvent à restructurer tout ce qui est déjà écrit. "
            "Anticiper évite ce problème.",
      ),
    ],
  ),

  Docmodel(
    titre: "Vérifier la logique avant d'exécuter",
    developpement:
        "Une fois tes étapes écrites, tu les testes mentalement avec un exemple simple. "
        "Tu joues le rôle de l'ordinateur : tu exécutes chaque étape à la main "
        "et tu vérifies que le résultat final est correct. "
        "Ce test manuel s'appelle un 'pas à pas' ou 'trace'. "
        "Il te permet de trouver les erreurs de logique sans même écrire de code.",
    exemple:
        "Algorithme : trouver le maximum de [3, 7, 2].\n\n"
        "Trace manuelle :\n"
        "- maximum = 3 (premier élément)\n"
        "- On compare avec 7 : 7 > 3 → maximum = 7\n"
        "- On compare avec 2 : 2 > 7 ? Non → maximum reste 7\n"
        "- Résultat : 7 ✓\n\n"
        "On vérifie aussi le cas limite :\n"
        "- Liste vide → l'algorithme signale qu'il n'y a pas de maximum ✓",
    questions: [
      Question(
        question:
            "Un élève trace son algorithme avec [5, 2, 8] et obtient 8. "
            "Il trace aussi avec [5] et obtient 5. Mais il ne trace pas avec []. "
            "Que risque-t-il ?",
        options: [
          "Rien, deux traces suffisent",
          "Son algorithme sera trop lent",
          "La trace avec [] est identique à celle avec [5]",
          "Son algorithme peut planter ou donner un résultat incorrect sur la liste vide",
        ],
        answerIndex: 3,
        explanation:
            "La trace doit couvrir les cas normaux ET les cas limites. "
            "Une liste vide est souvent le cas le plus susceptible de faire planter.",
      ),
      Question(
        question:
            "Pendant la trace, un élève obtient un résultat différent de celui attendu. "
            "Que doit-il faire ?",
        options: [
          "Continuer et espérer que ça s'arrange",
          "Identifier à quelle étape la valeur a divergé et corriger cette étape",
          "Changer l'exemple pour obtenir le bon résultat",
          "Coder quand même et tester avec l'ordinateur",
        ],
        answerIndex: 1,
        explanation:
            "La trace permet de pointer l'étape exacte où la logique est incorrecte. "
            "C'est bien plus précis que tester le code et chercher le bug à l'aveugle.",
      ),
      Question(
        question:
            "Quelle taille d'exemple est idéale pour une trace manuelle ?",
        options: [
          "Le plus grand exemple possible pour tester tout",
          "Un exemple avec un seul élément",
          "La taille n'a pas d'importance",
          "Un exemple petit (2 à 4 éléments) qui couvre les cas importants",
        ],
        answerIndex: 3,
        explanation:
            "Un exemple petit est rapide à tracer et suffit à vérifier la logique. "
            "Un exemple trop grand ralentit la trace sans apporter plus d'information.",
      ),
      Question(
        question:
            "Un élève dit : 'Je vais directement tester avec l'ordinateur, "
            "c'est plus rapide que de tracer à la main.' "
            "Quel inconvénient cette approche a-t-elle ?",
        options: [
          "L'ordinateur montre qu'il y a une erreur mais pas où ni pourquoi dans la logique",
          "L'ordinateur est moins fiable que la trace manuelle",
          "Il n'y a aucun inconvénient",
          "L'ordinateur ne peut pas exécuter tous les cas",
        ],
        answerIndex: 0,
        explanation:
            "L'ordinateur dit 'résultat faux' mais pas 'l'étape 3 est incorrecte'. "
            "La trace manuelle localise précisément l'erreur dans la logique.",
      ),
      Question(
        question:
            "Pendant la trace de son algorithme de tri, un élève réalise "
            "que deux éléments ne sont jamais comparés entre eux. "
            "Que vient-il de trouver ?",
        options: [
          "Que son exemple était mal choisi",
          "Que son algorithme est correct",
          "Une erreur de logique dans sa boucle — certains éléments sont sautés",
          "Que le tri n'est pas nécessaire",
        ],
        answerIndex: 2,
        explanation:
            "La trace révèle les angles morts de la logique — "
            "des éléments non traités, des conditions jamais vérifiées. "
            "C'est exactement pour ça qu'on la fait avant de coder.",
      ),
    ],
  ),

  Docmodel(
    titre: "Améliorer le schéma avant de coder",
    developpement:
        "Après la trace, tu as peut-être trouvé des erreurs ou des étapes inutiles. "
        "Avant de passer au code, tu améliores ton schéma de réflexion : "
        "tu supprimes les étapes redondantes, tu réordonnes ce qui doit l'être, "
        "tu ajoutes les cas limites manquants. "
        "Un schéma amélioré et validé garantit un code plus propre, "
        "plus court et sans bugs de logique.",
    exemple:
        "Schéma initial (avec erreurs) :\n"
        "1. Parcourir la liste\n"
        "2. Comparer chaque élément avec le suivant\n"
        "3. Si l'élément est plus grand, le mettre en tête\n"
        "4. Parcourir la liste à nouveau (redondant)\n"
        "5. Retourner la liste\n\n"
        "Schéma amélioré :\n"
        "1. Vérifier si la liste est vide → retourner une liste vide\n"
        "2. Parcourir la liste et comparer chaque élément avec le maximum actuel\n"
        "3. Retourner le résultat",
    questions: [
      Question(
        question:
            "Un élève trouve lors de la trace que son étape 4 "
            "répète exactement ce que fait l'étape 2. "
            "Que doit-il faire dans son schéma ?",
        options: [
          "Garder les deux, la répétition est parfois utile",
          "Fusionner les deux en une étape plus longue",
          "Continuer et garder la redondance dans le code",
          "Supprimer l'étape 4 redondante et vérifier que la logique reste correcte",
        ],
        answerIndex: 3,
        explanation:
            "Les étapes redondantes produisent du code inutile et difficile à maintenir. "
            "Les supprimer avant de coder simplifie tout ce qui suit.",
      ),
      Question(
        question:
            "Après amélioration, un élève a un schéma en 3 étapes au lieu de 7. "
            "Est-ce un bon signe ?",
        options: [
          "Oui, si les 3 étapes couvrent toute la logique — la simplicité est une qualité",
          "Non, moins d'étapes signifie un algorithme incomplet",
          "Non, 7 étapes sont toujours mieux que 3",
          "Ça dépend du nombre de lignes de code",
        ],
        answerIndex: 0,
        explanation:
            "Un algorithme simple et correct est supérieur à un algorithme complexe et correct. "
            "La simplification est un signe de bonne maîtrise du problème.",
      ),
      Question(
        question:
            "Lors de l'amélioration, un élève réalise qu'il manque "
            "la gestion du cas où l'entrée contient un seul élément. "
            "À quelle étape aurait-il dû le détecter ?",
        options: [
          "Pendant le codage",
          "Pendant la trace manuelle avec des exemples incluant un seul élément",
          "Lors de la soumission finale",
          "Il n'est pas nécessaire de gérer ce cas",
        ],
        answerIndex: 1,
        explanation:
            "La trace avec un seul élément aurait révélé ce cas manquant. "
            "C'est pourquoi tester plusieurs cas pendant la trace est indispensable.",
      ),
      Question(
        question:
            "Un élève améliore son schéma 5 fois avant d'être satisfait. "
            "Est-ce un signe d'inefficacité ?",
        options: [
          "Oui, un bon élève trouve le bon schéma du premier coup",
          "Oui, il aurait dû coder dès la troisième version",
          "Non, améliorer itérativement sur papier est bien plus efficace que corriger du code",
          "Ça dépend de la durée totale",
        ],
        answerIndex: 2,
        explanation:
            "L'amélioration itérative sur papier est la méthode la plus efficace. "
            "Cinq corrections de 30 secondes sur papier valent mieux "
            "que cinq corrections de 10 minutes dans le code.",
      ),
      Question(
        question:
            "Quand un schéma de réflexion est-il prêt à être converti en code ?",
        options: [
          "ordonnées, sans redondance et validées par une trace",
          "Quand toutes les étapes sont logiquement correctes, Dès qu'il a plus de 5 étapes",
          "Après 10 minutes de travail",
          "Quand il ressemble au code final",
        ],
        answerIndex: 0,
        explanation:
            "Un schéma est prêt quand il ne contient plus d'erreurs de logique, "
            "quand la trace donne les bons résultats sur plusieurs cas "
            "et quand il n'y a pas d'étape inutile.",
      ),
    ],
  ),

  Docmodel(
    titre: "Synthèse — Du problème au schéma complet",
    developpement:
        "Construire un schéma de réflexion complet suit 5 étapes :\n\n"
        "1. Écrire les étapes en langage naturel\n"
        "2. Identifier les structures nécessaires (boucles, conditions, variables)\n"
        "3. Tracer manuellement avec un exemple simple\n"
        "4. Tracer avec les cas limites\n"
        "5. Améliorer le schéma jusqu'à ce qu'il soit correct et simple\n\n"
        "Ce n'est qu'après ces 5 étapes qu'on ouvre son éditeur de code.",
    exemple:
        "Problème : 'Retourne la somme des nombres impairs d'une liste.'\n\n"
        "Étape 1 — Langage naturel :\n"
        "- Si liste vide → retourner 0\n"
        "- Créer un total à 0\n"
        "- Pour chaque nombre : si impair, ajouter au total\n"
        "- Retourner total\n\n"
        "Étape 2 — Structures : 1 variable (total), 1 boucle, 1 condition\n\n"
        "Étape 3 — Trace avec [1, 2, 3, 4] :\n"
        "total=0 → 1 impair → total=1 → 2 pair → total=1 → 3 impair → total=4 → 4 pair → total=4 ✓\n\n"
        "Étape 4 — Trace avec [] → retourne 0 ✓\n\n"
        "Étape 5 — Schéma validé, aucune amélioration nécessaire.",
    questions: [
      Question(
        question:
            "Un élève saute l'étape 4 (trace avec cas limites) et code directement. "
            "Son programme plante quand on lui donne une liste vide. "
            "À quelle étape aurait-il dû détecter ce problème ?",
        options: [
          "À l'étape 1 lors de la rédaction en langage naturel",
          "À l'étape 2 lors de l'identification des structures",
          "À l'étape 4 lors de la trace avec la liste vide",
          "Ce problème ne pouvait pas être détecté avant le code",
        ],
        answerIndex: 2,
        explanation:
            "La trace avec les cas limites est conçue pour détecter exactement ce type de problème. "
            "La sauter garantit presque toujours un bug sur les entrées inhabituelles.",
      ),
      Question(
        question:
            "Énoncé : 'Compte le nombre de mots qui commencent par une majuscule dans une phrase.' "
            "Quelles structures sont nécessaires ?",
        options: [
          "Uniquement une condition",
          "Une boucle sur les mots, une condition sur la première lettre, et une variable compteur",
          "Uniquement une boucle",
          "Une liste et une variable",
        ],
        answerIndex: 1,
        explanation:
            "Pour chaque mot (boucle), on vérifie la première lettre (condition), "
            "et on incrémente si elle est en majuscule (variable compteur). "
            "Les trois structures sont nécessaires.",
      ),
      Question(
        question:
            "Un élève trace son algorithme avec [2, 4, 6] et obtient le bon résultat. "
            "Il pense que son algorithme est prêt. Qu'a-t-il oublié ?",
        options: [
          "Rien, un seul exemple suffit",
          "Tester avec un exemple plus grand",
          "Vérifier la syntaxe de son code",
          "Tester avec des cas limites : liste vide, un seul élément, nombres négatifs",
        ],
        answerIndex: 3,
        explanation:
            "Un seul exemple normal ne valide pas un algorithme. "
            "Les cas limites révèlent des comportements que les exemples ordinaires ne testent pas.",
      ),
      Question(
        question:
            "Après les 5 étapes du schéma de réflexion, un élève réalise "
            "que son problème nécessite deux boucles imbriquées. "
            "Il note cette information. Quel avantage cela lui donne-t-il ?",
        options: [
          "Aucun, il aurait pu le découvrir en codant",
          "Il sait à l'avance la structure de son code et peut l'écrire directement sans surprise",
          "Il peut éviter les boucles imbriquées en codant",
          "Cela ralentit le processus inutilement",
        ],
        answerIndex: 1,
        explanation:
            "Connaître la structure avant de coder évite les restructurations en cours de route. "
            "On code avec confiance car on sait exactement ce qu'on va écrire.",
      ),
      Question(
        question:
            "Quelle est la règle d'or du schéma de réflexion ?",
        options: [
          "Toujours avoir au moins 10 étapes",
          "Écrire le schéma en même temps qu'on code",
          "Le schéma doit ressembler le plus possible au code final",
          "Ne jamais ouvrir l'éditeur de code avant que le schéma soit correct et validé par une trace",
        ],
        answerIndex: 3,
        explanation:
            "L'éditeur de code s'ouvre seulement quand la logique est validée. "
            "C'est la règle fondamentale qui sépare les programmeurs organisés "
            "de ceux qui passent des heures à déboguer.",
      ),
    ],
  ),
];