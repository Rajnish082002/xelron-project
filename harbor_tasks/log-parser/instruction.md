# Log Parser Task

You are given a log file at `/app/application.log` that contains log entries with different severity levels (DEBUG, INFO, WARNING, ERROR).

Your task is to parse this log file, extract all ERROR-level entries, and write them to a JSON file with structured information.

## Input

The input file is located at `/app/application.log` and contains log entries in the following format:

```
[2024-01-15 10:23:45] INFO: Application started successfully
[2024-01-15 10:24:01] DEBUG: Database connection established
[2024-01-15 10:25:30] ERROR: Failed to connect to payment gateway - Connection timeout
[2024-01-15 10:26:15] WARNING: High memory usage detected (85%)
[2024-01-15 10:27:45] ERROR: User authentication failed - Invalid credentials for user john@example.com
```

Each log entry has the format:
```
[YYYY-MM-DD HH:MM:SS] LEVEL: Message
```

## Output

You must create an output file at `/app/errors.json` that contains a JSON array of all ERROR-level log entries.

For each ERROR entry, extract:
- `timestamp`: The date and time of the log entry
- `level`: The log level (should always be "ERROR")
- `message`: The error message text

For the example input above, the expected output should be:
```json
[
  {
    "timestamp": "2024-01-15 10:25:30",
    "level": "ERROR",
    "message": "Failed to connect to payment gateway - Connection timeout"
  },
  {
    "timestamp": "2024-01-15 10:27:45",
    "level": "ERROR",
    "message": "User authentication failed - Invalid credentials for user john@example.com"
  }
]
```

## Requirements

1. Read the log file from `/app/application.log`
2. Parse each log entry to extract timestamp, level, and message
3. Filter only the entries where the level is "ERROR"
4. Create a JSON array with structured data for each ERROR entry
5. Write the JSON array to `/app/errors.json`
6. The output JSON should be properly formatted and parseable

## Notes

- Use absolute paths: `/app/application.log` and `/app/errors.json`
- Only include ERROR-level entries in the output
- Preserve the order of error entries as they appear in the log
- The output must be valid JSON
- Handle log entries with various message formats and special characters
- If there are no ERROR entries, output an empty JSON array `[]`
