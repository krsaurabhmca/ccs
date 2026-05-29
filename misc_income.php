<?php require_once('header.php');?>
<?php require_once('menu.php');
$table_name = 'inc_details';
if(isset($_GET['link']) and $_GET['link']!='')
{
	$data = decode($_GET['link']);
	$id = $data['id'];
}
else{	
	$fee =insert_row($table_name);
	$id = $fee['id'];
}

if($id!='')
{
  $res = get_data($table_name,$id);
  if($res['count']>0 and $res['status']=='success')
  {
	  extract($res['data']);
  }
}
?>

 <!-- Content Wrapper. Contains page content -->
  <div class="content-wrapper">
    <!-- Content Header (Page header) -->
    <section class="content-header">
     <h1> Misc Income </h1>
      <ol class="breadcrumb">
        <li class="breadcrumb-item"><a href="#"><i class="fa fa-dashboard"></i> Home</a></li>
        <li class="breadcrumb-item"><a href="#transport">Account</a></li>
        <li class="breadcrumb-item active">Misc Income </li>
      </ol>
    </section>

    <!-- Main content -->
    <section class="content">
     
     <!-- Basic Forms -->
      <div class="box box-default">
        <div class="box-header with-border">
          <h3 class="box-title">Create a Expense Head   </h3>

          <div class="box-tools pull-right">
			 <button class='ls-modal btn btn-dark btn-xs' data-id='$id'   data-account='$account_name'  data-txn='$account_type' ><i class='fa fa-plus'></i> Add Income </button>
          </div>
        </div>
		
		<div class="box-header with-border">
          <!-- <h3 class="box-title">Add and Update Transport Area </h3>-->
		  <form method='post'>
			<div class='row'>
			
				
				<div class="col-lg-3 text-right">
				
				<?php if($user_type !='Admin'){ ?>
					<input type='date' value='<?php echo date('Y-m-d');?>' name='from_date' min ='<?php //echo date('Y-m-d'); ?>'>
				<?php }else{ ?>
					<input type='date' value='<?php echo date('Y-m-d');?>' name='from_date' placehplder='from date'>
				<?php } ?>
				</div>
				<div class="col-lg-3 text-center">
				
					<input type='date' value='<?php echo date('Y-m-d');?>' name='to_date' min ='<?php echo date('Y-m-d', strtotime('-6 months')); ?>'>
				</div>
				<div class="col-lg-2">
					<!--<label>Receipt Type</label>-->
					<select name='status' >
						<option value='ACTIVE'> APPROVED</option>
						<option value='CANCEL'> CANCELED</option>
					</select>
				</div>
					<div class="col-lg-2">
					<!--<label>Receipt Type</label>-->
					<select name='collected_by' >
					    <option value=''> Collected By</option>
					    <?php dropdown_list('user','id','user_name',$collected_by); ?>
					</select>
				</div>
				<div class="col-lg-2">
						<input type="submit" class="btn btn-lg btn-success btn-sm" name='submit' value='Generate Report'>
				</div>
			
			</div>
			</form>
        </div>
        <!-- /.box-header -->
	
        <div class="box-body">
		 	
			
								<?php if(isset($_POST['submit']) && isset($_POST['from_date']) )
									{
						$fromdate =$_POST['from_date'];
						$todate =$_POST['to_date'];
						$status =$_POST['status'];
				?>					
			                <div class="table-responsive">
                              <table id="example" class="table table-bordered table-hover display nowrap margin-top-10">
                                    <thead >
                                        <tr>
                                            <th>#</th>
                                            <th>Date</th>
                                            <th>Amount</th>
                                            <th>Mode</th>
                                            <th>Remarks</th>
                                            <?php if($status =='CANCEL')
                                            {
                                            echo "<th>Cancel By</th>
                                            <th>Cancel At</th>
                                            <th>Cancel Remarks</th>";
                                            }else{
                                            echo "<th>Action</th>";
                                            }
                                            ?>
                                          
                                        </tr>
                                    </thead>
                                    <tbody>
									<?php
									$total=0;
									$all_discount=0;
									$i=1;
									if($collected_by !='')
									{
									$query ="select * from $table_name where txn_date between '$fromdate' and '$todate' and status='$status' and created_by ='$collected_by' order by txn_date desc";
									}
									else{
									$query ="select * from $table_name where txn_date between '$fromdate' and '$todate' and status='$status' order by id desc";  
									}
									$res = mysqli_query( $con,$query) or die(" Default Error : ".mysqli_error($con));
									while($row =mysqli_fetch_array($res))
									{
									$rid = $row['id'];
								
									$total =$total +$row['txn_amount'];
										echo"<tr class='odd gradeX'>";
										echo "<td> ".$i."</td>";
										
										//	echo "<td> ". date('d-M-Y',strtotime($row['txn_date'])) ."</td>";
											echo "<td> ". $row['txn_date'] ."</td>";
											
											echo "<td> ". $row['txn_amount'] ."</td>";
											echo "<td> ". $row['txn_mode'] ."</td>";
											echo "<td> ". $row['txn_remarks'] ."</td>";
										
											if($status =='CANCEL')
                                            {
                                            echo "<td>".get_data('user',$row['cancel_by'],'user_name')['data']."</td>
                                            <td>".$row['cancel_at']."</td>
                                            <td>" .$row['cancel_remarks']."</td>";
                                            } else{
                                        ?>
										<td width='100px'>
										<button data-id='<?php echo $rid; ?>' Value='Cancel' title='Cancel Receipt' class='cancel_inctxn btn btn-danger btn-xs'>
									<i class="fa fa-times-circle-o" aria-hidden="true"></i></button>
									
									    <a href='inc_receipt.php?receipt_id=<?=$rid?>' target='_blank' class='btn btn-sm btn-primary' >
									<i class="fa fa-print" aria-hidden="true"></i></a>
									
										
										<?php
										if($user_type=='Admin'){
										//echo btn_edit('edit_txn', $rid); 
										}
										echo btn_view($table_name, $rid,$account_name ); 
										
                                        }
                                        echo "</td></tr>";
                                        $i++;
									}
								?>
								</tbody>
								<tfoot>
                        		<tr class='bg-primary'> 
                        		    <th align='right' class='text-light'> Total </th>
                        		    
                        		    <th></th>
                        		  	<th align='right' ><b class='text-light'> <?php echo $total; ?> </b></th>
                        		  	<th></th>
                        		    <th></th>
                        		    <th></th>
									<?php if($status =='CANCEL')
                                            {
										echo " <th></th>";
										echo " <th></th>";
									 } ?>
								</tr> 
								</tfoot>
                                </table>
								<?php } ?>
                            </div>
		
		</div>
		</div>
    </section>
