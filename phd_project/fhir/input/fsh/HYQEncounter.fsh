Profile: HYQEncounter
Parent: http://hl7.org/fhir/StructureDefinition/Encounter
Id: HYQEncounter
Title: "HYQ Encounter"
Description: "Research draft for dated synthetic encounter contexts in the schizophrenia scenario bank; not clinically approved."
* ^version = "0.1.0"
* ^status = #draft
* identifier ^min = 1
* identifier ^mustSupport = true
* subject ^min = 1
* subject ^mustSupport = true
* period ^mustSupport = true
* class ^mustSupport = true
* reasonCode ^mustSupport = true

