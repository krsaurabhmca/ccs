<?php require_once('header.php');?>
<?php require_once('menu.php');
$student_id =$_GET['student_id'];
student_revise($student_id);
$student = get_data('student',$student_id,null)['data'];
$prev_dues = get_data('student_fee',$student_id,'current_dues','student_id')['data'];
?>
 <!-- Content Wrapper. Contains page content -->
  <div class="content-wrapper">
    <!-- Content Header (Page header) -->
    <section class="content-header">
     <h1> Fee Collection <span class='badge bg-danger'> <?= $student['student_admission']?> </span></h1>
      <ol class="breadcrumb">
        <li class="breadcrumb-item"><a href="#"><i class="fa fa-dashboard"></i> Home</a></li>
        <li class="breadcrumb-item"><a href="#fee">Fee</a></li>
        <li class="breadcrumb-item active">Collect Fee</li>
      </ol>
    </section>
    <!-- Main content -->
    <section class="content">
     
     <!-- Basic Forms -->
      <div class="box box-default">
        <div class="box-header with-border">
          <h3 class="box-title"><?php echo $student['student_name']; ?><b> [<?php echo $student['student_class']; ?>-<?php echo $student['student_section']; ?></b>] <?php echo $student['student_type']; ?>
			</h3>

          <div class="box-tools pull-right">
			 <a href='collect_fee.php'  class='btn btn-success btn-sm'  > Press Alt+C For New</a>
			 <a href='student_ledger.php?student_id=<?php echo $student_id;?>&action=show' title='Pay Fee ' class='btn btn-info btn-sm' name='Pay_fee'>Ledger </a>
			 
          </div>
        </div>
        <!-- /.box-header -->
	
        <div class="box-body">
           
			<div class="row">
				
					<div class="col-lg-3" id='month_list'>		
							<b> Months List </b>
							
							<!-- Select All Checkbox -->
							<?php
							// Check if there are any unpaid months
							$has_unpaid = false;
							foreach($month_list as $month) {
								$pst = get_data('student_fee',$student_id, remove_space($month),'student_id')['data'];
								$pst = end(explode(",", $pst));
								if($pst == '') {
									$has_unpaid = true;
									break;
								}
							}
							if($has_unpaid) {
							?>
							<div class="list-group-item" style="background-color: #f0f0f0; border: 2px solid #3c8dbc; margin-bottom: 5px; border-radius: 4px;">
								<label style="cursor:pointer; font-weight:bold; margin:0; color:#3c8dbc;">
									<input type="checkbox" id="select_all_months" style="margin-right: 8px; transform: scale(1.3);">
									Select All Months
								</label>
							</div>
							<?php } ?>
							
							<ul class='list-group'>
							<?php 
						
							 foreach($month_list as $month)
							{
								$value =monthly_fee($student_id,$month)['total'];
								
								$pst = get_data('student_fee',$student_id,  remove_space($month),'student_id')['data'];
								$pst =end(explode(",", $pst));
								if($pst =='')
								{
									//echo "<li class='list-group-item' >";
									create_check($month, remove_space($month), 'fee-month'); 
									//echo "</li>";
								}
								else{
									//create_check($month, remove_space($month), 'fee-month', 'disabled' );
									echo "<li class='list-group-item' >". $month . "<a href='receipt?receipt_id=$pst&type=DUPLICATE' target='_blank' class='badge badge-success text-light float-right'> $pst </a></li>";
								}
							}
							?>
							</ul>
					</div>
					<div class="col-lg-3" style='overflow-y:auto;height:460px'>
					<form  id='pay_frm' action='pay_fee'> 
						<?php 
							$fee_list = get_all('fee_head','*',array('status'=>'ACTIVE'), ' id ');
							if($fee_list['count']>0)
							{
								foreach($fee_list['data'] as $fee_info)
								{
									$col_name = remove_space($fee_info['fee_name']);
									echo '<div class="form-group m-0"><label>'.$fee_info['fee_name'].'</label>';
									echo "<input type='number' name='$col_name' id='$col_name' class='form-control fee-value' placeholder='".$fee_info['fee_name']."' value='0' readonly ></div>";
									
								}
							}
						?>
					</div>
					
					<div class="col-lg-3">
						
						<div class="form-group">
                            <label>Date of Payment</label>
                             <input class="form-control" value='<?php echo $student['student_admission'];?>' name='student_admission'  type='hidden'>
                             <input class="form-control" value='<?php echo $student_id;?>' name='student_id'  id='student_id' type='hidden'>
                             <input class="form-control" value='other_month' id='fee_month' name='paid_month' type='hidden' required>
                            <input class="form-control" value='<?php echo date('Y-m-d');?>' max='<?php echo date('Y-m-d');?>' name='paid_date' type='date'>
                        </div>
						<div class="form-group">
							<label>Previous Dues</label>   
                            <input class="form-control text-right" value='<?php echo $prev_dues;?>' name='previous_dues' type='text' readonly id="previous_dues" >
                        </div>
						
						<div class="form-group">
							<label>Miscellaneous Fee</label>   
                            <input class="form-control text-right" value='0' name='other_fee' type='number' id="other_fee" >
                        </div>
						<div class="form-group has-error">
							<label class="control-label" for="inputError">Discount</label>
							<input type="number" class='form-control' name='discount' id='discount' value='0' required>
						</div>
						
					</div>	
			
					<div class="col-lg-3">
						<div class="form-group">
                          <label>Net Payable</label>   
                            <input class="form-control text-right" name='total' type='text' id="total" value='<?php echo $prev_dues;?>'  required readonly >
                        </div>
						<div class="form-group has-success">
                            <label class="control-label" for="inputSuccess">Amount to be Paid</label>
                            <input type="number" class="form-control" name='paid_amount' id='paid_amount' value='<?php echo $prev_dues;?>'  required autofocus>
                        </div>
						<div class="form-group">
							<label>Payment Mode</label>
							<select class="form-control" name='payment_mode' required>
								<?php dropdown($txn_mode_list);?>
							</select>
						</div>
						<div class="form-group">
                            <label>Remarks (Payment Details)</label>
                            <input class="form-control" name='remarks' required type='text' >
                        </div>
						
						<div class="checkbox text-sm">
							<input type="checkbox" id="send_sms" value='yes' checked name='send_sms' >
							<label for="send_sms">Send SMS </label>                  
						</div>
					</form>
					<?php if ($db_name=='ccs_25'  or $db_name=='ccs_26' ) { ?>
						<span class="btn btn-success" id='pay_btn' ><i class='fa fa-save'></i> Make Payment</span>
					<?php } else{ ?>
						<span class="btn btn-danger" ><i class='fa fa-save'></i> Check Your Session</span>
					
					<?php } ?>
				</div>
						
					</div>
                </div>
			</div>
        </section>
        </div>
