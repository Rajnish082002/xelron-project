# CSV to JSON Converter Task

You are given a CSV (Comma-Separated Values) file at `/app/input.csv` that contains tabular data with headers.

Your task is to convert this CSV file into a JSON array of objects, where each row becomes a JSON object with keys matching the CSV headers.

## Input

The input file is located at `/app/input.csv` and contains a CSV with headers in the first row.

Example input:
```csv
name,age,city,country
Alice,30,New York,USA
Bob,25,London,UK
Charlie,35,Tokyo,Japan
```

## Output

You must create an output file at `/app/output.json` that contains a JSON array representing the CSV data.

For the example input above, the expected output should be:
```json
[
  {
    "name": "Alice",
    "age": "30",
    "city": "New York",
    "country": "USA"
  },
  {
    "name": "Bob",
    "age": "25",
    "city": "London",
    "country": "UK"
  },
  {
    "name": "Charlie",
    "age": "35",
    "city": "Tokyo",
    "country": "Japan"
  }
]
```

## Requirements

1. Read the CSV file from `/app/input.csv`
2. Parse the CSV with the first row as headers
3. Convert each data row into a JSON object with header keys
4. Create a JSON array containing all the row objects
5. Write the JSON array to `/app/output.json`
6. The output JSON should be properly formatted and parseable

## Notes

- Use absolute paths: `/app/input.csv` and `/app/output.json`
- The first row of the CSV contains the column headers
- Handle proper CSV parsing (quoted fields, commas within fields)
- The output must be valid JSON
- Preserve the order of rows from the CSV
