#!/bin/bash
# CSC 561 Lab 2 Part 1 - Movie Rental Database

# Create six movie records
curl -i -X PUT "http://riak:8098/riak/movies/Friday" -H "Content-Type: application/json" -d '{"releasedate":"1995","runningtime":"1:31","genre":"comedy"}'
curl -i -X PUT "http://riak:8098/riak/movies/ComingToAmerica" -H "Content-Type: application/json" -d '{"releasedate":"1988","runningtime":"1:57","genre":"comedy"}'
curl -i -X PUT "http://riak:8098/riak/movies/ThePursuitofHappyness" -H "Content-Type: application/json" -d '{"releasedate":"2006","runningtime":"1:57","genre":"drama"}'
curl -i -X PUT "http://riak:8098/riak/movies/CoachCarter" -H "Content-Type: application/json" -d '{"releasedate":"2005","runningtime":"2:16","genre":"drama"}'
curl -i -X PUT "http://riak:8098/riak/movies/GetOut" -H "Content-Type: application/json" -d '{"releasedate":"2017","runningtime":"1:44","genre":"horror"}'
curl -i -X PUT "http://riak:8098/riak/movies/Us" -H "Content-Type: application/json" -d '{"releasedate":"2019","runningtime":"1:56","genre":"horror"}'

# Delete one movie
curl -i -X DELETE "http://riak:8098/riak/movies/Us"

# Create East branch with its movie links
curl -i -X PUT "http://riak:8098/riak/branches/East" -H "Content-Type: application/json" -H 'Link: </riak/movies/Friday>; riaktag="holds", </riak/movies/ThePursuitofHappyness>; riaktag="holds"' -d '{"name":"East"}'

# Create West branch with its movie links
curl -i -X PUT "http://riak:8098/riak/branches/West" -H "Content-Type: application/json" -H 'Link: </riak/movies/ComingToAmerica>; riaktag="holds", </riak/movies/CoachCarter>; riaktag="holds", </riak/movies/Friday>; riaktag="holds"' -d '{"name":"West"}'

# Create South branch with its movie links
curl -i -X PUT "http://riak:8098/riak/branches/South" -H "Content-Type: application/json" -H 'Link: </riak/movies/GetOut>; riaktag="holds", </riak/movies/CoachCarter>; riaktag="holds"' -d '{"name":"South"}'

# List all Riak buckets
curl -i "http://riak:8098/riak?buckets=true"

# List the movies linked to each branch
curl -i -H 'Accept: multipart/mixed' "http://riak:8098/riak/branches/East?links=holds"
curl -i -H 'Accept: multipart/mixed' "http://riak:8098/riak/branches/West?links=holds"
curl -i -H 'Accept: multipart/mixed' "http://riak:8098/riak/branches/South?links=holds"

# Retrieve the selected movie and its linked branches
curl -i "http://riak:8098/riak/movies/Friday"

# Store the Friday picture in the images bucket
curl -i -X PUT "http://riak:8098/riak/images/Friday" \
  -H "Content-Type: image/jpeg" \
  --data-binary @lab2a/Friday.jpg

# Link the Friday movie to its picture and branches
curl -i -X POST "http://riak:8098/riak/movies/Friday" \
  -H 'Link: </riak/images/Friday>; riaktag="picture", </riak/branches/East>; riaktag="branch", </riak/branches/West>; riaktag="branch"'

# Retrieve Friday's picture and its linked branches
curl -i -H 'Accept: multipart/mixed' \
  "http://riak:8098/riak/movies/Friday/_,picture,1"
curl -i -H 'Accept: multipart/mixed' \
  "http://riak:8098/riak/movies/Friday/_,branch,1"
