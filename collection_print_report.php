
<?php require_once('function.php');

		 		
		 		if(isset($_POST['submit']) && isset($_POST['from_date']) )
									{
						$fromdate =$_POST['from_date'];
						$todate =$_POST['to_date'];
						$status =$_POST['status'];
						if(isset($_POST['collected_by']) and $_POST['collected_by'] !='')
						{
						$collected_by =$_POST['collected_by'];
						}
				?>					
			             
                              <table id="example" align='center' rules='all' border='1' class="table table-bordered table-hover display nowrap margin-top-10">
                                    <thead >
									<tr>
										<td colspan='13' align='center'>
									
				<span style='font-size:18px;font-weight:600;'> <?php echo $aff_to; ?>  </span><br>
					
										<?php echo $full_name; ?> <br>
										</td>
									</tr>
                                        <tr>
                                            <th>Receipt Id</th>
                                            <th>Adm No.</th>
                                            <th>Student Name</th>
                                            <th>Class</th>
                                            <!--<th>Roll No.</th>-->
                                            <th>Paid date</th>
                                            <th>Mode</th>
											<th>Remarks/Txn ID</th>
											<th width='80px'>Payment For</th>
                                            <th>Total</th>
                                            <th>Discount</th>
                                            <th>Paid Amount</th>
                                           
                                         
                                        </tr>
                                    </thead>
                                    <tbody>
									<?php
									$total=0;
									$cash =0;
									$bank=0;
									$cheque=0;
									$upi=0;
									$pos=0;
									$all_discount=0;
									$misc_income = 0;// misc_income($fromdate, $todate);
									if(trim($collected_by) !='')
									{
									$query ="select * from receipt where paid_date between '$fromdate' and '$todate' and status ='$status' $str and created_by ='$collected_by' order by id ";
									}
									else{
									$query ="select * from receipt where paid_date between '$fromdate' and '$todate' and status ='$status' $str order by id, paid_date ";
									}
									//echo $query;
									$res = mysqli_query( $con,$query) or die(" Default Error : ".mysqli_error($con));
									while($row =mysqli_fetch_array($res))
									{
									$rid = $row['id'];
									$sid =$row['student_id'];
									$student =get_data('student',$sid)['data'];
									$paid_month =remove_space($row['paid_month']);
									
									$total =$total +$row['paid_amount'];
									if( $row['payment_mode'] =='CASH')
									{
									    $cash =$cash + $row['paid_amount'];
									}
										if( $row['payment_mode'] =='BANK')
									{
									    $bank =$bank + $row['paid_amount'];
									}
										if( $row['payment_mode'] =='CHEQUE')
									{
									    $cheque =$cheque + $row['paid_amount'];
									}
										if( $row['payment_mode'] =='UPI')
									{
									    $upi =$upi + $row['paid_amount'];
									}
									if( $row['payment_mode'] =='POS')
									{
									    $pos =$pos + $row['paid_amount'];
									}
									$all_discount =$all_discount +$row['discount'];
											echo"<tr class='odd gradeX'>";
										
									
										echo "<td> ". $rid ."</td>";
										echo "<td> ". $student['student_admission'] ."</td>";
											echo "<td> ".$student['student_name']."</td>";
											echo "<td> ". $student['student_class'] ."-". $student['student_section'] ."</td>";
									//		echo "<td> ".$student['student_roll'] ."</td>";
											echo "<td> ". date('d-M-y',strtotime($row['paid_date'])) ."</td>";
									//		echo "<td> ". $row['paid_date']."</td>";
											
											echo "<td align='right'> ". $row['payment_mode'] ."</td>";
											echo "<td align='right'> ". $row['remarks'] ."</td>";
											echo "<td> ". ucwords(str_replace(',', ', ',$row['paid_month'])) ."</td>";
											echo "<td> ". $row['total'] ."</td>";
											echo "<td align='right'> ". $row['discount'] ."</td>";
											echo "<td align='right'> ". $row['paid_amount'] ."</td>";
											
											echo "</tr>";
									}
								
								    
									
									?>
                                  
                               
										<tr > 
										    <th> </th>
										    <th> CASH :<?php echo $cash ; ?></th>
										    <th> BANK :<?php echo $bank ; ?></th>
										    <th> CHEQUE :<?php echo $cheque ; ?></th>
										    <th> UPI :<?php echo $upi ; ?></th>
										    <th> POS :<?php echo $pos ; ?></th>
										  
										    <th></th>
										    <th></th>
										    <th></th>
										    
									
											
											<th align='right'><b> Discount : <?php echo $all_discount; ?> </b></th>
											<th align='right'><b class='text-danger'> Total:  <?php echo $ttotal =  ($cash+$bank+$cheque+$misc_income+$upi + $pos ); ?> </b></th>
										
										</tr> 
									 	</tbody>
                                </table>
								
						
                             
								<center> <h2> Misc Income Details </h2> <center>
									 <table align='center' rules='all' border='1' class="table table-bordered table-hover display nowrap margin-top-10" width="600px">
									<tr>
										<th>Description</th>
										<th>Mode</th>
										<th>Amount</th>
									</tr>
			
								<?php
								$isql ="select * from inc_details where txn_date between '$fromdate' and '$todate' and status ='ACTIVE' ";
								$ires  = direct_sql($isql);
								
								foreach((array)$ires['data'] as $irow)
								{
								 $ttotal  += 	 $irow['txn_amount'];
									if($irow['txn_mode'] =='CASH')
									{
										$cash += $irow['txn_amount'];
									}
									else if($irow['txn_mode'] =='POS')
									{
										$pos += $irow['txn_amount'];
									}
									else if($irow['txn_mode'] =='UPI')
									{
										$upi += $irow['txn_amount'];
									}
									else if($irow['txn_mode'] =='CHEQUE')
									{
										$cheque += $irow['txn_amount'];
									}
									
									?>
										<tr>
											<td><?= $irow['txn_remarks']?></td>
											<td><?= $irow['txn_mode']?></td>
											<td><?= $irow['txn_amount']?></td>
											
										</tr>
								<?php } ?>
								</table>
								
								<center> <h2> Overall Details  </h2> <center>
									 <table align='center' rules='all' border='1' class="table table-bordered table-hover display nowrap margin-top-10" width="600px">
								
										<tr>
											<td>CASH <?= $cash ?></td>
											<td>UPI <?= $upi ?></td>
											<td>POS <?= $pos ?></td>
											<td>CHEQUE <?= $cheque ?></td>
											<td style='color:red' >Grand Total <?= $ttotal ?></td>
											
										</tr>
								</table>
								
								<?php } ?>
								
							