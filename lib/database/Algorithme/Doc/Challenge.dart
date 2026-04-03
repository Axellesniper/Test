import 'package:learning/database/models/Docmodel.dart';
import 'package:learning/database/models/Question.dart';

List<Docmodel> RevisionGlobalelist = [
  Docmodel(
    titre: "Révision globale — Variables, structure et programmes",
    developpement:
        "Questions couvrant les 3 premiers chapitres dans des scénarios intégrateurs.",
    exemple:
        "Scénario : calculer la TVA d'un prix saisi par l'utilisateur.\n\n"
        "Variables : prix, tva, prixTTC : Réel\n"
        "Structure : LIRE → calculer → ECRIRE\n"
        "Piège : tva ← 18/100 avec Entiers → tva = 0",
    questions: [
      Question(
        question:
            "prix : Réel ← 0\ntva : Entier ← 18\n"
            "prixTTC ← prix + prix * tva / 100\n"
            "prix = 1000. prixTTC vaut ?",
        options: [
          "1180",
          "1018",
          "1000",
          "180",
        ],
        answerIndex: 0,
        explanation:
            "tva est un Entier mais la division 18/100 est effectuée avec prix Réel. "
            "1000 + 1000 * 18 / 100 = 1000 + 180 = 1180.",
      ),
      Question(
        question:
            "Un élève initialise prix à 0 dans une boucle qui lit plusieurs prix. "
            "Que se passe-t-il ?",
        options: [
          "il ne retient pas les valeurs précédentes",
          "Le programme plante",
          "prix est réinitialisé à 0 à chaque itération — prix garde sa valeur entre les itérations",
          "prix s'incrémente automatiquement",
        ],
        answerIndex: 2,
        explanation:
            "Initialiser dans une boucle remet à zéro à chaque tour. "
            "Pour accumuler, initialiser AVANT la boucle.",
      ),
      Question(
        question:
            "Un algorithme ECRIRE avant LIRE l'entrée correspondante. "
            "De quel type d'erreur s'agit-il ?",
        options: [
          "Erreur de syntaxe",
          "Erreur logique de structure séquentielle — afficher avant de recevoir",
          "Erreur d'exécution",
          "Erreur de type",
        ],
        answerIndex: 1,
        explanation:
            "La structure séquentielle impose un ordre strict. "
            "Afficher une valeur non encore lue est une erreur de logique.",
      ),
      Question(
        question:
            "Trois variables : a=5, b=10, c=15. "
            "b ← a + c. a ← b - a. c ← b * 2.\n"
            "Valeurs finales ?",
        options: [
          "a=20, b=20, c=40",
          "a=15, b=20, c=30",
          "a=15, b=15, c=40",
          "a=15, b=20, c=40",
        ],
        answerIndex: 3,
        explanation:
            "b ← 5+15=20. a ← 20-5=15. c ← 20*2=40. "
            "Tracer étape par étape avec les valeurs initiales.",
      ),
      Question(
        question:
            "Un programme lit N nombres et calcule leur moyenne. "
            "N est saisi par l'utilisateur. Quelle boucle utiliser ?",
        options: [
          "REPETER, car on doit toujours lire au moins un nombre",
          "POUR i ← 1 JUSQU'A N FAIRE — N est connu avant la boucle",
          "TANT QUE, car le nombre d'itérations est inconnu",
          "Aucune boucle n'est nécessaire",
        ],
        answerIndex: 1,
        explanation:
            "N est lu avant la boucle. Au moment de lancer la boucle, "
            "on sait exactement combien d'itérations faire — POUR est adapté.",
      ),
    ],
  ),

  Docmodel(
    titre: "Révision globale — Conditions et boucles",
    developpement:
        "Questions couvrant les conditions et les boucles dans des situations combinées.",
    exemple:
        "Scénario : compter les notes dans chaque catégorie.\n\n"
        "POUR i ← 1 JUSQU'A N FAIRE\n"
        "  SI notes[i] >= 16 ALORS tbCompteur ← tbCompteur + 1\n"
        "  SINON SI notes[i] >= 14 ALORS bCompteur ← bCompteur + 1\n"
        "  SINON SI notes[i] >= 10 ALORS pCompteur ← pCompteur + 1\n"
        "  SINON insCompteur ← insCompteur + 1\n"
        "  FIN SI\nFIN POUR",
    questions: [
      Question(
        question:
            "Dans l'exemple ci-dessus, note = 14. "
            "Dans quel compteur est-elle comptée ?",
        options: [
          "tbCompteur (>= 16)",
          "pCompteur (>= 10)",
          "insCompteur",
          "bCompteur (>= 14) — 14 >= 16 ? Non. 14 >= 14 ? Oui",
        ],
        answerIndex: 3,
        explanation:
            "14 >= 16 est Faux. 14 >= 14 est Vrai → bCompteur. "
            "On s'arrête à la première condition Vraie.",
      ),
      Question(
        question:
            "Un élève inverse les conditions : note >= 10 avant note >= 14. "
            "note = 15. Dans quel compteur va-t-elle ?",
        options: [
          "pCompteur — 15 >= 10 est Vrai en premier",
          "bCompteur",
          "tbCompteur",
          "insCompteur",
        ],
        answerIndex: 0,
        explanation:
            "15 >= 10 est Vrai. On s'arrête là. "
            "15 serait classée 'Passable' au lieu de 'Bien'. "
            "L'ordre du plus restrictif au moins restrictif est crucial.",
      ),
      Question(
        question:
            "Tous les compteurs sont initialisés à 0 AVANT la boucle. "
            "Un élève les initialise DANS la boucle. Que comptent-ils réellement ?",
        options: [
          "La même chose — l'ordre n'importe pas",
          "Toutes les notes",
          "Seulement la dernière note — chaque itération remet à 0",
          "Le programme plante",
        ],
        answerIndex: 2,
        explanation:
            "Initialiser dans la boucle remet à 0 à chaque itération. "
            "Après la boucle, chaque compteur reflète seulement la dernière note traitée.",
      ),
      Question(
        question:
            "On veut arrêter la boucle dès que 5 notes 'Très Bien' sont trouvées. "
            "Quelle modification faire ?",
        options: [
          "POUR Changer POUR en",
          "Utiliser REPETER",
          "TANT QUE tbCompteur < 5 ET i <= N",
          "Ce n'est pas possible avec les bouclesAjouter une condition de sortie dans la boucle TANT QUE avec la condition tbCompteur < 5avec un booléen ou un",
        ],
        answerIndex: 3,
        explanation:
            "POUR ne peut pas s'arrêter sur une condition variable externe. "
            "TANT QUE i <= N ET tbCompteur < 5 permet les deux conditions d'arrêt.",
      ),
      Question(
        question:
            "SI note >= 0 ET note <= 20 ET note MOD 1 = 0 ALORS valide. "
            "Quelle note est incorrectement validée ?",
        options: [
          "note = 15.5 — MOD 1 sur un Réel peut donner 0 selon l'implémentation",
          "note = 0",
          "note = 20",
          "note = -1",
        ],
        answerIndex: 0,
        explanation:
            "Sur certains systèmes, 15.5 MOD 1 = 0.5 ≠ 0 → rejeté. "
            "Sur d'autres, le résultat peut varier. "
            "Pour valider un entier, il vaut mieux vérifier le type directement.",
      ),
    ],
  ),

  Docmodel(
    titre: "Révision globale — Fonctions, procédures et tableaux",
    developpement:
        "Questions couvrant les trois derniers chapitres dans des contextes réels.",
    exemple:
        "Scénario : tri et recherche dans une liste d'étudiants.\n\n"
        "noms : Tableau[50] de Chaînes\nnotes : Tableau[50] de Réels\n\n"
        "PROCEDURE trierParNote(VAR noms, VAR notes, n)\n"
        "FONCTION rechercherEtudiant(noms, n, nom) : Entier\n"
        "FONCTION calculerMoyenne(notes, n) : Réel",
    questions: [
      Question(
        question:
            "trierParNote doit trier les deux tableaux en parallèle. "
            "Pourquoi est-ce une procédure et non une fonction ?",
        options: [
          "action pure, sans résultat à utiliser dans une expression",
          "Elle modifie deux tableaux (pas de valeur à retourner) — Par convention",
          "Les fonctions ne peuvent pas modifier des tableaux",
          "Une procédure est toujours plus efficace",
        ],
        answerIndex: 1,
        explanation:
            "Trier = modifier. Pas de résultat calculé à retourner. "
            "Procédure avec VAR pour modifier les originaux.",
      ),
      Question(
        question:
            "rechercherEtudiant retourne -1 si non trouvé. "
            "Que doit vérifier le programme principal avant d'utiliser l'indice ?",
        options: [
          "pour accéder au tableau est une erreur",
          "Que l'indice est inférieur à 50",
          "SI indice ≠ -1 ALORS — utiliser un indice -1 Rien, -1 est un indice valide",
          "Que le nom est en majuscule",
        ],
        answerIndex: 2,
        explanation:
            "-1 signifie 'non trouvé'. "
            "Utiliser -1 comme indice de tableau est hors bornes. "
            "Toujours vérifier le code de retour avant d'utiliser l'indice.",
      ),
      Question(
        question:
            "calculerMoyenne est appelée après trierParNote. "
            "Le tri change-t-il le résultat de la moyenne ?",
        options: [
          "Non, la somme des éléments est la même quel que soit leur ordre",
          "Oui, l'ordre des éléments change la somme",
          "Oui, si des éléments sont identiques",
          "Ça dépend de l'algorithme de tri",
        ],
        answerIndex: 0,
        explanation:
            "La somme est commutative — 5+3+7 = 7+3+5. "
            "L'ordre des éléments ne change pas la somme ni la moyenne.",
      ),
      Question(
        question:
            "On veut une fonction qui retourne le nom de l'étudiant avec la meilleure note. "
            "Quelle approche est la plus propre ?",
        options: [
          "Parcourir les deux tableaux en parallèle",
          "Utiliser rechercherEtudiant avec la note max",
          "Parcourir notes pour trouver l'indice du max, puis retourner noms[indice]",
          "Trier et retourner le premier élément",
        ],
        answerIndex: 2,
        explanation:
            "indiceDuMax(notes, n) retourne l'indice. "
            "noms[indice] donne le nom correspondant. "
            "Réutiliser des fonctions existantes évite la duplication.",
      ),
      Question(
        question:
            "Le programme ajoute un 51ème étudiant dans un tableau de taille 50. "
            "Que se passe-t-il ?",
        options: [
          "Le tableau s'agrandit automatiquement",
          "Erreur — accès à noms[51] et notes[51] est hors bornes",
          "Le 51ème remplace le 1er",
          "Le programme avertit l'utilisateur",
        ],
        answerIndex: 1,
        explanation:
            "Un tableau de taille fixe 50 ne peut pas contenir 51 éléments. "
            "Accéder à l'indice 51 est hors bornes — erreur critique.",
      ),
    ],
  ),

  Docmodel(
    titre: "Révision globale — Tous les chapitres",
    developpement:
        "Questions couvrant l'ensemble du cours d'algorithmique. "
        "Chaque question mobilise plusieurs concepts.",
    exemple:
        "Scénario complet : système de vote.\n\n"
        "candidats : Tableau[5] de Chaînes\nvotes : Tableau[5] d'Entiers\n\n"
        "PROCEDURE initialiserVotes(VAR votes, n)\n"
        "PROCEDURE enregistrerVote(VAR votes, indice)\n"
        "FONCTION gagnant(votes, candidats, n) : Chaîne\n"
        "PROCEDURE afficherResultats(candidats, votes, n)",
    questions: [
      Question(
        question:
            "initialiserVotes met tous les votes à 0. "
            "Quel type de passage est nécessaire et pourquoi ?",
        options: [
          "pas une copie",
          "Les deux fonctionnent",
          "Aucun passage — utiliser une variable globale",
          "Par référence (VAR) — pour initialiser le tableau original, Par valeur — pour ne pas modifier le tableau original",
        ],
        answerIndex: 3,
        explanation:
            "Initialiser le tableau original nécessite VAR. "
            "Par valeur, seule la copie serait initialisée.",
      ),
      Question(
        question:
            "gagnant doit trouver l'indice du maximum dans votes, "
            "puis retourner candidats[indice]. "
            "Quel patron algorithmique utilise-t-elle ?",
        options: [
          "Filtrage",
          "Recherche du maximum avec conservation de l'indice",
          "Tri",
          "Comptage",
        ],
        answerIndex: 1,
        explanation:
            "indiceDuMax dans votes → noms[indice] dans candidats. "
            "C'est le patron 'trouver l'élément selon un critère dans un tableau parallèle'.",
      ),
      Question(
        question:
            "enregistrerVote(votes, indice) incrémente votes[indice]. "
            "Que doit-on vérifier avant l'appel ?",
        options: [
          "Que le nombre de votes total ne dépasse pas 1000",
          "Que le candidat existe dans le tableau",
          "Les deux premières réponses",
          "Que indice est entre 1 et N — accès hors bornes sinon",
        ],
        answerIndex: 3,
        explanation:
            "Un indice invalide causerait un accès hors bornes. "
            "Valider l'indice avant tout accès est une règle fondamentale.",
      ),
      Question(
        question:
            "Le système doit permettre à l'utilisateur de voter plusieurs fois "
            "jusqu'à saisir 0 pour terminer. Quelle boucle utiliser ?",
        options: [
          "REPETER JUSQU'A choix = 0 — garantit au moins un vote",
          "POUR — le nombre de votes est connu",
          "TANT QUE choix ≠ 0 — le nombre de votes est inconnu à l'avance",
          "REPETER est meilleur ici",
        ],
        answerIndex: 0,
        explanation:
            "REPETER garantit qu'on demande au moins une fois. "
            "TANT QUE est aussi valide si on initialise choix ≠ 0. "
            "REPETER est plus naturel quand on doit agir au moins une fois.",
      ),
      Question(
        question:
            "Deux candidats ont exactement le même nombre de votes. "
            "La fonction gagnant qui retourne le premier maximum "
            "gère-t-elle ce cas correctement ?",
        options: [
          "Elle plante en cas d'égalité",
          "Oui, elle retourne toujours le bon gagnant",
          "Elle retourne le premier des deux à égalité —l'égalité n'est pas signalée",
          "Elle retourne le dernier des deux",
        ],
        answerIndex: 2,
        explanation:
            "Le patron indiceDuMax retourne le premier maximum trouvé. "
            "L'égalité est silencieuse — le programme devrait la détecter et la signaler.",
      ),
    ],
  ),

  Docmodel(
    titre: "Révision globale — Débogage et raisonnement",
    developpement:
        "Questions de raisonnement : identifier des erreurs, "
        "tracer des algorithmes, prévoir des résultats. "
        "Ce type de question teste la compréhension profonde.",
    exemple:
        "Tracer :\ni ← 1, somme ← 0\nTANT QUE i <= 5 FAIRE\n"
        "  somme ← somme + i\n  i ← i + 2\nFIN TANT QUE\n\n"
        "i=1: somme=1. i=3: somme=4. i=5: somme=9. i=7: 7<=5? Non → arrêt.\n"
        "somme = 9",
    questions: [
      Question(
        question:
            "i ← 10, resultat ← 1\nTANT QUE i > 0 FAIRE\n"
            "  resultat ← resultat * i\n  i ← i - 2\nFIN TANT QUE\n"
            "Que calcule cet algorithme ?",
        options: [
          "La somme des entiers de 1 à 10",
          "10! (factorielle 10)",
          "La somme des pairs de 2 à 10",
          "Le produit 10 * 8 * 6 * 4 * 2 = 3840",
        ],
        answerIndex: 3,
        explanation:
            "i : 10, 8, 6, 4, 2, 0 (arrêt). "
            "resultat : 1 × 10 × 8 × 6 × 4 × 2 = 3840. "
            "Ce n'est pas 10! car on ne multiplie que les pairs.",
      ),
      Question(
        question:
            "FONCTION mystere(n : Entier) : Entier\n"
            "  SI n <= 1 ALORS RETOURNER n\n"
            "  SINON RETOURNER mystere(n-1) + mystere(n-2)\n"
            "FIN FONCTION\n"
            "mystere(5) retourne quoi ?",
        options: [
          "8",
          "5",
          "10",
          "3",
        ],
        answerIndex: 0,
        explanation:
            "C'est la suite de Fibonacci. "
            "mystere(0)=0, mystere(1)=1, mystere(2)=1, mystere(3)=2, "
            "mystere(4)=3, mystere(5)=5... "
            "Attention : mystere(5) = 5, pas 8. Mais mystere(6) = 8.",
      ),
      Question(
        question:
            "Un programme censé trouver le minimum retourne toujours la dernière valeur. "
            "Quelle est l'erreur probable ?",
        options: [
          "L'initialisation du minimum est incorrecte",
          "La variable min est réinitialisée à l'intérieur de la boucle",
          "La condition SI liste[i] < min est mise à l'extérieur de la boucle",
          "Les deux premières réponses",
        ],
        answerIndex: 1,
        explanation:
            "Réinitialiser min à l'intérieur de la boucle remet à zéro à chaque itération. "
            "Après la boucle, min contient la dernière valeur traitée. "
            "L'initialisation doit être AVANT la boucle.",
      ),
      Question(
        question:
            "tab ← [3, 1, 4, 1, 5]. Tri à bulles, passe 1 complète. "
            "Quel est l'état du tableau ?",
        options: [
          "[1, 1, 3, 4, 5]",
          "[3, 1, 4, 1, 5]",
          "[1, 3, 1, 4, 5]",
          "[3, 1, 1, 4, 5]",
        ],
        answerIndex: 2,
        explanation:
            "[3,1,4,1,5] : 3>1 → [1,3,4,1,5]. 3<4 → pas d'échange. "
            "4>1 → [1,3,1,4,5]. 4<5 → pas d'échange. "
            "Résultat passe 1 : [1,3,1,4,5]. Le 5 est en place.",
      ),
      Question(
        question:
            "Un programme utilise correctement variables, conditions, boucles, "
            "fonctions, procédures et tableaux. "
            "Quelle est la dernière vérification avant de considérer qu'il est terminé ?",
        options: [
          "Tester avec des entrées normales, des cas limites Vérifier que le code compile",
          "et vérifier que chaque fonction retourne les résultats attendus",
          "Compter le nombre de lignes",
          "Vérifier que les noms de variables sont courts",
        ],
        answerIndex: 0,
        explanation:
            "Un programme est terminé quand il est correct pour TOUTES les entrées valides, "
            "incluant les cas limites. "
            "La compilation sans erreur ne garantit pas la correction logique.",
      ),
    ],
  ),

  Docmodel(
    titre: "Révision globale finale — Synthèse complète",
    developpement:
        "Questions finales couvrant l'ensemble du parcours algorithmique. "
        "Ces questions testent la capacité à mobiliser tous les concepts ensemble "
        "dans des situations nouvelles.",
    exemple:
        "Compétence cible : face à un nouvel énoncé, "
        "appliquer automatiquement :\n"
        "1. Identifier entrée/sortie/cas limites\n"
        "2. Choisir les bonnes variables et types\n"
        "3. Structurer avec la bonne combinaison boucle/condition\n"
        "4. Décomposer en fonctions/procédures\n"
        "5. Utiliser les tableaux si nécessaire\n"
        "6. Tracer et tester",
    questions: [
      Question(
        question:
            "Énoncé : 'On te donne une liste de mots. "
            "Retourne le nombre de mots contenant plus de voyelles que de consonnes.' "
            "Quels concepts sont nécessaires ?",
        options: [
          "fonction compterVoyelles(mot) + fonction compterConsonnes(mot)",
          "Tableau + tri",
          "Tableau + boucle POUR + condition + compteur + Variable + boucle",
          "Récursion uniquement",
        ],
        answerIndex: 2,
        explanation:
            "Le tableau stocke les mots. POUR les parcourt. "
            "Les fonctions calculent voyelles et consonnes. "
            "La condition compare. Le compteur accumule. "
            "Tous les outils sont nécessaires.",
      ),
      Question(
        question:
            "Quel est le point commun entre : "
            "initialiser un compteur avant une boucle, "
            "initialiser max avec le premier élément, "
            "et initialiser une somme à 0 ?",
        options: [
          "pour garantir un état de départ correct",
          "Ce sont toutes des initialisations nécessaires AVANT une boucleIls utilisent tous une boucle POUR",
          "Ce sont tous des Entiers",
          "Ils produisent tous le même type de résultat",
        ],
        answerIndex: 1,
        explanation:
            "L'initialisation avant la boucle est un principe fondamental. "
            "Une variable non initialisée ou mal initialisée produit "
            "des résultats incorrects dès la première itération.",
      ),
      Question(
        question:
            "Un programme de 500 lignes sans fonctions ni procédures. "
            "Un bug est trouvé quelque part. "
            "Quel est le problème concret pour le développeur ?",
        options: [
          "corriger une partie peut casser une autre",
          "Le programme ne peut pas compiler",
          "Les variables sont trop nombreuses",
          "Impossible d'isoler le bug — tout est connecté, Le programme est trop lent",
        ],
        answerIndex: 3,
        explanation:
            "Sans modularité, tout est interdépendant. "
            "Un changement peut avoir des effets imprévisibles partout. "
            "C'est pourquoi la décomposition en fonctions et procédures est fondamentale.",
      ),
      Question(
        question:
            "Un élève maîtrise toutes les structures mais ne sait pas "
            "quelle boucle choisir face à un nouveau problème. "
            "Quelle question doit-il se poser en premier ?",
        options: [
          "'Est-ce que j'ai besoin d'une condition à l'intérieur ?'",
          "'Est-ce que je connais le nombre d'itérations à l'avance ?'",
          "'Est-ce que je travaille avec un tableau ?'",
          "'Est-ce que le problème est récursif ?'",
        ],
        answerIndex: 1,
        explanation:
            "La question fondamentale du choix de boucle est le nombre d'itérations. "
            "Connu → POUR. Inconnu → TANT QUE ou REPETER selon qu'on veut "
            "au moins une exécution.",
      ),
      Question(
        question:
            "Quelle est la compétence algorithmique la plus importante "
            "à développer sur le long terme ?",
        options: [
          "simples et les résoudre méthodiquement",
          "Écrire le code le plus court possible",
          "Mémoriser tous les algorithmes classiques",
          "Savoir décomposer n'importe quel problème en sous-problèmes Connaître le plus de langages de programmation possible",
        ],
        answerIndex: 3,
        explanation:
            "La décomposition est la compétence fondamentale. "
            "Les langages changent, les structures de données évoluent, "
            "mais la capacité à décomposer un problème complexe en étapes simples "
            "reste universelle et intemporelle.",
      ),
    ],
  ),
];