#!/usr/bin/env bash

if [[ $# -eq 0 || -z "$1" ]]; then
    printf '%s\n' "Please provide an element as an argument."
    exit 0
fi

if ! command -v psql >/dev/null 2>&1; then
    printf '%s\n' "psql is required but was not found in PATH." >&2
    exit 127
fi

if result=$(psql -X -q -A -t -F '|' \
    -U freecodecamp \
    -d periodic_table \
    -v ON_ERROR_STOP=1 \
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
); then
    :
else
    status=$?
    printf '%s\n' "Unable to query the periodic_table database." >&2
    exit "$status"
fi

if [[ -z "$result" ]]; then
    printf '%s\n' "I could not find that element in the database."
    exit 0
fi

IFS='|' read -r number name symbol type mass melting boiling <<< "$result"

printf "The element with atomic number %s is %s (%s). It's a %s, with a mass of %s amu. %s has a melting point of %s celsius and a boiling point of %s celsius.\n" \
    "$number" "$name" "$symbol" "$type" "$mass" "$name" "$melting" "$boiling"
