#import "@preview/charged-ieee:0.1.4": ieee

#set page(numbering: "1/1")

#show: ieee.with(
  title: [GNN Architectures Applied to Financial Fraud Detection: A State-of-the-Art Review],
  abstract: [Financial fraud and money laundering have evolved from isolated incidents into coordinated multi-entity operations—such as sequential fund transfers across intermediaries (layering chains), circular fund flows (cycles), and groups of cooperating fraudsters (collusion rings)—that routinely evade traditional rule-based systems and tabular classifiers. While standard machine learning excels on independent transactions, financial data naturally form complex transaction graphs characterized by intricate relational dependencies and rapid temporal evolution. Recently, Graph Neural Networks (GNNs) have emerged as a leading paradigm for learning representations on financial networks. In this survey, we review GNN architectures applied to transaction networks for financial crime detection. We extend an existing taxonomy of GNN models—spanning convolutional, attention-based, meta-path, and transformer families—with recent message-passing models designed to capture local subgraph structures. We further examine 11 public benchmark datasets across cryptocurrency, synthetic banking, and tabular domains, and synthesize empirical findings from 10 recent studies (2024–2026). Our analysis highlights critical evaluation gaps: despite advances in temporal and subgraph modeling, multi-node fraud rings are still largely reconstructed after individual scoring (post hoc), and standard GNNs rarely outperform gradient-boosted trees when evaluated on future unseen time periods (chronological splits), while multigraph GNNs do so only on synthetic data. Finally, we outline open challenges and future research directions, including label-free collective detection, hybrid graph–tabular fusion, and privacy-preserving real-world banking benchmarks.
  ],
  authors: (
    (
      name: "Aymen Belkacem",
      organization: [HES-SO],
      location: [Lausanne, Switzerland],
      email: "aymen.belkacem@hes-so.ch"
    ),
    (
      name: "Sherazade Ligali",
      organization: [HES-SO],
      location: [Lausanne, Switzerland],
      email: "sherazade.ligali@hes-so.ch"
    ),
  ),
  index-terms: (
    "Graph neural networks",
    "Fraud detection",
    "Graph anomaly detection",
    "Financial transactions",
  ),
  bibliography: bibliography("refs.bib"),
  figure-supplement: [Fig.],
)

#set text(lang: "en")

// Tables: smaller text, no justification and no hyphenation in narrow cells.
#show table: set par(justify: false)
#show table: set text(size: 8.5pt, hyphenate: false)

= Introduction

As financial services move online—from instant mobile payments to cryptocurrencies—financial fraud has evolved from isolated incidents into highly coordinated criminal networks @abdallah_fraud_2016 @ahmed_survey_2016. Today, fraudsters split stolen funds across dozens of accounts, share devices, and route money through complex chains of intermediaries to stay invisible. Traditional defense systems rely on manual rules or classic tabular machine learning models—algorithms such as Random Forests or gradient-boosted trees (e.g., XGBoost) that process structured tables where each row represents an isolated transaction or account @weber_anti-money_2019 @pei_subgraph_2020. While well-tuned tabular models remain strong baselines when rich engineered features are available @weber_anti-money_2019, modeling financial activity as a graph offers a complementary structural perspective @scarselli_graph_2009 @wu_graph_2022: by representing accounts, merchants, and devices as nodes and transfers as links, Graph Neural Networks (GNNs) capture relational patterns and indirect connections across multiple intermediary steps (multi-hop dependencies) that purely tabular representations can overlook @li_graph_2025.

However, applying GNNs to real-world banking still faces major hurdles. Fraudsters deliberately camouflage themselves by interacting with normal users @dou_enhancing_2020, fraudulent transactions remain extremely rare @liu_pick_2021, criminal tactics evolve rapidly over time @yue_adaptive_2026, and banks require low-latency decisions alongside clear explanations for regulators @lu_bright_2022 @rao_xfraud_2021. Moreover, most published GNN models still score individual nodes or edges rather than directly outputting complete groups of colluding accounts (fraud rings), requiring separate clustering or reconstruction steps after prediction (post-hoc group reconstruction) @silva_efficient_2026. While recent surveys catalog existing GNN fraud detectors @motie_financial_2024 @cheng_graph_2025 @li_graph_2025, they rarely examine when GNNs actually outperform strong tabular baselines or what architectural and evaluation gaps remain.

To bridge this gap, we build upon three recent foundational surveys covering literature up to 2023–2025 @motie_financial_2024 @cheng_graph_2025 @deprez_advances_2025 and contrast their conclusions with primary GNN studies published between 2024 and 2026. Using targeted literature searches combining graph neural networks with financial fraud, money laundering, and structuring, we selected 10 recent primary studies that evaluate a GNN architecture on a named dataset against at least one baseline. Through this synthesis, we analyze recent advances in subgraph modeling and dynamic attention mechanisms that weight interactions over time (temporal graph attention) @kulkarni_dynberg_2025 @chen_real-time_2026, evaluate how GNNs compare against gradient-boosted trees under realistic temporal protocols, and highlight emerging hybrid directions such as fusing GNNs with tabular models @dintakurthy_multisource_2026.

Following this review structure, this paper addresses three core Research Questions (RQs):
- *RQ1 (Methodology & Taxonomy):* How can existing GNN approaches for financial fraud detection be organized into a clear taxonomy, and what benchmark datasets are used to evaluate them?
- *RQ2 (Results):* How do different GNN models compare in practice on public benchmarks—including against tabular baselines—and what gaps remain in current evaluation protocols?
- *RQ3 (Discussion — Beyond GNNs):* What are the main limits of current GNNs, and what next-generation approaches can go beyond them to improve real-world fraud detection?

The remainder of this paper is organized as follows. Section II establishes the background, covering financial fraud scenarios, graph learning foundations, the taxonomy of GNN models, and existing surveys. Section III details our literature selection methodology. Section IV describes the benchmark datasets. Section V reports the empirical performance of recent studies, Section VI discusses evaluation gaps and open challenges, and Section VII concludes.


= Background <sec:background>

== Financial Fraud Scenarios <sec:fraud_scenarios>

Financial fraud covers a wide family of deliberate schemes designed to obtain money illegally, and classic surveys organize it by application domain and detection technique @abdallah_fraud_2016 @ahmed_survey_2016 @irofti_quick_2019. Graph-based surveys focus primarily on credit card fraud, insurance fraud, and money laundering @li_graph_2025. To reflect the full scope of recent GNN literature, we also include e-commerce transaction fraud and blockchain phishing, summarizing the graph structure and main operational challenges of these four core domains in @tab:fraud_scenarios.

