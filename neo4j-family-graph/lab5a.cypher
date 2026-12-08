//Your Neo4j code goes here

CREATE
(grandpa:Person {name:'Robert', born:1950}),
(grandma:Person {name:'Linda', born:1952}),
(father:Person {name:'Michael', born:1975}),
(mother:Person {name:'Angela', born:1977}),
(son:Person {name:'James', born:2000}),
(daughter:Person {name:'Ashley', born:2003}),
(uncle:Person {name:'David', born:1978}),
(aunt:Person {name:'Sarah', born:1980})
CREATE
(grandpa)-[:SPOUSE {married:1972}]->(grandma),
(grandma)-[:SPOUSE {married:1972}]->(grandpa),

(grandpa)-[:PARENT {type:'father'}]->(father),
(grandma)-[:PARENT {type:'mother'}]->(father),
(father)-[:CHILD {type:'son'}]->(grandpa),
(father)-[:CHILD {type:'son'}]->(grandma),

(grandpa)-[:PARENT {type:'father'}]->(uncle),
(grandma)-[:PARENT {type:'mother'}]->(uncle),
(uncle)-[:CHILD {type:'son'}]->(grandpa),
(uncle)-[:CHILD {type:'son'}]->(grandma),

(father)-[:SPOUSE {married:1998}]->(mother),
(mother)-[:SPOUSE {married:1998}]->(father),

(father)-[:PARENT {type:'father'}]->(son),
(mother)-[:PARENT {type:'mother'}]->(son),
(son)-[:CHILD {type:'son'}]->(father),
(son)-[:CHILD {type:'son'}]->(mother),

(father)-[:PARENT {type:'father'}]->(daughter),
(mother)-[:PARENT {type:'mother'}]->(daughter),
(daughter)-[:CHILD {type:'daughter'}]->(father),
(daughter)-[:CHILD {type:'daughter'}]->(mother),

(uncle)-[:SPOUSE {married:2001}]->(aunt),
(aunt)-[:SPOUSE {married:2001}]->(uncle)

;
