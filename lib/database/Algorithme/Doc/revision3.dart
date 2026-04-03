import 'package:learning/database/models/Docmodel.dart';
import 'package:learning/database/models/Question.dart';

List<Docmodel> Revision3list = [
  Docmodel(
    titre: "Révision — Fonctions",
    developpement:
        "Rappel des points clés sur les fonctions :\n\n"
        "- Une fonction retourne une valeur avec RETOURNER\n"
        "- Les paramètres sont des copies locales\n"
        "- Les variables locales disparaissent après l'appel\n"
        "- Une fonction récursive doit avoir un cas de base\n"
        "- Responsabilité unique : une fonction fait une seule chose",
    exemple:
        "Erreur classique : oublier RETOURNER\nFONCTION carre(n) ← pas de RETOURNER\n"
        "resultat ← carre(5)  ← resultat est indéfini\n\n"
        "Erreur récursion : pas de cas de base\nFONCTION compte(n) → compte(n-1) "
        "← sans SI n = 0 → infinie",
    questions: [
      Question(
        question:
            "FONCTION triple(n : Entier) : Entier\n  resultat ← n * 3\nFIN FONCTION\n"
            "triple(4) retourne quoi ?",
        options: [
          "Rien — RETOURNER est manquant",
          "12",
          "4",
          "3",
        ],
        answerIndex: 0,
        explanation:
            "La fonction calcule resultat mais ne le retourne pas. "
            "Sans RETOURNER, la valeur est perdue. Il faut : RETOURNER n * 3.",
      ),
      Question(
        question:
            "a ← 7. FONCTION f(x) → x ← x * 2. Appel : f(a). Valeur de a après ?",
        options: [
          "14",
          "0",
          "7",
          "2",
        ],
        answerIndex: 2,
        explanation:
            "x est une copie de a. Modifier x ne change pas a. "
            "Pour modifier a, il faudrait un passage par référence ou un RETOURNER.",
      ),
      Question(
        question:
            "FONCTION sommeRec(n) : SI n = 1 RETOURNER 1 SINON RETOURNER n + sommeRec(n-1).\n"
            "sommeRec(4) retourne quoi ?",
        options: [
          "4",
          "10",
          "6",
          "1",
        ],
        answerIndex: 1,
        explanation:
            "4 + sommeRec(3) = 4 + 3 + sommeRec(2) = 4 + 3 + 2 + sommeRec(1) = 4+3+2+1 = 10.",
      ),
      Question(
        question:
            "Deux fonctions font exactement la même chose avec des noms différents. "
            "Que doit faire l'élève ?",
        options: [
          "Garder les deux pour plus de clarté",
          "Supprimer les deux et réécrire",
          "Renommer l'une d'elles",
          "Fusionner en une seule fonction — la duplication est une erreur de conception",
        ],
        answerIndex: 3,
        explanation:
            "Le principe DRY (Don't Repeat Yourself) : "
            "chaque logique doit exister à un seul endroit. "
            "Deux fonctions identiques créent un risque de divergence.",
      ),
      Question(
        question:
            "Une fonction retourne Vrai ou Faux selon une condition. "
            "Peut-on l'utiliser directement dans un SI ?",
        options: [
          "Non, il faut stocker le résultat dans une variable d'abord",
          "Oui : SI estValide(note) ALORS — la valeur de retour est directement évaluée",
          "Non, SI n'accepte que des comparaisons directes",
          "Ça dépend du type de retour",
        ],
        answerIndex: 1,
        explanation:
            "Une fonction qui retourne un booléen peut être utilisée directement "
            "dans SI — c'est un style courant et lisible.",
      ),
    ],
  ),

  Docmodel(
    titre: "Révision — Procédures",
    developpement:
        "Rappel des points clés sur les procédures :\n\n"
        "- Une procédure effectue une action sans retourner de valeur\n"
        "- Passage par valeur : copie protégée\n"
        "- Passage par référence (VAR) : modification directe\n"
        "- Ne peut pas être utilisée dans une expression\n"
        "- Utile pour afficher, saisir, modifier plusieurs variables",
    exemple:
        "Confusion fréquente :\nresultat ← afficher(x)  ← IMPOSSIBLE, afficher ne retourne rien\n\n"
        "Passage par référence mal utilisé :\nPROCEDURE ajouter(VAR tab, val)\n"
        "  tab[taille+1] ← val  ← modifie le tableau original",
    questions: [
      Question(
        question:
            "PROCEDURE tripler(VAR n : Entier) → n ← n * 3.\n"
            "a ← 4. Appel : tripler(a). Valeur de a après ?",
        options: [
          "4",
          "3",
          "0",
          "12",
        ],
        answerIndex: 3,
        explanation:
            "Avec VAR, n est une référence à a. n ← n * 3 modifie a directement. "
            "a vaut maintenant 12.",
      ),
      Question(
        question:
            "On appelle : SI afficherMenu() = 1 ALORS. "
            "afficherMenu est une procédure. Quel est le problème ?",
        options: [
          "afficherMenu ne retourne rien — impossible de comparer son résultat à 1",
          "Aucun, une procédure retourne toujours 1",
          "SI ne peut pas appeler des procédures",
          "afficherMenu doit être déclarée avant",
        ],
        answerIndex: 0,
        explanation:
            "Une procédure n'a pas de valeur de retour. "
            "Pour utiliser une valeur dans SI, il faut une fonction.",
      ),
      Question(
        question:
            "Quand faut-il obligatoirement un passage par référence dans une procédure ?",
        options: [
          "Pour les tableaux uniquement",
          "Toujours",
          "Quand la procédure doit modifier la variable originale de l'appelant",
          "Jamais — utiliser des variables globales à la place",
        ],
        answerIndex: 2,
        explanation:
            "Si la procédure doit modifier une variable de l'extérieur, "
            "VAR est nécessaire. Sans VAR, seule la copie est modifiée.",
      ),
      Question(
        question:
            "Une procédure 'initialiserTableau' reçoit un tableau par valeur. "
            "Après l'appel, le tableau original est-il initialisé ?",
        options: [
          "Oui, les tableaux sont toujours passés par référence",
          "Oui, si le tableau est de type Entier",
          "Ça dépend de la taille du tableau",
          "Non, une copie du tableau a été initialisée — l'original reste inchangé",
        ],
        answerIndex: 3,
        explanation:
            "Par valeur, c'est la copie qui est modifiée. "
            "Pour initialiser l'original, il faut VAR tableau.",
      ),
      Question(
        question:
            "Un programme utilise 3 procédures et une fonction dans son principal. "
            "Un bug est dans la 2ème procédure. "
            "Doit-on modifier les autres ?",
        options: [
          "Non, chaque unité est indépendante —on corrige uniquement la 2ème procédure",
          "Oui, elles sont toutes liées",
          "Oui, la fonction doit être mise à jour",
          "Ça dépend du type de bug",
        ],
        answerIndex: 0,
        explanation:
            "L'isolation est le principal avantage de la modularité. "
            "Un bug dans une unité se corrige dans cette unité uniquement.",
      ),
    ],
  ),

  Docmodel(
    titre: "Révision — Tableaux",
    developpement:
        "Rappel des points clés sur les tableaux :\n\n"
        "- Indices de 1 à N (ou 0 à N-1 selon la convention)\n"
        "- Accès hors bornes = erreur critique\n"
        "- Parcours avec boucle POUR\n"
        "- Recherche séquentielle : arrêt dès trouvaille\n"
        "- Dichotomique : tableau trié obligatoire\n"
        "- Tri à bulles : N-1 passes, N*(N-1)/2 comparaisons au maximum",
    exemple:
        "Erreur off-by-one : POUR i ← 1 JUSQU'A N-1 → oublie le dernier élément\n\n"
        "Erreur de recherche : continue après trouvaille → résultat écrasé\n\n"
        "Erreur de tri : dichotomique sur tableau non trié → résultat incorrect",
    questions: [
      Question(
        question:
            "tab : Tableau[5] de Réels. "
            "POUR i ← 0 JUSQU'A 5 FAIRE ECRIRE(tab[i]). "
            "Combien d'erreurs d'accès y a-t-il ?",
        options: [
          "Aucune",
          "Deux (i=0 et i=5)",
          "Une (i=0)",
          "Une (i=5)",
        ],
        answerIndex: 1,
        explanation:
            "tab est indexé de 1 à 5. "
            "i=0 → hors borne inférieure. i=5 → valide. "
            "Mais si indexé de 0 à 4, alors i=5 est hors borne. "
            "Avec indexation 1 à 5 : deux erreurs (0 et si on dépasse 5).",
      ),
      Question(
        question:
            "Un tableau de 8 éléments trié. Recherche dichotomique. "
            "L'élément est en position 8. Combien d'étapes maximum ?",
        options: [
          "8",
          "4",
          "3",
          "1",
        ],
        answerIndex: 2,
        explanation:
            "log2(8) = 3. La dichotomique trouve en 3 étapes maximum "
            "pour un tableau de 8 éléments.",
      ),
      Question(
        question:
            "Le tri à bulles s'arrête après une passe sans échange. "
            "Que signifie cela ?",
        options: [
          "Le tableau est déjà trié — aucun échange = aucun désordre restant",
          "Il y a une erreur dans le tri",
          "Le tableau est vide",
          "Le tri n'est pas complet",
        ],
        answerIndex: 0,
        explanation:
            "Aucun échange pendant une passe signifie que tous les éléments "
            "sont dans le bon ordre. C'est l'optimisation du tri à bulles.",
      ),
      Question(
        question:
            "Pour trouver le minimum ET le maximum en un seul parcours, "
            "combien de variables de référence sont nécessaires ?",
        options: [
          "1",
          "N",
          "2",
          "0",
        ],
        answerIndex: 2,
        explanation:
            "Une variable min et une variable max, toutes deux initialisées "
            "avec le premier élément. Un seul parcours met à jour les deux.",
      ),
      Question(
        question:
            "Un élève copie un tableau en écrivant : tab2 ← tab1. "
            "Modifie-t-il tab1 si il modifie tab2 ?",
        options: [
          "Ça dépend du langage — dans certains langages,",
          "Non, tab2 est une copie indépendantetab2 référence le même tableau que tab1",
          "Oui, toujours",
          "Non, les tableaux sont toujours copiés",
        ],
        answerIndex: 1,
        explanation:
            "Dans de nombreux langages, affecter un tableau crée une référence "
            "et non une copie. Modifier tab2 modifie aussi tab1. "
            "Pour une vraie copie, il faut une boucle de copie élément par élément.",
      ),
    ],
  ),

  Docmodel(
    titre: "Révision — Exercices intégrés",
    developpement:
        "Questions qui combinent fonctions, procédures et tableaux "
        "dans des scénarios réalistes.",
    exemple:
        "Scénario : programme de gestion de notes d'une classe.\n\n"
        "PROCEDURE saisirNotes(VAR notes : Tableau, n : Entier)\n"
        "FONCTION calculerMoyenne(notes : Tableau, n : Entier) : Réel\n"
        "FONCTION indiceDuMax(notes : Tableau, n : Entier) : Entier\n"
        "PROCEDURE afficherResultats(notes : Tableau, n : Entier)\n\n"
        "Principal : saisir → calculer → afficher",
    questions: [
      Question(
        question:
            "indiceDuMax retourne l'indice, pas la valeur. "
            "Comment obtenir la valeur maximale depuis le programme principal ?",
        options: [
          "C'est impossible",
          "Créer une autre fonction valeurDuMax",
          "Modifier indiceDuMax pour retourner aussi la valeur",
          "indiceMax ← indiceDuMax(notes, n) puis valeur ← notes[indiceMax]",
        ],
        answerIndex: 3,
        explanation:
            "L'indice donne l'accès à la valeur. "
            "Retourner l'indice est souvent plus utile que la valeur seule "
            "car il permet d'accéder à d'autres informations associées.",
      ),
      Question(
        question:
            "calculerMoyenne reçoit le tableau par valeur. "
            "Si on change une note dans la fonction, le tableau original change-t-il ?",
        options: [
          "Oui, les tableaux sont toujours par référence",
          "Ça dépend du langage",
          "Non, la fonction travaille sur une copie",
          "Oui, si la note est positive",
        ],
        answerIndex: 1,
        explanation:
            "La réponse dépend vraiment du langage. "
            "En pseudo-code algorithmique, on suppose par valeur = copie. "
            "En pratique, beaucoup de langages passent les tableaux par référence. "
            "Toujours vérifier la convention du langage utilisé.",
      ),
      Question(
        question:
            "afficherResultats doit afficher chaque note avec son rang. "
            "Elle reçoit le tableau et n. "
            "A-t-elle besoin d'un paramètre supplémentaire ?",
        options: [
          "Oui, elle a besoin de la moyenne",
          "Oui, elle a besoin du maximum",
          "Non, elle peut accéder aux variables globales",
          "Non, elle peut calculer le rang en interne ou simplement afficher l'indice + 1",
        ],
        answerIndex: 3,
        explanation:
            "Le rang est simplement l'indice + 1 pour un tableau indexé à partir de 0. "
            "Aucun paramètre supplémentaire n'est nécessaire si on affiche l'indice.",
      ),
      Question(
        question:
            "On veut ajouter une fonction trouverNotePlancher(notes, n, seuil) "
            "qui retourne le nombre de notes inférieures au seuil. "
            "Quelles structures utilise-t-elle ?",
        options: [
          "Une boucle POUR + une condition SI + un compteur",
          "Une boucle seule",
          "Un tableau de résultats",
          "Une récursion",
        ],
        answerIndex: 0,
        explanation:
            "POUR parcourt les notes. "
            "SI notes[i] < seuil filtre. "
            "compteur accumule. "
            "C'est le patron fondamental compter-avec-condition.",
      ),
      Question(
        question:
            "Le programme principal est maintenant 5 lignes : "
            "saisir, calculer, trouverPlancher, trierNotes, afficher. "
            "Un non-programmeur peut-il comprendre la logique ?",
        options: [
          "Oui, les noms décrivent chaque étape —",
          "Pas nécessairement",
          "Non, il faut lire toutes les fonctionsle principal raconte l'histoire du programme",
          "Non, il manque les variables",
        ],
        answerIndex: 2,
        explanation:
            "Un programme principal lisible est l'objectif de la modularité. "
            "Cinq appels bien nommés racontent le traitement complet "
            "sans qu'on ait besoin de lire les détails.",
      ),
    ],
  ),

  Docmodel(
    titre: "Révision — Pièges courants fonctions, procédures et tableaux",
    developpement:
        "Les erreurs les plus fréquentes sur ces trois concepts :\n\n"
        "1. Oublier RETOURNER dans une fonction\n"
        "2. Confondre passage par valeur et par référence\n"
        "3. Récursion sans cas de base\n"
        "4. Accès hors bornes dans un tableau\n"
        "5. Off-by-one (boucle s'arrêtant trop tôt ou trop tard)\n"
        "6. Dichotomique sur tableau non trié",
    exemple:
        "Piège 1 : FONCTION f(n) → calcul sans RETOURNER → f(5) = indéfini\n"
        "Piège 2 : procédure modifie un tableau par valeur → original inchangé\n"
        "Piège 3 : POUR i ← 1 JUSQU'A N-1 → dernière note ignorée\n"
        "Piège 4 : dichotomique sur [5, 1, 3, 2] → résultats incorrects",
    questions: [
      Question(
        question:
            "FONCTION estPositif(n : Entier) : Booléen\n  SI n > 0 ALORS RETOURNER Vrai\nFIN FONCTION\n"
            "estPositif(-3) retourne quoi ?",
        options: [
          "Faux",
          "Vrai",
          "Une erreur de compilation",
          "Rien — la condition est Fausse mais il n'y a pas de RETOURNER Faux",
        ],
        answerIndex: 3,
        explanation:
            "Si n <= 0, la condition est Fausse, le ALORS est sauté "
            "et la fonction se termine sans RETOURNER. "
            "Il faut ajouter SINON RETOURNER Faux.",
      ),
      Question(
        question:
            "PROCEDURE ajouterUn(x : Entier) → x ← x + 1.\n"
            "a ← 5. ajouterUn(a). a vaut ?",
        options: [
          "5",
          "6",
          "1",
          "0",
        ],
        answerIndex: 0,
        explanation:
            "Par valeur, x est une copie. a reste à 5. "
            "Pour modifier a, il faut VAR x.",
      ),
      Question(
        question:
            "tab : Tableau[10]. POUR i ← 1 JUSQU'A 11 FAIRE ECRIRE(tab[i]).\n"
            "Qu'arrive-t-il à i=11 ?",
        options: [
          "tab[11] retourne 0",
          "Erreur — accès hors bornes sur un tableau de 10 éléments",
          "La boucle ignore i=11",
          "tab[11] retourne tab[10]",
        ],
        answerIndex: 1,
        explanation:
            "tab n'a que 10 éléments. tab[11] est hors bornes — "
            "erreur d'exécution. La borne correcte est JUSQU'A 10.",
      ),
      Question(
        question:
            "FONCTION fac(n) : SI n=1 RETOURNER 1 SINON RETOURNER n * fac(n-1).\n"
            "fac(0) retourne quoi ?",
        options: [
          "0",
          "1",
          "Récursion infinie — fac(0) appelle fac(-1) qui appelle fac(-2)...",
          "Une erreur de compilation",
        ],
        answerIndex: 2,
        explanation:
            "0 ne satisfait pas n=1. On appelle fac(-1), fac(-2), indéfiniment. "
            "Le cas de base devrait être n=0 OU n=1.",
      ),
      Question(
        question:
            "Recherche dichotomique sur [3, 1, 4, 1, 5, 9, 2, 6]. "
            "La cible est 5. La recherche retourne-t-elle le bon résultat ?",
        options: [
          "Pas nécessairement — le tableau n'est pas trié, Oui, elle trouve toujours l'élément",
          "la dichotomique peut rater l'élément",
          "Oui, si l'élément est dans la première moitié",
          "Non, 5 n'est pas dans le tableau",
        ],
        answerIndex: 0,
        explanation:
            "La dichotomique compare avec l'élément central et élimine la moitié. "
            "Sur un tableau non trié, cette élimination est invalide — "
            "l'élément peut être dans la moitié éliminée.",
      ),
    ],
  ),

  Docmodel(
    titre: "Révision globale — Fonctions, Procédures et Tableaux",
    developpement:
        "Questions de synthèse couvrant les trois chapitres ensemble.",
    exemple:
        "Scénario final : programme de gestion d'un magasin.\n\n"
        "produits : Tableau[100] de Chaînes\nprix : Tableau[100] de Réels\n"
        "FONCTION calculerTotal(prix, n) : Réel\n"
        "FONCTION indiceProduitLePlusCher(prix, n) : Entier\n"
        "PROCEDURE afficherCatalogue(produits, prix, n)\n"
        "PROCEDURE trierParPrix(VAR prix, VAR produits, n)",
    questions: [
      Question(
        question:
            "trierParPrix reçoit prix ET produits par référence. Pourquoi les deux ?",
        options: [
          "Trier les prix sans trier les produits en parallèle Par convention uniquement",
          "Pour économiser la mémoire",
          "désynchronise les deux tableaux — prix[i] ne correspondrait plus à produits[i]",
          "Parce que les tableaux sont toujours par référence",
        ],
        answerIndex: 2,
        explanation:
            "Deux tableaux parallèles doivent être triés simultanément. "
            "Trier l'un sans l'autre désynchronise l'association indice → produit/prix.",
      ),
      Question(
        question:
            "indiceProduitLePlusCher(prix, 100) retourne 47. "
            "Comment afficher le nom du produit le plus cher ?",
        options: [
          "ECRIRE(indiceProduitLePlusCher(prix, 100))",
          "idx ← indiceProduitLePlusCher(prix, 100) puis ECRIRE(produits[idx])",
          "ECRIRE(prix[47])",
          "Ce n'est pas possible avec ces fonctions",
        ],
        answerIndex: 1,
        explanation:
            "L'indice 47 donne l'accès aux deux tableaux. "
            "produits[47] = le nom. prix[47] = le prix. "
            "Retourner l'indice est souvent plus utile que la valeur seule.",
      ),
      Question(
        question:
            "calculerTotal(prix, 100) est appelée 3 fois avec les mêmes données. "
            "Retourne-t-elle toujours le même résultat ?",
        options: [
          "Non, les fonctions ne sont pas déterministes",
          "Ça dépend du nombre d'éléments",
          "Non, ça dépend de l'état du système",
          "et si la fonction n'a pas d'effet de bordOui, si le tableau prix n'est pas modifié entre les appels",
        ],
        answerIndex: 3,
        explanation:
            "Une fonction pure retourne toujours le même résultat pour les mêmes entrées. "
            "Si prix ne change pas et la fonction n'a pas d'effets de bord, "
            "les 3 appels retournent la même valeur.",
      ),
      Question(
        question:
            "On ajoute une fonctionnalité : chercher un produit par nom. "
            "Quelle structure créer ?",
        options: [
          "Une procédure afficherRecherche()",
          "Une fonction rechercherProduit(produits, n, nom : Chaîne) : Entierqui retourne l'indice ou -1 si non trouvé",
          "Une boucle directement dans le programme principal",
          "Un nouveau tableau",
        ],
        answerIndex: 1,
        explanation:
            "La recherche produit une valeur (l'indice) — c'est une fonction. "
            "Retourner -1 pour 'non trouvé' est une convention classique.",
      ),
      Question(
        question:
            "Le programme principal devient : saisir → trier → afficher → calculerTotal → afficher. "
            "Combien de fonctions et procédures distinctes minimum sont nécessaires ?",
        options: [
          "2",
          "3",
          "10",
          "5",
        ],
        answerIndex: 3,
        explanation:
            "saisir (procédure), trier (procédure), afficher (procédure), "
            "calculerTotal (fonction) — 4 unités. "
            "Afficher apparaît deux fois mais c'est la même procédure. "
            "Minimum 4 unités distinctes.",
      ),
    ],
  ),
];