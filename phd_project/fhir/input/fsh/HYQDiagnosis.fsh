Profile: HYQDiagnosis
Parent: http://hl7.org/fhir/StructureDefinition/Condition
Id: HYQDiagnosis
Title: "HYQ Diagnosis"
Description: "Research draft for documented diagnosis in synthetic schizophrenia scenarios; diagnostic certainty and evidence remain explicit."
* ^version = "0.1.0"
* ^status = #draft
* subject ^min = 1
* code ^min = 1
* verificationStatus ^mustSupport = true
* recordedDate ^mustSupport = true
* encounter ^mustSupport = true

