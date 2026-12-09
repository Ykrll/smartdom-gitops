package main

import rego.v1

deny contains msg if {
	input.kind == "Deployment"
	some c in input.spec.template.spec.containers
	not contains(c.image, ":")
	msg := sprintf("образ %s без тега", [c.image])
}

deny contains msg if {
	input.kind == "Deployment"
	some c in input.spec.template.spec.containers
	endswith(c.image, ":latest")
	msg := sprintf("образ %s использует latest", [c.image])
}

deny contains msg if {
	input.kind == "Deployment"
	not input.metadata.labels["org.bstu.slug"]
	msg := "нет label org.bstu.slug"
}
