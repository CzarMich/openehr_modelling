# AMCDR model delivery evidence

The source inventory pins the original model bytes to repository commit 67b67326fc771ad2e2d5736705538132e3eab75e. Eleven compiled FHIR StructureDefinitions were uploaded through the authenticated AMCDR interface; all eleven names were visible in the mapping target selector. The observations do not establish exact persisted-content readback, runtime mapping validity or clinical approval.

The original eleven raw OPTs pass local admission and parsing with the pending universal repair in AMCDR PR 71. The newly delivered Diagnosis assessment package is recorded separately in diagnosis-delivery.json: its exact Git OPT passed the deployed AMCDR qualifier and five stateless synthetic composition checks, and was registered through the authenticated browser as phd-diagnosis v0.1.0. AMCDR's exported registered OPT has the same SHA-256 as Git. No clinical compositions were created; the other original OPTs have not been imported into production. Hosted delivery is blocked by the locked Pillow dependency advisory CVE-2026-137940; no audit exception or production rollout was used.

## Primary capture and evaluation flow

Capture scenario data through an openEHR form, validate the resulting composition against its exact registered OPT revision, and persist it in AMCDR. Project that persisted composition through a version-pinned mapping to the one designated FHIR profile. Validate the FHIR output and make the patient-scoped resources available to the CQL data provider. Verify the values retrieved by CQL against the persisted source; creating a FHIR projection alone does not establish that the CQL integration works.

One immutable template revision pairs with one designated profile revision. If the template spans several FHIR resource types, model a dedicated Bundle profile and constrain its required entry profiles. Those entry profiles are dependencies of the single counterpart. An individual resource profile is suitable only when it can represent the complete intended template scope.

FHIR import remains a separate secondary route requiring its own validation; the forward projection is not assumed to be reversible.

## Scenario evidence and acceptance

The source is Schizophrenia_Scenario_Bank_v0.2.docx, SHA-256 c1dee508b526fceba04028e71e95bdda45c8c061fa127bfb1aa1c2ab78c77ac3. Its 60 primary cases and 30 independent boundary variants are synthetic research fixtures with provisional evaluation targets. The narratives, targets, variants and modelling inventory were read through native text extraction; document page layout was not assessed.

For SCH-050, scheduled dispensing and reported tablet disposal must remain separate evidence: projecting pharmacy collection as actual intake would change the scenario's meaning. For SCH-001 and SCH-013, exposure episodes and clinician-assessed response must retain their identifiers and timing. For SCH-026, a test request must not become an available or normal result. The mapping plan records further scenario-linked requirements for unit typing/conversion, corrected results, scales, uncertainty, consent and patient isolation.

No end-to-end scenario capture, persisted projection or CQL retrieval check has been executed for this delivery. These remain required acceptance checks.

## One template to one profile

For this project, each completed template mapping has exactly one designated FHIR profile. A candidate pair is not complete until the full template scope has been checked against that profile. Missing counterparts remain unassigned while the appropriate profile is modelled. Supporting resource profiles are dependencies, not additional direct mapping targets.

Where a template spans multiple resource types, a dedicated Bundle profile is one design option to review: [FHIR Bundle](https://hl7.org/fhir/R4/bundle.html). Do not squeeze unrelated clinical content into an unsuitable resource profile or discard content to satisfy the pairing rule.

## Proposed clinical relationships

| openEHR template | FHIR project profile | Qualification |
| --- | --- | --- |
| Diagnosis assessment | HYQDiagnosis | Source registered as phd-diagnosis v0.1.0; Condition mapping remains a candidate |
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

1. Preserve the registered diagnosis package and its current evidence. Resolve the AMCDR dependency delivery gate before deploying its pending universal repair for the other model families.
2. Confirm source hashes, import the unchanged OPTs and record registered revision UUIDs plus persisted-content checksums for both standards.
3. Verify full-template coverage, then register each draft mapping with exactly one designated profile and pin both registered revision UUIDs.
4. Bind exact scalar fields, terminology, references and repeated groups. Preserve unresolved findings.
5. Check synthetic positive and negative cases, then review the mappings before any clinical activation.

The mapping plan is a proposal, not an executable mapping. No clinical compositions, patient data or approvals were created. Optional translation gaps remain visible findings; no translations or terminology codes were invented.

## Diagnosis status revision

The same diagnosis.oet path now includes the published Problem/Diagnosis archetype and its nested coded qualifier. The qualifier has a documented local editorial revision for two missing English answer descriptions; original CKM bytes, translations, clinical constraints and upstream notices are retained. The final metadata revision is commit 1c26823ca9d4530c45d725d08a3c3f99c182cddd, with stable logical identity and a fresh revision UUID. See diagnosis-status-revision.json for exact hashes, structural comparison normalizations, seven passing stateless CDR cases and the Designer parse/tree check on the preceding clinically identical status revision.

The final Git OPT is registered in AMCDR under the same phd-diagnosis key as v0.1.1. The authenticated library shows two versions, with v0.1.0 superseded and retained; both have zero stored compositions. Exported v0.1.1 OPT SHA-256 matches Git exactly (636080a3cde8dff7203786d42d2a8c8ec3e4175592260450a6f1685f99b6ca85). Exact registry UUID pins, clinical approval, terminology qualification, semantic Designer export comparison and persisted projection/CQL checks remain outstanding.
