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
SELECT * FROM logical_drives;
SELECT * FROM partitions;
SELECT * FROM bitlocker_info;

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
SELECT * FROM programs;
SELECT * FROM osquery_info;

/* ================================
   SERVICES / TASKS / PROCESSES
   ================================ */
SELECT * FROM services;
SELECT * FROM scheduled_tasks;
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
SELECT * FROM usb_devices;

/* ================================
   SECURITY / LOGIN / OS EVENTS
   ================================ */
SELECT * FROM logon_sessions;   -- Session history/metadata
SELECT * FROM logged_in_users;  -- Current sessions
SELECT * FROM user_privileges;

