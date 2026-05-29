<?php require_once('header.php'); ?>
<?php require_once('menu.php'); 
		if(isset($_GET['status']) and $_GET['finance_type'] =='')
		{ 
			$status = $_GET['status'];
			$res= get_all('student','*',array('status'=>$status));
		}
		else if(isset($_GET['finance_type']) and $_GET['status']=='')
		{ 
			$finance_type = $_GET['finance_type'];
			$res= get_all('student','*',array('finance_type'=>$finance_type));
		}
		else if(isset($_GET['status']) and $_GET['finance_type']!='')
		{ 
			$finance_type = $_GET['finance_type'];
			$status = $_GET['status'];
			$res= get_all('student','*',array('status'=>$status,'finance_type'=>$finance_type));
		}
		else{
			$res= get_all('student');
		}
?>
  <!-- Content Wrapper. Contains page content -->
  <div class="content-wrapper">
    <!-- Content Header (Page header) -->
    <section class="content-header">
     <h1> Student Report</h1>
      <ol class="breadcrumb">
        <li class="breadcrumb-item"><a href="#"><i class="fa fa-dashboard"></i> Home</a></li>
        <li class="breadcrumb-item"><a href="#transport">Student</a></li>
        <li class="breadcrumb-item active">Student Report</li>
      </ol>
    </section>
	 <section class="content">
      <div class="row">
        <div class="col-12">
          <div class="box">
            <div class="box-header with-border">
              <h3 class="box-title"> Student Details ( <?php echo $status ." ". $finance_type;?> )</h3>
				<div class="box-tools pull-right">
				<form>
					<select name='status' > 
						<?php dropdown($status_list,$status); ?>
					</select>
					<select name='finance_type' > 
						<?php dropdown($finance_list,$finance_type); ?>
					</select>
					<button class='btn btn-orange'> Show </button>
				</form>
				</div>
			</div>
            <!-- /.box-header -->
            <div class="box-body">
				<div class="table-responsive">
				  <table id="example" class="table table-bordered table-hover display nowrap margin-top-10">
									<thead>
                                        <tr>
                                            
											<th>Session </th>
											<th>Adm No.</th>
											<th>Class </th>
											<th>Roll No.</th>
											<th>Student Name</th>
											<th>Father Name</th>
											<th>Mother Name</th>
											<th>Date of Birth</th>
											<th>Permanent Addres</th>
											<th>Current Addres</th>
											<th>Pincode</th>
											<th>Date of Admission </th>
											<th>Aadhar No. </th>
											<th>Gender </th>
											<th>Category </th>
											<th>Mobile No </th>
											<th>Whatsapp </th>
											<th>Email </th>
											<th>Religion </th>
											<th>Finance Type </th>													
										<th>Status </th>
										
                                        </tr>
                                    </thead>
                                    <tbody>
										<?php 
										
										if($res['count']>0)
										{
										foreach($res['data'] as $row)
										{
										$id =$row['id'];
										$status = $row['status'];
										echo"<tr class='odd gradeX'>";
										
										echo"<td>".$row['student_session']."</td>";
										echo"<td>".$row['student_admission']."</td>";
										echo"<td>".$row['student_class']."-".$row['student_section']."</td>";
										echo"<td>".$row['student_roll']."</td>";
										echo"<td>".$row['student_name']."</td>";
										echo"<td>".$row['student_father']."</td>";
										echo"<td>".$row['student_mother']."</td>";
										echo"<td>".date('d-m-Y', strtotime($row['date_of_birth']))."</td>";
									
										echo"<td>".$row['student_address1']."</td>";
										echo"<td>".$row['student_address2']."</td>";
										echo"<td>".$row['pin_code']."</td>";
										echo"<td>".date('d-m-Y', strtotime($row['date_of_admission']))."</td>";
										echo"<td>".$row['aadhar_no']."</td>";
										echo"<td>".$row['student_sex']."</td>";
										echo"<td>".$row['student_category']."</td>";
										echo"<td>".$row['student_mobile']."</td>";
										echo"<td>".$row['student_whatsapp']."</td>";
										echo"<td>".$row['student_email']."</td>";
										echo"<td>".$row['student_religion']."</td>";
										echo"<td>".$row['finance_type']."</td>";
										echo"<td>".$row['status']."</td>";
										
										echo "</tr>";
										
										}
										}
                                       ?>
                                   
                                    </tbody>
					</table>
				</div>
			</div>

        </div>
       
    </div>
</section>
</div>
<?php require_once('footer2.php'); ?>