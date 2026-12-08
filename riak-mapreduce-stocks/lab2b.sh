#Load the data into Riak 
./lab2b/load_data.erl ./lab2b/goog.csv

#Return the entire data set
curl -vSsf -X POST http://riak:8098/mapred -H 'Content-Type: application/json' -d \
'{"inputs":"goog",
"query":[{"map":{"language":"javascript",
"name":"Riak.mapValuesJson",
"keep":true}}]}'

printf "\n\n<--- Curl command below to: 1. A map-only query for finding all days where the low is less than $450.00. --->\n"
curl -vsSf -X POST http://riak:8098/mapred -H 'Content-Type: application/json' -d \
'{"inputs":"goog",
  "query":[{"map":{"language":"javascript",
  "source":"function(v){ var d = JSON.parse(v.values[0].data); if(parseFloat(d.Low) < 450){ return [[v.key,d.Low]]; } else { return []; }}",
  "keep":true}}]}'

printf "\n\n<--- Curl command below to: 2. A map-only query for finding all days where the close was lower than the open --->\n"
curl -vsSf -X POST http://riak:8098/mapred -H 'Content-Type: application/json' -d \
'{"inputs":"goog",
  "query":[{"map":{"language":"javascript",
  "source":"function(v){ var d = JSON.parse(v.values[0].data); if(parseFloat(d.Close) < parseFloat(d.Open)){ return [[v.key,d.Open,d.Close]]; } else { return []; }}",
  "keep":true}}]}'


