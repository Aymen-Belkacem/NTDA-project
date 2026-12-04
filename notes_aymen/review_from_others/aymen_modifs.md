Reviewer B

Critique 1 (L2), section IV.B et tableau VIII: ajouter pour chaque étude le type de split, l'égalité des features et le baseline tabulaire. Dire quelle information manquait au baseline de [24], et retirer [21] du décompte si aucun gradient boosting n'y est rapporté. Donner la variance ou le nombre de seeds quand les études les rapportent, et nuancer la section VI sur la fusion avec un modèle tabulaire.

Réponse : Nous avons relu en entier les sections d'évaluation des neuf études, puis apporté les modifications suivantes.
- Split, égalité des features et baseline tabulaire : nous avons ajouté un nouveau tableau dans la section Results, sous-section « Comparison with Tabular Models » (« Publication venue and evaluation protocol of the reviewed studies »). Pour chaque étude, il indique le split des données, les baselines tabulaires, si un baseline tabulaire reçoit les mêmes inputs que le GNN, ainsi que le nombre de seeds ou la variance rapportés.
- Baseline de [24] (Nguyen et Le) : le texte précise désormais l'information manquante. LightGBM ne reçoit que la matrice de features par transaction. HTGNN reçoit en plus des features d'entités qui évoluent dans le temps, dont le nombre de transactions frauduleuses enregistrées pour chaque utilisateur. LightGBM n'a pas accès à cet historique dérivé des labels.
- [21] (Sumsuzzaman et al.) : cette étude rapporte bien un gradient boosting. XGBoost atteint 0.172 d'AUPRC, contre 0.166 pour l'edge GraphSAGE, et les deux restent derrière le MLP (0.210). Le tableau des performances n'affichait que le MLP, d'où la confusion. Nous avons ajouté le résultat de XGBoost au tableau et au texte, et nous gardons l'étude dans le décompte.
- Seeds et variance : ils figurent maintenant dans la dernière colonne du nouveau tableau. Par exemple, Yue et al. utilisent 3 seeds (F1 0.265 ± 0.009). L'écart entre Graph HGB et ATGNN-SP (0.271 contre 0.265) est donc inférieur à un écart-type. Bilgi et Atasu rapportent au moins 5 seeds, avec moyenne ± écart-type. Bellei et al. ainsi que Chen et Yang ne rapportent aucune répétition.
- Fusion : dans la sous-section « Comparison with Tabular Models », dans la Discussion et dans la Conclusion, la fusion graphe–tabulaire est désormais présentée comme une piste prometteuse, et non comme un résultat établi. La seule étude qui la teste (Dintakurthy) utilise un test set de 16 fraudes. Le modèle fusionné en détecte 8, contre 7 pour XGBoost seul. Le gain de PR-AUC (0.450 contre 0.425) repose donc sur une seule détection supplémentaire.

Critique 2 (L1), section II: donner les bases consultées, la date de la dernière recherche et le nombre d'articles à chaque étape. Indiquer pour chaque étude si le texte complet a été lu, et ajouter au tableau VIII une colonne preprint / peer-reviewed.

Réponse : Nous avons complété la section Methodology, mais sans aller jusqu'à un protocole de revue systématique : notre article est une revue narrative ciblée, et il est présenté comme telle.
- Bases consultées : la recherche a été faite uniquement avec les outils d'IA listés en annexe (NotebookLM et Perplexity), sans interroger directement une base bibliographique comme Scopus ou Google Scholar. La Methodology le dit désormais explicitement. Comme ces outils ne sont pas déterministes, une même requête ne renvoie pas forcément les mêmes candidats. Nous l'avons ajouté aux limites de la revue.
- Date et nombre d'articles : la Methodology donne maintenant la date de la dernière recherche, le nombre approximatif de candidats trouvés et le nombre d'articles évalués selon les critères d'inclusion, avant les 9 études retenues. Les outils d'IA ne fournissent pas de décompte exact, c'est pourquoi ces nombres sont approximatifs.
- Lecture du texte complet : nous n'avons pas ajouté d'indication étude par étude, faute de place. La Methodology précise ce qui a été lu (résumé, sections de méthodologie, figures et tableaux de résultats) et indique que les sections d'évaluation des 9 études ont été relues en entier (split, baselines, features d'entrée et nombre de runs) pour la comparaison avec les modèles tabulaires, c'est-à-dire la partie de l'analyse qui dépend le plus de ces détails.
- Preprint / peer-reviewed : les 9 études retenues sont toutes publiées, si bien qu'une colonne preprint / peer-reviewed indiquerait « peer-reviewed » pour chacune. Nous avons donc ajouté une colonne « Venue » (workshop, conférence avec comité de lecture, journal) au tableau des protocoles, qui comporte une ligne par étude. Cette colonne donne aussi une indication sur le niveau de sélection de chaque publication. Nous précisons également dans les limites que les études n'ont pas fait l'objet d'une évaluation formelle de qualité.

