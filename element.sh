#!/bin/bash

if [[ $# -eq 0 ]]; then
    echo "Please provide an element as an argument."
    exit 0
fi

result=$(psql -X -q -A -t -F '|' \
    -U freecodecamp \
    -d periodic_table \
    -v search="$1" <<'SQL'
SELECT
    e.atomic_number,
    e.name,
    e.symbol,
    t.type,
    p.atomic_mass,
    p.melting_point_celsius,
    p.boiling_point_celsius
FROM elements e
JOIN properties p USING (atomic_number)
JOIN types t USING (type_id)
WHERE e.atomic_number::TEXT = :'search'
   OR LOWER(e.symbol) = LOWER(:'search')
   OR LOWER(e.name) = LOWER(:'search')
LIMIT 1;
SQL
)

if [[ -z "$result" ]]; then
    echo "I could not find that element in the database."
    exit 0
fi

IFS='|' read -r number name symbol type mass melting boiling <<< "$result"

echo "The element with atomic number $number is $name ($symbol). It's a $type, with a mass of $mass amu. $name has a melting point of $melting celsius and a boiling point of $boiling celsius."
