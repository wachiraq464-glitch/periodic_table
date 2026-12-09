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
        echo "Actual:   $actual"
        ((failed++))
    fi
}

hydrogen="The element with atomic number 1 is Hydrogen (H). It's a nonmetal, with a mass of 1.008 amu. Hydrogen has a melting point of -259.1 celsius and a boiling point of -252.9 celsius."

not_found="I could not find that element in the database."

check "No argument" "Please provide an element as an argument." ./element.sh

check "Atomic number" "$hydrogen" ./element.sh 1
check "Symbol" "$hydrogen" ./element.sh H
check "Element name" "$hydrogen" ./element.sh Hydrogen

check "Unknown number" "$not_found" ./element.sh 1000
check "Unknown symbol" "$not_found" ./element.sh XYZ

echo
echo "$passed tests passed, $failed failed."

[[ "$failed" -eq 0 ]]
