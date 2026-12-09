#!/bin/bash

passed=0
failed=0

check() {
    local label="$1"
    local expected="$2"
    shift 2

    local actual
    actual=$("$@" 2>&1)

    if [[ "$actual" == "$expected" ]]; then
        echo "PASS: $label"
        ((passed++))
    else
        echo "FAIL: $label"
        echo "Expected: $expected"
        echo "Actual: $actual"
        ((failed++))
    fi
}

hydrogen="The element with atomic number 1 is Hydrogen (H). It's a nonmetal, with a mass of 1.008 amu. Hydrogen has a melting point of -259.1 celsius and a boiling point of -252.9 celsius."

fluorine="The element with atomic number 9 is Fluorine (F). It's a nonmetal, with a mass of 18.998 amu. Fluorine has a melting point of -220 celsius and a boiling point of -188.1 celsius."

neon="The element with atomic number 10 is Neon (Ne). It's a nonmetal, with a mass of 20.18 amu. Neon has a melting point of -248.6 celsius and a boiling point of -246.1 celsius."

not_found="I could not find that element in the database."

check "No argument" "Please provide an element as an argument." ./element.sh
check "Hydrogen by number" "$hydrogen" ./element.sh 1
check "Hydrogen by symbol" "$hydrogen" ./element.sh H
check "Hydrogen by name" "$hydrogen" ./element.sh Hydrogen
check "Hydrogen lowercase" "$hydrogen" ./element.sh hydrogen

check "Fluorine by number" "$fluorine" ./element.sh 9
check "Fluorine by symbol" "$fluorine" ./element.sh F
check "Fluorine by name" "$fluorine" ./element.sh Fluorine

check "Neon by number" "$neon" ./element.sh 10
check "Neon by symbol" "$neon" ./element.sh Ne
check "Neon by name" "$neon" ./element.sh Neon

check "Unknown number" "$not_found" ./element.sh 1000
check "Unknown symbol" "$not_found" ./element.sh XYZ
check "Unknown name" "$not_found" ./element.sh Unobtainium

echo
echo "$passed tests passed, $failed failed."

[[ "$failed" -eq 0 ]]
