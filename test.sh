#!/usr/bin/env bash
set -u

passed=0
failed=0

check() {
    local label="$1"
    local expected="$2"
    local expected_status="$3"
    shift 3

    local actual
    local status=0
    actual=$("$@" 2>&1) || status=$?

    if [[ "$actual" == "$expected" && "$status" -eq "$expected_status" ]]; then
        printf "PASS: %s\n" "$label"
        passed=$((passed + 1))
    else
        printf "FAIL: %s\n" "$label"
        printf "Expected output: %s\n" "$expected"
        printf "Actual output:   %s\n" "$actual"
        printf "Expected status: %s; actual status: %s\n" "$expected_status" "$status"
        failed=$((failed + 1))
    fi
}

hydrogen="The element with atomic number 1 is Hydrogen (H). It's a nonmetal, with a mass of 1.008 amu. Hydrogen has a melting point of -259.1 celsius and a boiling point of -252.9 celsius."
fluorine="The element with atomic number 9 is Fluorine (F). It's a nonmetal, with a mass of 18.998 amu. Fluorine has a melting point of -220 celsius and a boiling point of -188.1 celsius."
neon="The element with atomic number 10 is Neon (Ne). It's a nonmetal, with a mass of 20.18 amu. Neon has a melting point of -248.6 celsius and a boiling point of -246.1 celsius."
not_found="I could not find that element in the database."
no_argument="Please provide an element as an argument.
Usage: ./element.sh <atomic-number|symbol|name>"
too_many="Please provide exactly one element argument.
Usage: ./element.sh <atomic-number|symbol|name>"

check "No argument" "$no_argument" 2 ./element.sh
check "Multiple arguments" "$too_many" 2 ./element.sh H He
check "Hydrogen by number" "$hydrogen" 0 ./element.sh 1
check "Hydrogen by symbol" "$hydrogen" 0 ./element.sh H
check "Hydrogen by name" "$hydrogen" 0 ./element.sh Hydrogen
check "Hydrogen lowercase" "$hydrogen" 0 ./element.sh hydrogen
check "Fluorine by number" "$fluorine" 0 ./element.sh 9
check "Fluorine by symbol" "$fluorine" 0 ./element.sh F
check "Fluorine by name" "$fluorine" 0 ./element.sh Fluorine
check "Neon by number" "$neon" 0 ./element.sh 10
check "Neon by symbol" "$neon" 0 ./element.sh Ne
check "Neon by name" "$neon" 0 ./element.sh Neon
check "Unknown number" "$not_found" 1 ./element.sh 1000
check "Unknown symbol" "$not_found" 1 ./element.sh XYZ
check "Unknown name" "$not_found" 1 ./element.sh Unobtainium
check "SQL metacharacters stay data" "$not_found" 1 ./element.sh "H' OR '1'='1"

printf "\n%d tests passed, %d failed.\n" "$passed" "$failed"
[[ "$failed" -eq 0 ]]
