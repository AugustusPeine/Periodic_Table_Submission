#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

#No input given
if [[ "$1" == "" ]]; then
  echo "Please provide an element as an argument."
  exit
fi

#If input is number...
if echo "$1" | grep -qE '^[0-9]+$'; 
then
  #Save results
  RESULT=$($PSQL "SELECT elements.atomic_number, elements.name, elements.symbol, types.type, properties.atomic_mass, properties.melting_point_celsius, properties.boiling_point_celsius FROM elements JOIN properties ON elements.atomic_number = properties.atomic_number JOIN types ON properties.type_id = types.type_id WHERE elements.atomic_number = $1;")

else
  #If input not number save results
  RESULT=$($PSQL "SELECT elements.atomic_number, elements.name, elements.symbol, types.type, properties.atomic_mass, properties.melting_point_celsius, properties.boiling_point_celsius FROM elements JOIN properties ON elements.atomic_number = properties.atomic_number JOIN types ON properties.type_id = types.type_id WHERE elements.symbol ILIKE '$1' OR elements.name ILIKE '$1';")
fi

#If number or string of element does not exist tell user
if [[ "$RESULT" == "" ]]; then
  echo "I could not find that element in the database."

else
  #Format and save each characteristic into variable
  ATOMIC_NUMBER=$(echo "$RESULT" | cut -d '|' -f 1)
  NAME=$(echo "$RESULT" | cut -d '|' -f 2)
  SYMBOL=$(echo "$RESULT" | cut -d '|' -f 3)
  TYPE=$(echo "$RESULT" | cut -d '|' -f 4)
  MASS=$(echo "$RESULT" | cut -d '|' -f 5)
  MELTING_POINT=$(echo "$RESULT" | cut -d '|' -f 6)
  BOILING_POINT=$(echo "$RESULT" | cut -d '|' -f 7)

  #Display output to user
  echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
fi