In *credit card fraud*, criminals disguise illegal payments by routing them through several honest users or merchants, making anomalies hard to detect in a single isolated transaction @zou_effective_2024. In *anti-money laundering (AML)*, banks monitor massive volumes of transfers between accounts to detect coordinated laundering rings, where static rule-based systems suffer from high false-positive rates and confirmed investigation labels often arrive months after the facts @johannessen_finding_2023 @deprez_advances_2025 @jiao_dynamic_2026. The transparency of public blockchains has also made *cryptocurrency phishing* on networks such as Ethereum a major graph testbed, where malicious addresses imitate normal transaction patterns to deceive users @weber_anti-money_2019 @wang_phishing_2022. Finally, *e-commerce fraud* involves heterogeneous logs linking buyers, devices, addresses, and merchants, requiring ultra-low latency scoring alongside auditable explanations for regulators @rao_xfraud_2021 @lu_bright_2022 @khanvilkar_regulatory_2025.

Across all four domains, four recurring operational obstacles motivate graph-based methods: (i) *camouflage*, as fraudsters mimic legitimate behavior @dou_enhancing_2020; (ii) *extreme class imbalance*, as fraudulent events represent a tiny fraction of all activity @liu_pick_2021; (iii) *concept drift*, as criminal tactics constantly evolve @deprez_advances_2025; and (iv) *regulatory explainability and latency constraints* @rao_xfraud_2021.

#figure(
  caption: [Main financial fraud scenarios studied with graph learning.],
  placement: none,
  table(
    columns: (0.8fr, 1fr, 1fr, auto),
    align: left,
    inset: (x: 4pt, y: 4pt),
    stroke: (x, y) => if y <= 1 { (top: 0.5pt) },
    table.header[Scenario][Graph Structure][Main Difficulty][Examples],
    [*Credit card fraud*], [Cardholders, merchants, and transactions], [Fraud hidden behind legitimate transactions, scarce labels], [@zou_effective_2024 @xiang_semi-supervised_2023],
    [*Money laundering (AML)*], [Accounts and transfers, in banks or on blockchains], [Cooperating criminals, late labels, weak rule-based systems], [@johannessen_finding_2023 @weber_anti-money_2019],
    [*Phishing on blockchain*], [Addresses and transactions on Ethereum], [Imitation of normal addresses], [@wang_phishing_2022 @egressy_provably_2024],
    [*E-commerce fraud*], [Many typed entities in transaction logs], [Scale, low latency, need for explanations], [@rao_xfraud_2021 @lu_bright_2022],
  ),
) <tab:fraud_scenarios>


== Graph Representation and Message Passing

Financial transactions can be represented as a graph $cal(G) = (cal(V), cal(E))$. The nodes $cal(V)$ represent entities such as bank accounts, credit cards, merchants, or devices, while the edges $cal(E)$ represent relationships between them. For example, a money transfer is a directed edge from the sending account to the receiving account, and two accounts sharing a device can both be linked to that device node. A financial graph is *heterogeneous* when it contains multiple types of nodes or edges, and *attributed* when nodes $v$ or edges $(u, v)$ carry feature vectors $bold(x)_v$ (e.g., account age or balance) and $bold(x)_(u v)$ (e.g., transfer amount and timestamp).

A graph neural network (GNN) uses *message passing* to update each entity's representation by aggregating information from its neighbors (@fig:mpnn_pipeline). Starting from the initial node features $bold(h)_v^((0)) = bold(x)_v$, at layer $k$ node $v$ gathers messages from its incoming neighbors $cal(N)(v)$:

$
  bold(m)_v^((k)) =
    plus.o_(u in cal(N)(v))
    "MSG"^((k))(
      bold(h)_u^((k-1)),
      bold(h)_v^((k-1)),
      bold(x)_(u v)
    )
$

The function $"MSG"$ computes the message from neighbor $u$ using both nodes' previous representations and edge features, while the permutation-invariant operator $plus.o$ (such as sum or mean) aggregates incoming messages. An update function then combines this aggregated message with the node's own state:

$
  bold(h)_v^((k)) =
    "UPDATE"^((k))(bold(h)_v^((k-1)), bold(m)_v^((k)))
$

After $K$ layers, each node captures structural context from entities up to $K$ hops away, helping uncover indirect laundering chains. However, when the target is an entire group of accounts rather than a single node, standard node-level pooling often fails. For instance, on *Elliptic2*—a large Bitcoin subgraph benchmark derived from entity-clustered blockchain transactions to detect suspicious money laundering paths @bellei_shape_2024—simply averaging node embeddings yielded near-random classification, whereas explicitly labeling candidate subgraph membership enabled effective structural detection.

#figure(
  block(
    width: 100%,
    fill: rgb("#f2f6fa"),
    stroke: 0.6pt + rgb("#9eb5c8"),
    radius: 4pt,
    inset: 8pt,
  )[
    #set text(size: 8pt)
    #grid(
      columns: (1fr, auto, 1fr, auto, 1fr, auto, 1fr),
      align: center + horizon,
      column-gutter: 4pt,
      [*Raw\ transactions*], $arrow.r$,
      [*Financial\ graph*], $arrow.r$,
      [*Message\ passing*], $arrow.r$,
      [*Fraud\ risk score*],
    )
  ],
  caption: [From raw transactions to a graph-based fraud risk score.],
) <fig:mpnn_pipeline>


== GNN Architectures for Financial Fraud Detection

Motie and Raahemi @motie_financial_2024 organize GNN models for financial fraud detection into four architectural families based on how they aggregate neighborhood information (@fig:taxonomy), building upon three foundational backbones whose core mechanisms, strengths, and trade-offs are summarized in @tab:gnn_backbones:

- *Convolutional models:* Graph Convolutional Networks (GCNs) aggregate neighbor features using degree-normalized weights, offering a simple baseline for static graphs but assuming all target nodes are seen during training (transductive setup). To handle dynamic banking graphs where new accounts appear continuously, *GraphSAGE* (Sample and Aggregate) @hamilton_inductive_2017 was introduced as an inductive framework: instead of computing full-graph convolutions, it samples a fixed-size neighborhood around a target node and applies learned aggregators (such as mean, LSTM, or pooling) to combine neighbor features with the node's own state. This enables real-time scoring of previously unseen accounts, though uniform neighbor sampling can occasionally miss rare fraudulent links.
- *Attention-based models:* Graph Attention Networks (GATs) learn adaptive weights $alpha_(u v)$ for each neighbor $u$, allowing the model to prioritize suspicious connections over benign ones, at the cost of higher memory and latency on dense graphs.
- *Meta-path-based models:* Designed for heterogeneous graphs, these models aggregate features along predefined semantic sequences of node and edge types (e.g., an account–device–account path linking accounts that share hardware).
- *Transformer-based models:* These architectures apply self-attention across broader graph neighborhoods or global entity pairs to capture long-range dependencies beyond immediate neighbors.

