# AMCDR model delivery evidence

The source inventory pins the original model bytes to repository commit 67b67326fc771ad2e2d5736705538132e3eab75e. Eleven compiled FHIR StructureDefinitions were uploaded through the authenticated AMCDR interface; all eleven names were visible in the mapping target selector. The observations do not establish exact persisted-content readback, runtime mapping validity or clinical approval.

The eleven raw OPTs pass local admission and parsing with the pending universal repair in AMCDR PR 71. They have not been imported into production. Hosted delivery is blocked by the locked Pillow dependency advisory CVE-2026-137940; no audit exception or production rollout was used.

## Proposed clinical relationships

| openEHR template | FHIR project profile | Qualification |
| --- | --- | --- |
| Diagnosis review | HYQDiagnosis | Candidate Condition mapping |
| Medication prescription | HYQPrescribing | MedicationRequest, not dispensing |
| Medication use | HYQReportedUse | Reported-use branch only |
| Investigation request | HYQRequests | ServiceRequest |
| Treatment review | HYQEpisodes and HYQResponse | Exposure and assessed response remain separate |
| Symptom/function | HYQSymptoms | Separate Observation semantics require review |
| Structured scales | HYQScales | Questionnaire and item definitions remain unresolved |
| Adherence | HYQAdherence | FSH exists; compiled SD missing |
| Adverse effects | HYQAdverse | FSH exists; compiled SD missing |
| Investigation results | HYQResults and HYQVitals | FSH exists; compiled SDs missing |
| Shared decision | Not established | Select/model the appropriate Goal/CarePlan representation |

HYQPatient is for patient identity and subject references. HYQEncounter provides encounter context. HYQDispensing needs actual dispensing evidence and is not automatically equivalent to a medication-use or prescription template.

## Resume procedure

1. Resolve the dependency delivery gate, run all hosted checks and deploy the reviewed AMCDR repair.
2. Confirm source hashes, import the unchanged OPTs and record registered revision UUIDs plus persisted-content checksums for both standards.
3. Register mappings as drafts pinned to those immutable revision UUIDs.
4. Bind exact scalar fields, terminology, references and repeated groups. Preserve unresolved findings.
5. Check synthetic positive and negative cases, then review the mappings before any clinical activation.

The mapping plan is a proposal, not an executable mapping. No clinical compositions, patient data or approvals were created. Optional translation gaps remain visible findings; no translations or terminology codes were invented.
