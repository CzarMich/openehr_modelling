Profile: HYQVitals
Parent: http://hl7.org/fhir/StructureDefinition/vitalsigns
Id: HYQVitals
Title: "HYQVitals"
Description: "Provisional local profile for source-reported vital signs and anthropometry. Specific blood-pressure and body-weight observations should conform to applicable FHIR R4 core profiles; clinical interpretation is separate."
* ^version = "0.1.0"
* ^status = #draft
* status ^min = 1
* code ^min = 1
* subject ^min = 1
* effective[x] ^min = 1
* value[x] ^min = 0
* component ^min = 0