#figure(
  image("figures/taxonomy_gnn.jpg", width: 100%),
  placement: top,
  scope: "parent",
  caption: [Taxonomy of GNN models for financial fraud detection. Adapted from Motie and Raahemi @motie_financial_2024 and extended with the models of the studies in Section V.],
) <fig:taxonomy>

#figure(
  table(
    columns: (auto, 1fr, 1fr, 1fr),
    align: left,
    inset: 3pt,
    stroke: 0.4pt + rgb("#ccd6df"),
    table.header(
      [*Model*], [*Core idea*], [*Advantage*], [*Limitation*],
    ),
    [*GCN*],
    [Degree-normalized aggregation of neighbor features.],
    [Simple baseline for static transaction graphs.],
    [The original transductive setup assumes that target nodes are already present in the training graph.],
    [*GraphSAGE*],
    [Samples neighbors and combines their features with those of the target node.],
    [Can score unseen accounts using their features and connections.],
    [Sampling can miss rare but informative connections.],
    [*GAT*],
    [Learns attention weights for neighboring nodes.],
    [Can give more weight to informative connections.],
    [Attention over many edges can increase memory use and latency.],
  ),
  caption: [Comparison of three foundational GNN architectures.],
) <tab:gnn_backbones>

We extend this taxonomy with the recent models reviewed in Section V. Within the convolutional family, ATGNN-SP uses a simplified two-hop graph convolution @yue_adaptive_2026, while three studies build on GraphSAGE @silva_efficient_2026 @sumsuzzaman_graph_2026 @dintakurthy_multisource_2026. Furthermore, LAS-GNN @verlaan_-gnn_2025, MEGA-PNA @bilgi_mega_2026, and GLASS @bellei_shape_2024 form an enhanced *subgraph-aware message-passing* branch incorporating ego-IDs, multi-edge Principal Neighbourhood Aggregation (PNA), and subgraph membership labeling. Finally, C2GAT @chen_real-time_2026 and HTGNN @nguyen_real-time_2025 extend the attention family with temporal and transformer-style cross-entity attention. FraudGT @lin_fraudgt_2024 belongs to the transformer family: it applies graph attention to directed multigraphs, uses edge attributes both to gate messages and to bias attention scores, and reuses the multigraph enhancements of Multi-GNN (reverse message passing, port numbering, and ego-IDs).


== Training Paradigms and Label Availability

Because confirmed fraud cases are scarce and regulatory investigations take months, training strategies vary according to how many ground-truth labels are available (@tab:learning_paradigms). *Supervised learning* (e.g., PC-GNN @liu_pick_2021) trains directly on verified historical labels using class-weighted or focal losses to counteract severe class imbalance. When only a small fraction of accounts is labeled, *semi-supervised learning* (e.g., GTAN @xiang_semi-supervised_2023) propagates supervision signals across unlabeled neighbors via message passing. Where verified labels are absent, *unsupervised learning* relies on structural anomaly detection or subgraph mining @li_graph_2025, whereas *self-supervised learning* (e.g., Audit-HCL @jiao_dynamic_2026) generates internal training signals—such as contrastive alignment across different graph views—to learn anomaly-sensitive representations without manual annotations.

#figure(
  table(
    columns: (auto, 1fr, 1.2fr, 0.8fr),
    align: left,
    inset: 3pt,
    stroke: 0.4pt + rgb("#ccd6df"),
    table.header(
      [*Paradigm*], [*Label availability*], [*How it learns*], [*Example*],
    ),
    [*Supervised*],
    [Verified historical labels are available.],
    [Minimizes a classification loss on labeled examples.],
    [PC-GNN @liu_pick_2021],
    [*Semi-supervised*],
    [Only a subset of entities or transactions is labeled.],
    [Uses labeled examples for training and draws on the surrounding graph.],
    [GTAN @xiang_semi-supervised_2023],
    [*Unsupervised*],
    [Confirmed fraud labels are unavailable.],
    [Searches for unusual patterns in the graph structure or attributes.],
    [Subgraph mining @li_graph_2025],
    [*Self-supervised*],
    [Training signals are derived from the graph.],
    [Learns from a task such as aligning two views of the same subgraph.],
    [Audit-HCL @jiao_dynamic_2026],
  ),
  caption: [Comparison of training paradigms by label availability.],
) <tab:learning_paradigms>


== Technical Foundations and Challenges of GNNs

Standard message passing suffers from fundamental theoretical expressivity limits: certain subgraph structures—such as directed cycles or multi-step laundering motifs—cannot be distinguished by standard neighborhood aggregation alone @velickovic_message_2022. Simple structural augmentations, including port numbering, ego-node identifiers, and reverse message passing, enable GNNs to provably detect directed laundering subgraphs @egressy_provably_2024 and motivate models that classify entire subgraphs directly @bellei_shape_2024 @liu_graph_2023.

In addition to structural expressivity, financial deployment requires addressing five interrelated technical challenges, summarized alongside their remedies in @tab:tech_challenges: (1) *rich graph schemas*, handled via heterogeneous edge-type aggregation @johannessen_finding_2023 and multigraph aggregators that preserve repeated transfers between the same pair of accounts @bilgi_mega_2026; (2) *temporal dynamics*, addressed via snapshot sequences, temporal attention, recurrent units, and strict chronological splitting to prevent data leakage @cheng_graph_2022 @kulkarni_dynberg_2025 @lu_bright_2022 @yue_adaptive_2026; (3) *over-smoothing*, where deep message passing blurs suspicious nodes with benign neighbors, mitigated by high-order unmixed representations @zou_effective_2024; (4) *adversarial camouflage*, countered through similarity-aware neighbor filtering and spectral band-pass filters @dou_enhancing_2020 @tang_rethinking_nodate; and (5) *extreme class imbalance*, addressed using imbalance-aware sampling, focal losses, and ranking metrics such as F1-score, Average Precision (AP), or PR-AUC rather than accuracy @liu_pick_2021 @sha_detecting_2025 @saito_precision-recall_2015 @chen_finfraudbench_2026.

#figure(
  caption: [Technical challenges of GNNs for fraud detection and representative remedies.],
  placement: none,
  table(
    columns: (0.8fr, 1fr, 1fr, auto),
    align: left,
    inset: (x: 4pt, y: 4pt),
    stroke: (x, y) => if y <= 1 { (top: 0.5pt) },
    table.header[Challenge][Why It Matters in Fraud][Representative Remedy][Examples],
    [*Limited expressivity*], [Laundering patterns are directed subgraphs], [Port numbers, ego IDs, reverse messages], [@egressy_provably_2024 @velickovic_message_2022],
    [*Rich graph types*], [Many entity types and repeated transfers], [Heterogeneous and multigraph aggregation], [@johannessen_finding_2023 @bilgi_mega_2026],
    [*Time dynamics*], [Behavior and tactics change], [Snapshots, temporal attention, recurrent units], [@cheng_graph_2022 @kulkarni_dynberg_2025],
    [*Over-smoothing*], [Fraudsters blend with normal neighbors], [High-order pure representations], [@zou_effective_2024],
    [*Camouflage*], [Fraudsters imitate normal users], [Careful neighbor selection, spectral filters], [@dou_enhancing_2020 @tang_rethinking_nodate],
    [*Class imbalance*], [Fraud is extremely rare], [Imbalance-aware sampling and losses], [@liu_pick_2021 @sha_detecting_2025],
  ),
) <tab:tech_challenges>


