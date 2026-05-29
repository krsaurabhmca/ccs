<?php
require_once('function.php');
 //   extract($_POST);

function sync_receipt($student_id){

    global $con;

    // Valid columns in student_fee
    $validCols = [
        'admission_month',
        'january','february','march','april','may','june',
        'july','august','september','october','november','december'
    ];

    // Get receipts of that student
    $sql = "SELECT id, receipt_no, paid_month 
            FROM receipt 
            WHERE student_id = '$student_id' 
            AND status='success'";

    $res = mysqli_query($con, $sql);

    if(mysqli_num_rows($res) == 0){
        return false;
    }

    $updateParts = [];
    $otherArr = [];

    while($row = mysqli_fetch_assoc($res)){

        $receipt_no = $row['receipt_no'];
        $months = array_map('trim', explode(',', $row['paid_month']));

        foreach($months as $m){

            $col = strtolower($m);

            if(in_array($col, $validCols)){

                // Append receipt_no safely
                $updateParts[$col][] = $receipt_no;

            } else {
                $otherArr[] = $m . " ($receipt_no)";
            }
        }
    }

    // Build final update query
    $finalUpdate = [];

    foreach($updateParts as $col => $values){

        $uniqueVals = implode(',', array_unique($values));

        $finalUpdate[] = "$col = 
            IF($col IS NULL OR $col = '', 
                '$uniqueVals', 
                CONCAT($col, ',', '$uniqueVals')
            )";
    }

    // Handle other_month
    if(!empty($otherArr)){

        $otherStr = implode(',', array_unique($otherArr));

        $finalUpdate[] = "other_month = 
            IF(other_month IS NULL OR other_month = '', 
                '$otherStr', 
                CONCAT(other_month, ',', '$otherStr')
            )";
    }

    if(empty($finalUpdate)){
        return false;
    }

    $updateSql = "
        UPDATE student_fee 
        SET ".implode(', ', $finalUpdate).",
            updated_at = NOW()
        WHERE student_id = '$student_id'
    ";

    return mysqli_query($con, $updateSql);
}


sync_receipt(4522);

?>
