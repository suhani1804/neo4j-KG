// After importing, helpful indexes:
CREATE INDEX disease_identifier IF NOT EXISTS FOR (n:Disease) ON (n.identifier);
CREATE INDEX compound_identifier IF NOT EXISTS FOR (n:Compound) ON (n.identifier);
CREATE INDEX gene_identifier IF NOT EXISTS FOR (n:Gene) ON (n.identifier);
CREATE INDEX protein_identifier IF NOT EXISTS FOR (n:Protein) ON (n.identifier);
CREATE INDEX location_identifier IF NOT EXISTS FOR (n:Location) ON (n.identifier);

// Example queries
MATCH (c:Compound)-[r:TREATS_CtD]->(d:Disease {name:'COVID-19'})
RETURN c.name, r.phase
ORDER BY r.phase DESC, c.name
LIMIT 25;

MATCH (d:Disease {name:'COVID-19'})-[r:ASSOCIATES_DaG]->(g:Gene)
RETURN g.name, r.edge_sources
LIMIT 25;