== Existing Review Papers and Limits

Three recent surveys synthesize the pre-2024 GNN fraud detection landscape from complementary angles: Motie and Raahemi @motie_financial_2024 provide a systematic review up to 2023, Cheng et al. @cheng_graph_2025 offer a broad architectural survey, and Deprez et al. @deprez_advances_2025 examine continual learning for anti-money laundering. We compare their findings across six analytical dimensions in @tab:convergences:
1. *Node-level dominance:* The granularity at which predictions are made (individual nodes or edges versus entire communities or subgraphs).
2. *Temporal evolution:* Whether models treat transaction networks as static snapshots or evolving dynamic streams.
3. *Heterogeneous graphs:* The extent to which models distinguish multiple entity and relation types rather than treating all nodes homogeneously.
4. *Label scarcity and imbalance:* Strategies used to learn under extreme rarity of confirmed fraud labels.
5. *Dominant backbones:* The foundational GNN architectures most frequently evaluated.
6. *Reference datasets:* The standard benchmarks used across reviewed works.

#figure(
  caption: [Recurring themes across existing reviews],
  placement: top,
  scope: "parent",
  table(
    columns: (auto, 1fr, 1fr, 1fr),
    align: left,
    inset: (x: 6pt, y: 4pt),
    stroke: (x, y) => if y <= 1 { (top: 0.5pt) },

    table.header[Theme][Motie & Raahemi @motie_financial_2024][Cheng et al. @cheng_graph_2025][Deprez et al. @deprez_advances_2025],
    [Node-level dominance], [Nearly all node-level; edge-level under 10%; no graph- or community-level work], [Nearly all surveyed methods are node-level], [Node (Elliptic) and edge (IBM AML) classification; no subgraph-level detection],
    [Temporal evolution], [Gap: dynamic and online graphs (50% of studies use static graphs)], [Temporal GNNs (e.g., STAGN, STGN)], [Core topic: continual learning against catastrophic forgetting],
    [Heterogeneous graphs], [Under-studied (about 30% of studies)], [Dedicated HGNN family (meta-paths, attention)], [Homogeneous graphs only],
    [Label scarcity and imbalance], [Calls for unsupervised and semi-supervised methods], [Resampling, cost-sensitive learning, augmentation, pre-training], [0.1% laundering (IBM AML); joint training collapses to the majority class],
    [Dominant backbones], [GCN, GraphSAGE, GAT], [GCN, GAT], [GCN (only backbone tested)],
    [Reference dataset], [Elliptic], [Elliptic], [Elliptic, IBM AML],
  )
) <tab:convergences>

All three reviews converge on a major blind spot: collective fraud detection (groups, communities, subgraphs) remains largely absent. Existing GNN detectors overwhelmingly frame financial crime as single-node or single-edge classification. Even when Deprez et al. @deprez_advances_2025 evaluate money laundering typologies using the *IBM AML* dataset @altman_realistic_2023—an agent-based synthetic banking simulator widely used in AML research because real bank transfers are confidential, which injects eight canonical laundering patterns such as *fan-in* (many accounts sending funds to one collector), *fan-out* (one source distributing funds to many accounts), *bipartite* (transfers between two disjoint account groups), *stack* (sequential multi-layer chains), *cycle* (circular flows returning to the origin), *scatter-gather* (dispersing and re-collecting funds), *gather-scatter*, and *random* paths—each transaction is still scored individually rather than outputting the complete laundering ring as a unified subgraph object. Subgraph-level classification has only recently emerged, notably with GLASS on Elliptic2 @bellei_shape_2024 (@sec:structures).


= Methodology <sec:method>

To capture advances made since the cut-off dates of existing reviews @motie_financial_2024 @cheng_graph_2025 @deprez_advances_2025, we conducted a targeted literature search focusing on primary studies published from 2024 onward. Using the AI-assisted academic search tools detailed in the Appendix (@tab:ai_use), we queried combinations of `"graph neural network"` with `"fraud"`, `"money laundering"`, and `"structuring"`. The search relied only on these AI-assisted tools; no bibliographic database (e.g., Scopus or Google Scholar) was queried directly. The last search was run on October 26. It returned about 34 candidate papers, 24 of which were assessed against the inclusion criteria below.

We applied four explicit inclusion criteria. A study was retained if it:
1. proposes or evaluates a GNN architecture;
2. addresses financial fraud or money laundering in transaction networks;
3. was published in 2024 or later; and
4. reports quantitative results on a named dataset against at least one baseline model.

This screening yielded 9 primary studies published between 2024 and 2026; one additional candidate paper was excluded because its datasets were unnamed and its baselines could not be reproduced. After peer review, we added a tenth study, FraudGT @lin_fraudgt_2024, which meets all four criteria and is cited by an included study @bilgi_mega_2026 but was missed by our search. Two other works suggested by reviewers were excluded: the Graph Feature Preprocessor @blanusa_graph_2024, which feeds graph-pattern features to gradient-boosted trees (criterion 1), and Heijmans et al. @heijmans_towards_2026, an arXiv preprint on adversarial attacks rather than detection.

This review has methodological limitations. Because it is a targeted narrative synthesis rather than an exhaustive systematic review, our corpus of 10 recent papers may not cover every concurrent preprint. Primary papers were analyzed through their abstracts, methodology sections, figures, and result tables, and the evaluation sections of all 10 studies were re-read in full for the comparison with tabular models (@sec:tabular). All AI-assisted summaries and extracted metrics were manually verified by the authors against the original publications. Because AI search tools are not deterministic, the same queries may not return the same candidates, which limits the reproducibility of the search. Finally, studies were not formally quality-assessed; @tab:protocols reports the publication venue of each study.


= Datasets <sec:datasets>

Public datasets for graph-based fraud detection differ in their domain, in the level at which labels are given (node, edge, or subgraph), and in whether the data are real or simulated. @tab:datasets summarizes the 11 datasets used across the studies reviewed in this paper.

