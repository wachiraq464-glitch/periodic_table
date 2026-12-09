# Periodic Table Database

A PostgreSQL database and Bash program for looking up chemical elements.

## Requirements

- PostgreSQL
- Bash
- psql command-line client

## Usage

Run the program with an atomic number, symbol, or element name:

```bash
./element.sh 1
./element.sh H
./element.sh Hydrogen
```

Run without an argument to see the usage message.

## Tests

Run the automated tests with:

```bash
./test.sh
```

The test suite checks element lookups, unknown inputs, and expected output.
