<?php require_once('function.php');
// print_r($_POST);
 extract($_POST);
 
 $student_id  = $_GET['student_id'];
 $student = get_data('student', $student_id)['data'];
 extract($student);
 
 $fees = get_all('receipt','*',['student_id'=>$student_id]);
 $total=0;
 foreach((array)$fees['data'] as $f)
 {
	 $total = $total + $f['total'];
 }
?>

<style>
td,th{
	padding:15px;
	font-family:calibri;
	font-size:20px;
}
</style>
	<center><button class='print' onclick="this.style.visibility = 'hidden'; window.print();"> Print </button></center>
     <title> Fee Certificate of  <?php echo $student_name; ?> </title>
        	 	
	<table rules='none' border='0' align='center' width='90%'>
			<thead>
	<tr>
		<td colspan='5' align='center'> 
		<span style='font-size:30px;font-weight:800;'><?= $aff_to ?> </span><br>
		<?= $full_name ?> <br>
		<?= $inst_address1 ?><br>
		<!--<small><i> Date :  01-April-<?= date('Y'); ?> - 31-March-<?= date('Y')+1; ?> </i></small>-->
		<hr>
		</td>
	</tr>
	<tr>
	
	<td colspan='5' style='text-align:center;line-height:35px;' >
		<u> TO WHOM IT MAY CONCERN  </u> 
		<div style='text-align:justify;width:700px;margin:auto;'> This is to certify that <b><?= $student_name ?></b>
		mother's name <b><?= $student_mother ?> </b> 
		student of Class <b><?= $student_class ?> </b> Section <b> <?= $student_section ?></b> ward of <b><?= $student_father ?></b> is a regular
		</b> student of the school. During the session <b><?= $current_session ?></b>  his /her computer tuition fee has been paid in the school office Rs. <b> <?= $total ?>.00 </b></p>
	</td>

	<tr height='100px'>
	<td colspan='4' valign='top' style='padding-left:100px'>  
	Date : <?=  date('d-M-Y'); ?><br>
	Office Assistant </td>
	<td valign='top' align='right' style='padding-right:100px;margin-top:-50px;'> Principal </td>
	</tr>
	</table>    
   