#figure(
  caption: [Public datasets used for graph-based financial fraud detection. "Reviewed studies" lists the studies of our corpus that use each dataset ("—": none). The private data of Chen and Yang and the synthetic graphs of Verlaan et al. are not public and are not listed.],
  placement: top,
  scope: "parent",
  {
  set par(justify: false)
  set text(size: 8.5pt)
  table(
    columns: (auto, auto, auto, auto, auto, auto, 3.4cm),
    align: left,
    inset: (x: 5pt, y: 4pt),
    stroke: (x, y) => if y <= 1 { (top: 0.5pt) },
    table.header[Dataset][Domain][Nodes / Edges][Label level][Positives][Data][Reviewed studies],
    [*Elliptic* @weber_anti-money_2019], [Bitcoin], [204K / 234K], [Node (transaction)], [2% illicit], [Real], [@yue_adaptive_2026],
    [*Elliptic2* @bellei_shape_2024], [Bitcoin], [49.3M / 196.2M], [Subgraph], [2.3% of 122K subgraphs], [Real, heuristic labels], [@bellei_shape_2024],
    [*ETH phishing* @wu_who_2022], [Ethereum], [3.0M / 13.6M], [Node (address)], [1,165 addresses], [Real], [@bilgi_mega_2026],
    [*IBM AML* @altman_realistic_2023], [Bank transfers], [0.5–2.1M / 5–180M], [Edge + 8 patterns], [0.05–0.12%], [Synthetic], [@lin_fraudgt_2024 @bilgi_mega_2026 @sumsuzzaman_graph_2026],
    [*AMLSim* @suzumura_amlsim_2021], [Bank transfers], [Configurable], [Edge + patterns], [Configurable], [Synthetic], [@silva_efficient_2026],
    [*T-Finance* @tang_rethinking_nodate], [Transactions], [39K / 21.2M], [Node (account)], [4.58%], [Real], [—],
    [*DGraph* @huang_dgraph_2022], [Consumer loans], [3.7M / 4.3M], [Node (user)], [1.3% of labeled users], [Real], [—],
    [*FinFraudBench* @chen_finfraudbench_2026], [Card / bank payments], [up to 9.0M / 89.2M], [Node (transaction)], [0.15–0.52%], [Kaggle tables], [—],
    [*IEEE-CIS* @ieee-cis_fraud_2019], [E-commerce], [Tabular (590K tx)], [Transaction], [3.5%], [Real], [@nguyen_real-time_2025],
    [*PaySim* @lopez-rojas_paysim_2016], [Mobile money], [Tabular (6.4M tx)], [Transaction], [0.13%], [Synthetic], [@nguyen_real-time_2025],
    [*BankSim* @lopez-rojas_banksim_2014], [Card payments], [Tabular (595K tx)], [Transaction], [1.2%], [Synthetic], [@dintakurthy_multisource_2026],
  )
  },
) <tab:datasets>

*Cryptocurrency datasets.* Because blockchain data are public, cryptocurrencies provide most of the real labeled transaction graphs. The *Elliptic* dataset @weber_anti-money_2019 is a Bitcoin graph of 203,769 transactions (nodes) linked by 234,355 directed payment flows (edges), with 166 node features and 49 time steps (2% illicit, 21% licit, remainder unknown). It is the most common benchmark in the GNN fraud literature @motie_financial_2024, but only supports node-level classification. *Elliptic2* @bellei_shape_2024 @elliptic_elliptic2_2024 extends this to subgraph classification: each node is a cluster of Bitcoin addresses controlled by the same entity, and edges represent transfers (49.3M nodes, 196.2M edges). Among 121,810 labeled subgraphs, 2,763 (2.3%) are flagged as suspicious via a path heuristic (at most six hops) linking illicit to licit clusters. On Ethereum, the *ETH phishing* network collected by Wu et al. @wu_who_2022 contains 2,973,489 addresses and 13,551,303 transactions, with 1,165 confirmed phishing addresses, serving as a key testbed for multigraph GNNs @egressy_provably_2024 @bilgi_mega_2026.

*Synthetic AML datasets.* Because real bank transfers are confidential, pattern-level AML research relies on simulators. *AMLSim* @suzumura_amlsim_2021 is an open-source multi-agent simulator from IBM that injects known laundering patterns into synthetic bank graphs (e.g., 100K to 1M accounts @silva_efficient_2026). The *IBM AML* suite @altman_realistic_2023 provides a more realistic multi-agent simulation modeling individuals, companies, and banks across six datasets (Higher/Lower illicit rates in Small, Medium, and Large sizes, up to 2.1M accounts and 180M transactions). With laundering rates between 0.05% and 0.12% following the eight canonical topologies described in Section II, IBM AML is the reference benchmark for pattern-aware models @egressy_provably_2024 @bilgi_mega_2026, though synthetic generation rules may not fully reflect real banking noise.

*Real fraud graphs with node labels.* *T-Finance* @tang_rethinking_nodate links 39,357 anonymized accounts by 21.2M transaction edges (4.58% anomalous), while *DGraph* @huang_dgraph_2022 connects 3.7M users via 4.3M emergency-contact links on a consumer lending platform (1.3% fraud among labeled users). *FinFraudBench* @chen_finfraudbench_2026 constructs heterogeneous multi-entity graphs (six node types and fourteen edge types, up to 8.99M nodes and 89.23M edges) from public payment tables.

*Tabular datasets turned into graphs.* Several studies construct custom graphs from tabular logs by linking shared cards, devices, or addresses: *IEEE-CIS* @ieee-cis_fraud_2019 (590K real e-commerce transactions, 3.5% fraud), *PaySim* @lopez-rojas_paysim_2016 (6.4M synthetic mobile-money transactions, 0.13% fraud), and *BankSim* @lopez-rojas_banksim_2014 (595K synthetic card payments, 1.2% fraud).

Two general observations emerge: (1) no public dataset combines real bank transfers with group-level labels, and (2) all datasets exhibit severe class imbalance (0.05% to 4.6% positives).


= Results

In this section, we synthesize the empirical findings of the 10 primary studies published between 2024 and 2026. @tab:results summarizes the experimental settings, evaluation metrics, and quantitative performance reported by each study alongside its strongest competing baseline (including gradient-boosted decision tree models such as LightGBM, XGBoost, and Graph HGB). Because datasets, prediction tasks, and metrics vary across studies, performance values should be interpreted within each experimental benchmark rather than compared directly across rows. We group the studies into structure-aware models (@sec:structures), temporal models (@sec:temporal), and comparisons with tabular baselines (@sec:tabular), and for each group we state what is new and how strong the evidence is.

