# Disk Usage Audit CLI

[![GitHub Repository](https://img.shields.io/badge/GitHub-Repository-181717?style=for-the-badge&logo=github)](https://github.com/Olamideakinade/disk-usage-audit)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](https://opensource.org/licenses/MIT)

![Project Snapshot](preview.svg)

A POSIX-compliant shell script to identify high-consumption directories and find files exceeding a specific size threshold.

## Capabilities
- Sorts directory sizes by depth.
- Filters files based on exact byte thresholds.
- Zero-dependency implementation (relies on standard `du`, `find`, and `sort` utilities).
- Configurable depth for recursive scans.

## Quickstart
```bash
chmod +x audit.sh
./audit.sh /var/log --threshold 50M
```

## Output Example
```text
$ ./audit.sh /home/user/projects --threshold 100M
Checking /home/user/projects...
[!] Large file found: ./node_modules/pkg/dist/bundle.js (142M)
[!] Large file found: ./dist/assets/blob.bin (210M)
Audit complete.
```

## Architecture
- `audit.sh`: Entry point handling argument parsing and shell execution flow.
- `lib/formatter.sh`: Utility functions for human-readable byte conversion.

## License
MIT