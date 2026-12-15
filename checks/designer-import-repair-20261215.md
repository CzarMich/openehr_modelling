# Designer import repair

The five OET templates for schizophrenia diagnosis review, wound-care procedure, both hypertension models and AKI longitudinal observations opened in tools.openehr.org/designer 1.25.17 against the complete repaired repository test branch. Exact source hashes and the tested Git commit are recorded in the accompanying JSON report.

The NullPointerException was reproduced by introducing duplicate Encounter and Problem/Diagnosis identifiers into an otherwise working GitHub repository. The existing AKII sources are now canonical for all projects. The removed schizophrenia copies differed only by one blank line before ontology; their original bytes remain in Git history. Clinical terms and constraints were not edited.

All five original OET descriptions also lacked schema-required use and misuse elements. These are repaired and outputs rebuilt from exact canonical archetypes. Following the owner's instruction to use current defaults, the four older AKII OPTs now permit repeated entries where the OET leaves the maximum unspecified. The existing requiredness and value constraints remain unchanged. Current primitive serialization also emits DURATION in place of duration. Diagnosis-review OPT constraints are unchanged.

Template package manifests pin exact source and output bytes and explicitly identify canonical repository paths. Designer editor acceptance, published schema validity, native compilation and Web Template generation are separate checks. Editor acceptance does not establish semantic equality with a Designer-exported OPT or clinical approval; these remain draft clinical models.

The schizophrenia OET also needed its xsi namespace declaration on definition for Designer repository indexing. Moving only that declaration changed its icon from red to green. Final Designer repository analysis reports all 7 templates valid (7 compositions, no embeddables) and all 11 archetypes valid. The final analysis commit and exact source hash are recorded in the JSON report.
