Profile: HYQDispensing
Parent: http://hl7.org/fhir/StructureDefinition/MedicationDispense
Id: HYQDispensing
Title: "HYQ dispensing evidence"
Description: "Private research draft for recorded medication dispensing evidence. Dispensing does not establish ingestion or adherence."
* ^version = "0.1.0"
* ^status = #draft
* status ^min = 1
* medication[x] ^min = 1
* subject ^min = 1
* whenHandedOver ^mustSupport = true
* authorizingPrescription ^mustSupport = true
* quantity ^mustSupport = true

