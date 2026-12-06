# Points clés à l'oral : parties 4 à 7 (Aymen)

Durée cible : **~9 min** au total (~7 min 30 pour les parties 4 à 6, ~1 min 30 pour la conclusion). Slides en anglais, oral en français.
Ces notes sont aussi dans les notes du présentateur des slides 7 à 11 de `Review_GNN_Financial_Fraud_Presentation_v2.pptx`.

---

## Slide 7 : Datasets (~1 min 30)

**Message :** il existe 11 benchmarks publics, mais aucun ne contient de vrais virements bancaires avec des labels au niveau du groupe.

- On a recensé **11 datasets publics**, répartis en **4 familles** :
  - **Crypto** (Elliptic, Elliptic2, ETH phishing) : ce sont les seuls vrais graphes de transactions labellisés, parce que la blockchain est publique. Elliptic est le benchmark le plus utilisé, mais seulement au niveau du nœud. Elliptic2 est le seul benchmark réel au niveau du **sous-graphe**, mais ses labels viennent d'une heuristique (chemin d'au plus 6 sauts entre un cluster illicite et un cluster licite).
  - **AML synthétique** (IBM AML, AMLSim) : les vrais virements bancaires sont confidentiels, donc on passe par des simulateurs. IBM AML génère son blanchiment à partir de **8 motifs** (fan-in, fan-out, cycle, scatter-gather…). C'est la référence pour les modèles « pattern-aware ».
  - **Vrais graphes de fraude** (T-Finance, DGraph, FinFraudBench) : réels, mais avec des labels au niveau du nœud uniquement.
  - **Tabulaire transformé en graphe** (IEEE-CIS, PaySim, BankSim) : le graphe est construit en reliant les cartes, appareils ou adresses partagés.
- **Constat 1 :** **0 dataset sur 11** combine de vrais virements bancaires et des labels de groupe.
- **Constat 2 :** déséquilibre extrême, **0,05 % à 4,6 %** de positifs. L'accuracy n'a donc aucun sens : il faut regarder la PR-AUC ou le F1 de la classe minoritaire.

**Transition :** « Voyons maintenant ce que les 10 études obtiennent sur ces données, en commençant par la détection de structures. »

---

## Slide 8 : Results 1/2, des scores de nœuds aux structures de fraude (~2 min)

**Message :** les modèles qui exploitent la structure progressent, mais les preuves restent fragiles.

- **GLASS sur Elliptic2 :** classer directement le sous-graphe fait passer la PR-AUC de **0,026 à 0,208** (×8). Le simple pooling d'embeddings de nœuds est proche du hasard. *Prudence :* c'est un papier de workshop, avec un split aléatoire, un seul run et des labels heuristiques.
- **LAS-GNN :** étend les ego-IDs aux motifs temporels. Il obtient une AP de 1,00 sur gather-scatter et sur les 3-cycles, contre 0,86 pour la baseline. *Mais* il n'est testé que sur des graphes synthétiques (Watts-Strogatz).
- **MEGA-PNA et FraudGT** (GNN multigraphes) : MEGA-PNA est meilleur sur **5 des 6 variantes** d'IBM AML, FraudGT sur Small-HI. *Mais* en absolu, le F1 minoritaire reste **sous 39 %** sur Large-LI : séparer la fraude rare du trafic massif reste très difficile.
- **Modèles temporels :** les gains sont plus faibles qu'il n'y paraît.
  - **C2GAT :** testé uniquement sur des données privées, contre un MLP, sans baseline à base d'arbres.
  - **HTGNN :** son gros gain repose sur des entrées inégales (on y revient sur la slide suivante).
  - **ATGNN-SP :** c'est le plus rigoureux (split chronologique strict, 3 seeds). Ses mises à jour en cas de drift n'apportent que **+5 % d'AP**, et un modèle à arbres l'égale.
- Point clé : sur les graphes bancaires, ces modèles produisent encore des scores **par nœud ou par arête**. Les anneaux de fraude sont reconstruits *a posteriori*.

**Transition :** « La vraie question, c'est de savoir si ces GNN battent les modèles tabulaires classiques. »

---

## Slide 9 : Results 2/2, GNN contre gradient-boosted trees (~2 min)

**Message :** avec une évaluation équitable, un GNN standard bat rarement un modèle à arbres.

- On a retenu **6 études** qui ont un split chronologique et un modèle à arbres qui reçoit la même information que le GNN.
- **Dans 4 cas sur 6, le GNN seul n'est pas clairement meilleur :**
  - **AMLSim :** LightGBM obtient **0,967** d'AP, contre 0,783 pour GraphSAGE.
  - **Elliptic :** égalité à **0,262** d'AP. Le F1 est même légèrement meilleur pour l'arbre (0,271 contre 0,265), un écart plus petit que l'écart-type sur 3 seeds.
  - **IBM AML Small-HI :** XGBoost 0,172 contre GraphSAGE 0,166, et un simple **MLP (0,210) bat les deux**.
  - **BankSim :** GraphSAGE seul 0,075 contre XGBoost 0,425. La fusion GNN + arbre monte à 0,450, mais le test ne contient que **16 fraudes** : le gain correspond à **une seule fraude** détectée en plus.
