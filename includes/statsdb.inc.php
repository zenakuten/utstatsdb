<?php
$dbtype = "MySQL";      // Database type - currently supported: MySQL SQLite.
$dbpre = "ut_";         // Prefix to be prepended to all database table names.
$SQLhost = "localhost"; // The MySQL database host.
$SQLdb = "utstatsdb";   // The MySQL database.
$SQLus = "utstats";     // A MySQL user with SELECT,INSERT,UPDATE,DELETE,CREATE,INDEX grants.
$SQLpw = "statspass";   // The password for the above MySQL user.
$InitPass = "initpass"; // Required for initializing the database tables.
$AutoParse = false;     // Enable to have OLSendLog automatically parse after receiving a new log.
