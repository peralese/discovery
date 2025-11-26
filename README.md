# OSQuery Discovery Scripts (AWS Linux & Windows)

This repo contains two OSQuery scripts to capture a common set of system inventory details on AWS Linux and Windows hosts.

## Files
- `discovery-aws-linux.sql` — Linux (RPM-based/Amazon Linux) inventory queries.
- `discovery-aws-win.sql` — Windows inventory queries.

## What’s Collected (parity-focused)
- System: OS version, system info, CPU, memory, uptime.
- Storage: mounts/block devices/disk encryption/partitions (Linux); logical drives/partitions/BitLocker info (Windows).
- Network: interface addresses/details, routes, listening ports.
- Software: installed packages (`rpm_packages` on Linux, `programs` on Windows), `osquery_info`.
- Services/Processes: systemd units + processes (Linux); services, scheduled tasks, processes (Windows).
- Users/Groups: users, groups, group memberships.
- Hardware: PCI + USB (Linux); USB (Windows; add `pci_devices` if available).
- Security/Login: logins/sessions and privilege context (`last`/`logged_in_users`/`sudoers`/`shadow`/`etc_services` on Linux; `logon_sessions`/`logged_in_users`/`user_privileges` on Windows).

## Usage
1) Ensure osqueryi is installed on the target host.
2) Run the appropriate script:
   - Linux: `osqueryi --json --line --verbose < discovery-aws-linux.sql`
   - Windows (PowerShell): `osqueryi.exe --json --line --verbose < discovery-aws-win.sql`
3) Collect the output (JSON-friendly for ingestion). Consider redirecting to a file:
   - `... < discovery-aws-linux.sql > linux-inventory.json`
   - `... < discovery-aws-win.sql > windows-inventory.json`

## Notes and Permissions
- Some tables require elevated privileges:
  - Linux: `shadow`, `sudoers` may need root; `disk_encryption` often requires elevated access.
  - Windows: `bitlocker_info` may need admin; `scheduled_tasks` may require elevation depending on configuration.
- If a table isn’t available in your osquery build, remove or comment that query.
- Add `pci_devices` to the Windows script if your build supports it.

## License
MIT - use, modify, and share freely.

## Author

Erick Perales  
IT Architect, Cloud Migration Specialist  
<https://github.com/peralese>

