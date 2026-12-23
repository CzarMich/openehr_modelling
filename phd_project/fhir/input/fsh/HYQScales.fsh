Profile: HYQScales
Parent: http://hl7.org/fhir/StructureDefinition/QuestionnaireResponse
Id: HYQScales
Title: "HYQ reported scale assessment"
Description: "Provisional project profile for reported scale assessment. LinkId carries local ordinal identity only; no official instrument equivalence."
* ^version = "0.1.0"
* ^status = #draft
* subject ^min = 1
* authored ^min = 1
* source ^min = 1
* item ^min = 1
* item.answer obeys hyq-scale-numeric

Invariant: hyq-scale-numeric
Description: "Scale answer is a reported integer"
Severity: #error
Expression: "value.ofType(integer).exists()"

