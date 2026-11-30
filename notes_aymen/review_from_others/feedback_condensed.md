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

Repris tels quels:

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