<?php require_once('footer.php'); ?>

<script>
    
	function addall()
	{
		var sum = monthly_fee = 0;
		$(".fee-value").each(function(){
			monthly_fee = monthly_fee + parseInt($(this).val());
		});
		var prev_dues =parseInt($("#previous_dues").val());
		var other_fee =parseInt($("#other_fee").val());
		var discount =parseInt($("#discount").val());
		sum= (sum+ monthly_fee + prev_dues+other_fee )-discount;
		$("#total").val(parseFloat(sum)); 
		$("#paid_amount").val(parseFloat(sum)); 
	}
	
	$("#total, #previous_dues, #other_fee, #discount").on('keyup',function(){
		addall();
	});
	
	// ===== Select All Months Functionality =====
	$(document).on('change', '#select_all_months', function(){
		var isChecked = $(this).is(':checked');
		
		// Get all unpaid month checkboxes (fee-month class that are not disabled)
		var unpaidCheckboxes = $(".fee-month").not(':disabled');
		
		unpaidCheckboxes.each(function(){
			var checkbox = $(this);
			var currentState = checkbox.is(':checked');
			
			// Only click if the state needs to change
			if(isChecked && !currentState) {
				checkbox.click(); // Trigger click to ensure all associated events fire
			} else if(!isChecked && currentState) {
				checkbox.click(); // Trigger click to uncheck and fire events
			}
		});
	});
	
	// Update "Select All" checkbox state when individual months are clicked
	$(document).on('change', '.fee-month', function(){
		var totalUnpaid = $(".fee-month").not(':disabled').length;
		var totalChecked = $(".fee-month").not(':disabled').filter(':checked').length;
		
		if(totalUnpaid > 0) {
			// Check "Select All" if all unpaid months are checked
			$('#select_all_months').prop('checked', totalUnpaid === totalChecked);
		}
	});
	// ===== End Select All =====
    
    // Auto Select Till Month 
    $(document).ready(function(){
        const allmonth = ["January","February","March","April","May","June","July","August","September","October","November","December"];
        const d = new Date();
        var cm = allmonth[d.getMonth()].toLowerCase();
        
        for(var i=0; i<10; i++)
        {
           $("#"+ml[i]).click();   
           if(ml[i] ==cm) 
           {
             break;
           }
        }
        
        // Update Select All checkbox state after auto-selection
        var totalUnpaid = $(".fee-month").not(':disabled').length;
        var totalChecked = $(".fee-month").not(':disabled').filter(':checked').length;
        if(totalUnpaid > 0) {
            $('#select_all_months').prop('checked', totalUnpaid === totalChecked);
        }
    })  
    
</script>