#figure(
  caption: [Empirical performance reported by recent studies (2024–2026). Values cannot be compared across rows because datasets, tasks, and metrics differ. "Best baseline" denotes the strongest competing model reported by each study (including gradient-boosted decision trees such as LightGBM, XGBoost, and Graph HGB); "private" denotes non-public industrial data.],
  placement: top,
  scope: "parent",
  {
  set par(justify: false)
  set text(size: 8.5pt)
  table(
    columns: (auto, auto, auto, auto, auto, auto),
    align: left,
    inset: (x: 5pt, y: 4pt),
    stroke: (x, y) => if y <= 1 { (top: 0.5pt) },
    table.header[Study][Dataset][Task][Metric][Proposed model][Best baseline],
    [Bellei et al. @bellei_shape_2024], [Elliptic2], [Subgraph classification], [PR-AUC / ROC-AUC], [GLASS 0.208 / 0.889], [GNN-Seg 0.026 / 0.537; Sub2Vec 0.022 / 0.496],
    [Verlaan et al. @verlaan_-gnn_2025], [Watts–Strogatz (synthetic)], [Temporal motif key nodes], [AP (GS / SG / C3)], [LAS-GNN 1.00 / 0.97 / 1.00], [GIN+Ego+HMP 0.86 / 0.86 / 0.86],
    [Verlaan et al. @verlaan_-gnn_2025], [Watts–Strogatz (synthetic, balanced)], [Temporal 6-cycle key nodes], [F1], [LAS-GNN 0.87], [GIN+Ego+HMP 0.49],
    [Lin et al. @lin_fraudgt_2024], [IBM AML Small-HI], [Edge classification], [Minority F1 (%)], [Multi-FraudGT 76.13], [Multi-PNA 68.19; XGBoost + GFP features (tree) 63.23],
    [Lin et al. @lin_fraudgt_2024], [IBM AML Large-LI], [Edge classification], [Minority F1 (%)], [Multi-FraudGT 37.43], [Multi-GIN+EU 25.35; XGBoost + GFP features (tree) 24.23],
    [Bilgi and Atasu @bilgi_mega_2026], [IBM AML Medium-HI], [Edge classification], [Minority F1 (%)], [MEGA-PNA 78.26], [Multi-PNA 76.12],
    [Bilgi and Atasu @bilgi_mega_2026], [IBM AML Large-LI], [Edge classification], [Minority F1 (%)], [MEGA-PNA 38.31], [Multi-FraudGT 35.49],
    [Bilgi and Atasu @bilgi_mega_2026], [ETH phishing], [Node classification], [Minority F1 (%)], [MEGA-PNA 64.84], [Multi-PNA 64.61; DIAM 64.43],
    [Silva and Lima de Castro @silva_efficient_2026], [AMLSim 100K accounts], [Edge ranking], [AP / Recall\@1%], [GraphSAGE 0.783 / 0.877], [LightGBM (tree) 0.967 / 0.990],
    [Silva and Lima de Castro @silva_efficient_2026], [AMLSim 1M accounts], [Edge ranking], [Recall\@1%], [GraphSAGE 0.870], [—],
    [Nguyen and Le @nguyen_real-time_2025], [IEEE-CIS], [Transaction classification], [AP / ROC-AUC], [HTGNN 0.641 / 0.940], [BRIGHT 0.371 / 0.863; LightGBM (tree) 0.361 / 0.851],
    [Nguyen and Le @nguyen_real-time_2025], [PaySim], [Transaction classification], [AP / ROC-AUC], [HTGNN 0.682 / 0.956], [BRIGHT 0.475 / 0.891],
    [Yue et al. @yue_adaptive_2026], [Elliptic (steps 35–49)], [Node classification], [AP / F1], [ATGNN-SP 0.262 / 0.265], [Graph HGB (tree) 0.262 / 0.271],
    [Chen and Yang @chen_real-time_2026], [Taobao (private)], [Transaction classification], [P\@20%R (%)], [C2GAT framework 86.2], [MLP + engineered features 68.5],
    [Chen and Yang @chen_real-time_2026], [Offline merchants (private)], [Transaction classification], [P\@20%R (%)], [C2GAT framework 56.5], [MLP + engineered features 47.2],
    [Dintakurthy @dintakurthy_multisource_2026], [BankSim (10K-row extract)], [Transaction classification], [PR-AUC], [GraphSAGE + XGBoost fusion 0.450 (GraphSAGE alone 0.075)], [XGBoost (tree) 0.425],
    [Sumsuzzaman et al. @sumsuzzaman_graph_2026], [IBM AML HI-Small], [Edge classification], [AUPRC], [Edge GraphSAGE 0.166], [MLP 0.210; XGBoost (tree) 0.172],
  )
  },
) <tab:results>

== From Node Scores to Fraud Structures <sec:structures>

One notable advance since earlier reviews is a stronger focus on subgraph structures for AML detection. Experiments on Elliptic2 demonstrate that a subgraph-aware model that explicitly labels candidate subgraph membership and aggregates surrounding context (GLASS) dramatically outperforms standard node-embedding pooling, increasing the Precision-Recall Area Under the Curve (PR-AUC)—a metric measuring the trade-off between precision and recall across classification thresholds, which is far more informative than ROC-AUC under severe class imbalance—from 0.026 to 0.208 @bellei_shape_2024. This evidence remains preliminary: it comes from a workshop paper with a random split, a single reported run, and heuristic labels.

At the local motif level, LAS-GNN extends ego-ID message passing to temporal motifs, accurately identifying key accounts in synthetic cycles and scatter-gather schemes @verlaan_-gnn_2025. Similarly, MEGA-PNA preserves repeated transfers between account pairs. Evaluated on all six IBM AML variants (Small, Medium, and Large, each with high (HI) and low (LI) illicit ratios), it obtains the best minority-class F1 on five of them, Multi-FraudGT @lin_fraudgt_2024 being slightly better on Small-HI @bilgi_mega_2026. LAS-GNN is tested only on synthetic Watts–Strogatz graphs, while MEGA-PNA and FraudGT report means over at least five seeds, but on IBM AML, whose labels follow the patterns these models encode (@sec:tabular). In absolute terms, however, detection performance remains modest on large, highly imbalanced benchmarks—such as a PR-AUC of 0.208 for GLASS on Elliptic2 @bellei_shape_2024 and minority-class F1 scores below 39% for both MEGA-PNA and Multi-FraudGT on IBM AML Large-LI @bilgi_mega_2026 @lin_fraudgt_2024—underscoring the difficulty of separating rare illicit activity from massive background traffic. Nevertheless, on bank-transfer graphs, these models still output individual node or edge scores; complete laundering rings must be reconstructed post hoc, where cluster purity degrades rapidly as graph size increases @silva_efficient_2026.

== Temporal and Dynamic Models <sec:temporal>

