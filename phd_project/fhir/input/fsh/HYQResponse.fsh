Profile: HYQResponse
Parent: http://hl7.org/fhir/StructureDefinition/ClinicalImpression
Id: HYQResponse
Title: "HYQ Treatment Response Review"
Description: "Provisional synthetic research profile for reported treatment response and adequacy review, not a clinical decision or approved guideline rule."
* ^version = "0.1.0"
* ^status = #draft
* status ^min = 1
* subject ^min = 1
* date ^min = 1
* supportingInfo ^max = "*"
* finding ^max = "*"

