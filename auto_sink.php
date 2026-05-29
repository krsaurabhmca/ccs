<?php

// XAMPP database connection details
$localhost = 'localhost';
$xamppUsername = 'root';
$xamppPassword = '';
$xamppDatabase = 'offerplant_ccs';

// Remote MySQL server connection details
$remoteHost = '31.170.167.1';
$remoteUsername = 'u673864504_offline';
$remotePassword = '@User_2001';
$remoteDatabase = 'u673864504_offline';

// Connect to XAMPP database
$xamppConnection = new mysqli($localhost, $xamppUsername, $xamppPassword, $xamppDatabase);

// Check XAMPP database connection
if ($xamppConnection->connect_error) {
    die("XAMPP Database Connection Failed: " . $xamppConnection->connect_error);
}

// Connect to remote MySQL server
$remoteConnection = new mysqli($remoteHost, $remoteUsername, $remotePassword, $remoteDatabase);

// Check remote MySQL server connection
if ($remoteConnection->connect_error) {
    die("Remote MySQL Connection Failed: " . $remoteConnection->connect_error);
}

// Get list of tables from XAMPP database
$tablesQuery = "SHOW TABLES";
$tablesResult = $xamppConnection->query($tablesQuery);

if ($tablesResult) {
    while ($tableRow = $tablesResult->fetch_row()) {
        $tableName = $tableRow[0];
        syncData($xamppConnection, $remoteConnection, $tableName);
    }
} else {
    echo "Error fetching tables from XAMPP database: " . $xamppConnection->error;
}

// Close connections
$xamppConnection->close();
$remoteConnection->close();

// Function to sync data
function syncData($sourceConnection, $destinationConnection, $tableName) {
    $query = "SELECT * FROM $tableName";
    $result = $sourceConnection->query($query);

    if ($result) {
        while ($row = $result->fetch_assoc()) {
            $primaryKeyValue = $row['id']; // replace with your actual primary key column name
           
            // Check if the record with the same primary key exists in the destination
            $checkQuery = "SELECT * FROM $tableName WHERE id = '$primaryKeyValue'";
            $checkResult = $destinationConnection->query($checkQuery);

            if ($checkResult->num_rows > 0) {
                // Record with the same primary key exists, update the record
                $updateQuery = "UPDATE $tableName SET column1 = '" . $row['column1'] . "', column2 = '" . $row['column2'] . "' WHERE id = '$primaryKeyValue'";
                $destinationConnection->query($updateQuery);
            } else {
                // Record with the same primary key doesn't exist, insert the record
                $columns = implode(", ", array_keys($row));
                $values = "'" . implode("', '", array_values($row)) . "'";
                $insertQuery = "INSERT INTO $tableName ($columns) VALUES ($values)";
                $destinationConnection->query($insertQuery);
            }
        }

        echo "Data Sync for $tableName Successful!\n";
    } else {
        echo "Error fetching data from $tableName: " . $sourceConnection->error . "\n";
    }
}