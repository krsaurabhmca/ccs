<?php require_once('header.php');?>
<?php require_once('menu.php');?>
<!-- Content Wrapper. Contains page content -->
  <div class="content-wrapper">
    <!-- Content Header (Page header) -->
    <section class="content-header">
	  <h1> Send WhatsApp</h1>
      <ol class="breadcrumb">
        <li class="breadcrumb-item"><a href="#"><i class="fa fa-dashboard"></i> Home</a></li>
        <li class="breadcrumb-item"><a href="#transport">Extra</a></li>
        <li class="breadcrumb-item active">Send WhatsApp</li>
      </ol>
    </section>

    <!-- Main content -->
    <section class="content">
     
     <!-- Basic Forms -->
      <div class="box box-default">
        <div class="box-header with-border">
          <h3 class="box-title">Type SMS and Send (English & Hindi) </h3>
			
          <div class="box-tools pull-right">
			<span id='msg_count' class='badge badge-success p-1' ></span>
			<a href='https://chrome.google.com/webstore/detail/google-input-tools/mclkkofklkfljcocdinagocijmpgbhab?hl=en-US&utm_source=chrome-ntp-launcher' target='_blank' class='badge badge-danger p-2' > <i class='fa fa-language'></i> Click to use Google Hindi Input </a>
			 
          </div>
        </div>
        <!-- /.box-header -->
	
        <div class="box-body">
			<div class='row'>
				<div class='col-lg-4'>
									<form action='#' method='post'>
									    <div class="row">
									    <div class="form-group col-md-6">
                                            <label>Select Class </label>
                                            <select class="form-control" name='student_class' id ='msg_no' required >
											<?php dropdown($class_list); ?>
											 <!--<option value='ALL_STUDENT'>All Student</option>-->
											 <option value='ALL_STAFF'>All Staff</option>
                                            </select>
										</div>
										<div class="form-group col-md-6">
                                            <label>Select Section </label>
                                            <select class="form-control" name='student_section' id='student_section' >
											<?php dropdown($section_list); ?>
											</select>
										</div>
										</div>
								
                                        <div class="form-group">
                                            <label>Write Your Message</label>
                                            <textarea class="form-control msg_box" rows="4" name='message' required id='msg_text' ></textarea>
                                        </div>
									
									</form>
										
									<div class="form-group">
										<button class="btn btn-sm btn-success btn-primary " name='group_sms' id='group_whatsapp' >  <i class='fa fa-whatsapp'></i>  SEND WhatsApp TO ALL </button>
									</div>
									
				</div>
				
				<div class="col-lg-8">
					
									<form action='#' method='post' id='sms_frm'>
										<div class="form-group">
                                            <label>Enter Mobile Nos. </label>
                                            <textarea class="form-control" rows="2" id='mobile2'><?php if(isset($_REQUEST['mobiles'])){ echo $_REQUEST['mobiles'];} ?></textarea>
											<p>Use Enter, Comma or space between two number </p>
										</div>
									
										<div class="form-group">
                                            <label>Write Message  </label>
                                        <textarea class="form-control msg_box" rows="4" id='msg_text2' required></textarea>
                                        </div>
										
									</form>
									<div class="form-group">
										<button class="btn btn-sm btn-success " id='send_whatsapp'> <i class='fa fa-whatsapp'></i> SEND WhatsApp TO NUMBER </button>
									</div>
						
                </div>
            </div>
		</div>
    </section>
</div>		
<?php require_once('footer2.php');?>
