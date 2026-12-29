#!/usr/bin/env bash
set -u

usage() {
    echo "Usage: ./element.sh <atomic-number|symbol|name>"
}

if [[ $# -ne 1 ]]; then
    if [[ $# -eq 0 ]]; then
        echo "Please provide an element as an argument."
    else
        echo "Please provide exactly one element argument."
    fi
    usage
    exit 2
fi

if ! command -v psql >/dev/null 2>&1; then
    echo "The psql client is required but was not found." >&2
    exit 2
fi

query="$1"
if [[ -z "$query" ]]; then
    echo "The element argument cannot be empty." >&2
    usage
    exit 2
fi

result=$(psql -X -q -A -t -F '|' \
    -v ON_ERROR_STOP=1 \
    -U "${PGUSER:-freecodecamp}" \
    -d "${PGDATABASE:-periodic_table}" \
    -v search="$query" <<'SQL'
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
) || {
    echo "Database query failed. Check the PostgreSQL service and connection settings." >&2
    exit 2
}

if [[ -z "$result" ]]; then
    echo "I could not find that element in the database."
    exit 1
fi

IFS='|' read -r number name symbol type mass melting boiling <<< "$result"

printf "The element with atomic number %s is %s (%s). It's a %s, with a mass of %s amu. %s has a melting point of %s celsius and a boiling point of %s celsius.\n" \
    "$number" "$name" "$symbol" "$type" "$mass" "$name" "$melting" "$boiling"
