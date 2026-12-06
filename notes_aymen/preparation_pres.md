# Questions avant rendu final


## report

- Table III. Pourquoi est ce qu'on parle de ces datasets non utilisés par les papiers relus? De plus qu'est ce qu'ikls representent? des transactions financieres?
    - T-Finance
    - DGraph
    - FinFraudBench

> **Réponse :** la Table III recense les datasets *utilisés par les études relues* **ou** *courants dans la littérature GNN-fraude* (c'est ce que dit la phrase d'intro de la section Datasets). T-Finance, DGraph et FinFraudBench sont des benchmarks GNN connus, mais aucune de nos 10 études ne les utilise (colonne « none »). On les garde pour deux raisons : ils donnent une vue complète des données publiques disponibles, et ils renforcent notre constat. Même les jeux *réels* n'ont que des labels **au niveau du nœud**, donc aucun dataset ne combine vrais virements bancaires et labels de groupe.
>
> Ce qu'ils représentent :
> - **T-Finance** : des comptes anonymisés reliés quand ils ont fait une transaction ensemble. Ce sont donc bien des transactions financières. Un compte est labellisé anormal par des experts (fraude, blanchiment, jeux d'argent en ligne). 4,58 % de positifs.
> - **DGraph** : les utilisateurs d'une plateforme de **prêts à la consommation**, reliés par leurs **contacts d'urgence**. Ce ne sont *pas* des transactions : c'est un graphe social entre emprunteurs. Les « fraudeurs » sont les emprunteurs en défaut de remboursement. 1,3 % des utilisateurs labellisés.
> - **FinFraudBench** : un benchmark récent qui construit des graphes **hétérogènes** (6 types de nœuds, 14 types d'arêtes) à partir de tables publiques de paiements par carte ou bancaires (Kaggle). C'est un graphe de transactions, mais *reconstruit* à partir de données tabulaires. Label au niveau de la transaction, 0,15 à 0,52 % de positifs.

- C'est quoi le Watts-Strogatz dataset. Pourquoi on en parle pas dans la section Dataset?

> **Réponse :** ce n'est pas un dataset mais un **modèle de génération de graphes aléatoires** de type « petit monde » (*small world*). On part d'un anneau où chaque nœud est relié à ses *k* plus proches voisins, puis chaque arête est redirigée au hasard avec une probabilité *p*. On obtient des graphes avec beaucoup de voisins communs (forte « clusterisation ») et des chemins courts entre n'importe quels nœuds, un peu comme un réseau social. Verlaan et al. génèrent ces graphes, ajoutent des horodatages, y **injectent des motifs** (gather-scatter, scatter-gather, cycles) et labellisent les nœuds clés de ces motifs.
>
> On n'en parle pas dans la section Datasets parce que ces graphes **ne sont pas publics** et que ce n'est pas un benchmark partagé. La légende de la Table III le dit explicitement : *« the synthetic graphs of Verlaan et al. are not public and are not listed »*.

- Ca veut dire quoi "(strict) chronological split"? Pour ATGNN et la comparaison avec les modeles tabulaires

> **Réponse :** on découpe les données **dans l'ordre du temps**. Le train contient la période la plus ancienne, la validation la suivante et le test la plus récente. « Strict » signifie qu'**aucune information du futur** (transactions, arêtes, labels) ne sert à l'entraînement. Exemple pour ATGNN-SP sur Elliptic : pas de temps 1 à 29 pour le train, 30 à 34 pour la validation, 35 à 49 pour le test.
>
> Pourquoi c'est important : c'est la situation réelle d'une banque, qui entraîne sur le passé pour détecter la fraude de demain. Ce découpage prend aussi en compte le *concept drift* (les fraudeurs changent de méthode). Pour la comparaison avec les modèles tabulaires, on n'a retenu comme « équitables » que les études où le GNN **et** l'arbre sont évalués de cette manière, sur les mêmes informations. C'est dans ce cadre que les arbres restent très compétitifs.

- C'est quoi deja des graphes heterogènes?

> **Réponse :** un graphe avec **plusieurs types de nœuds et/ou d'arêtes**. Exemple : des nœuds compte, carte, marchand et appareil, et des arêtes « virement », « paiement » ou « partage le même appareil ». Un graphe **homogène** n'a qu'un seul type de nœud et un seul type d'arête (par exemple uniquement des comptes reliés par des virements). Les modèles meta-path et HTGNN sont conçus pour les graphes hétérogènes.

- Explication rapide de PR-AUC et ROC-AUC? Ca veut dire PR-AUC= Area Under the Precision-Recall Curve, donc l'acronyme veut dire autre chose?

> **Réponse :** non, l'acronyme ne veut rien dire d'autre. **AUC = Area Under the Curve**, et le préfixe dit de quelle courbe il s'agit. **PR-AUC** = aire sous la courbe **P**recision-**R**ecall. C'est exactement la même chose que **AUPRC**, seul l'ordre des lettres change. **ROC-AUC** = aire sous la courbe **ROC** (*Receiver Operating Characteristic*).
>
> - **Courbe ROC** : le taux de vrais positifs (recall) en fonction du taux de faux positifs, pour tous les seuils de décision. Un modèle au hasard obtient **0,5**.
> - **Courbe PR** : la précision en fonction du recall. Un modèle au hasard obtient le **taux de positifs** (par exemple environ 0,02 si 2 % des cas sont des fraudes).
> - **Pourquoi la PR-AUC pour la fraude :** avec 99 % de négatifs, le taux de faux positifs reste petit même avec beaucoup de fausses alertes, donc la ROC-AUC paraît flatteuse. La PR-AUC, elle, pénalise directement les fausses alertes. Exemple de GLASS sur Elliptic2 : la **ROC-AUC vaut 0,889** (ça semble excellent), mais la **PR-AUC vaut 0,208**. C'est environ 9 fois mieux que le hasard (2,3 % de positifs), mais c'est encore loin d'être parfait.


## slides

### slide 8 results
- random split mauvais pourquoi?

> **Réponse :** un split aléatoire mélange passé et futur, et ça pose trois problèmes :
> 1. **Fuite temporelle** : le modèle s'entraîne sur des données *postérieures* à certaines données de test. Il « connaît le futur ».
> 2. **Fuite structurelle** : des sous-graphes de la même période, avec les mêmes acteurs, se retrouvent à la fois dans le train et dans le test. Le modèle peut reconnaître ce qu'il a déjà vu au lieu de généraliser.
> 3. **Pas réaliste** : ça ne reflète ni le déploiement (prédire le futur) ni le concept drift.
>
> Résultat : le score est **optimiste**. Ce n'est pas « faux », mais c'est moins convaincant. C'est le cas de GLASS (split aléatoire 80/10/10, un seul run), d'où l'étiquette « preliminary ».

- LAS-GNN: AP c'est une metrique?

> **Réponse :** oui. **AP = Average Precision.** On classe les cas du plus suspect au moins suspect, puis on descend la liste : chaque fois qu'on rencontre un vrai positif, on note la précision à ce point du classement. L'AP est la moyenne de ces précisions. C'est une **estimation de la PR-AUC**, et beaucoup de papiers utilisent l'une ou l'autre. AP = **1,00** signifie que **tous les vrais positifs sont classés avant tous les négatifs** (détection parfaite). Un modèle au hasard obtient le taux de positifs. Pour LAS-GNN, 1,00 sur gather-scatter et sur les 3-cycles est donc parfait, mais sur des graphes synthétiques.

- Est ce que temporal motif fait de LAS-GNN un model temporel ou dynamique?

> **Réponse :** il est **sensible au temps**, mais ce n'est pas un modèle **dynamique**. LAS-GNN utilise l'**ordre temporel des transactions** pour reconnaître des motifs : un cycle ou un scatter-gather n'existe que si les virements se suivent dans le bon ordre. C'est pour ça que le rapport le cite dans la Discussion parmi les architectures qui intègrent « transaction ordering ».
>
> En revanche, il ne modélise pas un graphe qui **évolue** (pas de suite de snapshots, pas de flux continu, pas de mise à jour en ligne comme ATGNN-SP), et il n'encode pas les horodatages dans une attention temporelle comme C2GAT ou HTGNN. On l'a classé dans les modèles **structure-aware** parce que son objectif est de détecter des motifs (des structures), pas de suivre l'évolution du graphe. Si on te le demande : « temporal-aware, but not a dynamic GNN ».

### slide 9$

- c'set quoi des gnn multigraphes?

> **Réponse :** un **multigraphe** autorise **plusieurs arêtes entre les deux mêmes nœuds**. Si le compte A fait 5 virements à B, on garde **5 arêtes distinctes**, chacune avec son montant et sa date, au lieu de les fusionner en une seule. Les **GNN multigraphes** (Multi-GNN d'Egressy et al., 2024) ajoutent trois adaptations à des GNN standards (GIN, PNA) :
> - **Port numbering** : chaque nœud numérote ses arêtes entrantes et sortantes. Il peut ainsi distinguer ses voisins et savoir quelles arêtes viennent du même voisin.
> - **Ego-IDs** : le nœud central est marqué, ce qui lui permet de reconnaître un **cycle** qui revient à lui.
> - **Reverse message passing** : les messages circulent séparément dans le sens des virements et dans le sens inverse. Le modèle distingue alors ce qu'un compte *envoie* et ce qu'il *reçoit* (utile pour fan-in et fan-out).
>
> Exemples dans notre corpus : **Multi-PNA, Multi-FraudGT, MEGA-PNA**. Ils sont utiles parce que les motifs de blanchiment sont justement faits de **virements orientés et répétés**. Ce sont les seuls GNN qui battent les arbres, mais sur IBM AML, qui est synthétique.
