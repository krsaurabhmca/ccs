<?php
require_once('function.php');
verify_request();
$rid = $_REQUEST['receipt_id'];

if(get_data('inc_details',$rid)['count'] >0)
{
$row = get_data('inc_details',$rid)['data'];

if($_SESSION['user_id'] <>''){
?>
<title> Income Receipt No.  <?php echo $rid; ?> </title>
<script type="text/javascript" src="js/towords.js"></script>
<style>
body{
	font-family:calibri,arial, time new roman;
	font-size:10px;
	padding:0px;
	margin:0px;
}
.cancel, .CANCEL{
    text-decoration: line-through;
    color:red;
}
td{
   font-weight:300; 
	font-size:14px;
	padding:5px 8px;
}
td .head{
	font-size:11px;
}
.btn{
	border:solid 1px #ddd;
	padding:4px;
	margin:10px;
	background:#f5f5f5;
	text-decoration:none;
	color:#222;
	text-transform:uppercase;
	font-weight:800;
}
.no-print{
    padding:15px 50px;
    width:450px;
}
.name{
	display:inline;
	font-size:16px;
	line-height:24px;
	font-weight:800;
}
@media print {
         .btn{display:none;}
      }	
/* @media print{@page {size: landscape}} */
</style>
<?php if( $_SESSION['user_id'] <>'' ) {?>
	<div class='no-print'>
			<a href='collect_fee' class='btn' accesskey ='n' > New Payment (Use Alt+N) </a>
			<a href='' class='btn' onClick='window.print()'>  PRINT (Use Ctrl +P) </a>
	</div>
	<table  border='1'  rules ='all' cellpadding='5px' width='450px' align='right'>
<?php } else{ ?> 
<br> <br>
<table  border='1'  rules ='all' cellpadding='5px' width='70%' align='center'>
<?php } ?>  
 
	<thead>
		<tr>
			<td colspan='5' align='center' class='head'> 
				
				<?php echo $full_name; ?> <br>
				<span style='font-size:18px;font-weight:600;'> <?php echo $aff_to; ?>  </span><br>
				INCOME  RECEIPT <?= (isset($_GET['type']))?"(".$_GET['type'].")":'';?> <br>
				Session : <?= $current_session ?>
				<!-- <?php echo $inst_address1; ?><br>
				<?php echo $inst_address2; ?> <br> -->
				
			</td>
		</tr>
		<tr bgcolor='#f5f5f5'>
			<td colspan='3'> Receipt No. : <b class='<?php echo $row['status']; ?>'><?php echo $rid . "-".   $row['status']; ?> </b></td>
			<td align='right' colspan='2'><?php echo date('d-M-Y', strtotime($row['txn_date'])); ?></td>
		</tr>
		
	</thead>
	<tbody >
		
		<tr>
			<td colspan='5' height='140px' valign='top'>
			<table width='100%' border='0' rules='cols'>
				<tr>
					<th>Description</th>
					<th>Mode</th>
					<th>Amount</th>
				</tr>
				<tr>
					<td><?= $row['txn_remarks']?></td>
					<td><?= $row['txn_mode']?></td>
					<td><?= $row['txn_amount']?></td>
					
				</tr>
				
			</table>
			</td>
		</tr>
		
		<tr>
			<td colspan='4' align='right'> Total </td> <td align='right'>
			<?php $foo = round(($row['txn_amount']),2); ?>
			<?php echo number_format((float)$foo, 2, '.', '');  ?>
			</td>
		</tr>
	
	
		
		<tr>
			<td colspan='5' style='text-transform:capitalize' >
			<script> var words =toWords(<?php echo $foo;?>); document.write("<div class='t'><b>In Words : </b>"+words+" rupees only </div>"); </script>
			</td>
		</tr>

	<tr>
	<td colspan='5' align='right' height='80px'>
	Signature
	</td>
	</tr>
	<!--<tr>
		<td colspan='2'> Issued by : <?php echo get_data('user',get_data('inc_details',$rid,'created_by')['data'],'user_name')['data']; ?>
		</td >
		<td colspan='3' align='right'>
		Authorised Signatory 
		</td>
	</tr>-->
	
	
	</table>
    <br>

<?php } } ?>