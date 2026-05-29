<aside class="main-sidebar">
	<section class="sidebar">
		<div class="user-panel">
			<div class="image float-left">
				<img src="images/user2-160x160.jpg" class="rounded-circle" alt="User Image">
			</div>
			<div class="info float-left">
				<p>Welcome <?php echo $user_name;?></p> <a href="#"><i class="fa fa-circle text-success"></i><?php echo $user_type ;?></a>
			</div>
			<form action="collect_fee" method="get" class="sidebar-form">
				<input name="student_class" type='hidden'>
				<input name="search_by" type='hidden' value='student_name' >
				<div class="input-group">
					<input type="text" name="search_text" class="form-control" id='search_text' placeholder="Student Name"> <span class="input-group-btn"> <button type="submit" name="search" id="search-btn" class="btn btn-flat"><i class="fa fa-search"></i> </button> </span>
				</div>
			</form>
		</div>
		<ul class="sidebar-menu" data-widget="tree" id='nav'>
			<li>
				<a href="dashboard"> <i class="fa fa-dashboard"></i> Dashboard</a>
			</li>
			<?php if($user_type=='DBA' or $user_type=='Admin') { ?>
			<li class="treeview">
				<a href="#"> <i class="fa fa-info-circle"></i>  <span>Enquiry Management</span>  <span class="pull-right-container"> <i class="fa fa-angle-left pull-right"></i> </span> 
				</a>
				<ul class="treeview-menu">
					<li><a href="add_enquiry">Add Enquiry</a></li>
					<li><a href="manage_enquiry">Manage Enquiry </a></li>
					<li><a href="form_collection">Form Sale Report </a></li>
				</ul>
			</li>
			<?php }?> 
			<?php if($user_type=='DBA' or $user_type=='Admin' or $user_type=='Account') { ?>
			<li class="treeview">
				<a href="#"> <i class="fa fa-male"></i>  <span>Student Management</span>  <span class="pull-right-container"> <i class="fa fa-angle-left pull-right"></i> </span> 
				</a>
				<ul class="treeview-menu">
					
					<li><a href="add_student">Add Student</a>
					</li>
					<li><a href="manage_student">Manage Student </a>
					</li>
					<li><a href="student_status">Student Report</a>
					</li>
					<li><a href="admission_card">Admission Slip</a>
					</li>
				</ul>
			</li>
			<?php } ?> 
			<?php if($user_type=='Account' or $user_type=='Admin') { ?>
			<li class="treeview">
				<a href="#"> <i class="fa fa-inr"></i>  <span>Fee Management</span>  <span class="pull-right-container"> <i class="fa fa-angle-left pull-right"></i> </span> 
				</a>
				<ul class="treeview-menu">
					<li> <a href="collect_fee.php" accesskey='c'> <akey>C</akey>ollect Fee</a>
					</li>
					<li> <a href="collection_report.php" accesskey='s'> <akey>S</akey>how Collection </a>
					</li>
					<li> <a href="collection_print.php" accesskey='p'> Print Collection </a>
					</li>
					<li> <a href="online_collection.php" accesskey='o'> <akey>O</akey>nline Collection </a>
					</li>
					<li> <a href="generate_demand.php" accesskey='d'> <akey>D</akey>emand Print</a>
					</li>
					<li> <a href="route_demand.php" accesskey='r'> <akey>R</akey>oute wise Demand </a>
					</li>
					<li> <a href="class_wise_ledger.php">  Class Wise Ledger</a>
					</li>
				</ul>
			</li>
		
			<li class="treeview">
				<a href="#"> <i class="fa fa-truck"></i>  <span>Transport Managment</span>  <span class="pull-right-container"> <i class="fa fa-angle-left pull-right"></i> </span> 
				</a>
				<ul class="treeview-menu">
					<li> <a href="add_area.php" accesskey='a'> <akey>A</akey>dd Area </a>
					</li>
					<li> <a href="add_trip.php"> Add Trip </a>
					</li>
					<li> <a href="area_wise_report.php"> Area Wise Report </a>
					</li>
					<li> <a href="transport_card.php"> Generate Transport Card</a>
					</li>
				</ul>
			</li>
			<?php } ?> 
			<?php if($user_type=='DBA' or $user_type=='Admin' or $user_type=='Account') { ?>
			<li class="treeview">
				<a href="#"> <i class="fa fa-graduation-cap"></i>  <span>Exam Management</span>  <span class="pull-right-container"> <i class="fa fa-angle-left pull-right"></i> </span> 
				</a>
				<ul class="treeview-menu">
					<li> <a href="admit_card">Admit Card </a>
					</li>
					<li> <a href="manage_admit_card"> View Admit Card </a>
					</li>
					<li> <a href="print_admit_card"> Print Admit Card </a>
					</li>
					<li> <a href="marks_entry"> Marks Entry </a>
					</li>
					<li> <a href="marks_upload"> Bulk Marks Upload </a>
					</li>
					<li> <a href="consolidated_marks"> Consolidated Marks </a>
					</li>
					<li>
					<a href="generate_report_card"> Print Report Card</a>
					</li>
				</ul>
			</li>
			<?php } ?> 
			<!--<li class="treeview">
				<a href="#"> <i class="fa fa-book"></i>  <span>Study Material</span>  <span class="pull-right-container"> <i class="fa fa-angle-left pull-right"></i> </span> 
				</a>
				<ul class="treeview-menu">
					<li> <a href="add_study_material.php"><i class="fa fa-truck fa-fw"></i> Add Material </a>
					</li>
					<li> <a href="manage_material.php"><i class="fa fa-map-marker fa-fw"></i> Manage Material </a>
					</li>
				</ul>
			</li>
			
			
            <li class="treeview">
				<a href="#"> <i class="fa fa-globe"></i>  <span>Website Management</span>  <span class="pull-right-container"> <i class="fa fa-angle-left pull-right"></i> </span> 
				</a>
				<ul class="treeview-menu">
					<li> <a href="notice.php"><i class="fa fa-edit fa-fw"></i> Notice Board</a>
					</li>
					<li> <a href="gallery.php"><i class="fa fa-picture-o fa-fw"></i> Manage Gallery </a>
					</li>
					<li> <a href="show_enquery.php"><i class="fa fa-table fa-fw"></i> Manage Enquiry </a>
					</li>
					<li> <a href="holiday.php"><i class="fa fa-map-marker fa-fw"></i>Holiday </a>
					</li>
				</ul>
			</li>
			
			
			<li class="treeview">
				<a href="#"> <i class="fa fa-globe"></i>  <span>Employee Managment </span>  <span class="pull-right-container"> <i class="fa fa-angle-left pull-right"></i> </span> 
				</a>
				<ul class="treeview-menu">
					<li>
						<li> <a href="add_employee.php"><i class="fa fa-user fa-fw"></i> Add Employee </a>
						</li>
						<li> <a href="manage_employee.php"><i class="fa fa-table fa-fw"></i>Manage Employee </a>
						</li>
						<li> <a href="employee_idcard.php"><i class="fa fa-id-card-o fa-fw"></i>Manage Employee </a>
						</li>
						<li> <a href="emp_att.php"><i class="fa fa-check-circle-o fa-fw"></i>Employee Attendance </a>
						</li>
				</ul>
            </li>
            <li class="treeview">
				<a href="#"> <i class="fa fa-check-circle"></i>  <span>Attendance</span>  <span class="pull-right-container"> <i class="fa fa-angle-left pull-right"></i> </span> 
				</a>
				<ul class="treeview-menu">
					<li> <a href="make_att.php"><i class="fa fa-pencil fa-fw"></i> Make Attendance</a>
					</li>
					<li> <a href="att_report.php"><i class="fa fa-table fa-fw"></i> Attendance Report </a>
					</li>
					<li> <a href="att_summary.php"><i class="fa fa-list-alt fa-fw"></i> Attendance Summary </a>
					</li>
					<li> <a href="absent_report.php"><i class="fa fa-warning fa-fw"></i> Absent Report </a>
					</li>
				</ul>
			</li>
            <li class="treeview">
				<a href="#"> <i class="fa fa-globe"></i>  <span>Homework </span>  <span class="pull-right-container"> <i class="fa fa-angle-left pull-right"></i> </span> 
				</a>
				<ul class="treeview-menu">
					<li> <a href="log_sheet.php"><i class="fa fa-book fa-fw"></i> Log Sheet </a>
					</li>
					<li>
						<a href="show_logsheet.php"> <i class="fa fa-cubes fa-fw"></i>Show Log sheet</a>
					</li>
					<li>
						<a href="check_logsheet.php"> <i class="fa fa-check-circle fa-fw"></i>Check Log sheet</a>
					</li>
				</ul>
			</li>-->
			<?php if($user_type=='Librarian' or $user_type=='Admin') { ?>
			<li class="treeview">
				<a href="#"> <i class="fa fa-book"></i>  <span>Library Managment </span>  <span class="pull-right-container"> <i class="fa fa-angle-left pull-right"></i> </span> 
				</a>
				<ul class="treeview-menu">
					<li> <a href="book_cat.php"> Book Category </a>
					</li>
					<li> <a href="book_pub.php"> Book Publisher </a>
					</li>
					<li> <a href="manage_book.php"> Manage Book </a>
					</li>
					<li> <a href="issue_book.php"> Issue A Book </a>
					</li>
					<li> <a href="book_return.php"> Return Book </a>
					</li>
					<li> <a href="return_report.php"> Return Report </a>
					</li>
				</ul>
			</li>
			<?php } ?> 
			<?php if($user_type=='Account' or $user_type=='Admin') { ?>
			<li class="treeview">
				<a href="#"> <i class="fa fa-inr"></i>  <span>Accounts </span>  <span class="pull-right-container"> <i class="fa fa-angle-left pull-right"></i> </span> 
				</a>
				<ul class="treeview-menu">
					<li> <a href="acc_dash">Account Dashbord </a></li>
					<li> <a href="exp_head.php">Expense Entry </a>
					</li>
					<li>
						<a href="manage_account.php"> Expense History</a>
					</li>
				
					<li> <a href="misc_income.php">Misc Income Entry </a>
				    <li>
						<a href="date_wise_report.php"> Date Wise Report</a>
					</li>
					<?php if($user_type=='DBA' or $user_type=='Admin') { ?>
					 <li>
						<a href="head_wise_report.php"> Head Wise Report</a>
					</li>
					<?php } ?> 
				</ul>
			</li>
			<?php } ?> 
			<?php if($user_type=='DBA' or $user_type=='Admin') { ?>
            <li class="treeview">
				<a href="#"> <i class="fa fa-globe"></i>  <span>Extra </span>  <span class="pull-right-container"> <i class="fa fa-angle-left pull-right"></i> </span> 
				</a>
				<ul class="treeview-menu">
				    <li> <a href="send_wa.php" class='text-success'> Send WhatsApp </a>
					</li>
					<li> <a href="send_sms.php"> Send SMS </a>
					</li>
					<li> <a href="sms_template.php"> Send Template </a>
					</li>
					<li> <a href="generate_idcard.php">  Identity Card </a>
					</li>
					<li> <a href="create_certificate.php"> Create Certificate </a>
					</li>
					<li> <a href="sms_status.php"> SMS Status Report  <span class='badge badge-success'>New</span></a>
					</li>
				</ul>
			</li>
			<?php } ?> 
			<?php if($user_type=='Admin' or $user_type=='Developer') { ?>
            <li class="treeview">
				<a href="#"> <i class="fa fa-cog"></i>  <span>Settings</span>  <span class="pull-right-container"> <i class="fa fa-angle-left pull-right"></i> </span> 
				</a>
				<ul class="treeview-menu">
					<li> <a href="add_fee.php"> Create Fee </a>
					</li>
					<li> <a href="update_fee.php"> Set Fee Amount </a>
					</li>
					<li> <a href="subject_setting.php"> Manage Subject </a>
					</li>
					<li> <a href="add_user.php"> Manage User </a>
					</li>
					<li> <a href="bulk_import.php">Bulk Import </a>
					</li>
					<li>
						<a href="admin_txn.php"> Admin Transaction</a>
					</li>
					<li>
						<a href="admin_account.php"> Transaction Report</a>
					</li>
					<li> <a href="fee_test.php" accesskey='r'> <span class='badge badge-success'>R</span> Recheck  </a>
					</li>
					<li>
						<a href="delete_student.php" target='_blank'>Delete Student <span class='badge bg-danger'> New </span> </a>
					</li>
					<li>
						<a href="backup.php" target='_blank'>Create Backup <span class='badge bg-danger'> New </span> </a>
					</li>
					
					<li>
					<?php // echo $current_session;
					if($session_list[$db_name] == $current_session) {?>
					
					<li> <a href="promote_student.php">Promote Student </a>
					</li>
					<?php } ?>
				</ul>
			</li>
			<?php  } ?> 
		</ul>
	</section>
	<div class="sidebar-footer"> 
	<a href="#" class="link" data-toggle="tooltip" title="" data-original-title="Settings" id='appinfo'><i class="fa fa-cog fa-spin"></i></a> 
	<a href="support" class="link" data-toggle="tooltip" title="" data-original-title="Help & Support"><i class="fa fa-life-ring" aria-hidden="true"></i></i></a>  
	<a href="#" class="link" data-toggle="tooltip" title="" onclick="logout()"><i class="fa fa-power-off"></i></a>
	</div>
</aside>

