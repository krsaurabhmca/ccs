<?php require_once('function.php');
 print_r($_POST);
 extract($_POST);

echo school_dues($fee_month);

?>