Three studies model how the transaction graph evolves over time. C2GAT applies continuous-time graph attention to streaming transaction graphs, with dedicated subgraph modules for multi-role interaction paths @chen_real-time_2026; HTGNN builds a heterogeneous temporal graph combining spatial, temporal, and semantic information @nguyen_real-time_2025; and ATGNN-SP updates a plastic copy of its classifier only when drift is detected, while a frozen stable branch limits forgetting @yue_adaptive_2026. The evidence is weaker than the reported gains suggest. C2GAT is evaluated only on private industrial data, against an MLP on engineered features, without any tree-based baseline or reported repeated runs. The large gain of HTGNN over LightGBM rests on unequal inputs (@sec:tabular). ATGNN-SP is the most carefully evaluated (strict chronological split, three seeds), but its drift updates improve AP by only 5% relative to a static model, and a tree model matches it.

== Comparison with Tabular Models <sec:tabular>

@tab:protocols details the evaluation protocol of each study. Six studies compare a GNN with gradient-boosted decision trees (LightGBM, XGBoost, or Histogram-based Gradient Boosting, HGB) under a chronological split, with at least one tree model receiving the same information as the GNN @lin_fraudgt_2024 @bilgi_mega_2026 @silva_efficient_2026 @yue_adaptive_2026 @dintakurthy_multisource_2026 @sumsuzzaman_graph_2026. In four of them, a standalone GNN does not obtain a clearly better score (@tab:results). On AMLSim 100K, LightGBM reaches 0.967 AP versus 0.783 for GraphSAGE @silva_efficient_2026. On Elliptic, Graph HGB and ATGNN-SP obtain the same AP (0.262), and the tree model has a slightly higher F1 (0.271 vs. 0.265), a difference smaller than the standard deviation of ATGNN-SP over three seeds (±0.009) @yue_adaptive_2026. On IBM AML HI-Small, XGBoost reaches 0.172 AUPRC versus 0.166 for the edge GraphSAGE, both behind an MLP (0.210) @sumsuzzaman_graph_2026. On BankSim, standalone GraphSAGE scores 0.075 PR-AUC against 0.425 for XGBoost @dintakurthy_multisource_2026. In this last study, fusing GraphSAGE scores with a tree model raises PR-AUC to 0.450, but the test set contains only 16 frauds and the fused model detects 8 of them versus 7 for XGBoost alone, so the gain rests on a single additional detection. Few studies describe how their tree baselines were tuned; GFP, whose scores FraudGT and MEGA reuse, is the only one to detail its tuning procedure @blanusa_graph_2024.

On IBM AML, the picture is different. Multigraph GNNs, which add port numbering, ego-IDs, and reverse message passing to standard GNNs, were already reported to closely match or outperform tree-based baselines @egressy_provably_2024. FraudGT and MEGA-PNA both beat LightGBM and XGBoost fed with graph-pattern features (fan-in, fan-out, scatter-gather, and cycles) from the Graph Feature Preprocessor (GFP) @blanusa_graph_2024 on all six variants, e.g., 76.13 and 74.01 vs. 63.23 minority F1 on Small-HI @lin_fraudgt_2024 @bilgi_mega_2026. On the same benchmark, a standard edge GraphSAGE does not beat XGBoost @sumsuzzaman_graph_2026, which suggests that the gain comes from the multigraph adaptations rather than from message passing itself. Two caveats apply: the tree scores are taken from the GFP paper, whose temporal split differs from the GNNs' split on the Small and Medium variants, and IBM AML labels are generated from the same patterns that these models are designed to capture @altman_realistic_2023, so the result remains to be confirmed on real transactions.

HTGNN reports a large GNN gain, but under unequal conditions. On IEEE-CIS, it reaches 0.641 AP versus 0.361 for LightGBM @nguyen_real-time_2025. However, LightGBM receives only per-transaction features, whereas HTGNN also receives entity features such as each user's number of recorded frauds, a label-derived history that the tree model does not see.

#figure(
  caption: [Publication venue and evaluation protocol of the reviewed studies. Venue: W = workshop, C = peer-reviewed conference, J = journal; "Same inputs" indicates whether a tabular baseline receives the same information as the GNN; "SD": standard deviation; "n.r.": not reported.],
  placement: auto,
  table(
    columns: (auto, auto, 1.2fr, 1fr, auto, 1fr),
    align: left,
    inset: 3pt,
    stroke: 0.4pt + rgb("#ccd6df"),
    table.header(
      [*Study*], [*Venue*], [*Split*], [*Tabular baseline*], [*Same\ inputs*], [*Seeds / variance*],
    ),
    [@bellei_shape_2024], [W], [Random 80/10/10], [None], [—], [n.r.],
    [@verlaan_-gnn_2025], [C], [Separate synthetic graphs], [None], [—], [5 graphs; SD $<=$ 0.03],
    [@lin_fraudgt_2024], [C], [Temporal $approx$ 60/20/20], [LightGBM, XGBoost (with GFP features; scores from GFP), MLP], [Yes], [5 seeds; mean ± SD],
    [@bilgi_mega_2026], [J], [Temporal (IBM AML); temporal 65/15/20 (ETH)], [LightGBM, XGBoost (with GFP features; scores from GFP)], [Yes], [$>=$ 5 seeds; mean ± SD],
    [@silva_efficient_2026], [C], [Out-of-time 60/20/20], [XGBoost, LightGBM, MLP], [Yes], [Several seeds; no SD],
    [@nguyen_real-time_2025], [C], [Daily sliding time windows], [LightGBM], [No], [Mean ± SD; runs n.r.],
    [@yue_adaptive_2026], [C], [Time steps 1–29 / 30–34 / 35–49], [LR, RF, HGB, Graph HGB], [Yes], [3 seeds; mean ± SD],
    [@chen_real-time_2026], [J], [Months 1–3 / 4–5 or 4–6], [None (MLP only)], [—], [n.r.],
    [@dintakurthy_multisource_2026], [J], [Chronological by simulation step], [LR, XGBoost], [Yes], [3 GraphSAGE seeds averaged; no SD],
    [@sumsuzzaman_graph_2026], [J], [Temporal 70/15/15], [LR, RF, XGBoost, MLP], [Yes], [3 seeds; mean only],
  ),
) <tab:protocols>


= Discussion

Among the 10 studies, only two share the same dataset, task, and evaluation metric: edge classification on IBM AML, measured by minority-class F1 @lin_fraudgt_2024 @bilgi_mega_2026 (@tab:results). This lack of standardization prevents direct cross-study ranking and highlights a major gap in current evaluation protocols (RQ2).

Encouragingly, evaluation practices for imbalanced data have matured: recent studies abandon misleading accuracy metrics in favor of PR-AUC (also denoted AUPRC), minority-class F1, and top-$k$ alert precision/recall. Furthermore, two structural gaps identified in earlier reviews have been partially addressed: *heterogeneous graphs* (networks integrating multiple distinct entity and relation types, such as accounts, devices, and merchants) and *subgraph-level detection* (evaluating or classifying connected groups of nodes and edges as collective structures rather than scoring isolated entities). However, all subgraph-level progress to date relies exclusively on cryptocurrency heuristics or synthetic simulators.

