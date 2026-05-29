<?php require_once('function.php');
// print_r($_POST);
 extract($_POST);
?>

<style>
td,th{
	padding:5px;
	font-family:calibri;
}
</style>
<script>
    
function exportxls()
{
    var tab_text="<table border='1px'><tr>";
    var textRange; var j=0;
    tab = document.getElementById('data_tbl'); // id of table

    for(j = 0 ; j < tab.rows.length ; j++) 
    {     
        tab_text=tab_text+tab.rows[j].innerHTML+"</tr>";
        //tab_text=tab_text+"</tr>";
    }

    tab_text=tab_text+"</table>";
   // tab_text= tab_text.replace(/<A[^>]*>|<\/A>/g, "");//remove if u want links in your table
    tab_text= tab_text.replace(/<img[^>]*>/gi,""); // remove if u want images in your table
    tab_text= tab_text.replace(/<input[^>]*>|<\/input>/gi, ""); // reomves input params

    var ua = window.navigator.userAgent;
    var msie = ua.indexOf("MSIE "); 

    if (msie > 0 || !!navigator.userAgent.match(/Trident.*rv\:11\./))      // If Internet Explorer
    {
        txtArea1.document.open("txt/html","replace");
        txtArea1.document.write(tab_text);
        txtArea1.document.close();
        txtArea1.focus(); 
        sa=txtArea1.document.execCommand("SaveAs",true,"export.xls");
    }  
    else                 //other browser not tested on IE 11
        sa = window.open('data:application/vnd.ms-excel,' + encodeURIComponent(tab_text));  

    return (sa);
}

</script>
	<center>
	<button class='print' onclick="this.style.visibility = 'hidden'; window.print();"> Print </button>
	<button class='print' onclick="exportxls()"> Export to XLS </button>
	</center>
     <title> Demand List of <?php echo $student_class ." - " . $student_section; ?> upto  <?= end($fee_month) ?> </title>
        	 	
	<table id="data_tbl" class="table table-bordered table-hover display nowrap margin-top-10" rules='all' border='1' align='center'>
			<thead>
	<tr>
		<td colspan='10' align='center'> 
		<h2 style='display:inline;'><?= $aff_to ?> </h2> <br>
		<?= $full_name ?> <br>
		<b> Computer Dues List of <?php echo $student_class ." - " . $student_section; ?> upto  <?= end($fee_month) ?> </b><br>
		<small><i> Print Date & Time <?= $current_date_time; ?> </i></small>
		</td>
	</tr>
		<tr>
	<th> Admission No. </th>
	<th> Class </th>
	<th> Section </th>
	<th> Student Name </th>
	<th> Father's Name </th>
	<th> Mobile No. </th>
	<!-- <th> Till Month</th> -->
	<th> Prev. Dues </th>
	<th> Current Dues </th>
	<th> Total </th>
	<th> Remarks</th>
	</tr>
	</thead>
	<tbody>
<?php
//$all_data = get_all('student','*', array('student_class'=>$student_class,'student_section'=>$student_section, 'status'=>'ACTIVE'));
//$student_type = "'" . implode("','", $student_type) . "'";
if($student_section =='' and $student_class =='')
{
    $sql ="select * from student where finance_type='NORMAL' and  status ='ACTIVE' order by student_class,student_section, student_name ";

}
else if($student_admission <>'')
{
    $sql = " select * from student where finance_type='NORMAL' and status ='ACTIVE' and student_admission in ($student_admission)  order by student_class,student_section, student_name";
    
}
else if($student_section =='')
{
    $sql ="select * from student where finance_type='NORMAL' and  student_class = '$student_class'  and  status ='ACTIVE'  order by student_class.student_section, student_name";

}
else{
    
$sql ="select * from student where finance_type='NORMAL' and   student_class = '$student_class' and student_section ='$student_section'  and  status ='ACTIVE'  order by student_class,student_section, student_name";

}
$all_data = direct_sql($sql);
$ttotal=0;
if($all_data['count']>0)
foreach($all_data['data'] as $student)
{
	
$student_id = $student['id'];
$student = get_data('student', $student_id)['data'];
$student_name =$student['student_name'];
$student_class =$student['student_class'];
$student_mobile =$student['student_mobile'];
$dues_details = nmonth_fee($student_id, $fee_month);
$prev_dues = get_data('student_fee',$student_id,'current_dues','student_id')['data'];
$total = $dues_details['total'] +$prev_dues;

$ttotal += $total;
if($total>0){
?>

		<tr class='odd gradeX'>
			
			<td ><?php echo $student['student_admission']; ?></td>
			<td ><?php echo $student['student_class']; ?></td>
			<td ><?php echo $student['student_section']; ?></td>
			<td ><?php echo $student['student_name']; ?></td>
			<td ><?php echo $student['student_father']; ?></td>
			<td ><?php echo $student['student_mobile'] ; ?></td>
			<!--<td ><?php echo implode(',',$fee_month); ?></td> -->
			<td ><?php echo $prev_dues; ?></td>
			<td> <?php echo $dues_details['total']; ?> </td>
			
			<td> <?php echo $total; ?> </td>
			<td> <?php echo $remarks; ?> </td>
			
		
		</tr>
<?php

}
        if($_POST['send_sms'] =="yes")
        {
            $mlist = implode(',',$fee_month);
            $sms = "Dear Parent Kindly pay Rs. $total as the tuition fee of class $student_class of the month $mlist \nRegards $inst_name Via Bine";
            $te_id='1507163688600398912';
            send_msg($student_mobile, $sms, $te_id);
        }
	
 }
 
 ?>
 <tr>
		<td colspan='8' > Total </td>
		<td> <?= $ttotal ?> </td>
</tbody>

<tfoot>
	
</tfoot>
</table>

 </div>
                            
                      
            </div>
            </div>
            </div>

        </div>
        <!-- end page-wrapper -->

    </div>
    <!-- end wrapper -->
</section>
</div>
   
   <script>
   document.title ='<?php echo "Demand List of ". $student_class ." - " . $student_section . " Up to ".end($fee_month) ?>'
   </script>