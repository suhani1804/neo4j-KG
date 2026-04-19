Neo4j import-ready package
==========================

What is included
- nodes/: one CSV per node label
- relationships/: one CSV per relationship type
- import.cypher: optional post-import indexes and sample queries

Header conventions used
- :ID for node identifiers
- :START_ID and :END_ID for relationship endpoints
- :TYPE for relationship type
- :LABEL for node label

Recommended bulk import command

neo4j-admin database import full neo4j \
  --nodes=nodes/compound.csv \
  --nodes=nodes/disease.csv \
  --nodes=nodes/gene.csv \
  --nodes=nodes/location.csv \
  --nodes=nodes/protein.csv \
  --relationships=relationships/associates_dag.csv \
  --relationships=relationships/decreasedin_pdd.csv \
  --relationships=relationships/in_clinical_trials_for_cictd.csv \
  --relationships=relationships/increasedin_pid.csv \
  --relationships=relationships/isa_did.csv \
  --relationships=relationships/mentioned_clinical_trials_for_c.csv \
  --relationships=relationships/prevalence_dpl.csv \
  --relationships=relationships/treats_ctd.csv

Notes
- This package assumes a global ID space using prefixed IDs like DIS_, CMP_, GEN_, PRT_, LOC_.
- Arrays and long source fields are preserved as plain text strings.
- Relationship files keep source_name/target_name/helper columns for debugging and auditing.
