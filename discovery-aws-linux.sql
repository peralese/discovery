/* ================================
   SYSTEM INFORMATION
   ================================ */
SELECT * FROM os_version;
SELECT * FROM system_info;
SELECT * FROM cpu_info;
SELECT * FROM memory_info;
SELECT * FROM uptime;

/* ================================
   FILESYSTEM / DISKS
   ================================ */
SELECT * FROM mounts;
SELECT * FROM block_devices;
SELECT * FROM disk_encryption;
SELECT * FROM partitions;

/* ================================
   NETWORK INFORMATION
   ================================ */
SELECT * FROM interface_addresses;
SELECT * FROM interface_details;
SELECT * FROM routes;
SELECT * FROM listening_ports;

/* ================================
   INSTALLED SOFTWARE / PACKAGES
   ================================ */
SELECT * FROM rpm_packages;
SELECT * FROM osquery_info;

/* ================================
   SERVICES / DAEMONS
   ================================ */
SELECT * FROM systemd_units;
SELECT * FROM systemd_units WHERE active_state = 'active';
SELECT * FROM processes;

/* ================================
   USERS & GROUPS
   ================================ */
SELECT * FROM users;
SELECT * FROM groups;
SELECT * FROM user_groups;

/* ================================
   HARDWARE INFORMATION
   ================================ */
SELECT * FROM pci_devices;
SELECT * FROM usb_devices;

/* ================================
   SECURITY / LOGIN / OS EVENTS
   ================================ */
SELECT * FROM last;            -- Who logged in
SELECT * FROM logged_in_users; -- Current sessions
SELECT * FROM sudoers;         -- Sudo config
SELECT * FROM shadow;          -- Password aging (requires root)
SELECT * FROM etc_services;

