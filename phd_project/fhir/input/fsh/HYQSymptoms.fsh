Profile: HYQSymptoms
Parent: http://hl7.org/fhir/StructureDefinition/Observation
Id: HYQSymptoms
Title: "HYQ Symptoms and functional status"
Description: "Provisional PhD research profile for reported symptom and functional-status observations; no severity scoring or standard instrument equivalence."
* ^version = "0.1.0"
* ^status = #draft
* subject ^min = 1
* effective[x] ^min = 1
* code ^min = 1
* value[x] ^min = 1

