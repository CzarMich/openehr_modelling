# PhD clinical modelling project

This project keeps its clinical modelling work together while separating standards-specific artifacts.

- [openEHR](openehr/): archetypes, OET templates, OPT outputs and their existing supporting files.
- [FHIR](fhir/): FHIR source, compiled resources and validation evidence.
- [Layout provenance](repository-layout.json): exact original paths and SHA-256 hashes for the reorganisation.

FHIR and openEHR tasks use separate conversations. Requirements and source evidence are shared only through explicit links; technical validation, clinical review and publication remain separate.

Existing openEHR source bytes, logical identifiers and UIDs were preserved during this folder-only move. Historical save receipts remain valid at their original Git commits. New work and current repository connections must use the paths above.
