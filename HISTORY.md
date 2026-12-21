# LeanProbStat project history

## December 9, 2026: initial public release (v0.1.0)

[Initial commit](https://github.com/mrphilo420/LeanProbStat/commit/a80957bc2ee31fc4687393513dfc06767c8e2d6a). The public proofchain centered on four research areas:

- **Stein and normal approximation:** Gaussian characterization and limit theorems, finite-family blocking, and Föllmer, Chazottes and Künsch dependence tools.
- **Lattice and dependent-field limits:** alpha-mixing local-limit and Berry–Esseen routes, Cramér–Wold reduction, sharp i.i.d. occupancy estimates and Lee–Yang circle/arc results.
- **Empirical processes:** DKW–Massart, weighted and chaining refinements, Rio-type covariance, and formally certified numerical routines.
- **CvM inference:** origin-invariant corner statistics, Gaussian mixture null laws, spatial randomness and independence, conditional spatial limits, and finite group-randomization candidates.

## December 21, 2026: blocking extension, rename and frontier preprints

- [Direct far-field control and audit fix](https://github.com/mrphilo420/LeanProbStat/commit/74510b9780ba8efdfb4b36ff23f2c690ad592220): the bounded theorem and existing mixing specialization reuse one proof. The checker fails on missing Lake or incomplete output. The focused axiom audit checked five declarations and all eight runner tests passed.
- SteinGate became **LeanProbStat**. The Lean package, namespace and import paths stay unchanged.
- [Frontier pre-release](https://github.com/mrphilo420/LeanProbStat/releases/tag/frontier-preprints-2026-12-21): direct far-field blocking (bounded theorem in Lean), unbounded conditional-mean Stein blocking (hand proof), and periodic Ising ladder first-zero ordering and the full zero band (hand proofs).
- [Paper compendium](PAPER_COMPENDIUM.md): links the four areas to exact declarations, conditional results and working preprints, with the gaps marked rather than treated as formalized.

This history records repository milestones, not priority claims for classical theorems or publication status for drafts.
