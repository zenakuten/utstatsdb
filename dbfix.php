<?php
// Database schema fix - adds missing columns to existing tables
// Run this once from the browser, then delete it

require("includes/statsdb.inc.php");
require("includes/logsql.php");

echo "<pre>\n";
echo "Database Schema Fix\n";
echo "====================\n\n";

$link = sql_connect();

// Read all SQL schema files and compare with actual database
$schemadir = "tables/mysql/";
$files = glob($schemadir . "*.sql");

$total_added = 0;

foreach ($files as $file) {
  $sql = file_get_contents($file);

  // Extract table name
  if (!preg_match('/CREATE TABLE %dbpre%(\w+)/', $sql, $m))
    continue;
  $table = $dbpre . $m[1];

  // Extract columns from schema file
  $schema_cols = array();
  preg_match_all('/^\s+(\w+)\s+(int|bigint|decimal|float|varchar|text)\s*(\([^)]+\))?\s*(unsigned)?\s*(NOT NULL)?\s*(?:default\s+(.+?))?$/m', $sql, $matches, PREG_SET_ORDER);
  foreach ($matches as $col) {
    $name = $col[1];
    $type = $col[2];
    $size = isset($col[3]) ? $col[3] : '';
    $unsigned = isset($col[4]) ? ' ' . $col[4] : '';
    $notnull = isset($col[5]) ? ' NOT NULL' : '';
    $default = isset($col[6]) ? ' default ' . $col[6] : '';
    $schema_cols[$name] = $type . $size . $unsigned . $notnull . $default;
  }

  // Get actual columns from database
  $result = sql_queryn($link, "SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA='{$SQLdb}' AND TABLE_NAME='$table' ORDER BY ORDINAL_POSITION");
  if (!$result) {
    echo "Skipping $table (not found)\n";
    continue;
  }
  $db_cols = array();
  while ($row = sql_fetch_row($result))
    $db_cols[] = $row[0];
  sql_free_result($result);

  if (empty($db_cols)) {
    echo "Skipping $table (table does not exist)\n";
    continue;
  }

  // Find missing columns
  $missing = array();
  $prev_col = null;
  foreach ($schema_cols as $colname => $coldef) {
    if (!in_array($colname, $db_cols)) {
      $missing[$colname] = array('def' => $coldef, 'after' => $prev_col);
    }
    $prev_col = $colname;
  }

  if (!empty($missing)) {
    echo "$table: " . count($missing) . " missing column(s)\n";
    foreach ($missing as $colname => $info) {
      $alter = "ALTER TABLE $table ADD COLUMN $colname {$info['def']}";
      if ($info['after'])
        $alter .= " AFTER {$info['after']}";
      echo "  Adding $colname... ";
      $result = sql_queryn($link, $alter);
      if ($result || $result === true) {
        echo "OK\n";
        $total_added++;
      } else {
        echo "FAILED\n";
      }
    }
  }
}

echo "\nDone. Added $total_added columns total.\n";
echo "</pre>\n";

sql_close($link);
?>
