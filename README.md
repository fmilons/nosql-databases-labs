# NoSQL Databases Labs

Hands-on work across five NoSQL databases, one folder per lab. Each folder holds the script I wrote and any data file the lab supplied.

Built for CSC 561B NoSQL Databases at the University of Illinois Springfield, Fall 2026.

| Folder | Database | What it does |
| --- | --- | --- |
| [riak-movies](riak-movies/) | Riak (key-value) | Stores movie records and links them through the REST API with curl |
| [riak-mapreduce-stocks](riak-mapreduce-stocks/) | Riak | MapReduce queries in JavaScript over 1,400 days of Google stock prices, such as finding every day the low fell under $450 |
| [mongodb-blog-data](mongodb-blog-data/) | MongoDB (document) | Creates users, posts and comments and queries them |
| [mongodb-mapreduce-phones](mongodb-mapreduce-phones/) | MongoDB | Generates phone number documents and summarizes them with MapReduce |
| [hbase-wiki](hbase-wiki/) | HBase (wide column) | Builds a versioned wiki table with a JRuby helper that writes many columns at once |
| [hbase-xml-import](hbase-xml-import/) | HBase | Streams a USDA food XML file into a compressed table with Bloom filters |
| [neo4j-family-graph](neo4j-family-graph/) | Neo4j (graph) | Models a family tree with Cypher and queries relationships |
| [couchdb-restaurants](couchdb-restaurants/) | CouchDB (document) | Creates a database and restaurant documents through the HTTP API |

## What was provided
Dr. Tulio Llosa provided the lab templates, the data files (`goog.csv`, `Food_Display_Table.xml`), the Riak loader `load_data.erl`, and the HBase files marked `DO NOT EDIT` (`base.txt`, `result.txt`), which the course's automatic grader used. The `.sh`, `.js`, `.rb` and `.cypher` scripts are my work.
