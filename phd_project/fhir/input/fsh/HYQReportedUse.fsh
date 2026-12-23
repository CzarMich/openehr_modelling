Profile: HYQReportedUse
Parent: http://hl7.org/fhir/StructureDefinition/MedicationStatement
Id: HYQReportedUse
Title: "HYQ Reported Medication Use"
Description: "Private research draft for reported medication use; not proof of administration or adherence."
* ^version = "0.1.0"
* ^status = #draft
* status ^min = 1
* medication[x] ^min = 1
* subject ^min = 1
* effective[x] ^mustSupport = true
* dateAsserted ^mustSupport = true
* informationSource ^mustSupport = true
* derivedFrom ^mustSupport = true

