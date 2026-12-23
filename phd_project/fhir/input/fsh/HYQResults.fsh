Profile: HYQResults
Parent: http://hl7.org/fhir/StructureDefinition/observation-genetics
Id: HYQResults
Title: "HYQ Results"
Description: "Provisional local profile for reported laboratory or ECG observations; report values and source, not inferred diagnoses."
* ^version = "0.1.0"
* ^status = #draft
* subject ^min = 1
* effective[x] ^min = 1
* code ^min = 1

