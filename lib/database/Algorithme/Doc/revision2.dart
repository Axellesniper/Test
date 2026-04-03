import 'package:learning/database/models/Docmodel.dart';
import 'package:learning/database/models/Question.dart';

List<Docmodel> Revision2list = [
  Docmodel(
    titre: "Révision — Conditions",
    developpement:
        "Rappel des points clés sur les conditions :\n\n"
        "- SI ALORS FIN SI : exécute un bloc si la condition est Vraie\n"
        "- SI ALORS SINON FIN SI : choisit entre deux blocs\n"
        "- SI SINON SI : gère plusieurs cas — du plus restrictif au moins restrictif\n"
        "- ET : les deux conditions doivent être Vraies\n"
        "- OU : au moins une condition doit être Vraie\n"
        "- Toujours tester les valeurs aux bornes",
    exemple:
        "Erreur classique n°1 : confondre > et >=\n"
        "SI age > 18 → exclut 18 ans\n"
        "SI age >= 18 → inclut 18 ans\n\n"
        "Erreur classique n°2 : ordre inversé dans SI SINON SI\n"
        "SI note >= 10 avant SI note >= 16 → "
        "une note de 18 sera classée 'Passable' au lieu de 'Très Bien'",
    questions: [
      Question(
        question:
            "Un élève écrit : SI x > 10 ET x > 5 ALORS. "
            "Quelle simplification est possible ?",
        options: [
          "SI x > 10 ALORS — x > 5 est automatiquement vrai si x > 10",
          "SI x > 5 ALORS",
          "SI x > 15 ALORS",
          "Aucune simplification n'est possible",
        ],
        answerIndex: 0,
        explanation:
            "x > 10 implique x > 5. "
            "La condition la plus restrictive englobe l'autre — on garde seulement x > 10.",
      ),
      Question(
        question:
            "note = 10. Condition : SI note > 10 ALORS 'Admis' SINON 'Recalé'. "
            "Quel résultat ?",
        options: [
          "'Admis'",
          "Rien",
          "'Recalé'",
          "Une erreur",
        ],
        answerIndex: 2,
        explanation:
            "10 > 10 est Faux. Le SINON s'exécute — 'Recalé'. "
            "Pour admettre à 10, il faut note >= 10.",
      ),
      Question(
        question:
            "Pourquoi SI note >= 16 doit venir avant SI note >= 14 dans SI SINON SI ?",
        options: [
          "Par ordre alphabétique des mentions",
          "Si note >= 14 vient en premier, une note de 16 sera classée 'Bien' au lieu de 'Très Bien'",
          "Pour que le programme soit plus rapide",
          "L'ordre n'a pas d'importance",
        ],
        answerIndex: 1,
        explanation:
            "16 >= 14 est Vrai — si cette condition vient en premier, "
            "toutes les notes de 14 et plus seront classées 'Bien'. "
            "Du plus restrictif au moins restrictif est la règle.",
      ),
      Question(
        question:
            "SI estConnecte OU estAdmin ALORS acceder(). "
            "Un utilisateur non connecté mais admin peut-il accéder ?",
        options: [
          "Non, estConnecte doit toujours être VraiNon, les deux conditions doivent être Vraies",
          "Ça dépend de l'ordre des conditions",
          "Oui, OU suffit — estAdmin =",
          "Vrai → la condition globale est Vraie",
        ],
        answerIndex: 3,
        explanation:
            "OU donne Vrai si au moins une condition est Vraie. "
            "Un admin non connecté a accès — ce qui est peut-être une faille de sécurité.",
      ),
      Question(
        question:
            "Un programme vérifie si un triangle est équilatéral "
            "(trois côtés égaux). "
            "Un élève écrit : SI a = b OU b = c ALORS. Est-ce correct ?",
        options: [
          "Oui, deux côtés égaux suffisent",
          "Non, il faut : SI a = b ET b = c ALORS — les trois côtés doivent être égaux",
          "Oui, si a = b et b = c alors a = c automatiquement",
          "Non, il faut comparer les trois paires",
        ],
        answerIndex: 1,
        explanation:
            "Équilatéral signifie les TROIS côtés égaux. "
            "SI a = b ET b = c garantit que a = b = c. "
            "OU n'exige que deux côtés égaux — ce n'est pas suffisant.",
      ),
    ],
  ),

  Docmodel(
    titre: "Révision — Boucles",
    developpement:
        "Rappel des points clés sur les boucles :\n\n"
        "- POUR : nombre d'itérations connu, compteur automatique\n"
        "- TANT QUE : condition vérifiée avant, peut ne jamais s'exécuter\n"
        "- REPETER JUSQU'A : condition vérifiée après, s'exécute au moins une fois\n"
        "- Boucle infinie : la condition ne devient jamais Fausse\n"
        "- Boucles imbriquées : itérations = externe × interne",
    exemple:
        "Erreur boucle infinie :\ni ← 1\nTANT QUE i < 5 FAIRE\n"
        "  ECRIRE(i)\n  ← oubli de i ← i + 1\nFIN TANT QUE\n\n"
        "Erreur de type :\nPOUR i ← 1 JUSQU'A N FAIRE (N inconnu à l'avance) "
        "→ utiliser TANT QUE",
    questions: [
      Question(
        question:
            "x ← 10\nTANT QUE x > 0 FAIRE x ← x - 3 FIN TANT QUE\n"
            "Combien d'itérations ?",
        options: [
          "3",
          "10",
          "Boucle infinie",
          "4",
        ],
        answerIndex: 3,
        explanation:
            "x : 10 → 7 → 4 → 1 → -2 (< 0, arrêt). "
            "4 itérations. La boucle s'arrête quand x devient négatif.",
      ),
      Question(
        question:
            "Un élève veut afficher les nombres de 10 à 1 en décroissant. "
            "Quelle boucle utiliser ?",
        options: [
          "POUR i ← 10 JUSQU'A 1 PAS DE -1",
          "POUR i ← 1 JUSQU'A 10 (ordre croissant)",
          "TANT QUE i > 10",
          "REPETER JUSQU'A i = 1",
        ],
        answerIndex: 0,
        explanation:
            "POUR avec un pas négatif parcourt du haut vers le bas. "
            "PAS DE -1 décrémente i à chaque itération.",
      ),
      Question(
        question:
            "Quelle différence entre TANT QUE et REPETER si la condition "
            "est Fausse dès le départ ?",
        options: [
          "Les deux ne s'exécutent jamais",
          "TANT QUE : 0 exécution.",
          "REPETER : 1 exécution avant de vérifierAucune différence",
          "Les deux s'exécutent une fois",
        ],
        answerIndex: 2,
        explanation:
            "C'est la différence fondamentale. TANT QUE protège l'entrée — "
            "REPETER garantit au moins une exécution.",
      ),
      Question(
        question:
            "Une boucle externe s'exécute 3 fois, interne 4 fois. "
            "Une instruction dans la boucle interne s'exécute combien de fois ?",
        options: [
          "7 fois",
          "3 fois",
          "4 fois",
          "12 fois",
        ],
        answerIndex: 3,
        explanation:
            "3 × 4 = 12. Pour chaque itération de la boucle externe, "
            "la boucle interne s'exécute 4 fois complètement.",
      ),
      Question(
        question:
            "Un programme utilise POUR pour lire un nombre inconnu de valeurs. "
            "L'utilisateur arrête en tapant -1. Quel est le problème ?",
        options: [
          "on ne peut pas l'arrêter avec une valeur sentinellePOUR ne peut pas lire des valeurs",
          "POUR nécessite un nombre fixe d'itérations —",
          "POUR ne reconnaît pas -1",
          "Il n'y a aucun problème",
        ],
        answerIndex: 0,
        explanation:
            "POUR ne peut pas s'arrêter sur une condition variable. "
            "Il faut TANT QUE ou REPETER pour les arrêts conditionnels.",
      ),
    ],
  ),

  Docmodel(
    titre: "Révision — Conditions dans les boucles",
    developpement:
        "Les conditions et les boucles se combinent constamment. "
        "Les cas les plus fréquents :\n\n"
        "- Filtrer dans une boucle : condition à l'intérieur de la boucle\n"
        "- Compter avec condition : compteur incrémenté seulement si condition Vraie\n"
        "- Sortir d'une boucle avec condition : utiliser une variable booléenne\n"
        "- Chercher un élément : boucle avec condition d'arrêt anticipé",
    exemple:
        "Compter les pairs dans une liste :\ncompteur ← 0\n"
        "POUR i ← 1 JUSQU'A N FAIRE\n"
        "  SI liste[i] MOD 2 = 0 ALORS\n"
        "    compteur ← compteur + 1\n"
        "  FIN SI\nFIN POUR\n\n"
        "Chercher une valeur :\ntrouve ← Faux\ni ← 1\n"
        "TANT QUE i <= N ET NON trouve FAIRE\n"
        "  SI liste[i] = cible ALORS trouve ← Vrai\n"
        "  SINON i ← i + 1\n"
        "  FIN SI\nFIN TANT QUE",
    questions: [
      Question(
        question:
            "Un élève met la condition de comptage à l'extérieur de la boucle. "
            "Que se passe-t-il ?",
        options: [
          "Ça fonctionne pareil",
          "La condition est vérifiée une seule fois à la fin — pas pour chaque élément",
          "Le compteur est toujours à 0",
          "Une erreur est levée",
        ],
        answerIndex: 1,
        explanation:
            "La condition doit être à l'intérieur de la boucle "
            "pour être évaluée à chaque itération. "
            "Hors de la boucle, elle ne concerne pas les éléments individuels.",
      ),
      Question(
        question:
            "Un programme cherche le premier nombre négatif dans une liste. "
            "Il continue à parcourir après l'avoir trouvé. "
            "Quel est le problème ?",
        options: [
          "continuer le parcours est une perte de temps",
          "Il pourrait trouver un autre négatif et écraser le premier",
          "Il fait du travail inutile — une fois trouvé, Aucun, le résultat est le même",
          "La boucle devient infinie",
        ],
        answerIndex: 2,
        explanation:
            "Dès qu'on trouve ce qu'on cherche, on doit sortir de la boucle. "
            "Continuer à parcourir après une trouvaille est inefficace.",
      ),
      Question(
        question:
            "Boucle + condition : compter les élèves avec une moyenne > 12.\n"
            "Un élève place compteur ← compteur + 1 en dehors du SI. "
            "Que compte-t-il réellement ?",
        options: [
          "Tous les élèves — le compteur s'incrémente à chaque itération peu importe la note",
          "Les élèves avec moyenne > 12",
          "Seulement les élèves avec moyenne <= 12",
          "Rien — compteur reste à 0",
        ],
        answerIndex: 0,
        explanation:
            "L'incrémentation hors du SI compte toutes les itérations. "
            "Pour compter selon une condition, l'incrémentation doit être dans le bloc ALORS.",
      ),
      Question(
        question:
            "Un programme filtre les nombres pairs d'une liste de 100 éléments. "
            "Il utilise une boucle TANT QUE avec un compteur manuel. "
            "Une boucle POUR serait-elle meilleure ?",
        options: [
          "POUR ne peut pas filtrer",
          "POUR est plus naturel et moins risqué",
          "Oui — on connaît exactement le nombre d'éléments (100), Non,Non, TANT QUE est toujours meilleur",
          "Les deux sont strictement équivalents",
        ],
        answerIndex: 2,
        explanation:
            "Quand le nombre d'itérations est connu, POUR évite "
            "les erreurs de gestion manuelle du compteur dans TANT QUE.",
      ),
      Question(
        question:
            "Un élève cherche si une liste contient au moins un nombre négatif. "
            "Il trouve un négatif à l'indice 3 mais continue jusqu'à l'indice 100. "
            "Quel concept améliorerait cet algorithme ?",
        options: [
          "avec une variable booléenne 'trouvé'",
          "Sortir de la boucle dès que le négatif est trouvé Utiliser une boucleTrier la liste d'abord",
          "POUR au lieu de TANT QUE",
          "Utiliser plus de conditions",
        ],
        answerIndex: 1,
        explanation:
            "Une fois qu'on sait que la liste contient un négatif, "
            "parcourir les 97 éléments restants est inutile. "
            "Le booléen 'trouvé' permet de sortir au plus tôt.",
      ),
    ],
  ),

  Docmodel(
    titre: "Révision — Exercices intégrés conditions + boucles",
    developpement:
        "Les conditions et les boucles combinées permettent de résoudre "
        "la grande majorité des problèmes algorithmiques courants. "
        "Ce chapitre consolide les deux concepts avec des exercices qui les utilisent ensemble.",
    exemple:
        "Problème : trouver le maximum d'une liste.\n"
        "Variables : max, i : Entier\nmax ← liste[1]\n"
        "POUR i ← 2 JUSQU'A N FAIRE\n"
        "  SI liste[i] > max ALORS\n"
        "    max ← liste[i]\n"
        "  FIN SI\nFIN POUR\nECRIRE(max)",
    questions: [
      Question(
        question:
            "Dans l'algorithme du maximum ci-dessus, "
            "pourquoi la boucle commence-t-elle à i = 2 ?",
        options: [
          "Par convention, les indices commencent à 2",
          "Pour éviter une division par zéro",
          "Parce que le premier élément est toujours le plus grand",
          "Parce que max est déjà initialisé avec liste[1] — inutile de le comparer à lui-même",
        ],
        answerIndex: 3,
        explanation:
            "max est initialisé avec le premier élément. "
            "Comparer le premier élément avec lui-même est inutile — on commence à l'index 2.",
      ),
      Question(
        question:
            "Modifier l'algorithme du maximum pour trouver le MINIMUM. "
            "Quelle est l'unique modification nécessaire ?",
        options: [
          "Initialiser max à 0",
          "Changer SI liste[i] > max en SI liste[i] < min (et renommer la variable min)",
          "Parcourir la liste à l'envers",
          "Utiliser une boucle TANT QUE",
        ],
        answerIndex: 1,
        explanation:
            "La structure est identique. "
            "On cherche le plus petit au lieu du plus grand — "
            "juste la direction de la comparaison change.",
      ),
      Question(
        question:
            "Un programme doit afficher les nombres de 1 à 100 "
            "mais sauter les multiples de 5. "
            "Quelle structure combiner ?",
        options: [
          "POUR seul",
          "Deux boucles",
          "POUR séparées",
          "POUR avec SI nombre MOD 5 ≠ 0 ALORS ECRIRE(nombre) TANT QUE avec une condition complexe",
        ],
        answerIndex: 3,
        explanation:
            "POUR parcourt 1 à 100. "
            "SI avec MOD filtre les multiples de 5. "
            "La combinaison boucle + condition filtre est naturelle.",
      ),
      Question(
        question:
            "Un programme compte les voyelles dans un mot de N lettres. "
            "Il utilise une boucle et une condition. "
            "Un élève initialise le compteur à 1 au lieu de 0. "
            "Quelle est la conséquence ?",
        options: [
          "Le résultat sera toujours 1 de trop —même un mot sans voyelle affichera 1",
          "Aucune, 0 et 1 sont équivalents pour un compteur",
          "La boucle s'exécutera une fois de moins",
          "Le programme plantera",
        ],
        answerIndex: 0,
        explanation:
            "Initialiser à 1 signifie partir avec déjà 1 voyelle comptée. "
            "Chaque résultat sera décalé de +1. "
            "Un compteur s'initialise toujours à 0.",
      ),
      Question(
        question:
            "Un programme cherche le premier doublon dans une liste triée. "
            "Un élève parcourt toute la liste même après avoir trouvé le doublon. "
            "Que perd-il ?",
        options: [
          "De l'efficacité — et le résultat peut être écrasé Rien, la liste doit être parcourue en entier",
          "La valeur du doublon",
          "si un autre doublon est trouvé plus tard",
          "Il obtient une erreur",
        ],
        answerIndex: 2,
        explanation:
            "On cherche le PREMIER doublon. Continuer après l'avoir trouvé "
            "risque d'écraser le résultat avec un doublon suivant. "
            "Sortir dès la première trouvaille est indispensable.",
      ),
    ],
  ),

  Docmodel(
    titre: "Révision — Pièges courants conditions et boucles",
    developpement:
        "Les erreurs les plus fréquentes avec les conditions et les boucles :\n\n"
        "1. Confondre > et >= aux bornes\n"
        "2. Ordre incorrect dans SI SINON SI\n"
        "3. Oublier d'incrémenter dans TANT QUE → boucle infinie\n"
        "4. Initialiser dans la boucle au lieu d'avant\n"
        "5. Confondre ET et OU dans les conditions\n"
        "6. Ne pas tester les cas limites (liste vide, valeur 0, borne exacte)",
    exemple:
        "Piège 1 : SI note > 10 → exclut 10 → recale les admis limites\n"
        "Piège 2 : compteur ← 0 dans la boucle → toujours 0 ou 1\n"
        "Piège 3 : SI jour = 'sam' ET jour = 'dim' → impossible → toujours Faux\n"
        "Piège 4 : TANT QUE i < 10 sans i ← i + 1 → boucle infinie",
    questions: [
      Question(
        question:
            "Un programme doit s'exécuter pour les notes de 0 à 20. "
            "Un élève écrit : SI note > 0 ET note < 20 ALORS. "
            "Quelles notes sont exclues à tort ?",
        options: [
          "Aucune",
          "Seulement note = 0",
          "Seulement note = 20",
          "note = 0 et note = 20 — les deux bornes sont exclues par > et <",
        ],
        answerIndex: 3,
        explanation:
            "0 > 0 est Faux. 20 < 20 est Faux. "
            "Pour inclure les bornes, il faut >= et <=.",
      ),
      Question(
        question:
            "Un élève initialise 'maximum ← 0' pour trouver le max d'une liste "
            "pouvant contenir des négatifs. "
            "Sur quelle liste son résultat sera-t-il faux ?",
        options: [
          "[-5, -3, -8] — tous négatifs, le vrai max est -3 mais 0 > -3",
          "[5, 3, 8]",
          "[0, 1, 2]",
          "[10, 20, 30]",
        ],
        answerIndex: 0,
        explanation:
            "Si tous les éléments sont négatifs, aucun ne dépasse 0. "
            "L'algorithme retourne 0 qui n'est pas dans la liste. "
            "Il faut initialiser avec le premier élément de la liste.",
      ),
      Question(
        question:
            "Un élève écrit : SI ville = 'Paris' ET ville = 'Lyon' ALORS visite(). "
            "Ce code s'exécutera-t-il jamais ?",
        options: [
          "Oui, si l'utilisateur visite les deux villes",
          "Non, une variable chaîne ne peut pas valoir deux valeurs simultanément",
          "Oui, si les deux villes sont dans la même région",
          "Ça dépend du type de la variable",
        ],
        answerIndex: 1,
        explanation:
            "ville est une variable — elle contient une seule valeur à la fois. "
            "Pour deux villes alternatives, utiliser : SI ville = 'Paris' OU ville = 'Lyon'.",
      ),
      Question(
        question:
            "compteur ← 0\ni ← 1\nTANT QUE i <= 10 FAIRE\n  compteur ← compteur + 1\nFIN TANT QUE\n"
            "Que se passe-t-il ?",
        options: [
          "compteur vaut 10 après la boucle",
          "compteur vaut 0",
          "Boucle infinie — i ne change jamais, la condition i <= 10 reste toujours Vraie",
          "La boucle s'exécute exactement 1 fois",
        ],
        answerIndex: 2,
        explanation:
            "i n'est jamais incrémenté. i reste à 1. 1 <= 10 est toujours Vrai. "
            "La boucle ne s'arrête jamais — c'est le piège classique.",
      ),
      Question(
        question:
            "Un programme cherche si un nombre est dans une liste. "
            "Un élève continue à parcourir après l'avoir trouvé "
            "et son booléen 'trouvé' repasse à Faux sur les éléments suivants. "
            "Quelle erreur a-t-il faite ?",
        options: [
          "Vrai' quand l'élément est trouvéIl a mal initialisé le booléen Faux' dans le corps de la boucle au lieu de seulement 'trouvé ←",
          "Il met 'trouvé ←",
          "Il utilise le mauvais type de boucle",
          "Il n'a pas trié la liste",
        ],
        answerIndex: 0,
        explanation:
            "Le booléen 'trouvé' ne doit jamais redevenir Faux une fois mis à Vrai. "
            "L'erreur est de réinitialiser 'trouvé ← Faux' à chaque itération.",
      ),
    ],
  ),

  Docmodel(
    titre: "Révision globale — Conditions et Boucles",
    developpement:
        "Questions de synthèse couvrant conditions et boucles ensemble "
        "dans des situations réelles.",
    exemple:
        "Scénario : un programme lit des températures journalières "
        "et calcule la moyenne des jours où il faisait plus de 25 degrés.\n\n"
        "Concepts mobilisés :\n"
        "- Boucle POUR ou TANT QUE pour parcourir les températures\n"
        "- Condition SI temp > 25 ALORS\n"
        "- Accumulateur + compteur\n"
        "- Division finale (attention : si compteur = 0, pas de division !)\n"
        "- Cas limite : aucune journée > 25 degrés",
    questions: [
      Question(
        question:
            "Un programme calcule la moyenne des températures > 25°. "
            "Aucun jour ne dépasse 25°. Que doit faire le programme ?",
        options: [
          "Retourner 0",
          "Retourner 25",
          "Signaler qu'il n'y a aucun jour concerné — diviser par 0 est une erreur",
          "Le programme plantera automatiquement",
        ],
        answerIndex: 2,
        explanation:
            "Si le compteur vaut 0, diviser la somme par 0 est une erreur fatale. "
            "Il faut vérifier SI compteur > 0 AVANT de calculer la moyenne.",
      ),
      Question(
        question:
            "Pour trouver le deuxième plus grand nombre d'une liste, "
            "un élève utilise deux variables : max1 et max2. "
            "Il initialise les deux à 0. "
            "Sur quelle liste son résultat sera-t-il incorrect ?",
        options: [
          "[5, 3, 8, 1]",
          "[-4, -2, -7] — tous négatifs, 0 > tous les éléments",
          "[1, 1, 1, 1]",
          "[10, 5, 3]",
        ],
        answerIndex: 1,
        explanation:
            "Si tous les éléments sont négatifs et que max1, max2 = 0, "
            "aucun élément ne remplace max1 ou max2. "
            "Il faut initialiser avec des éléments de la liste.",
      ),
      Question(
        question:
            "Un programme affiche les multiples de 7 inférieurs à 100. "
            "Quelle combinaison boucle + condition est correcte ?",
        options: [
          "POUR i ← 1 JUSQU'A 100 FAIRE SI i MOD 7 = 0 ALORS ECRIRE(i)",
          "POUR i ← 7 JUSQU'A 100 PAS DE 7 FAIRE ECRIRE(i)",
          "Aucune n'est correcte",
          "Les deux sont correctes",
        ],
        answerIndex: 3,
        explanation:
            "Les deux approches donnent le même résultat. "
            "La première filtre avec MOD. "
            "La seconde utilise directement le pas de 7 — plus efficace.",
      ),
      Question(
        question:
            "Un programme recherche le mot le plus long dans une liste. "
            "Il parcourt toute la liste avec une boucle POUR et une condition. "
            "Quelle variable est indispensable ?",
        options: [
          "Un compteur du nombre de mots",
          "Une variable pour stocker le mot le plus long trouvé jusqu'ici",
          "Une variable booléenne 'trouvé'",
          "Une variable pour la longueur totale",
        ],
        answerIndex: 1,
        explanation:
            "Pour trouver le maximum (ici de longueur), "
            "on doit retenir le meilleur candidat à chaque itération. "
            "C'est le patron 'retenir le meilleur' — une variable de référence.",
      ),
      Question(
        question:
            "Un programme vérifie si une liste est triée en ordre croissant. "
            "Dès qu'il trouve un élément inférieur au précédent, il répond Non. "
            "Quelle est la bonne structure ?",
        options: [
          "POUR + SI liste[i] < liste[i-1] ALORS répondrePOUR + compter les éléments mal placés",
          "REPETER sans condition",
          "Non et sortir",
          "TANT QUE sans condition de sortie anticipée",
        ],
        answerIndex: 3,
        explanation:
            "Dès qu'un élément viole l'ordre, la réponse est Non — inutile de continuer. "
            "POUR avec sortie anticipée est la solution la plus efficace.",
      ),
    ],
  ),
];