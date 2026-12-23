# AMCDR model delivery evidence

The source inventory pins the original model bytes to repository commit 67b67326fc771ad2e2d5736705538132e3eab75e. Eleven compiled FHIR StructureDefinitions were uploaded through the authenticated AMCDR interface; all eleven names were visible in the mapping target selector. The observations do not establish exact persisted-content readback, runtime mapping validity or clinical approval.

The eleven raw OPTs pass local admission and parsing with the pending universal repair in AMCDR PR 71. They have not been imported into production. Hosted delivery is blocked by the locked Pillow dependency advisory CVE-2026-137940; no audit exception or production rollout was used.

## One template to one profile

For this project, each completed template mapping has exactly one designated FHIR profile. A candidate pair is not complete until the full template scope has been checked against that profile. Missing counterparts remain unassigned while the appropriate profile is modelled. Supporting resource profiles are dependencies, not additional direct mapping targets.

Where a template spans multiple resource types, a dedicated Bundle profile is one design option to review: [FHIR Bundle](https://hl7.org/fhir/R4/bundle.html). Do not squeeze unrelated clinical content into an unsuitable resource profile or discard content to satisfy the pairing rule.

## Proposed clinical relationships

| openEHR template | FHIR project profile | Qualification |
| --- | --- | --- |
| Diagnosis review | HYQDiagnosis | Candidate Condition mapping |
| Medication prescription | HYQPrescribing | MedicationRequest, not dispensing |
| Medication use | HYQReportedUse | Reported-use branch only |
| Investigation request | HYQRequests | ServiceRequest |
| Treatment review | Dedicated single profile required | Cover exposure and assessed response; aggregate design review needed |
| Symptom/function | HYQSymptoms | Separate Observation semantics require review |
| Structured scales | HYQScales | Questionnaire and item definitions remain unresolved |
| Adherence | HYQAdherence | FSH exists; compiled SD missing |
| Adverse effects | HYQAdverse | FSH exists; compiled SD missing |
| Investigation results | Dedicated single profile required | Review full scope against existing FSH candidates; compiled counterpart missing |
| Shared decision | Not established | Select/model the appropriate Goal/CarePlan representation |

HYQPatient is for patient identity and subject references. HYQEncounter provides encounter context. HYQDispensing needs actual dispensing evidence and is not automatically equivalent to a medication-use or prescription template.

## Resume procedure

1. Resolve the dependency delivery gate, run all hosted checks and deploy the reviewed AMCDR repair.
2. Confirm source hashes, import the unchanged OPTs and record registered revision UUIDs plus persisted-content checksums for both standards.
3. Verify full-template coverage, then register each draft mapping with exactly one designated profile and pin both registered revision UUIDs.
4. Bind exact scalar fields, terminology, references and repeated groups. Preserve unresolved findings.
5. Check synthetic positive and negative cases, then review the mappings before any clinical activation.

The mapping plan is a proposal, not an executable mapping. No clinical compositions, patient data or approvals were created. Optional translation gaps remain visible findings; no translations or terminology codes were invented.
