# PhD FHIR engineering artifacts

This folder is the root for the FHIR R4 4.0.1 modelling task.

- input/fsh/: authored FSH sources.
- input/resources/, input/vocabulary/, input/examples/: source resources, vocabulary and explicitly synthetic examples.
- fsh-generated/resources/: compiled FHIR JSON resources; HYQ imports this folder only.
- validation/, provenance/: findings, exact hashes and dependency evidence.
- ig-workspace/resources/: HYQ review outputs; never overwrite engineering FSH implicitly.

Models are research drafts until independently reviewed. A successful compiler, repository save or import is not clinical approval.