Critique 3 (L3), sections II.C et IV.A: résumer séparément ce que dit chaque revue. Lister les variantes IBM AML testées ou écrire "sur les variantes rapportées". Limiter la phrase sur l'"edge-level proxy" à Deprez et al. et citer GLASS.

Réponse : Nous avons corrigé les trois formulations.
- Résumé de chaque revue : un autre reviewer avait fait la même remarque, et la sous-section consacrée aux revues existantes a été réécrite en conséquence. Elle définit maintenant six thèmes d'analyse et présente, dans un tableau comparatif, ce que dit chacune des trois revues (Motie et Raahemi, Cheng et al., Deprez et al.) sur chaque thème.
- Variantes IBM AML : le texte liste désormais les variantes testées. MEGA-PNA a été évalué sur les six variantes d'IBM AML (Small, Medium et Large, chacune avec un taux illicite élevé (HI) et faible (LI)). Il obtient le meilleur F1 de la classe minoritaire sur cinq d'entre elles. L'exception est Small-HI, où Multi-FraudGT fait légèrement mieux.
- Phrase sur l'« edge-level proxy » : la phrase a été réécrite et ne parle plus que de Deprez et al., qui évaluent les typologies d'IBM AML en classant chaque transaction individuellement. Nous ajoutons que la classification au niveau des sous-graphes commence à apparaître dans la littérature récente, notamment avec GLASS sur Elliptic2, et nous renvoyons à la section des résultats qui en discute. La contradiction relevée par le reviewer disparaît ainsi.

Critique 4 (L4), titre, sections II et V.A: définir le structuring et dire quels datasets ou patterns le représentent (par exemple fan-in dans IBM AML), ou l'enlever du titre. Développer aussi la réponse à la RQ3.

Réponse :
- Structuring : nous avons retenu la deuxième option proposée. Le titre a été changé, en réponse à la même remarque d'un autre reviewer, et ne contient plus le terme « structuring ». Le terme n'apparaît plus que parmi les mots-clés de la recherche bibliographique.
- RQ3 : nous avons réécrit la sous-section consacrée aux défis ouverts pour qu'elle réponde explicitement à la RQ3. Elle présente maintenant quatre limites des GNN actuels, chacune associée à une piste et appuyée par des résultats des études du corpus :
  1. les groupes ne sont pas une cible d'apprentissage : les rings sont reconstruits après coup, et la pureté des cas chute rapidement ; piste : l'apprentissage au niveau des sous-graphes ;
  2. les labels sont synthétiques, heuristiques ou tardifs, et les 9 études sont supervisées ; piste : la détection collective auto-supervisée ;
  3. il n'existe aucun benchmark bancaire réel ; pistes : des simulateurs réalistes, l'apprentissage fédéré et un protocole d'évaluation commun ;
  4. le graphe seul apporte peu face à des modèles tabulaires forts, et la dérive des données reste un problème ouvert ; piste : des modèles hybrides graphe–tabulaire.

  La conclusion a été mise à jour en conséquence.

Critique 5 (L5), sections IV et V.A: discuter Blanuša et al. 2024, Lin et al. 2024 et Heijmans et al. 2026, ou expliquer leur exclusion. L'adversarial robustness et la calibration pourraient compléter les défis ouverts.

