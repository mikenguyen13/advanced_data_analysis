--[[
"Related in other books" (growth experiment E9; see research-methods-mcp/docs/BOOK-EXPERIMENTS.md):
for each chapter of this book, at most three chapters or sections of the author's other books
that a reader of that chapter would want next. Used by growth/book-extras.lua.

Matches were found with the Research Methods Library index (research-methods-mcp
data/index.json.gz: TF-IDF similarity between chapters) and checked by hand; only links to
the same method or question are kept, and chapters with no strong match are left out.
A Guide on Data Analysis and Marketing Research are linked on their canonical GitHub Pages
hosts.

Plain URLs on purpose: no UTM tags on links between the book sites, so a visit counts as a
referral from this host.
]]

local DA = "A Guide on Data Analysis"
local AIA = "AI in Action"
local CS = "Credit Scoring"
local MR = "Marketing Research"
local TFVN = "Applying Tidy Finance with Python to Vietnam"
local CV = "causalverse"

return {
  ["002-intro.qmd"] = {
    { title = "Prediction and Estimation", book = DA, url = "https://mikenguyen13.github.io/data_analysis/prediction-and-estimation.html" },
    { title = "The Bias-Variance Tradeoff", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/077-bias-variance-tradeoff.html" },
    { title = "Cross-Validation Techniques", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/079-cross-validation-techniques.html" },
  },
  ["003-overview.qmd"] = {
    { title = "Types of Learning", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/005-types-of-learning.html" },
  },
  ["005-spline.qmd"] = {
    { title = "Nonparametric Regression", book = DA, url = "https://mikenguyen13.github.io/data_analysis/sec-nonparametric-regression.html" },
    { title = "Polynomial and Basis-Function Regression", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/083-polynomial-regression.html" },
  },
  ["006-kernel.qmd"] = {
    { title = "Nonparametric Regression", book = DA, url = "https://mikenguyen13.github.io/data_analysis/sec-nonparametric-regression.html" },
    { title = "Instance-Based Learning", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/095-instance-based-learning.html" },
  },
  ["007-local.qmd"] = {
    { title = "Nonparametric Regression", book = DA, url = "https://mikenguyen13.github.io/data_analysis/sec-nonparametric-regression.html" },
  },
  ["009-gam.qmd"] = {
    { title = "Nonparametric Regression", book = DA, url = "https://mikenguyen13.github.io/data_analysis/sec-nonparametric-regression.html" },
    { title = "Generalized Linear Models", book = DA, url = "https://mikenguyen13.github.io/data_analysis/generalized-linear-models.html" },
    { title = "Generalized Linear Models", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/090-generalized-linear-models.html" },
  },
  ["010-gaussian-process-reg.qmd"] = {
    { title = "Gaussian Processes", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/115-gaussian-processes.html" },
    { title = "Bayesian Optimization", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/116-bayesian-optimization.html" },
  },
  ["012-regression-trees.qmd"] = {
    { title = "Decision Trees Fundamentals", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/096-decision-trees-fundamentals.html" },
    { title = "Regression Trees", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/099-regression-trees.html" },
    { title = "Decision Trees and Rule-Based Models", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/11-trees-rules.html" },
  },
  ["014-bagging.qmd"] = {
    { title = "Bagging: Bootstrap Aggregation", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/101-bagging-bootstrap-aggregation.html" },
    { title = "Ensemble Methods Principles", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/100-ensemble-methods-principles.html" },
    { title = "Ensembles: Bagging, Boosting, Stacking, and Gradient-Boosted Trees", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/12-ensembles.html" },
  },
  ["015-boosting.qmd"] = {
    { title = "Boosting Foundations", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/104-boosting-foundations.html" },
    { title = "AdaBoost: Reweighting, Exponential Loss, and the Mystery of Resistance to Overfitting", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/105-adaboost.html" },
    { title = "Ensembles: Bagging, Boosting, Stacking, and Gradient-Boosted Trees", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/12-ensembles.html" },
  },
  ["016-gradient-boosting.qmd"] = {
    { title = "Gradient Boosting", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/106-gradient-boosting.html" },
    { title = "XGBoost Theory and Practice", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/107-xgboost-theory-practice.html" },
    { title = "Ensembles: Bagging, Boosting, Stacking, and Gradient-Boosted Trees", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/12-ensembles.html" },
  },
  ["017-random-forest.qmd"] = {
    { title = "Random Forests", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/102-random-forests.html" },
    { title = "Random Forest Variants", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/103-random-forest-variants.html" },
    { title = "Ensembles: Bagging, Boosting, Stacking, and Gradient-Boosted Trees", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/12-ensembles.html" },
  },
  ["020-neural-networks.qmd"] = {
    { title = "Neural Networks and Deep Learning", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/14-neural-networks.html" },
    { title = "Implementing Backpropagation from Scratch", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/188-backpropagation-implementation.html" },
    { title = "Gradient Descent and Its Variants", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/040-optimization-gradient-descent-variants.html" },
  },
  ["021-AI.qmd"] = {
    { title = "Explainable AI (XAI) in Credit Scoring", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/21-xai.html" },
    { title = "SHAP in Practice: Explaining Credit Models", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/22-shap-practice.html" },
  },
  ["023-knn.qmd"] = {
    { title = "K-Nearest Neighbors", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/094-k-nearest-neighbors.html" },
    { title = "Instance-Based Learning", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/095-instance-based-learning.html" },
  },
  ["024-naive-bayes.qmd"] = {
    { title = "Naive Bayes Theory", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/091-naive-bayes-theory.html" },
    { title = "Naive Bayes Variants and Applications", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/092-naive-bayes-variants-applications.html" },
  },
  ["025-svm.qmd"] = {
    { title = "Linear Support Vector Machines", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/111-svm-linear.html" },
    { title = "Kernel SVMs and Kernel Methods", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/112-svm-kernel-methods.html" },
    { title = "Support Vector Machines", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/13-svm.html" },
  },
  ["026-discriminant-analysis.qmd"] = {
    { title = "Discriminant Analysis", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/093-discriminant-analysis.html" },
    { title = "Discriminant Analysis and the Altman Z-Score", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/06-discriminant-analysis.html" },
  },
  ["027-quantile-reg.qmd"] = {
    { title = "Quantile Regression and Distributional Methods", book = DA, url = "https://mikenguyen13.github.io/data_analysis/sec-quantile-distributional.html" },
  },
  ["029-intro-unsupervised.qmd"] = {
    { title = "The Philosophy of Unsupervised Learning", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/121-unsupervised-learning-philosophy.html" },
  },
  ["030-cluster.qmd"] = {
    { title = "Clustering Fundamentals", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/122-clustering-fundamentals.html" },
    { title = "K-Means Clustering", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/123-kmeans-clustering.html" },
    { title = "Agglomerative Hierarchical Clustering", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/125-hierarchical-clustering-agglomerative.html" },
  },
  ["030a-gmm-em.qmd"] = {
    { title = "Gaussian Mixture Models", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/129-gaussian-mixture-models.html" },
    { title = "The Expectation-Maximization Algorithm", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/130-expectation-maximization.html" },
  },
  ["030b-spectral-clustering.qmd"] = {
    { title = "Spectral Clustering", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/131-spectral-clustering.html" },
  },
  ["031-dimension-reduction.qmd"] = {
    { title = "Principal Component Analysis: Theory", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/135-pca-theory.html" },
    { title = "PCA in Practice", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/136-pca-practice.html" },
    { title = "Kernel PCA", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/137-kernel-pca.html" },
  },
  ["031a-ica.qmd"] = {
    { title = "Independent Component Analysis", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/138-independent-component-analysis.html" },
  },
  ["031b-nmf.qmd"] = {
    { title = "Non-Negative Matrix Factorization", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/139-non-negative-matrix-factorization.html" },
  },
  ["032-scaling.qmd"] = {
    { title = "Manifold Learning", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/143-manifold-learning.html" },
    { title = "t-SNE: Theory and Practice", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/140-tsne-theory-practice.html" },
    { title = "UMAP: Theory and Practice", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/141-umap-theory-practice.html" },
  },
  ["034-density-estimation.qmd"] = {
    { title = "The Philosophy of Unsupervised Learning: Density Estimation", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/121-unsupervised-learning-philosophy.html#density-estimation-modeling-the-whole-distribution" },
    { title = "Gaussian Mixture Models", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/129-gaussian-mixture-models.html" },
  },
  ["033a-association-rules.qmd"] = {
    { title = "Association Rules and Pattern Mining", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/150-association-rules-pattern-mining.html" },
  },
  ["033b-topic-models.qmd"] = {
    { title = "Text as Data", book = MR, url = "https://mikenguyen13.github.io/marketing_research/49-text-as-data.html" },
    { title = "Text as Data and NLP for Causal Inference", book = DA, url = "https://mikenguyen13.github.io/data_analysis/sec-nlp-causal.html" },
    { title = "Textual Analysis", book = TFVN, url = "https://mikenguyen13.github.io/tidy_finance_vn/70_textual.html" },
  },
  ["033-interpretable-machine-learning.qmd"] = {
    { title = "Explainable AI (XAI) in Credit Scoring", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/21-xai.html" },
    { title = "SHAP in Practice: Explaining Credit Models", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/22-shap-practice.html" },
    { title = "Explanation Quality, Counterfactual Alternatives, and Prototypes", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/22e-explanation-quality.html" },
  },
  ["035a-cnn.qmd"] = {
    { title = "Images as Data", book = MR, url = "https://mikenguyen13.github.io/marketing_research/34-image-processing.html" },
    { title = "Image and Visual Data in Finance", book = TFVN, url = "https://mikenguyen13.github.io/tidy_finance_vn/71_image.html" },
  },
  ["035b-rnn.qmd"] = {
    { title = "The Road to Transformers", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/266-road-to-transformers.html" },
    { title = "Vanishing and Exploding Gradients", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/206-vanishing-exploding-gradients.html" },
    { title = "Dynamic and Behavioral Scoring", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/32-dynamic-behavioral.html" },
  },
  ["036-transformers.qmd"] = {
    { title = "The Road to Transformers", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/266-road-to-transformers.html" },
    { title = "Efficient Attention: KV-Cache, GQA, and Flash Attention", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/705-efficient-attention-kv-cache.html" },
  },
  ["037-BERT.qmd"] = {
    { title = "Fine-Tuning BERT for Downstream Tasks", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/283-bert-finetuning.html" },
    { title = "Sentence Embeddings: From BERT Pooling to SBERT", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/328-sentence-embeddings-overview.html" },
    { title = "NLP and Text Data in Credit", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/25-nlp-text.html" },
  },
  ["038-llms.qmd"] = {
    { title = "Large Language Models for Credit Risk", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/26-llm-credit.html" },
    { title = "Preference Optimization: RLHF and DPO", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/708-preference-optimization-rlhf-dpo.html" },
    { title = "Parameter-Efficient Fine-Tuning: LoRA and QLoRA", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/703-parameter-efficient-finetuning-lora.html" },
  },
  ["039-autoencoders.qmd"] = {
    { title = "Autoencoders for Dimensionality Reduction", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/142-autoencoders-dimensionality-reduction.html" },
    { title = "Deep Anomaly Detection", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/149-deep-anomaly-detection.html" },
  },
  ["040-generative-models.qmd"] = {
    { title = "Synthetic Data Generation", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/072-synthetic-data-generation.html" },
  },
  ["041-graph-neural-networks.qmd"] = {
    { title = "Graph Neural Networks and Network Credit Risk", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/27-gnn-credit.html" },
    { title = "Networks and Graphs in Finance", book = TFVN, url = "https://mikenguyen13.github.io/tidy_finance_vn/73_networks_graphs.html" },
    { title = "Networks and Graph Data", book = MR, url = "https://mikenguyen13.github.io/marketing_research/54-network-graph.html" },
  },
  ["042-mixture-of-experts.qmd"] = {
    { title = "Mixture of Experts", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/704-mixture-of-experts.html" },
  },
  ["043b-double-descent.qmd"] = {
    { title = "Double Descent", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/double_descent.html" },
    { title = "The Bias-Variance Tradeoff", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/077-bias-variance-tradeoff.html" },
  },
  ["046-self-supervised-learning.qmd"] = {
    { title = "Loss Functions Beyond Cross-Entropy: Metric Learning with Contrastive and Triplet Losses", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/185-loss-functions-beyond-cross-entropy.html#metric-learning-with-contrastive-and-triplet-losses" },
    { title = "Multimodal Fusion and Foundation Models: Shared Representations and Contrastive Models", book = MR, url = "https://mikenguyen13.github.io/marketing_research/58-multimodal-fusion.html#sec-mmf-clip" },
  },
  ["049-few-shot-zero-shot.qmd"] = {
    { title = "GPT-3: Zero-Shot, One-Shot, and Few-Shot Prompting", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/289-gpt3-in-context-learning.html#zero-shot-one-shot-and-few-shot-prompting" },
  },
  ["051-transfer-multitask-learning.qmd"] = {
    { title = "Transfer Learning: Foundations and Strategies", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/781-transfer-learning-foundations.html" },
    { title = "Domain Adaptation: Bridging Source and Target", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/787-domain-adaptation-foundations.html" },
    { title = "Covariate Shift: Detection and Correction", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/784-covariate-shift.html" },
  },
  ["052-online-learning.qmd"] = {
    { title = "Concept Drift: Detection, Types, and Adaptation", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/786-concept-drift.html" },
    { title = "Stochastic Optimization Methods", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/043-optimization-stochastic-methods.html" },
  },
  ["053-federated-learning.qmd"] = {
    { title = "Differential Privacy", book = DA, url = "https://mikenguyen13.github.io/data_analysis/sec-differential-privacy.html" },
    { title = "Future Directions and Open Problems", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/33-future.html" },
  },
  ["054-ensemble-learning.qmd"] = {
    { title = "Ensemble Methods Principles", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/100-ensemble-methods-principles.html" },
    { title = "Stacking and Blending", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/110-stacking-blending.html" },
    { title = "Ensembles: Bagging, Boosting, Stacking, and Gradient-Boosted Trees", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/12-ensembles.html" },
  },
  ["059-adversarial-learning.qmd"] = {
    { title = "Adversarial Robustness: Attacks and Defenses", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/952-robustness-adversarial-inputs.html" },
    { title = "Adversarial Domain Adaptation", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/789-domain-adaptation-adversarial.html" },
  },
  ["060-metric-learning.qmd"] = {
    { title = "Loss Functions Beyond Cross-Entropy: Metric Learning with Contrastive and Triplet Losses", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/185-loss-functions-beyond-cross-entropy.html#metric-learning-with-contrastive-and-triplet-losses" },
    { title = "Sentence-BERT: Training, Fine-Tuning, and Applications", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/329-sentence-bert.html" },
  },
  ["062-rl-foundations.qmd"] = {
    { title = "Markov Decision Processes and Dynamic Programming", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/623-markov-decision-processes.html" },
    { title = "Dynamic Discrete Choice", book = DA, url = "https://mikenguyen13.github.io/data_analysis/sec-dynamic-discrete-choice.html" },
  },
  ["063-multi-armed-bandits.qmd"] = {
    { title = "Multi-Armed Bandits", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/621-multi-armed-bandits.html" },
    { title = "Contextual Bandits and Off-Policy Evaluation", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/622-contextual-bandits-off-policy-evaluation.html" },
  },
  ["064-td-learning.qmd"] = {
    { title = "Monte Carlo, Temporal-Difference Learning, and Q-Learning", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/632-temporal-difference-learning.html" },
    { title = "Markov Decision Processes and Dynamic Programming", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/623-markov-decision-processes.html" },
  },
  ["065-policy-gradient.qmd"] = {
    { title = "Policy Gradients and Actor-Critic Methods", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/640-policy-gradient-actor-critic.html" },
    { title = "Preference Optimization: RLHF and DPO", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/708-preference-optimization-rlhf-dpo.html" },
  },
  ["066-model-based-rl.qmd"] = {
    { title = "Offline and Model-Based Reinforcement Learning", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/650-offline-model-based-rl.html" },
    { title = "Markov Decision Processes and Dynamic Programming", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/623-markov-decision-processes.html" },
  },
  ["067-offline-rl.qmd"] = {
    { title = "Offline and Model-Based Reinforcement Learning", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/650-offline-model-based-rl.html" },
    { title = "Contextual Bandits and Off-Policy Evaluation", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/622-contextual-bandits-off-policy-evaluation.html" },
  },
  ["068-multi-agent-rl.qmd"] = {
    { title = "Dynamic Games", book = DA, url = "https://mikenguyen13.github.io/data_analysis/sec-dynamic-games.html" },
  },
  ["069-deep-reinforcement-learning.qmd"] = {
    { title = "Monte Carlo, Temporal-Difference Learning, and Q-Learning", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/632-temporal-difference-learning.html" },
    { title = "Policy Gradients and Actor-Critic Methods", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/640-policy-gradient-actor-critic.html" },
  },
  ["070-contextual-bandits.qmd"] = {
    { title = "Contextual Bandits and Off-Policy Evaluation", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/622-contextual-bandits-off-policy-evaluation.html" },
    { title = "Uplift Modeling and Heterogeneous Treatment Effects", book = DA, url = "https://mikenguyen13.github.io/data_analysis/sec-uplift-modeling.html" },
  },
  ["071a-graphical-models.qmd"] = {
    { title = "Directed Acyclic Graphs", book = DA, url = "https://mikenguyen13.github.io/data_analysis/sec-directed-acyclic-graphs.html" },
  },
  ["071b-hmm.qmd"] = {
    { title = "Dynamic and Behavioral Scoring: Hidden Markov Delinquency Transitions", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/32-dynamic-behavioral.html#sec-ch32-hmm" },
    { title = "The Expectation-Maximization Algorithm", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/130-expectation-maximization.html" },
  },
  ["072-probabilistic-programming.qmd"] = {
    { title = "Discrete Choice and Bayesian Methods", book = MR, url = "https://mikenguyen13.github.io/marketing_research/50-choice-bayesian.html" },
    { title = "Bayes Theorem and Bayesian Inference", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/031-probability-bayes-theorem-inference.html" },
  },
  ["073-causal-machine-learning.qmd"] = {
    { title = "Uplift Modeling and Heterogeneous Treatment Effects", book = DA, url = "https://mikenguyen13.github.io/data_analysis/sec-uplift-modeling.html" },
    { title = "Machine Learning for Causal Inference", book = DA, url = "https://mikenguyen13.github.io/data_analysis/sec-ml-causal.html" },
    { title = "Heterogeneous Treatment Effects and Causal ML", book = CV, url = "https://mikenguyen13.github.io/causalverse/articles/k_hte.html" },
  },
  ["075-learning-to-rank.qmd"] = {
    { title = "Ranking Metrics", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/162-ranking-metrics.html" },
    { title = "Information Retrieval Metrics", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/163-information-retrieval-metrics.html" },
  },
  ["078-class-imbalance.qmd"] = {
    { title = "Handling Imbalanced Data", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/118-handling-imbalanced-data.html" },
    { title = "Handling Imbalanced Data", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/15-imbalanced.html" },
    { title = "Cost-Sensitive Learning", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/119-cost-sensitive-learning.html" },
  },
  ["079-predictor-reduction.qmd"] = {
    { title = "Feature Selection Methods", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/066-feature-selection-methods.html" },
    { title = "Variable Selection", book = DA, url = "https://mikenguyen13.github.io/data_analysis/variable-selection.html" },
  },
  ["080-model-performance.qmd"] = {
    { title = "Endogeneity: Measurement Errors", book = DA, url = "https://mikenguyen13.github.io/data_analysis/sec-endogeneity.html#sec-measurement-error" },
  },
  ["081-feature-engineering.qmd"] = {
    { title = "Feature Engineering for Numerical Data", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/061-feature-engineering-numerical.html" },
    { title = "Feature Engineering for Categorical Data", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/062-feature-engineering-categorical.html" },
    { title = "Data: Sources, Features, and Preprocessing", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/03-data.html" },
  },
  ["082-hyperparameter-optimization.qmd"] = {
    { title = "Bayesian Optimization", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/116-bayesian-optimization.html" },
    { title = "Random Search for Hyperparameters", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/172-hyperparameter-tuning-random-search.html" },
    { title = "Hyperparameter Tuning with Grid Search", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/171-hyperparameter-tuning-grid-search.html" },
  },
  ["083-conformal-prediction.qmd"] = {
    { title = "Conformal Prediction and Uncertainty for Credit Scores", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/22d-conformal-uncertainty.html" },
  },
  ["084-probability-calibration.qmd"] = {
    { title = "Model Calibration", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/117-model-calibration.html" },
    { title = "Calibration Metrics", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/161-calibration-metrics.html" },
    { title = "Performance Metrics and Model Evaluation", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/04-metrics.html" },
  },
  ["085-anomaly-detection.qmd"] = {
    { title = "Anomaly Detection Foundations", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/144-anomaly-detection-foundations.html" },
    { title = "Isolation Forests", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/147-isolation-forests.html" },
    { title = "Distance-Based Anomaly Detection", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/146-distance-based-anomaly-detection.html" },
  },
  ["087-time-series-forecasting.qmd"] = {
    { title = "Validating Models on Time-Ordered Data", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/1202-time-series-validation.html" },
    { title = "Feature Engineering for Temporal Data", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/064-feature-engineering-temporal.html" },
    { title = "Time Series Analysis", book = DA, url = "https://mikenguyen13.github.io/data_analysis/sec-time-series.html" },
  },
  ["088-recommender-systems.qmd"] = {
    { title = "Artificial Intelligence and Machine Learning in Marketing: Recommender Systems", book = MR, url = "https://mikenguyen13.github.io/marketing_research/48-ai-ml-marketing.html#recommender-systems" },
    { title = "Ranking Metrics", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/162-ranking-metrics.html" },
  },
  ["092-torch-for-r.qmd"] = {
    { title = "Deep Learning with PyTorch", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/209-deep-learning-frameworks-pytorch.html" },
  },
  ["093-model-stacking.qmd"] = {
    { title = "Stacking and Blending", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/110-stacking-blending.html" },
    { title = "Ensembles: Bagging, Boosting, Stacking, and Gradient-Boosted Trees", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/12-ensembles.html" },
  },
  ["097-h2o-automl.qmd"] = {
    { title = "AutoML and Automated Model Selection", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/174-automl-automated-model-selection.html" },
  },
  ["098-automl.qmd"] = {
    { title = "AutoML and Automated Model Selection", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/174-automl-automated-model-selection.html" },
    { title = "Bayesian Hyperparameter Tuning", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/173-hyperparameter-tuning-bayesian.html" },
  },
  ["100-databases-sql-r.qmd"] = {
    { title = "Scoring Models Inside the Database", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/1210-in-database-model-scoring.html" },
  },
  ["104-reproducible-pipelines-targets.qmd"] = {
    { title = "Data Versioning and Lineage", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/073-data-versioning-lineage.html" },
  },
  ["105-data-validation.qmd"] = {
    { title = "Data Validation and Testing", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/055-data-validation-testing.html" },
    { title = "Data Cleaning Pipelines", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/054-data-cleaning-pipelines.html" },
  },
  ["107-containerizing-r.qmd"] = {
    { title = "MLOps and Production Deployment for Credit Models", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/34-mlops-deployment.html" },
    { title = "Environment Setup and Reproducibility: Docker Image", book = CS, url = "https://mikenguyen13.github.io/credit_score/appendices/B-env-setup.html#docker-image" },
  },
  ["108-API.qmd"] = {
    { title = "MLOps and Production Deployment for Credit Models", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/34-mlops-deployment.html" },
  },
  ["111-prompt-engineering.qmd"] = {
    { title = "GPT-3: Few-Shot Learners at Scale", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/289-gpt3-in-context-learning.html" },
    { title = "Large Language Models for Credit Risk", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/26-llm-credit.html" },
  },
  ["112-embeddings-vector-search.qmd"] = {
    { title = "Approximate Nearest Neighbor Search", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/1203-approximate-nearest-neighbor-search.html" },
    { title = "Sentence Embeddings: From BERT Pooling to SBERT", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/328-sentence-embeddings-overview.html" },
    { title = "Sentence-BERT: Training, Fine-Tuning, and Applications", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/329-sentence-bert.html" },
  },
  ["113-retrieval-augmented-generation.qmd"] = {
    { title = "Large Language Models for Credit Risk: Grounding with Retrieval", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/26-llm-credit.html#grounding-with-retrieval" },
    { title = "Graph-Based Retrieval-Augmented Generation", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/469-graphrag-foundations.html" },
    { title = "Information Retrieval Metrics", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/163-information-retrieval-metrics.html" },
  },
  ["114-llm-agents.qmd"] = {
    { title = "Tool Use in Language Model Agents", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/485-tool-use-foundations.html" },
    { title = "LLM-Based Planning and Task Decomposition", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/489-planning-llm-based.html" },
    { title = "Multi-Agent LLM Systems", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/498-multi-agent-systems-foundations.html" },
  },
  ["118-experiment-tracking.qmd"] = {
    { title = "AI Software Ecosystems: Experiment Tracking and Reproducibility", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/013-software-ecosystems.html#experiment-tracking-and-reproducibility" },
    { title = "Data Versioning and Lineage", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/073-data-versioning-lineage.html" },
    { title = "MLOps and Production Deployment for Credit Models", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/34-mlops-deployment.html" },
  },
  ["119-model-deployment.qmd"] = {
    { title = "MLOps and Production Deployment for Credit Models", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/34-mlops-deployment.html" },
  },
  ["120-model-monitoring.qmd"] = {
    { title = "Model Monitoring in Production", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/931-model-monitoring-overview.html" },
    { title = "Concept Drift: Detection, Types, and Adaptation", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/786-concept-drift.html" },
    { title = "MLOps and Production Deployment for Credit Models", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/34-mlops-deployment.html" },
  },
  ["121-cicd-reproducibility.qmd"] = {
    { title = "MLOps and Production Deployment for Credit Models", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/34-mlops-deployment.html" },
    { title = "Environment Setup and Reproducibility", book = CS, url = "https://mikenguyen13.github.io/credit_score/appendices/B-env-setup.html" },
  },
  ["122-feature-stores.qmd"] = {
    { title = "MLOps and Production Deployment for Credit Models", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/34-mlops-deployment.html" },
  },
  ["124-ethics.qmd"] = {
    { title = "Algorithmic Fairness: Theory and Definitions", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/23-fairness-theory.html" },
    { title = "Data Ethics and Governance", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/075-data-ethics-governance.html" },
    { title = "Empirical Fairness in Credit Scoring", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/24-fairness-empirical.html" },
  },
  ["125-but-for-world.qmd"] = {
    { title = "Synthetic Control", book = DA, url = "https://mikenguyen13.github.io/data_analysis/sec-synthetic-control.html" },
    { title = "Temporal Discontinuity Designs: Interrupted Time Series", book = DA, url = "https://mikenguyen13.github.io/data_analysis/sec-temporal-discontinuity-designs.html#sec-interrupted-time-series" },
    { title = "Difference-in-Differences", book = DA, url = "https://mikenguyen13.github.io/data_analysis/sec-difference-in-differences.html" },
  },
  ["126-model-card.qmd"] = {
    { title = "Data Documentation: Datasheets, Data Cards, and Data Statements", book = AIA, url = "https://mikenguyen13.github.io/ai_in_action/074-data-documentation-datasheets.html" },
    { title = "Explainable AI in Credit Scoring: Model Cards", book = CS, url = "https://mikenguyen13.github.io/credit_score/chapters/21-xai.html#model-cards" },
  },
}
