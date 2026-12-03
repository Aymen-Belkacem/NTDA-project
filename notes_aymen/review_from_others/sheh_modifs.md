Comment 1: The title is too long and give too many details. “GNNs architectures applied to fraud detection: A Review” could be an alternative.
Response: Agreed. We shortened the title to: "GNN Architectures Applied to Financial Fraud Detection: A State-of-the-Art Review".
Comment 2: In the abstract, technical notions given without clear definitions (layering chains, cycles, collusion rings, subgraph-aware message passing models, multi-node rings, post hoc, chronological splits).
Response: We revised the Abstract to define each technical term inline upon first mention (e.g., layering chains, cycles, post hoc scoring, and chronological splits).
Comment 3: In the introduction (section I), technical notions without definitions (tabular models, multi-hop dependencies, fraud rings, post-hoc group, gradient-boosted trees, temporal graph attention).
Response: We updated Section I to define all these concepts inline when introduced (tabular models, gradient-boosted trees, multi-hop dependencies, fraud rings, post-hoc reconstruction, and temporal graph attention).
Comment 4: Introduction (section I) lack a clear and unique research question and a concise overview of the methodology of selection of the studies included.
Response: We added a paragraph in Section I summarizing our search strategy, timeframe (2024–2026), and inclusion criteria for the 9 selected studies. However, we respectfully retained our three explicit Research Questions (RQ1–RQ3) as they directly structure the paper's sections and guide the reader through taxonomy, results, and future directions.
Comment 5: In methodology (section II.A), good declaration of the use of AI, but should be an appendix after the conclusion.
Response: We moved the AI disclosure subsection and table to a dedicated "Appendix: Use of Generative AI Tools" after the Conclusion.
Comment 6: In section II.B.a, Elliptic2 benchmark given without clear definition of its origin, use and content.
Response: In Section II.B, we added a clear definition of Elliptic2 upon first mention, detailing its origin (entity-clustered Bitcoin transactions), content, and use for subgraph-level laundering detection.
Comment 7: In section II.B.b, GraphSAGE model given without clear definition of its origin, use and working.
Response: In Section II.C, we expanded the description of GraphSAGE (Hamilton et al., 2017) to explain its inductive origin, neighborhood sampling and aggregation mechanism, and use for scoring unseen accounts.
Comment 8: Most of the meaningful information allowing to understand the section associated are only given in the tables (Tables II, III, IV, V, VI).Response: We enriched the body text across Sections II.A–II.F so that each section explicitly explains the core 
concepts and takeaways presented in Tables IVI, making the prose self-contained.
Comment 9: In Table IV, themes given without clear definitions.
Response: In Section II.F, we added a numbered list right before the comparison table (now Table V) defining each of the six analytical themes.
Comment 10: In section II.C, technical notions given without definition (fan-in, fan-out, bipartite, etc.) and IBM AML dataset given without clear definition of its origin, use and interest.
Response: At the end of Section II.F, we explained the IBM AML simulator's origin, research purpose, and explicitly defined its eight laundering patterns (fan-in, fan-out, bipartite, stack, cycle, scatter-gather, gather-scatter, and random).
Comment 11: Section such as technical background (Section II.B.a, Graph representation and message passing) and technical foundation of GNN (Section II.D, Technical foundations of Graph Neural Networks) should have their own section (Background for instance) separated from the Methodology one (Section II) and should be placed before it.Response: We separated Background (Section II) from Methodology (Section III) and placed Background first.
Comment 12: The section II.E (Financial Fraud) should be presented before the technical notions and methodology, as its content is mandatory in order to understand the rest of the review.
Response: We moved Financial Fraud Scenarios to the very start of the Background (Section II.A), ahead of the technical formulations and methodology.
Comment 13: Table VIII gives no comprehensive or comparable information or notions.

Response: We respectfully retained this summary table (now Table VII in Section V) as it is essential to synthesize the 9 recent studies and answer RQ2. To address comparability, we clarified in both the text and caption that values are benchmark-specific and cannot be compared across rows due to differing protocols, while still highlighting within-study gains.
Comment 14: In section IV, the Table VIII is defined as “lists the main results”, where it shows performances.
Response: We updated Section V and the caption of Table VII to state that it "summarizes the empirical performance reported by each study".
Comment 15: In section IV.A, metric given without definition (PR-AUC).
Response: In Section V.A, we added a clear definition of PR-AUC (Precision-Recall Area Under the Curve) and explained its relevance for imbalanced datasets.
Comment 16: In section IV.B, the tree model is not mentioned in the Table VIII.
Response: We explicitly labeled the gradient-boosted tree baselines in the "Best baseline" column of Table VII (LightGBM (tree), Graph HGB (tree), and XGBoost (tree)) and referenced them in the caption and Section V.B.
Comment 17: In section V, the two gaps (heterogenous graphs, subgraph-level detection) haven’t been defined in the review and thus lack of definition.
Response: In Section VI (Discussion), we added concise inline definitions for both heterogeneous graphs and subgraph-level detection.