Réponse : Ces trois travaux n'avaient pas été trouvés par notre recherche. Nous les avons lus ; nous intégrons FraudGT et expliquons l'exclusion des deux autres.
- FraudGT (Lin et al. 2024, ICAIF '24) : l'étude remplit nos quatre critères d'inclusion, et une étude du corpus (MEGA, Bilgi et Atasu) la cite. C'était donc un oubli de notre recherche. Elle entre dans le corpus, qui passe de 9 à 10 études ; la Methodology indique qu'elle a été ajoutée après la relecture par les pairs. Nous l'avons ajoutée à la taxonomie (famille transformer), au tableau des performances (IBM AML Small-HI et Large-LI) et au tableau des protocoles (split temporel, 5 seeds, moyenne ± écart-type). FraudGT est aussi le seul contre-exemple du corpus à notre conclusion sur les modèles tabulaires : Multi-FraudGT dépasse le meilleur gradient boosting (qui reçoit les features de patterns de GFP) de 10 à 20 points de F1 sur les six variantes d'IBM AML, par exemple 76.13 contre 63.23 sur Small-HI. La section de comparaison avec les modèles tabulaires compte donc maintenant cinq études au lieu de quatre, et nuance le résultat : ce contre-exemple vient de données synthétiques dont les labels sont générés à partir des mêmes patterns que ceux capturés par les GNN multigraphes. Enfin, FraudGT et MEGA partagent le même dataset, la même tâche et la même métrique, ce que la Discussion mentionne désormais.
- Graph Feature Preprocessor (Blanuša et al. 2024, ICAIF '24) : exclu. GFP n'est pas un GNN : il calcule des features de patterns (fan-in, fan-out, scatter-gather, cycles) données ensuite à LightGBM ou XGBoost. Il ne remplit donc pas notre premier critère d'inclusion (proposer ou évaluer une architecture GNN), ce que la Methodology indique. Il n'est cité qu'en tant que source des features reçues par les baselines tabulaires de FraudGT.
- Heijmans et al. 2026 : exclu. Il s'agit d'un preprint arXiv, non relu par des pairs, qui étudie la résistance de GNN existants à des attaques plutôt que leur performance de détection. La Methodology mentionne cette exclusion.
- Robustesse et calibration : nous retenons la suggestion sous une forme courte. Aucune des 10 études ne teste son modèle contre des attaques ni ne mesure la calibration de ses scores. Le protocole d'évaluation commun proposé dans la sous-section sur la RQ3 inclut donc maintenant des tests de robustesse et de calibration.

Critique 6 (L6), sections II et III: citer les figures 1 et 2 et les tableaux II et III dans le texte, et donner les références des modèles de la figure 2. La figure 2 place "Other message-passing GNN" sous les modèles convolutionnels, alors que la section II.B parle d'une branche additionnelle. Il faudrait aligner les deux.

Réponse :
- Citations dans le texte : la figure de taxonomie est citée dans le texte. Pour respecter la limite de 8 pages, la version finale retire la figure du pipeline de message passing et les tableaux des architectures de base et des paradigmes d'apprentissage. Ces éléments redisaient le texte, qui garde leur contenu.
- Références des modèles de la figure de taxonomie : la légende donne maintenant la référence de chaque modèle issu des études du corpus (ATGNN-SP, GraphSAGE, Edge GraphSAGE, GraphSAGE + XGBoost, LAS-GNN, MEGA-PNA, GLASS, C2GAT et HTGNN). Pour les autres modèles, repris de la taxonomie de Motie et Raahemi, la légende renvoie à leur revue, qui donne les références originales. La légende précise aussi que FraudGT, ajouté après la relecture par les pairs, n'apparaît pas dans la figure.
- Alignement texte–figure : nous avons gardé la figure et corrigé le texte. Il ne parle plus d'une branche additionnelle : LAS-GNN, MEGA-PNA et GLASS sont présentés, comme dans la figure, comme d'autres GNN à message passing au sein de la famille convolutionnelle. Ils agrègent les voisins sans poids d'attention appris, et y ajoutent des ego-IDs, une agrégation PNA multi-arêtes ou un marquage d'appartenance au sous-graphe.

Critique 7 (L1), références et tableau VIII: citer les versions publiées de [28] (AAAI 2024) et [30] (The Journal of Finance and Data Science, 2025). Définir GS, SG, C3 et P@20%R.

Réponse :
- Versions publiées : la référence d'Egressy et al. (« Provably Powerful Graph Neural Networks for Directed Multigraphs ») renvoie maintenant aux Proceedings of the AAAI Conference on Artificial Intelligence, vol. 38, no. 10, pp. 11838–11846, 2024. Celle de Johannessen et Jullum (« Finding Money Launderers Using Heterogeneous Graph Neural Networks ») renvoie à The Journal of Finance and Data Science, vol. 11, article 100175, 2025. Ces deux références remplacent les preprints arXiv.
- Abréviations : la légende du tableau des performances définit maintenant GS, SG et C3 (motifs gather-scatter, scatter-gather et cycle dirigé de longueur 3) ainsi que P@20%R (précision à 20 % de rappel).

Reviewer C

C1. GNN vs trees (IV-B). Fix the [21] row, add the split type and tree baseline to Table VIII, explain why [24] is set aside, and discuss [23] and [28].

Response: We re-checked the evaluation sections of the cited studies and made the following changes.
- [21] (Sumsuzzaman et al.): the row has been fixed. The best baseline is indeed an MLP (0.210 AUPRC), but the study also reports XGBoost (0.172), which beats the edge GraphSAGE (0.166). The table now shows both, and the text discusses the result.
- Split type and tree baseline: these are now in a new table on the evaluation protocol of each study. Next to the venue and the number of seeds or variance, it gives the split, the tabular baselines, and whether a tabular baseline receives the same inputs as the GNN. We kept a separate table because the results table was already full.
- [24] (Nguyen and Le): the reason why it is not counted with the other comparisons is now explicit. LightGBM receives only per-transaction features, whereas HTGNN also receives entity features, including each user's number of recorded frauds, a label-derived history that the tree model does not see. The inputs are therefore not equal, which the protocol table also shows.
- [23] (Bilgi and Atasu, MEGA): when checking this study, we found that its appendix compares MEGA with LightGBM and XGBoost fed with graph-pattern features from the Graph Feature Preprocessor, a tree baseline we had missed. MEGA-PNA beats them on all six IBM AML variants, for example 74.01 vs. 63.23 minority F1 on Small-HI. FraudGT (Lin et al. 2024), added to our corpus following another reviewer's comment, shows the same result.
- [28] (Egressy et al., Multi-GNN): we now discuss it as the precursor of these multigraph GNNs. It already reported closely matching or outperforming tree-based baselines on IBM AML.
- Main claim: following these points, we reworded the claim throughout the paper (abstract, results, discussion, open challenges, and conclusion). Standard GNNs rarely beat gradient-boosted trees under chronological splits. Multigraph GNNs clearly beat trees on IBM AML, but only on synthetic data whose labels are generated from the same patterns these models are designed to capture. In addition, on the Small and Medium variants the tree scores are taken from the GFP paper, which uses a different temporal split. Since a standard edge GraphSAGE does not beat XGBoost on the same benchmark, the gain seems to come from the multigraph adaptations rather than from message passing itself.

C2. Study quality (IV). Give the venue, data size and tuning of each study before drawing conclusions.

Response: We addressed each element without a formal quality assessment, which would go beyond the scope of a targeted narrative review. The limitations section states this explicitly.
- Venue: the new protocol table gives the publication venue of each study (workshop, peer-reviewed conference, or journal).
- Data size: the results table names the dataset used by each study, and the dataset table gives their sizes. The case pointed out by the reviewer is now explicit: the results table indicates that [16] (Dintakurthy) uses a 10K-row extract of BankSim. The text notes that its test set contains only 16 frauds, so the gain of graph–tabular fusion rests on a single additional detection, and we now present fusion as a promising direction rather than an established result.
- Tuning: few studies describe how their tree baselines were tuned. Only the Graph Feature Preprocessor, whose tree scores are reused by FraudGT and MEGA, details its tuning procedure. We now state this in the comparison with tabular models, and we removed the term "well-tuned" from our claims about gradient-boosted trees, since the studies do not support it.

C3. Results (IV). Write one paragraph per group of studies: what is new and how strong the evidence is.

Response: The Results section is now explicitly organized by group of studies, and its introduction announces this structure. Each group states what is new and how strong the evidence is, with the details (venue, split, tabular baseline, number of runs) in the protocol table.
- Structure-aware models (GLASS, LAS-GNN, MEGA-PNA, FraudGT): the existing subsection now also qualifies the evidence. The GLASS result comes from a workshop paper with a random split, a single reported run, and heuristic labels. LAS-GNN is tested only on synthetic graphs. MEGA-PNA and FraudGT report means over at least five seeds, but on IBM AML, whose labels follow the patterns these models encode.
- Temporal and dynamic models (C2GAT, HTGNN, ATGNN-SP): a new short subsection presents their contributions (continuous-time attention, heterogeneous temporal graphs, drift-triggered updates) and the strength of their evidence. C2GAT is evaluated only on private data against an MLP, without a tree baseline or repeated runs. HTGNN's gain over LightGBM rests on unequal inputs. ATGNN-SP is the most carefully evaluated, but its drift updates bring only a 5% relative AP gain, and a tree model matches it.
- Comparison with tabular baselines (Silva, Sumsuzzaman, Dintakurthy, and the multigraph models): this subsection already discussed the strength of the evidence (seeds, test set size, equal or unequal inputs, tuning). We only moved the sentences on C2GAT to the temporal subsection to avoid repetition.

C4. RQ3 (V-A, VI). Give each future direction a short paragraph. Present "GNNs are most useful for structures" as an idea to test, not a result.

Response:
- Future directions: following a similar comment from another reviewer, the subsection on open challenges was rewritten to answer RQ3 explicitly. It now presents four limits of current GNNs, each in its own short paragraph that ends with the corresponding direction: subgraph-level learning, self-supervised collective detection, realistic simulators and federated benchmarks with a common evaluation protocol, and hybrid graph–tabular models.
- "GNNs are most useful for structures": we now present this statement as a hypothesis to test on real data, not as a result, in the Discussion, the open challenges and the Conclusion. This is consistent with our answer to C1: the clear gains of multigraph GNNs over trees are shown only on synthetic IBM AML data, whose labels follow the patterns these models encode.

C5. Title. Define structuring and cover it, or remove it from the title.

Response: We chose the second option. Following the same comment from another reviewer, the title was changed to "GNN Architectures Applied to Financial Fraud Detection: A State-of-the-Art Review" and no longer contains the term "structuring". The term now appears only among the keywords of our literature search, in the Methodology.

F1. Mark in Table VII which datasets the nine studies use.

Response: The last column of the dataset table, now titled "Reviewed studies", lists only the studies of our corpus that use each dataset, with "—" when none of them does (T-Finance, DGraph, FinFraudBench). Other works previously listed in this column are still cited in the text. FraudGT, added to the corpus after another reviewer's comment, now appears for IBM AML, so the corpus counts ten studies. The caption adds that the private data of Chen and Yang and the synthetic graphs of Verlaan et al. are not public and are therefore not listed.

F2. Complete the references that only have an arXiv link, if possible.

Response: We searched for a published version of each reference cited only as an arXiv preprint, and replaced the preprint whenever one exists:
- Lu et al. (BRIGHT): Proceedings of CIKM '22, pp. 3342–3351;
- Liu et al. (graph pooling survey): Proceedings of IJCAI 2023, pp. 6712–6722;
- Sha et al.: IEEE AINIT 2025, pp. 1332–1336;
- Egressy et al. and Johannessen and Jullum (see Reviewer B, critique 7): AAAI 2024 and The Journal of Finance and Data Science, 2025.
The remaining arXiv references (e.g., FinFraudBench, DynBERG, the position paper of Veličković, and Heijmans et al.) have no published version that we could find to date.
