import 'package:learning/database/models/Docmodel.dart';
import 'package:learning/database/models/Question.dart';

List<Docmodel> Exallist = [
  Docmodel(
    titre: "Appliquer la méthode sur un problème simple",
    developpement:
        "Un problème simple est le meilleur endroit pour pratiquer la méthode complète. "
        "Même quand la solution semble évidente, passer par toutes les étapes "
        "installe de bonnes habitudes. Ces habitudes s'appliquent ensuite "
        "automatiquement sur les problèmes difficiles. "
        "Ne jamais sauter les étapes parce qu'un problème 'a l'air simple'.",
    exemple:
        "Problème : 'Affiche Bonjour suivi du prénom de l'utilisateur.'\n\n"
        "Même sur ce problème trivial, on applique la méthode :\n"
        "Entrée : un prénom (chaîne de caractères)\n"
        "Sortie : le texte 'Bonjour ' + le prénom\n"
        "Cas limite : prénom vide → afficher 'Bonjour ' tout seul ou signaler l'erreur\n"
        "Reformulation : 'Je reçois un prénom. J'affiche Bonjour suivi de ce prénom. "
        "Si le prénom est vide, je gère ce cas.'",
    questions: [
      Question(
        question:
            "Un problème simple demande : 'Calcule 2 + 2.' "
            "Un élève dit : 'Pas besoin de méthode, c'est évident.' "
            "Quel risque prend-il à long terme ?",
        options: [
          "Il ne développe pas les réflexes nécessaires pour les problèmes complexes",
          "Aucun, les problèmes simples ne nécessitent pas de méthode",
          "Il ira plus vite que ceux qui appliquent la méthode",
          "Il oubliera la réponse",
        ],
        answerIndex: 0,
        explanation:
            "Les bonnes habitudes se construisent sur les problèmes simples. "
            "Un élève qui saute les étapes sur les problèmes faciles "
            "ne saura pas les appliquer quand elles seront indispensables.",
      ),
      Question(
        question:
            "Problème : 'Dis si un nombre est positif.' "
            "Un élève identifie comme cas limite : nombre = 0. "
            "Pourquoi est-ce un cas limite important ?",
        options: [
          "Ce n'est pas un cas limite, 0 est un nombre normal",
          "0 est toujours positif",
          "0 n'est ni positif ni négatif — l'énoncé ne précise pas ce cas, il faut le gérer",
          "0 est toujours négatif",
        ],
        answerIndex: 2,
        explanation:
            "0 est un cas limite classique car il n'est ni positif ni négatif. "
            "Si l'énoncé ne le précise pas, c'est au développeur de décider "
            "comment le traiter — et de le documenter.",
      ),
      Question(
        question:
            "Problème : 'Affiche le double d'un nombre.' "
            "Entrée : un entier. Sortie : cet entier multiplié par 2. "
            "Y a-t-il un cas limite à considérer ?",
        options: [
          "Non, doubler un nombre est toujours simple",
          "Oui : si le nombre est très grand, le double peut dépasser la limite des entiers",
          "Oui : si le nombre est 0, le double est aussi 0 — il faut le signaler",
          "Non, tous les entiers se doublent sans problème",
        ],
        answerIndex: 1,
        explanation:
            "Le dépassement de capacité est un cas limite réel en informatique. "
            "Même un problème simple peut cacher une contrainte technique importante.",
      ),
      Question(
        question:
            "Deux élèves reçoivent le même problème simple. "
            "Élève A l'applique sans méthode et réussit. "
            "Élève B applique la méthode et réussit aussi. "
            "Quelle différence y a-t-il entre eux ?",
        options: [
          "Aucune, les deux ont réussi",
          "Élève A est plus intelligent",
          "Élève B a perdu du temps inutilement",
          "Élève B a développé des réflexes réutilisables sur des problèmes plus difficiles",
        ],
        answerIndex: 3,
        explanation:
            "Le résultat est identique sur un problème simple. "
            "La différence se verra sur les problèmes complexes où Élève B "
            "aura des automatismes qu'Élève A n'aura pas.",
      ),
      Question(
        question:
            "Quel est l'objectif principal de pratiquer la méthode sur des problèmes simples ?",
        options: [
          "Finir plus vite les exercices faciles",
          "Automatiser les réflexes de compréhension et d'organisation pour les appliquer naturellement sur les problèmes difficiles",
          "Impressionner le professeur",
          "Éviter de faire des erreurs sur les problèmes simples",
        ],
        answerIndex: 1,
        explanation:
            "La pratique sur des cas simples installe des automatismes. "
            "Ces automatismes s'activent naturellement face à la complexité — "
            "c'est l'objectif de tout entraînement.",
      ),
    ],
  ),

  Docmodel(
    titre: "Exemple complet — Trouver le maximum",
    developpement:
        "On applique la méthode complète sur le problème classique : trouver le maximum d'une liste. "
        "Ce problème revient très fréquemment sous différentes formes. "
        "Maîtriser son analyse permet de reconnaître ses variantes "
        "et de les résoudre plus rapidement.",
    exemple:
        "Problème : 'On te donne une liste de nombres entiers. Trouve le plus grand.'\n\n"
        "Entrée : liste d'entiers. Ex : [3, 7, 2, 9, 1]\n"
        "Sortie : un entier — le maximum. Ex : 9\n"
        "Cas limites : liste vide → pas de maximum. Un seul élément → c'est lui le maximum. "
        "Nombres négatifs → le maximum peut être négatif.\n\n"
        "Schéma :\n"
        "1. Si vide → signaler\n"
        "2. maximum = premier élément\n"
        "3. Pour chaque élément suivant : si plus grand → mettre à jour maximum\n"
        "4. Retourner maximum\n\n"
        "Trace avec [3, 7, 2] : max=3 → 7>3 → max=7 → 2>7? Non → résultat: 7 ✓",
    questions: [
      Question(
        question:
            "Variante du problème : 'Trouve le plus grand nombre d'une liste, "
            "mais ignore les nombres négatifs.' "
            "Qu'est-ce qui change par rapport à la version de base ?",
        options: [
          "Il faut ajouter un filtre avant de chercher le maximum :",
          "ne considérer que les nombres positifs ou nuls",
          "On cherche le minimum au lieu du maximum",
          "Rien, les nombres négatifs sont ignorés automatiquementLe cas limite de liste vide disparaît",
        ],
        answerIndex: 3,
        explanation:
            "Une contrainte supplémentaire ajoute une étape de filtrage. "
            "La logique de base reste la même, mais on travaille sur une liste réduite. "
            "Et si tous les nombres sont négatifs, la liste filtrée sera vide — nouveau cas limite.",
      ),
      Question(
        question:
            "On applique l'algorithme du maximum sur [-5, -1, -3]. "
            "Un élève dit : 'Il n'y a pas de maximum car tous sont négatifs.' "
            "A-t-il raison ?",
        options: [
          "Non, -1 est le maximum car c'est le plus grand des trois",
          "Oui, le maximum n'existe que pour les nombres positifs",
          "Oui, le maximum est 0 dans ce cas",
          "Ça dépend de la définition du maximum",
        ],
        answerIndex: 0,
        explanation:
            "Le maximum est le plus grand élément d'un ensemble, "
            "quel que soit le signe. -1 > -3 > -5, donc -1 est le maximum.",
      ),
      Question(
        question:
            "Un élève initialise le maximum à 0 avant de parcourir la liste. "
            "Sur quelle liste cela donnera-t-il un résultat faux ?",
        options: [
          "Sur [5, 3, 8]",
          "Sur [0, 1, 2]",
          "Sur [-2, -5, -1] car tous les éléments sont inférieurs à 0",
          "Sur aucune liste",
        ],
        answerIndex: 2,
        explanation:
            "Si on initialise à 0 et que tous les éléments sont négatifs, "
            "aucun ne dépasse 0 — l'algorithme retourne 0 qui n'est pas dans la liste. "
            "Il faut toujours initialiser avec le premier élément de la liste.",
      ),
      Question(
        question:
            "Variante : 'Trouve l'indice du plus grand élément, pas la valeur.' "
            "Qu'est-ce qui change dans le schéma ?",
        options: [
          "Rien, l'indice et la valeur sont identiques",
          "On retourne la liste entière",
          "On n'a plus besoin de boucle",
          "On stocke l'indice au lieu de la valeur quand on trouve un nouveau maximum",
        ],
        answerIndex: 3,
        explanation:
            "La logique de comparaison reste identique. "
            "Seul ce qu'on stocke change : l'indice de position au lieu de la valeur. "
            "Reconnaître la variante évite de repartir de zéro.",
      ),
      Question(
        question:
            "Pourquoi maîtriser l'exemple du maximum aide-t-il sur d'autres problèmes ?",
        options: [
          "Parce que la logique 'parcourir et retenir le meilleur's'applique à de nombreux problèmes : minimum, premier pair, dernier impair, etc.",
          "Parce que le maximum apparaît dans tous les programmes",
          "Parce que c'est le seul algorithme utile",
          "Ça n'aide pas sur d'autres problèmes",
        ],
        answerIndex: 0,
        explanation:
            "La logique 'parcourir une liste et retenir un élément selon une condition' "
            "est un patron réutilisable. Minimum, premier élément pair, "
            "dernier élément négatif — tous suivent le même schéma.",
      ),
    ],
  ),

  Docmodel(
    titre: "Exemple complet — Vérifier une condition sur tous les éléments",
    developpement:
        "Un type de problème très fréquent consiste à vérifier si tous les éléments "
        "d'une liste respectent une condition, ou si au moins un le fait. "
        "'Tous' et 'au moins un' sont deux logiques opposées "
        "qui se codent différemment mais s'analysent de la même façon.",
    exemple:
        "Problème 1 : 'Dis si tous les nombres d'une liste sont positifs.'\n"
        "Logique : dès qu'on trouve un non-positif, on répond Non. "
        "Si on parcourt tout sans en trouver, on répond Oui.\n\n"
        "Problème 2 : 'Dis si au moins un nombre est pair.'\n"
        "Logique : dès qu'on trouve un pair, on répond Oui. "
        "Si on parcourt tout sans en trouver, on répond Non.\n\n"
        "Cas limite commun aux deux : liste vide.\n"
        "Pour 'tous' : une liste vide → Oui (aucun élément ne viole la condition).\n"
        "Pour 'au moins un' : une liste vide → Non (aucun élément ne satisfait la condition).",
    questions: [
      Question(
        question:
            "Problème : 'Dis si tous les mots d'une liste ont plus de 3 lettres.' "
            "Un élève trouve le mot 'ah' (2 lettres). Que doit-il faire immédiatement ?",
        options: [
          "Continuer à parcourir la liste jusqu'au bout",
          "Répondre Non immédiatement et arrêter le parcours",
          "Supprimer 'ah' de la liste",
          "Continuer et compter les mots courts",
        ],
        answerIndex: 1,
        explanation:
            "Pour 'tous', dès qu'un élément viole la condition, la réponse est Non. "
            "Continuer à parcourir est inutile — on sait déjà la réponse.",
      ),
      Question(
        question:
            "Problème : 'Dis si au moins un nombre de la liste est négatif.' "
            "La liste est [5, 3, 8, 7]. Quelle est la réponse et comment la trouve-t-on ?",
        options: [
          "Oui, car certains pourraient devenir négatifs",
          "Oui, car 3 peut être considéré comme négatif",
          "Non, car on parcourt toute la liste sans trouver de négatif",
          "On ne peut pas savoir sans trier d'abord",
        ],
        answerIndex: 2,
        explanation:
            "Pour 'au moins un', on parcourt toute la liste. "
            "Si aucun négatif n'est trouvé, la réponse est Non. "
            "Ici aucun élément n'est négatif → Non.",
      ),
      Question(
        question:
            "Pour le problème 'tous les éléments respectent la condition', "
            "quelle est la réponse si la liste est vide ?",
        options: [
          "Oui, car aucun élément ne viole la condition",
          "Non, car il n'y a aucun élément",
          "On ne peut pas répondre",
          "Ça dépend de la condition",
        ],
        answerIndex: 0,
        explanation:
            "Par convention logique, 'tous les éléments d'un ensemble vide respectent n'importe quelle condition' "
            "est vrai. C'est le cas limite le plus contre-intuitif mais le plus important à connaître.",
      ),
      Question(
        question:
            "Un élève confond 'tous' et 'au moins un' dans son code. "
            "Sur quelle entrée cette erreur sera-t-elle la plus visible ?",
        options: [
          "Sur une liste où tous les éléments respectent la condition",
          "Sur une liste vide",
          "Sur une liste où certains respectent et d'autres non",
          "Sur une liste avec un seul élément",
        ],
        answerIndex: 2,
        explanation:
            "Si certains éléments respectent la condition et d'autres non, "
            "'tous' répond Non et 'au moins un' répond Oui. "
            "C'est là que la confusion entre les deux donne des résultats opposés.",
      ),
      Question(
        question:
            "Pourquoi peut-on arrêter le parcours dès qu'on a la réponse ?",
        options: [
          "Pour économiser de l'énergie électrique",
          "Parce que continuer à parcourir ne changera pas une réponse déjà certaine",
          "Parce que le reste de la liste ne contient jamais d'information utile",
          "Pour que le code soit plus court",
        ],
        answerIndex: 1,
        explanation:
            "Dès que 'tous' trouve un élément qui viole, ou que 'au moins un' trouve un élément conforme, "
            "la réponse est définitive. Parcourir le reste est du travail inutile.",
      ),
    ],
  ),

  Docmodel(
    titre: "Exemple complet — Filtrer une liste",
    developpement:
        "Filtrer une liste consiste à parcourir tous les éléments "
        "et à ne garder que ceux qui respectent une condition précise. "
        "Le résultat est une nouvelle liste — jamais la liste originale modifiée. "
        "Ce type de problème est omniprésent : "
        "garder les pairs, les mots longs, les notes supérieures à 10, etc.",
    exemple:
        "Problème : 'Retourne uniquement les nombres pairs d'une liste.'\n\n"
        "Entrée : [1, 2, 3, 4, 5, 6]\n"
        "Sortie attendue : [2, 4, 6]\n\n"
        "Schéma :\n"
        "1. Créer une liste résultat vide\n"
        "2. Pour chaque nombre : si pair → ajouter à la liste résultat\n"
        "3. Retourner la liste résultat\n\n"
        "Cas limites :\n"
        "- Liste vide → retourner une liste vide\n"
        "- Aucun élément pair → retourner une liste vide\n"
        "- Tous les éléments pairs → retourner une copie de la liste",
    questions: [
      Question(
        question:
            "Un élève filtre la liste en supprimant les éléments indésirables "
            "directement dans la liste originale pendant le parcours. "
            "Quel problème cela crée-t-il ?",
        options: [
          "Aucun, c'est une approche valide",
          "La liste sera triée dans le mauvais ordre",
          "Le code sera plus lent",
          "Modifier une liste pendant qu'on la parcourt peut sauter des éléments ou planter",
        ],
        answerIndex: 3,
        explanation:
            "Modifier une liste pendant son parcours est une erreur classique. "
            "Les indices changent quand on supprime un élément — "
            "certains éléments sont sautés sans être vérifiés.",
      ),
      Question(
        question:
            "Problème : 'Filtre les mots de plus de 4 lettres dans une liste.' "
            "Entrée : ['chat', 'éléphant', 'rat', 'girafe']. "
            "Quelle est la sortie correcte ?",
        options: [
          "['chat', 'éléphant', 'girafe']",
          "['éléphant', 'girafe']",
          "['éléphant']",
          "['chat', 'rat']",
        ],
        answerIndex: 1,
        explanation:
            "'Plus de 4 lettres' signifie strictement supérieur à 4. "
            "chat = 4 lettres → exclu. éléphant = 8 → inclus. rat = 3 → exclu. girafe = 6 → inclus.",
      ),
      Question(
        question:
            "Après un filtre, la liste résultat est vide. "
            "Un élève pense que son algorithme a un bug. A-t-il raison ?",
        options: [
          "Oui, un filtre doit toujours retourner au moins un élément",
          "Oui, il faut toujours retourner la liste originale en cas de résultat vide",
          "Ça dépend de la taille de la liste originale",
          "Pas nécessairement — si aucun élément ne respecte la condition, la liste vide est le bon résultat",
        ],
        answerIndex: 3,
        explanation:
            "Une liste vide est un résultat valide pour un filtre. "
            "Ça signifie qu'aucun élément ne respectait la condition — pas qu'il y a un bug.",
      ),
      Question(
        question:
            "Variante : 'Filtre les nombres pairs ET supérieurs à 10.' "
            "Qu'est-ce qui change dans le schéma par rapport à un simple filtre 'pairs' ?",
        options: [
          "La condition dans le si devient : pair ET supérieur à 10 — les deux doivent être vrais",
          "On a besoin de deux boucles au lieu d'une",
          "On retourne deux listes séparées",
          "Rien ne change",
        ],
        answerIndex: 0,
        explanation:
            "Ajouter une contrainte ne change pas la structure du schéma. "
            "On ajoute seulement une condition supplémentaire dans le test. "
            "La logique boucle → condition → ajouter reste identique.",
      ),
      Question(
        question:
            "Pourquoi crée-t-on une nouvelle liste résultat plutôt que de modifier l'originale ?",
        options: [
          "Pour utiliser plus de mémoire",
          "Parce que c'est obligatoire dans tous les langages",
          "Pour préserver l'originale et éviter les erreurs liées à la modification pendant le parcours",
          "Pour que le code soit plus lisible",
        ],
        answerIndex: 2,
        explanation:
            "Préserver la liste originale est une bonne pratique. "
            "Ça évite les bugs de modification pendant le parcours "
            "et garde l'entrée intacte si on en a besoin plus tard.",
      ),
    ],
  ),

  Docmodel(
    titre: "Exemple complet — Compter et accumuler",
    developpement:
        "Compter ou accumuler des valeurs dans une liste est l'un des algorithmes "
        "les plus fondamentaux. Il utilise toujours une variable initialisée avant la boucle "
        "et mise à jour à chaque itération. "
        "La variante 'compter' incrémente d'1 à chaque condition vraie. "
        "La variante 'accumuler' additionne les valeurs elles-mêmes.",
    exemple:
        "Compter : 'Compte les nombres pairs dans [1, 2, 3, 4, 5, 6].'\n"
        "compteur = 0\n"
        "2 pair → compteur=1, 4 pair → compteur=2, 6 pair → compteur=3\n"
        "Résultat : 3\n\n"
        "Accumuler : 'Calcule la somme des nombres pairs dans [1, 2, 3, 4, 5, 6].'\n"
        "total = 0\n"
        "2 pair → total=2, 4 pair → total=6, 6 pair → total=12\n"
        "Résultat : 12",
    questions: [
      Question(
        question:
            "Un élève oublie d'initialiser son compteur avant la boucle. "
            "Que se passe-t-il ?",
        options: [
          "Le compteur commence automatiquement à 0",
          "Le compteur commence à 1",
          "Rien, l'initialisation se fait automatiquement",
          "Le programme utilise une valeur indéfinie — le résultat sera incorrect ou le programme plantera",
        ],
        answerIndex: 3,
        explanation:
            "Une variable non initialisée contient une valeur aléatoire ou provoque une erreur. "
            "Toujours initialiser explicitement avant la boucle.",
      ),
      Question(
        question:
            "Quelle est la différence entre compter et accumuler ?",
        options: [
          "Compter ajoute 1 à chaque élément valide, accumuler ajoute la valeur de l'élément lui-même",
          "Compter utilise une boucle, accumuler non",
          "Accumuler ne peut s'appliquer qu'aux listes triées",
          "Il n'y a aucune différence",
        ],
        answerIndex: 0,
        explanation:
            "Compter : compteur += 1 à chaque condition vraie.\n"
            "Accumuler : total += valeur_element à chaque condition vraie.\n"
            "La structure est identique, seule l'opération change.",
      ),
      Question(
        question:
            "Problème : 'Calcule la somme de tous les éléments d'une liste vide.' "
            "Quelle est la réponse correcte ?",
        options: [
          "Erreur, on ne peut pas calculer la somme d'une liste vide",
          "0, car il n'y a aucun élément à additionner",
          "Undefined",
          "Ça dépend du langage",
        ],
        answerIndex: 1,
        explanation:
            "La somme d'une liste vide est 0 par convention mathématique. "
            "C'est la valeur naturelle d'une variable total initialisée à 0 "
            "et jamais mise à jour — ce qui est correct.",
      ),
      Question(
        question:
            "Un élève calcule la somme de [10, 20, 30] et obtient 30. "
            "Où est l'erreur probable dans son schéma ?",
        options: [
          "Il a oublié le dernier élément",
          "Il a utilisé une soustraction au lieu d'une addition",
          "Il a réinitialisé total à 0 à l'intérieur de la boucle au lieu d'avant",
          "Il a parcouru la liste à l'envers",
        ],
        answerIndex: 2,
        explanation:
            "Initialiser total=0 à l'intérieur de la boucle réinitialise la valeur "
            "à chaque itération. Seul le dernier élément est alors additionné.",
      ),
      Question(
        question:
            "Variante : 'Calcule la somme des nombres pairs divisibles par 3.' "
            "Combien de conditions doit-on vérifier pour chaque élément ?",
        options: [
          "Deux : l'élément doit être pair ET divisible par 3",
          "Une seule, les deux conditions se combinent automatiquement",
          "Trois conditions",
          "Aucune, on additionne tout",
        ],
        answerIndex: 0,
        explanation:
            "Pair signifie divisible par 2. Divisible par 3 est une deuxième contrainte. "
            "Les deux doivent être vraies simultanément — c'est un ET logique.",
      ),
    ],
  ),

  Docmodel(
    titre: "Synthèse — Reconnaître le type de problème",
    developpement:
        "Face à un nouvel énoncé, la première question à se poser est : "
        "'À quel type de problème ressemble celui-ci ?' "
        "Les types les plus courants sont :\n\n"
        "1. Trouver un élément (maximum, minimum, premier qui correspond)\n"
        "2. Vérifier une condition (tous, au moins un, aucun)\n"
        "3. Filtrer une liste (garder ceux qui respectent une condition)\n"
        "4. Compter ou accumuler (nombre d'éléments, somme, produit)\n"
        "5. Transformer chaque élément (doubler, convertir, formater)\n\n"
        "Reconnaître le type permet de réutiliser un schéma connu "
        "plutôt que de tout réinventer.",
    exemple:
        "Énoncé : 'On te donne une liste de températures. "
        "Calcule la température moyenne des jours où il faisait plus de 25 degrés.'\n\n"
        "Type 1 — Filtrer : garder les températures > 25\n"
        "Type 2 — Accumuler : calculer la somme des températures filtrées\n"
        "Type 3 — Compter : compter combien il y en a\n"
        "Type 4 — Calculer : diviser la somme par le compte\n\n"
        "Ce problème combine 4 types. En les reconnaissant, "
        "on sait exactement quelles étapes enchaîner.",
    questions: [
      Question(
        question:
            "Énoncé : 'Retourne le prénom le plus court d'une liste.' "
            "À quel type de problème correspond-il ?",
        options: [
          "Filtrer",
          "Compter",
          "Trouver un élément — le minimum selon la longueur",
          "Transformer",
        ],
        answerIndex: 2,
        explanation:
            "'Le plus court' signifie trouver le minimum selon un critère (longueur). "
            "C'est le même patron que 'trouver le maximum' — appliqué à la longueur des mots.",
      ),
      Question(
        question:
            "Énoncé : 'Mets en majuscule la première lettre de chaque mot.' "
            "À quel type correspond-il ?",
        options: [
          "Filtrer",
          "Transformer chaque élément",
          "Vérifier une condition",
          "Compter",
        ],
        answerIndex: 1,
        explanation:
            "On applique une transformation à chaque élément. "
            "La liste résultat a le même nombre d'éléments que la liste originale — "
            "seule leur forme change.",
      ),
      Question(
        question:
            "Énoncé : 'Dis combien d'élèves ont une note supérieure à 15.' "
            "À quel type correspond-il ?",
        options: [
          "Filtrer",
          "Trouver le maximum",
          "Vérifier si tous respectent la condition",
          "Compter avec une condition",
        ],
        answerIndex: 3,
        explanation:
            "On compte les éléments qui respectent une condition. "
            "Compteur = 0, pour chaque élève : si note > 15 → compteur += 1.",
      ),
      Question(
        question:
            "Un problème combine filtrage et accumulation. "
            "Un élève ne reconnaît pas les types et essaie de tout faire en une seule étape. "
            "Quel problème cela crée-t-il ?",
        options: [
          "Aucun, une seule étape est plus efficace",
          "Le code devient difficile à lire, à déboguer et à corriger — la logique se mélange",
          "Il obtiendra toujours le bon résultat",
          "Il utilisera moins de mémoire",
        ],
        answerIndex: 1,
        explanation:
            "Mélanger plusieurs types en une seule étape produit du code dense et fragile. "
            "Séparer les types en étapes distinctes rend le code lisible et facile à corriger.",
      ),
      Question(
        question:
            "Pourquoi reconnaître le type d'un problème est-il aussi important "
            "que de le comprendre ?",
        options: [
          "Parce que le type détermine le langage à utiliser",
          "Parce que certains types sont interdits en algorithmique",
          "Ça n'est pas important, chaque problème est unique",
          "Parce qu'un type reconnu active un schéma connu — on n'a pas à tout réinventer",
        ],
        answerIndex: 3,
        explanation:
            "La reconnaissance de patrons est ce qui sépare un débutant d'un développeur expérimenté. "
            "Un expert voit 'trouver le maximum' et sait immédiatement le schéma à appliquer — "
            "sans réfléchir à la logique depuis zéro.",
      ),
    ],
  ),
];