The clearest methodological progress concerns temporal modeling: whereas half of pre-2023 studies relied on static graphs @motie_financial_2024, recent architectures incorporate transaction ordering @verlaan_-gnn_2025, encode continuous timestamps into attention or recurrent layers @chen_real-time_2026 @nguyen_real-time_2025, or perform online updates @yue_adaptive_2026 alongside strict chronological splits.

Finally, while earlier surveys suggested that GNNs broadly outperform traditional machine learning @cheng_graph_2025, our synthesis shows that under fair chronological splits, standard GNNs rarely beat gradient-boosted trees @silva_efficient_2026 @yue_adaptive_2026 @dintakurthy_multisource_2026 @sumsuzzaman_graph_2026. The exceptions, FraudGT and MEGA-PNA on IBM AML, are multigraph models evaluated on synthetic data whose labels follow the patterns they encode @lin_fraudgt_2024 @bilgi_mega_2026. This suggests a hypothesis, still to be tested on real data: graphs are most useful when fraud is defined by multi-hop topology. Fusing graph scores with tabular models is promising, but its only test in our corpus gains one detected fraud on a 16-fraud test set @dintakurthy_multisource_2026 and needs confirmation at scale. Moreover, the empirical evidence on tree parity rests on a small subset of studies published across heterogeneous venues (including workshops and general-interest journals, @tab:protocols), warranting cautious generalization until larger-scale benchmarks become available.


== Limits of Current GNNs and Future Directions (RQ3) <sec:challenges>

Our synthesis points to four limits of current GNN fraud detectors, each suggesting a direction for future work.

*Groups are not a learning target.* Except for GLASS on Elliptic2 @bellei_shape_2024, all reviewed models score individual nodes or edges, and fraud rings are rebuilt afterwards by linking high-risk transactions. These rebuilt cases quickly fill with legitimate activity: on AMLSim 100K, the share of illicit transactions in the induced cases falls from 7.6% when the top 1% of alerts is inspected to 0.4% at 10% @silva_efficient_2026. Since averaging node embeddings fails on Elliptic2 while marking subgraph membership succeeds @bellei_shape_2024, models that take candidate subgraphs as input and score them as a whole @liu_graph_2023 are a natural next step for detecting rings and layering chains.

*Labels are synthetic, heuristic, or delayed.* Pattern-aware models are mostly evaluated on IBM AML, whose labels are generated by the same laundering patterns these architectures are designed to detect @altman_realistic_2023 @bilgi_mega_2026, and the only real subgraph benchmark relies on a path heuristic @bellei_shape_2024. In practice, confirmed labels arrive late: 14–30 days on the industrial data of Chen and Yang @chen_real-time_2026, and often months for AML investigations @deprez_advances_2025. All ten reviewed studies are supervised, so label-free collective detection remains virtually unexplored despite earlier calls by Motie and Raahemi @motie_financial_2024. Self-supervised approaches that do not need fraud labels, such as contrastive learning on dynamic heterogeneous graphs (Audit-HCL @jiao_dynamic_2026, outside our corpus), are a promising direction.

*No real banking benchmark.* As shown in @sec:datasets, no public benchmark combines real bank transfers with group-level labels. Because of banking secrecy and data protection regulations, realistic multi-agent simulators @altman_realistic_2023 and federated, privacy-preserving cross-institution learning are the most viable paths forward. A shared benchmark should also come with a common protocol: chronological split, a gradient-boosting baseline trained on the same features, PR-AUC, and results over several seeds, with robustness and calibration checks.

*The graph alone adds little over strong tabular models.* Under chronological splits, standard GNNs rarely beat gradient-boosted trees, and multigraph GNNs have only beaten them on synthetic IBM AML data (@sec:tabular). GNNs are therefore more likely to help as a complement than as a replacement: graph scores fused with a tree model @dintakurthy_multisource_2026, or structure-aware models for tasks where fraud is defined by topology @bilgi_mega_2026 @verlaan_-gnn_2025, a hypothesis that real-data benchmarks should test. Concept drift adds a further constraint: drift-triggered updates improve AP by only 5% relative on Elliptic @yue_adaptive_2026, and continual graph learning for AML remains an open problem @deprez_advances_2025. Finally, although low-latency scoring is frequently cited as an operational requirement in production banking, almost none of the reviewed studies systematically benchmark inference latency or memory overhead between neighborhood-sampling GNNs and fast tabular tree models.

= Conclusion

This review addressed three research questions on GNN architectures for financial fraud detection. First (RQ1), we extended an existing GNN taxonomy with recent subgraph-aware, temporal attention, and graph transformer models and reviewed 11 benchmark datasets, highlighting the absence of public real-world banking graphs with group-level labels. Second (RQ2), our synthesis of 10 recent studies reveals a lack of standardized evaluation protocols across papers and shows that gradient-boosted trees remain highly competitive with standard GNNs under chronological splits; multigraph GNNs beat them only on synthetic IBM AML data. Our evidence suggests, but does not yet show, that graphs add most value on structural subgraph tasks, while hybrid graph–tabular fusion is a promising direction that still lacks large-scale evidence. Third (RQ3), current GNNs are limited by node- and edge-level outputs, synthetic or delayed labels, the absence of real banking benchmarks, and a small added value over tree models. Subgraph-level learning, self-supervised collective detection, privacy-preserving benchmarks with a common evaluation protocol, and hybrid graph–tabular models are the most promising directions.


#pagebreak()
= Appendix: Use of Generative AI Tools <sec:ai_use>

In accordance with academic transparency guidelines, @tab:ai_use discloses the use of generative AI tools during the preparation of this review. These tools assisted with literature discovery, preliminary summarization, and proofreading, while all inclusion decisions, technical analyses, and numerical verifications against original publications were performed independently by the authors.

#figure(
  caption: [Use of generative AI tools during the preparation of this review.],
  placement: none,
  {
  set par(justify: false)
  table(
    columns: (1fr, 0.9fr, 1.4fr),
    align: left,
    inset: (x: 5pt, y: 4pt),
    stroke: (x, y) => if y <= 1 { (top: 0.5pt) },
    table.header[Task][AI Tool(s)][Role of the Authors],
    [*Search and validation of sources*], [NotebookLM (Google), Perplexity], [Final inclusion decisions; each source checked in its original publication],
    [*Synthesis and summary of sources*], [NotebookLM, Perplexity, Claude (Anthropic)], [Authors also read and summarized the papers themselves, then compared their own understanding with the different AI syntheses],
    [*Retrieval of key facts and figures*], [Claude], [Figures checked against the cited paper],
    [*Text editing and proofreading*], [Claude], [Arguments written by the authors; edits reviewed before acceptance],
  )
  },
) <tab:ai_use>
