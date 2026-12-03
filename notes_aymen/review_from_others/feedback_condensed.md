This is a shortened version of the feedback from other reviewers. It copies the most important remarks. The goal is to make the revision quicker.

# Review_A_P4

## Introduction and summary

not important for us

## Evaluation
- Plusieurs qualités
    -  positionnement par rapport aux trois revues existantes est explicite et opérationnalisé
    -  la méthodologie énonce des critères d'inclusion reproductibles et assume honnêtement ses limites
    -  la contribution la plus précieuse est critique : en montrant que, sous split chronologique et à features égales, les GNN seuls n'excèdent pas le gradient boosting, l'article contredit les conclusions optimistes d'une revue antérieure, un résultat utile au domaine
    - Le reporting est honnête : le tableau VIII inclut des lignes où la baseline bat le modèle proposé, et la non-comparabilité entre études est clairement avertie
    - la baseline bat le modèle proposé, et la non-comparabilité entre études est clairement avertie. La section datasets est excellente, notamment l'avertissement de circularité du IBM AML
- Faiblesses
    -  qualité du corpus est hétérogène : plusieurs des neuf études proviennent de venues à faible visibilité, et la claim centrale sur la parité GNN/arbres repose sur quatre études d'inégale qualité, dont une conduite sur un extrait de 10 000 transactions seulement, l'article ne discute pas ce point.
    -  la section IV est mince (environ une page et demie) au regard d'une section II qui consacre beaucoup d'espace à des prérequis standard (message passing, GCN/GAT/GraphSAGE) connus du lectorat visé.
    - les exigences de faible latence sont invoquées à plusieurs reprises, mais aucune comparaison de coût d'inférence ou de scalabilité entre GNN et modèles tabulaires n'est synthétisée.

## Revision comments

Direct copy from the original

Commentaires de fond : 
1. (II, IV-B) Discuter la qualité des venues du corpus : plusieurs des neuf études (réf. [10], [16], [21]) proviennent de supports à faible visibilité, et la claim centrale (parité GNN/arbres à gradient) repose sur quatre études. Qualifier le niveau de preuve ou pondérer les conclusions en conséquence. 
2. (IV-B, réf. [16]) L'étude de fusion est conduite sur un extrait de 10 000 transactions de BankSim (sur ~595 000) : reconnaître cette limite explicitement, car un extrait aussi petit peut difficilement soutenir une conclusion générale sur la fusion graph-tabulaire. 
3. (V) Ajouter une synthèse du coût d'inférence et de la scalabilité GNN vs arbres à gradient : la faible latence est un argument récurrent (I, VI) mais jamais évalué. 
4. (II vs IV) Rééquilibrer le fond et l'analyse : condenser les prérequis standard (II-B) et approfondir la lecture des neuf études, par exemple quelles familles de modèles semblent les plus robustes malgré la non-comparabilité. 
5. (IV-A) Interpréter les performances en absolu : un PR-AUC de 0,208 (GLASS) ou un F1 minoritaire de 38 (MEGA-PNA sur Large-LI) restent modestes ; la lecture actuelle ne rapporte que les gains relatifs. 
6. (Titre) Le titre promet d'« identifier » les rings et la fraude multi-nœuds, alors que la revue montre que les GNN scorent des nœuds/arêtes et reconstruisent les groupes post hoc ; l'abstract le dit honnêtement, le titre devrait refléter cette nuance.  

Commentaires de forme :
7) (p. 4) Le tableau IV apparaît avant le tableau III : corriger le placement des flottants. 
8) (IV, V) Vérifier les niveaux de titres : IV-B et V-A apparaissent au même niveau que les sections principales. 
9) (Références) Le DOI de [21] (10.29284/ycdqpk10) semble mal formé ; la réf. [35], publiée dans une revue généraliste non spécialisée, soutient une affirmation générique sur les métriques et pourrait être remplacée par une référence canonique. 10) (Titre) « A state of the art of... » est un calque du français ; préférer « A state-of-the-art review of... ». 

## Conclusion

-  revue est solide et utile:  positionne explicitement par rapport aux revues existantes, applique une méthodologie transparente avec une divulgation d'IA exemplaire, et apporte une contribution critique précieuse.  reporting est honnête .
-  Les révisions demandées ne remettent pas en cause le fond.  il s'agit principalement de discuter la qualité du corpus qui soutient la claim centrale, d'interpréter les performances en absolu, et de corrections de forme

# Review_B_P4

## Introduction and summary

not important for us

## Evaluation

Direct copy from the original

Points forts 
- P1: Le positionnement est clair: trois revues récentes (tableau IV), complétées par les études depuis 2024 (section II). 
- P2: J'apprécie qu'ils ne classent pas les modèles entre études (tableau VIII). 
- P3: Les datasets et les limites de leurs labels sont bien décrits (section III, tableau VII). 
- P4: Leur regard critique sur les GNN face au gradient boosting (sections IV.B et V) rejoint des travaux récents (Blanuša et al. 2024, Akter et al. 2026). 
- P5: L'usage de l'IA est déclaré (tableau I).

