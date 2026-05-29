<?php
require_once('function.php');
//print_r($_REQUEST);
extract($_REQUEST);
?>

<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.0/jquery.min.js"></script>
<script type="text/javascript" src="js/towords.js"></script>
<script>
	$(document).ready(function() {
		$("#btn1").click(function() {

			$(".total").filter(function() {
				return $(this).text() == 0;
			}).closest("table").hide(500); //css("color", "red");

		});

	});
</script>


<style>
body{
	font-family:calibri,arial, time new roman;
	font-size:12px;
	padding:0px;
	margin:0px;
	
}
td{
   font-weight:300;
	font-size:13px;   
}
.outer{
	float:left;
	margin:20px 10px;
	height:450px;
}
.name{
	diplay:inline;
	font-size:20px;
	line-height:26px;
	font-weight:800;
	color:red;
}
.btn{
		font-size:15px;
		padding:5px;
		text-align:center;
		background:gray;
		color:#fff;
		border-radius:10px;
	 }
@media print {
        .btn{display:none;}
		.outer{
			page-break-inside: avoid;
		} 
      }
</style>

<center><input type='button' id='btn1' class='btn' Value=' Click to Remove All Student Have No Dues'></center>
<br>
<?php

$res = get_all('student','*',array('student_class'=>$student_class,'student_section'=>$student_section, 'student_section'=>$student_section,'finance_type'=>'NORMAL', 'status'=>'ACTIVE'));

foreach($fee_month as $cmonth)
	{
	    $selected_month[] = $cmonth; 
	    if($cmonth == date('F'))
	    {
	        break;
	    }
	}
if($student_admission <>'')
{
  //  $sql = " select * from student where student_class ='$student_class' and student_section ='$student_section' and finance_type='NORMAL' and status ='ACTIVE' and student_roll in ($student_roll)";
    $sql = " select * from student where finance_type='NORMAL' and status ='ACTIVE' and student_admission in ($student_admission)";
    $res = direct_sql($sql);
}
else{
    
$res = get_all('student','*',array('student_class'=>$student_class,'student_section'=>$student_section, 'student_section'=>$student_section,'finance_type'=>'NORMAL', 'status'=>'ACTIVE'));
}
if($res['count']>0)
{
foreach($res['data'] as $student)
{
$student_id = $student['id'];
$student = get_data('student', $student_id)['data'];
$student_name =$student['student_name'];
$student_class =$student['student_class'];
$student_mobile =$student['student_mobile'];
$prev_dues=0;
?>
<title> Demand Bill of <?php echo $student_class . " - ". $student_section; ?> </title>


<table  border='1' align='center' rules ='all' cellpadding='3px' class='outer' width='330px'> 
	<thead>
		<tr>
			<td colspan='5' align='center'> 
				<span class='name'><?php echo $full_name; ?></span><br>
				<b><?php echo $aff_to; ?></b><br>
				<?php echo $inst_address1; ?>,<?php echo $inst_address2; ?> <br>
				<!--<?php echo $inst_contact; ?> | <?php echo $inst_email; ?> <br>
				<?php echo $inst_url; ?> -->
			</td>
		</tr>
		
		<tr>
			<td colspan='5' style='text-align:center; overflow-wrap: break-word;width:320px;'>
			    <b> Demand Bill Upto 
			    <?php // echo add_space(implode(', ',$selected_month)); ?>
			    <?php  echo end($selected_month); ?>
			    </b>
			</td>
		</tr>
	</thead>
	<tbody>
		<tr>
			<td> Name </td> <td colspan='4'><?php echo strtoupper($student['student_name']); ?></td>
		</tr>
		<tr>
			<td> Father's Name </td> <td colspan='4'><?php echo strtoupper($student['student_father']); ?></td>
			
		</tr>
		<tr>
			<td> Adm No.</td> <td colspan='4'><?php echo strtoupper($student['student_admission']); ?></td>
			
		</tr>
		<tr>
			<td> Class/Sec. </td> <td colspan='2'><?php echo strtoupper($student['student_class']); ?>-<?php echo strtoupper($student['student_section']); ?> <b> (<?php echo strtoupper($student['student_type']); ?>) </b></td>
			<td> Roll No. </td> <td><?php echo strtoupper($student['student_roll']); ?></td>
		</tr>
		<tr>
			<td colspan='5' height='150px' valign='top'>
			<table width='320px' border='0' rules='none'>
				
				<?php
				$prev_dues =0;
			
				$prev_dues = intval(get_data('student_fee',$student_id,'current_dues','student_id')['data']);
				if($prev_dues!=0){?>
				<tr>
					<td> Previous Dues </td>
					<td align='right' ><?php echo $prev_dues; ?></td>
				</tr>
				<?php } ?>
				
				<?php 
				
				$all_fee = nmonth_fee($student_id,$selected_month); 
				//print_r($all_fee);
				foreach($all_fee as $key=>$value)
				{
					if($value<>0)
					{
						if($key<>'total')
						{
						echo "<tr><td>". add_space($key) ."</td><td align='right'>". intval($value)."</td></tr>";
						}
					}
				}
				
				?>
				</table>
			</td>
		</tr>
		<tr bgcolor='lightyellow'>
					<td colspan='5' ><center> Please Pay Before : <?php echo date('d-M-Y', strtotime($collection_date)); ?> </center></td>
				</tr>
		<tr>
			<td colspan='4' align='right'><b> Total </b> </td> <td align='right' class='total'><b style='color:red;'><?php echo $total = $prev_dues + $all_fee['total']; ?></b></td>
		</tr>
		
		
		<tr>
			<td colspan='5' style='text-transform:capitalize;overflow:hidden;font-size:12px;' >
			<script> var words =toWords(<?php echo $total;?>); document.write("<b>In Words :</b>"+words+" rupees only"); </script>
			</td>
		</tr>
	
		
		<tr>
		<td colspan='5' style='color:blue;'>
		
			<small>
			<b>Instructions :-</b> </br>
			Late fine (Rs. 50/-) will be charged if not pay before 10th of every month.<br>
			Always update your mobile no. to receive notification. <br> 
			This receipt is auto generated only for information purpose. </br>
		    
		</td>
	</tr>
	
	<tr>
		<td colspan='5'>
		
	
        <?php
            if($send_sms=="yes")
                {
                    $mlist = add_space(implode(', ',$selected_month));
                    $sms = "Dear Parent Kindly pay Rs. $total as the tuition fee of class $student_class of the month $mlist \nRegards $inst_name Via Bine";
                    $te_id='1507163688600398912';
                    send_msg($student_mobile, $sms, $te_id);
                }
        
     ?>
        </td>
	</tr>
	</table>
	<?php  }} ?>