Profile: HYQPrescribing
Parent: http://hl7.org/fhir/StructureDefinition/MedicationRequest
Id: HYQPrescribing
Title: "HYQ Prescribing"
Description: "Research draft for a dated medication order. An order does not establish dispensing, administration, adherence, therapeutic exposure or treatment adequacy."
* ^version = "0.1.0"
* ^status = #draft
* identifier ^mustSupport = true
* status ^mustSupport = true
* intent ^mustSupport = true
* medication[x] ^mustSupport = true
* subject 1..1
* authoredOn 1..1
* authoredOn ^mustSupport = true
* requester ^mustSupport = true
* encounter ^mustSupport = true
* reasonReference ^mustSupport = true
* supportingInformation ^mustSupport = true
* dosageInstruction ^mustSupport = true
* dosageInstruction.timing ^mustSupport = true
* dosageInstruction.route ^mustSupport = true
* dosageInstruction.doseAndRate ^mustSupport = true
* dispenseRequest ^mustSupport = true
