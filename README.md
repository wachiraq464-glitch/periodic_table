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


## Connection settings

The script uses the standard PostgreSQL environment variables. By default it connects as `freecodecamp` to the `periodic_table` database. Override these with `PGUSER`, `PGDATABASE`, `PGHOST`, and `PGPORT` when needed. Keep credentials outside the script; use your normal PostgreSQL credential configuration.

The program accepts exactly one atomic number, symbol, or element name. Unknown elements return exit status 1; invalid arguments or database errors return exit status 2.