- **L'exception, ce sont les GNN multigraphes** (FraudGT, MEGA-PNA) sur IBM AML : 76,13 contre 63,23 de F1 sur Small-HI. Le gain vient des adaptations (port numbering, ego-IDs, reverse message passing), pas du message passing lui-même, puisqu'un GraphSAGE standard ne bat pas XGBoost sur le même benchmark.
  - Deux réserves : les labels d'IBM AML sont **générés à partir des motifs que ces modèles encodent**, et les scores des arbres viennent du papier GFP, dont le split diffère.
- **Attention à HTGNN :** 0,641 contre 0,361 d'AP sur IEEE-CIS, mais seul le GNN reçoit un historique dérivé des labels (le nombre de fraudes passées de l'utilisateur). La comparaison n'est donc pas équitable.

**Transition :** « Ces résultats nous amènent aux limites actuelles et aux pistes pour la suite. »

---

## Slide 10 : Discussion, limites et directions futures (RQ3) (~2 min)

**Message :** quatre limites, chacune ouvrant une direction de recherche.

- **Pas de standardisation :** seules **2 études sur 10** partagent le même dataset, la même tâche et la même métrique. On ne peut donc pas classer les études entre elles (RQ2).
- **Ce qui s'améliore :** la PR-AUC et le F1 minoritaire remplacent l'accuracy. La modélisation temporelle progresse (avant 2023, la moitié des études utilisaient des graphes statiques), avec des splits chronologiques.
- **Les 4 limites, chacune avec sa piste :**
  1. **Les groupes ne sont pas la cible d'apprentissage.** Les anneaux sont reconstruits après coup et se remplissent d'activité légitime : la part illicite tombe de **7,6 % à 0,4 %** quand on passe du top 1 % au top 10 % des alertes (AMLSim). *Piste :* apprendre au niveau du sous-graphe, comme GLASS.
  2. **Les labels sont synthétiques, heuristiques ou tardifs.** Les labels arrivent après **14 à 30 jours**, voire des mois en AML, et **10 études sur 10** sont supervisées. *Piste :* l'apprentissage auto-supervisé, sans labels (par exemple l'apprentissage contrastif d'Audit-HCL).
  3. **Il n'existe pas de benchmark bancaire réel**, à cause du secret bancaire. *Pistes :* simulateurs réalistes, apprentissage fédéré et **protocole commun** (split chronologique, baseline à arbres avec les mêmes features, PR-AUC, plusieurs seeds).
  4. **Le graphe apporte peu face aux arbres.** Le seul test de fusion gagne une fraude, et la latence est presque jamais mesurée. *Piste :* utiliser les GNN **en complément** (fusion graphe-tabulaire), là où la fraude est définie par la topologie.

**Transition vers la conclusion :** « Pour conclure, voici nos réponses aux trois questions de recherche. »

---

## Slide 11 : Conclusion et annexe (~1 min 30)

**Message :** les arbres restent une baseline très solide ; le graphe a surtout de la valeur quand la fraude est une structure.

- **RQ1 (taxonomie et datasets) :** on a étendu la taxonomie de Motie et Raahemi avec les modèles récents (subgraph-aware, attention temporelle, graph transformers) et recensé **11 datasets**. Aucun ne combine de vrais virements bancaires et des labels de groupe.
- **RQ2 (résultats) :** il n'y a pas de protocole standard, seules **2 études sur 10** sont directement comparables. En split chronologique, les **gradient-boosted trees restent très compétitifs** face aux GNN standards. Les GNN multigraphes ne gagnent que sur IBM AML, qui est synthétique.
- **RQ3 (limites et pistes) :** les quatre limites vues juste avant mènent à quatre pistes : apprendre au niveau du sous-graphe, détecter sans labels (auto-supervisé), construire des benchmarks qui respectent la confidentialité avec un protocole commun, et combiner graphe et modèle tabulaire.
- **Message à retenir :** le graphe apporte le plus quand la fraude est définie par la topologie (cycles, anneaux, chaînes de layering). Notre synthèse le *suggère*, mais ce n'est pas encore *démontré* sur de vraies données bancaires.
- **Annexe, transparence sur l'IA :** NotebookLM et Perplexity nous ont aidés à chercher et valider les sources, Claude à synthétiser, retrouver des chiffres et relire. Les décisions d'inclusion et tous les chiffres ont été vérifiés par nous dans les papiers originaux.

**Clôture :** « Merci pour votre attention, nous sommes prêts pour vos questions. »

---

## Si on te pose des questions

- **Pourquoi les arbres résistent-ils si bien ?** Avec de bonnes features construites à la main (y compris des features de graphe comme GFP), le gradient boosting capte déjà l'essentiel. Le graphe apporte surtout quand la fraude *est* une structure (cycles, scatter-gather).
- **Pourquoi ne pas utiliser de vraies données bancaires ?** À cause du secret bancaire et de la protection des données : seul l'apprentissage fédéré ou des simulateurs réalistes permettent d'avancer.
- **Quelle est la limite de votre revue ?** C'est une synthèse narrative ciblée sur 10 papiers, pas une revue systématique. La recherche a été faite avec des outils d'IA non déterministes, mais chaque chiffre a été vérifié dans le papier original.
