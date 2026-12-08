#!/usr/bin/env bash

#Add your curl statements here

curl -Ssf -X PUT http://couchdb:5984/restaurants

curl -Ssf -X PUT http://couchdb:5984/restaurants/taste_of_thai -H "Content-Type: application/json" -d '{"_id":"taste_of_thai","name":"Taste of Thai","food_type":["Thai"],"phonenumber":"555-111-1111","website":"https://tasteofthai.example.com"}'

curl -Ssf -X PUT http://couchdb:5984/restaurants/atlanta_grill -H "Content-Type: application/json" -d '{"_id":"atlanta_grill","name":"Atlanta Grill","food_type":["American"],"phonenumber":"555-222-2222","website":"https://atlantagrill.example.com"}'

curl -Ssf -X PUT http://couchdb:5984/restaurants/casa_mexicana -H "Content-Type: application/json" -d '{"_id":"casa_mexicana","name":"Casa Mexicana","food_type":["Mexican"],"phonenumber":"555-333-3333","website":"https://casamexicana.example.com"}'



#DO NOT REMOVE
curl -Ssf -X PUT http://couchdb:5984/restaurants/_design/docs -H "Content-Type: application/json" -d '{"views": {"all": {"map": "function(doc) {emit(doc._id, {rev:doc._rev, name:doc.name, food_type:doc.food_type, phonenumber:doc.phonenumber, website:doc.website})}"}}}'
curl -Ssf -X GET http://couchdb:5984/restaurants/_design/docs/_view/all