Points faibles 
- L1: La recherche n'est pas reproductible (section II): elle utilise des outils d'IA, sans base bibliographique, date ni nombre de résultats. Selon eux, "Most papers were read through their abstract, conclusion, figures and result tables", ce qui me semble risqué, car la section IV.B dépend des splits et des features. Pas d'évaluation de la qualité ni de distinction preprint / peerreviewed. 
- L2: La conclusion centrale me paraît un peu fragile (section IV.B). Pour [21], le tableau VIII montre un MLP, pas un tree model. L'étude [24] (HTGNN 0.641 contre LightGBM 0.361 en AP) est écartée car le baseline "received less information", sans dire laquelle. Le gain de la fusion [16] (0.450 contre 0.425) vient d'un extrait de 10K lignes, sans variance. 
- L3: Certaines formulations sont trop fortes. "All three reviews agree" (section II.C): seuls Motie et Raahemi le disent explicitement. "on all IBM AML variants" (section IV.A): le tableau VIII n'en montre que deux sur six. La phrase sur l'"edge-level proxy" en 2025 (section II.C) contredit GLASS (section IV.A). 
- L4: Le structuring, dans le titre, n'est ni défini ni analysé. La RQ3 tient dans la courte section V.A. 
- L5: Des travaux de la période manquent: Graph Feature Preprocessor (Blanuša et al. 2024), FraudGT (Lin et al. 2024) et l'adversarial robustness (Heijmans et al. 2026). 
- L6: Les figures 1 et 2 et les tableaux II et III ne sont pas cités dans le texte, et la figure 2 ne correspond pas à la section II.B.

## Revision comments

Direct copy from the original

Fond 
- Critique 1 (L2), section IV.B et tableau VIII: ajouter pour chaque étude le type de split, l'égalité des features et le baseline tabulaire. Dire quelle information manquait au baseline de [24], et retirer [21] du décompte si aucun gradient boosting n'y est rapporté. Donner la variance ou le nombre de seeds quand les études les rapportent, et nuancer la section VI sur la fusion avec un modèle tabulaire. 
- Critique 2 (L1), section II: donner les bases consultées, la date de la dernière recherche et le nombre d'articles à chaque étape. Indiquer pour chaque étude si le texte complet a été lu, et ajouter au tableau VIII une colonne preprint / peer-reviewed. 
- Critique 3 (L3), sections II.C et IV.A: résumer séparément ce que dit chaque revue. Lister les variantes IBM AML testées ou écrire "sur les variantes rapportées". Limiter la phrase sur l'"edgelevel proxy" à Deprez et al. et citer GLASS. 
- Critique 4 (L4), titre, sections II et V.A: définir le structuring et dire quels datasets ou patterns le représentent (par exemple fan-in dans IBM AML), ou l'enlever du titre. Développer aussi la réponse à la RQ3. 
- Critique 5 (L5), sections IV et V.A: discuter Blanuša et al. 2024, Lin et al. 2024 et Heijmans et al. 2026, ou expliquer leur exclusion. L'adversarial robustness et la calibration pourraient compléter les défis ouverts. 
Forme 
- Critique 6 (L6), sections II et III: citer les figures 1 et 2 et les tableaux II et III dans le texte, et donner les références des modèles de la figure 2. La figure 2 place "Other message-passing GNN" sous les modèles convolutionnels, alors que la section II.B parle d'une branche additionnelle. Il faudrait aligner les deux 
- Critique 7 (L1), références et tableau VIII: citer les versions publiées de [28] (AAAI 2024) et [30] (The Journal of Finance and Data Science, 2025). Définir GS, SG, C3 et P@20%R.

## Conclusion

-  cet article donne une vue claire du domaine et que les auteurs sont transparents sur leurs limites.  ses points les plus solides sont la description des datasets et de leurs labels (section III), la prudence face aux comparaisons entre études (tableau VIII) et la question des baselines tabulaires (section IV.B).
- la conclusion centrale, selon laquelle un GNN seul fait au mieux jeu égal avec les gradient-boosted trees, repose sur quatre études.
-  la plupart des articles ont été lus par l'abstract, la conclusion, les figures et les tableaux, alors que cette conclusion dépend des détails des protocoles. La recherche est aussi difficile à reproduire, et les preprints ne sont pas distingués des articles peer-reviewed.
- Plusieurs formulations sont trop fortes
-  Le structuring, annoncé dans le titre, n'est pas traité, la réponse à la RQ3 reste brève

# Review_C_P4

## Introduction and summary

not important for us

## Evaluation

- The idea to build on three existing reviews is good.
- The main problem is the claim that a GNN alone is at best on par with trees.  It does not fully match Table VIII [There are contradictions]
-  The quality of the studies is not checked either 
- Second, Results (Section IV) is less than one page, while the background takes about five, and RQ3 gets one short paragraph. 
- Third, the title promises structuring, but it is never defined and no study covers it. 

## Revision comments 

Direct copy from the original

Content 
- C1. GNN vs trees (IV-B). Fix the [21] row, add the split type and tree baseline to Table VIII, explain why [24] is set aside, and discuss [23] and [28]. 
- C2. Study quality (IV). Give the venue, data size and tuning of each study before drawing conclusions. 
- C3. Results (IV). Write one paragraph per group of studies: what is new and how strong the evidence is. 
- C4. RQ3 (V-A, VI). Give each future direction a short paragraph. Present "GNNs are most useful for structures" as an idea to test, not a result. C5. Title. Define structuring and cover it, or remove it from the title. 
Form 
- F1. Mark in Table VII which datasets the nine studies use. 
- F2. Complete the references that only have an arXiv link, if possible. 

Form 
- F1. Mark in Table VII which datasets the nine studies use. 
- F2. Complete the references that only have an arXiv link, if possible. 

## Conclusion

- This review is clear and useful.  the dataset table and the advice to always compare with a tree model are real strengths
- the main message, that a GNN alone does not beat trees, is not well supported by Table VIII. The Results and RQ3 are short compared to the background.d the title promises structuring, which is not covered
- 