</div>


			
<?php require_once('footer2.php');?>
            

    <div class="modal fade bd-example-modal-md" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true" id='appmodal'>
        <div class="modal-dialog modal-md">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="exampleModalCenterTitle">  Misc Income Entry </h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
					<form action ='inc_entry' method ='post' id='insert_frm'	enctype='multipart/form-data'>
					    
					 
					
						<div class="form-group">
							<label>Income Date</label>
							<input class="form-control"  type='date' value ='<?php echo date('Y-m-d'); ?>' name='txn_date' required>
						</div>	
						<div class="form-group">
							<label>Income Amount</label>
							<input class="form-control"  type='number' value ='' name='txn_amount' required autofocus>
						</div>
						
						<div class="form-group">
							<label>Income Mode</label>
							<select name ='txn_mode' class='form-control'>
							<?php dropdown($txn_mode_list); ?>
							</select>
						</div>
																
						<div class="form-group">
							<label>Remarks </label>
							<input class="form-control" placeholder="Details of Income" name='txn_remarks' required>
						</div>
					</form>
					
					<button class="btn btn-success" id='insert_btn'>Save Details </button>
				
                </div>
            </div>
        </div>
    </div>

	<script>
        $(document).on('click','.ls-modal',function(e){
		  e.preventDefault();
		  $('#appmodal').modal('show');
		  var txn_type = $(this).attr("data-txn");
		  $("#account_id").val($(this).attr("data-id"));
		  $("#account_name").val($(this).attr("data-account"));
		  $("#txn_type").val(txn_type);
		  $("#exampleModalCenterTitle").html("Expense "+txn_type);
		  
		});
		
		
	</script>	
       