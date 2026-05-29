<?php
require_once('function.php');
$_POST =post_clean($_POST);
$_GET =post_clean($_GET);
if(isset($_GET['task']) )
	{
	$task =xss_clean($_GET['task']);
	$user_id = $_SESSION['user_id'];
	switch($task)
		{	
			 case "change_session" :
			     //print_r($_POST);
				//$db_name = array_search( $_REQUEST['session_year'], $session_list );
			
				$ctoken = get_data('user',$user_id,'token')['data'];
				$_SESSION['db_name']= $_POST['session_year'];
			    $db_name= $_POST['session_year'];
				$res = update_data($db_name.'.user',array('token'=>$ctoken), $user_id);
				//print_r($res);
				echo "<script> window.location='dashboard' </script>";
				break;
				
// 			case "change_session":
//     			//print_r($_POST);
//     			//$db_name = array_search( $_REQUEST['session_year'], $session_list );
//         		$_SESSION['db_name'] = $_POST['session_year'];
//     			if($_SESSION['db_name']== ""){
//     			    echo "<script> window.location='".$_SERVER["HTTP_REFERER"]."' </script>";
//     			}else{
//         			$db_name = $_POST['session_year'];
//     			    $res = update_data($db_name . '.user', array('token' => $token), $user_id);
//     			    echo "<script> window.location='dashboard' </script>";
//     			}
//     			break;
			
			
			case "_verify_login": // Delete Any Data From Table 
			extract($_POST);
			$res = get_all('user', '*', array('user_name' => $user_name, 'user_pass' => md5($user_pass),'user_status'=>'ACTIVE'));
			if ($res['count'] == 1) {
				if (!isset($_SESSION['initiated'])) {
					//session_regenerate_id();
					$_SESSION['initiated'] = TRUE;
					$_SESSION['bine_token'] = md5(uniqid(rand(), TRUE));
					$_SESSION['token_time'] = time();
					$_SESSION['user_agent'] = 'bine_' . $_SERVER['HTTP_USER_AGENT'];
				}
				$_SESSION['user_id'] = $user_id = $res['data'][0]['id'];
				$_SESSION['user_name'] = $res['data'][0]['user_name'];
				$_SESSION['user_type'] = $user_type = $res['data'][0]['user_type'];
				update_data('user', array('token' => $token, 'status' => 'ACTIVE'), $user_id);
				if($user_type =='STAFF')
				{
				  $res['url'] = $base_url.'studyplant/index';  
				}
				else
				{
				$res['url'] = 'dashboard';
			    }
				//setcookie('bine_token', $token, time() + 600, '/', $inst_url);
				//void session_set_cookie_params ( int $lifetime [, string $path [, string $domain [, bool $secure = false [, bool $httponly = false ]]]] )
				//session_set_cookie_params( 60, '/' , $inst_name , true , true );
				//session_regenerate_id();
			} else {
				$res['url'] = 'login';
			}
// 			$notice  = "$user_name logged in as $user_type";
// 			add_notice($notice);
			echo json_encode($res);
			break;
			
			
			case "verify_login": // Delete Any Data From Table 
    			extract($_POST);
    			$res = get_all('user', '*', array('user_name' => $user_name, 'user_pass' => md5($user_pass),'user_status'=>'ACTIVE'));
    			if ($res['count'] == 1) {
    				if (!isset($_SESSION['initiated'])) {
    					session_regenerate_id();
    					$_SESSION['initiated'] = TRUE;
    					$_SESSION['bine_token'] = $token  = md5(uniqid(rand(), TRUE));
    					$_SESSION['token_time'] = time();
    					$_SESSION['user_agent'] = 'bine_' . $_SERVER['HTTP_USER_AGENT'];
    				}
    				$_SESSION['user_id'] = $user_id = $res['data'][0]['id'];
    				$_SESSION['user_name'] = $res['data'][0]['user_name'];
    				$_SESSION['user_type'] = $user_type = $res['data'][0]['user_type'];
    				update_data('user', array('token' => $token, 'status' => 'ACTIVE'), $user_id);
    				if($user_type =='STAFF')
    				{
    				  $res['url'] = $base_url.'studyplant/index';  
    				}
    				else
    				{
    				$res['url'] = 'dashboard';
    			    }
    				//setcookie('bine_token', $token, time() + 600, '/', $inst_url);
    				//void session_set_cookie_params ( int $lifetime [, string $path [, string $domain [, bool $secure = false [, bool $httponly = false ]]]] )
    				//session_set_cookie_params( 60, '/' , $inst_name , true , true );
    				//session_regenerate_id();
    			} else {
    				$res['url'] = 'login';
    			}
    			echo json_encode($res);
			break;
			
			case "change_password" : // Change Password of Logged in User
				$current_pass = md5($_POST['current_password']);
				$new_password = md5($_POST['new_password']);
				$where =array('id'=>$user_id, 'user_pass'=>$current_pass);
				$res = update_multi_data('user',array('user_pass'=>$new_password), $where);
				echo json_encode($res);
				break;	
				
			case "master_delete" : // Delete Any Data From Table 
				extract($_POST);
				if($_SESSION['user_type'] =='Admin')
				{
					$searchdata  = get_data($table, $id);
					if($searchdata['count']>0)
					{
						
						$res = delete_data($table,$id,$pkey);
						
					}
				}
				else{
					$res =array('msg' => "Don't  have permission",'status'=>'error');
				}
				echo json_encode($res);
				break;
				
			case "restore" : // Delete Any Data From Table 
				extract($_POST);
				if($_SESSION['user_type'] =='ADMIN')
				{
					$rdata  = get_data('rbin', $id);
					if($rdata['count']>0)
					{
						$arrdata =json_decode($rdata['data']);
						
						$idata  = insert_data($arrdata['table_name'], $arrdata['deleted_name']);
						if($idata['id']!=0)
						{
						$res = update_data('rbin',$id,array('status'=>'restored'));
						}
					}
				}
				else{
					$res =array('msg' => "Don't  have permission",'status'=>'error');
				}
				echo json_encode($res);
				break;
			
			case "add_template" : // To add Template
			    extract($_POST);
			    $_POST['status'] ='ACTIVE';
				$res =insert_data('sms_template', $_POST);
				echo json_encode($res);
				break;
				
			case "send_sms" : // SMS any TIME
			    //$_POST['mobile'] = preg_replace('#\s+#',',',trim($mobile));
			   	//print_r($_POST);
			   	extract($_POST);
			   	echo $templateid = get_data('sms_template',$template_id, 'template_id')['data'];
				//$res = send_msg($mobile,$sms,$templateid);
				echo json_encode($res);
				break;
			
			case "group_sms" : // SMS SMS any TIME
				print_r($_POST);
				$template_id = $_POST['template_id'];
				$templateid = get_data('sms_template',$template_id, 'template_id')['data'];
				$msg_no = $_POST['msg_no'];
				$section = $_POST['section'];
				$sms = $_POST['msg_text'];
				$unicode = $_POST['unicode'];
				if($section !='')
				{
					$mobile =get_all('student',array('student_mobile'),array('status'=>'ACTIVE','student_class'=>$msg_no,'student_section'=>$section))['data'];
				}
				else{
					if($msg_no =='ALL_STUDENT')
					{
						$mobile =get_all('student',array('student_mobile'),array('status'=>'ACTIVE'))['data'];
					}
					
					else if($msg_no =='ALL_STAFF')
					{
						$mobile =get_all('employee',array('e_mobile'),array('status'=>'ACTIVE'))['data'];
					}
					else{
						$mobile =get_all('student',array('student_mobile'), array('student_class'=>$msg_no))['data'];
					}
				}
				echo $mobile = implode(',',array_column($mobile,'student_mobile'));
				
				//$res = send_msg($mobile,$sms, $templateid);
				echo json_encode($res);
				break;
				
			case "send_whatsapp" : // SMS any TIME
			   	extract($_POST);
			   	$mobile_arr = explode(",",$mobile);
			   	foreach($mobile_arr as $m)
			   	{
			   	$res = wa_send_old($m,$sms);
			   	}
				echo json_encode($res);
				break;
			
			case "group_whatsapp" : // SMS SMS any TIME
				//print_r($_POST);
				$msg_no = $_POST['msg_no'];
				$section = $_POST['section'];
				$sms = $_POST['msg_text'];
				$unicode = $_POST['unicode'];
				if($section !='')
				{
					$mobile =get_all('student',array('student_mobile'),array('status'=>'ACTIVE','student_class'=>$msg_no,'student_section'=>$section))['data'];
				}
				else{
					if($msg_no =='ALL_STUDENT')
					{
						$mobile =get_all('student',array('student_mobile'),array('status'=>'ACTIVE'))['data'];
					}
					
					else if($msg_no =='ALL_STAFF')
					{
						$mobile =get_all('employee',array('e_mobile'),array('status'=>'ACTIVE'))['data'];
					}
					else{
						$mobile =get_all('student',array('student_mobile'), array('student_class'=>$msg_no))['data'];
					}
				}
				$mobile = implode(',',array_column($mobile,'student_mobile'));
				$mobile_arr = explode(",",$mobile);
			   	foreach($mobile_arr as $m)
			   	{
			   	$res = wa_send_old($m,$sms);
			   	}
				echo json_encode($res);
				break;	
				
				
			case "master_block" : // BLOCK Any Data From Table 
				extract($_POST);
				//print_r($_POST);
				$bdata =array('status'=>'BLOCK');
				$res = update_data($table,$bdata,$id,$pkey);
				echo json_encode($res);
				break;
			
			case "block_user" : // BLOCK Any Data From Table 
				extract($_POST);
				//print_r($_POST);
				$bdata =array('status'=>$data_status);
				$res2 = update_data('center_details',$bdata,$id,'center_code');
				$res = update_data('user',$bdata,$id,'user_name');
				$res['msg']  ='User and Center '.$data_status.' Successfully';
				$res['url'] = 'show_user';
				echo json_encode($res);
				break;
				
			case "update_status" : // Update Status Data From Table 
				extract($_POST);
				$st = $_POST['data_status'];
				$sid =$_POST['sid'];
				$bdata =array('status'=>$st);
				foreach($sid as $id)
				{
					if($st=='DELETE')
					{
						$res = delete_data('student',$id,'student_id');
					}
					else{
						$res = update_data('student',$bdata,$id,'student_id');
						if($st =='VERIFIED')
						{
						$data = get_data('student',$id,null,'student_id')['data'];
						$course =courseinfo($id,'course_code');
						
						$sms ="Hello ". $data['student_name'] ." Your registration for course ". $course ." in accepted. Now you can check your admission status. \n Regards \n ".$inst_name. $inst_url;
						$default_sms($data['student_mobile'],$sms);
						}
					}
					
				}
				echo json_encode($res);
				break;
		
			
			case "logout" :
			    $rtype='direct';
				extract($_POST);
				if($_SESSION['bine_token']!='')
				{
					$user_id =$_SESSION['user_id'];
					$user_type =$_SESSION['user_type'];
					$result= update_data('user',array('token'=>'','status'=>'LOGOUT'),$user_id);
					echo json_encode($result);
					if($result['status'] =='success')
					{
						unset($_SESSION['user_name']);
						unset($_SESSION['user_type']);
						unset($_SESSION['user_id']);
						unset($_SESSION['bine_token']);
						session_destroy();
						$url = 'login';
					}
					else{
						$url = 'dashboard';	
					}
				}
				else{
					$url = 'login';
				}	
				if($rtype =='AJAX')				
				{
					$result['url'] =$url;
					json_encode($result);
				}
				else{
					echo "<script> window.location ='login' </script>";
				}
				break;
				
			case "forget_password" :
				$user_name  =$_POST['user_name'];
			    $sql ="select * from user where user_name ='$user_name' and status not in ('AUTO','DELETED')";
			    $res = direct_sql($sql);
			    //print_r($res);
				if($res['count'] >0)
				{
					$id = $res['data'][0]['id'];
					$user_type = $res['data'][0]['user_type'];
					$email = $res['data'][0]['user_email'];
					$mobile = $res['data'][0]['user_mobile'];
					$name = $res['data'][0]['full_name'];
				
					$np =rnd_str(6);
					$up = array('password'=>md5($np));
					$res = update_data($user_type,$up,$id,'id');
					$sms ="Dear ". $name." Your new password is ".$np ." kindly change after login " .$inst_name ; 
					rtf_mail($email,"Password Recover of $inst_name "  ,$sms ,$noreply_email);
					//bulk_sms($mobile,$sms);
					$data['id'] =$id;
					$data['status'] ='success';
					$data['msg'] ="New Password Successfully Send to $email";
					
				}
				else{
					$data['id'] =0;
					$data['status'] ='error';
					$data['msg'] ='No any user exist with this ID. Try Again';
				}
				echo json_encode($data);
				break;
			
			case  "get_dist":
				$state_code = $_GET['state_code'];
				$res = get_all('district', '*', array('state_code'=>$state_code) , 'name');
				foreach($res['data'] as $data)
				{
					$id = $data['id'];
					echo "<option value='".$data['code']."'>". $data['name'] ."</option>" ;
					
				}
				break;
				
			case  "get_account":
				$account_type = $_REQUEST['account_type'];
				$res = get_all('account_head', '*', array('account_type'=>$account_type));
				//print_r($res);
				foreach($res['data'] as $data)
				{
					$id = $data['id'];
					echo "<option value='".$data['id']."'>". $data['account_name'] ."</option>" ;
					
				}
				break;
				
		
			case "upload" :
				$result =upload_img('uploadimg', 'rand','upload');
				echo json_encode($result);
				break;	
			/*============= STANDARD TASK END ===============*/ 
			
			
			
		case "update_student" :
				//print_r($_POST);
				extract($_POST);
				$res =update_data('student',$_POST,$_POST['id']);
				//$res['url'] ='add_student?link='.encode('student_name='.$student_name.'&id='.$id);
				
				$stu_new  =array('student_id'=>$_POST['id'],'student_admission'=>$_POST['student_admission']);
				$findstudent = get_data('student_fee',$id, null,'student_id');
				//print_r($findstudent);
				if($findstudent['count']==0)
				{
				    if($base_dues <>0)
				    {
				    $stu_new['current_dues'] =sprintf("%.2f", $base_dues);
				    }
					$res0 = insert_data('student_fee',$stu_new);	
					//print_r($res0);
				}
				else{
				    $stu_new['current_dues'] =sprintf("%.2f", $base_dues);
				 	//update_data('student_fee',$stu_new,$id,'student_id');
				}
				$res['url'] ='manage_student';
				echo json_encode($res);
				break;
			
			
			case "update_fee" :
				//print_r($_POST);
				extract($_POST);
				$col_name = remove_space($fee_name);
				if(isset($_POST['fee_month']))
				{
					$_POST['fee_month'] =implode(',',$_POST['fee_month']);
				}
				if(isset($_POST['student_class']))
				{
					$_POST['student_class'] =implode(',',$_POST['student_class']);
				}
				if(isset($_POST['finance_type']))
				{
					$_POST['finance_type'] =implode(',',$_POST['finance_type']);
				}
				if(isset($_POST['admission_type']))
				{
					$_POST['admission_type'] =implode(',',$_POST['admission_type']);
				}
				if(isset($_POST['student_type']))
				{
					$_POST['student_type'] =implode(',',$_POST['student_type']);
				}
				$res =update_data('fee_head',$_POST,$id);
					add_column('receipt',$col_name, 'float(12,2)',' DEFAULT 0.00');
				if($fee_type=='STUDENT')
				{
					add_column('student_fee',$col_name,'float(12,2)','DEFAULT 0.00');
					if($fee_type=='FIXED')	
					{						
					direct_sql("update student_fee set $col_name ='$fee_amount'",'set');
					}
				}
				else{
					add_column('fee_details',remove_space($fee_name),'float(12,2)','DEFAULT 0.00');	
					if($fee_type=='FIXED')	
					{	
					direct_sql("update fee_details set $col_name ='$fee_amount'",'set');
					}
				}
				$res['url'] ='add_fee';
				echo json_encode($res);
				break;
				
			Case "delete_fee" :
				if($_SESSION['user_type'] =='Admin')
				{
					$id =$_POST['id'];
					$col_name = remove_space(get_data('fee_head',$id,'fee_name')['data']);
					$fee_type = get_data('fee_head',$id,'fee_type')['data'];
					if($fee_type=='STUDENT')
					{
						remove_column('student_fee',$col_name);
					}
					else{
						remove_column('fee_details',$col_name);
					}
					remove_column('receipt',$col_name);
					$res = delete_data('fee_head',$id);
				}
				else{
					$res =array('msg' => "Don't  have permission",'status'=>'error');
				}
				echo json_encode($res);
				break;	
			
			case "set_fee_amount" :
				extract($_POST);
				$_POST['status'] ='ACTIVE';
				$res =update_data('fee_details',$_POST,$id);
				$res['url'] ='update_fee';
				echo json_encode($res);
				break;
			
			case "get_month_fee" :
				extract($_POST);
				$res = monthly_fee($student_id,$month_name);
				$res['url'] ='update_fee';
				echo json_encode($res);
				break;
			
			case "nmonth_fee" :
				extract($_POST);
				//print_r($_POST);
				$res = nmonth_fee($student_id,$month_list);
				echo json_encode($res);
				break;
				
			case "online_fee" :
				extract($_POST);
				unset($_POST['send_sms']);
				$current_dues = $total-$paid_amount;
				$student =get_data('student', $student_id)['data'];				
				$student_name =$student['student_name'];				
				$student_mobile =$student['student_mobile'];				
				$_POST['current_dues'] = $current_dues = sprintf("%.2f", $current_dues);
				$res = insert_data('receipt',$_POST);
			
				if($res['status']=='success')
				{
					$rid = $res['id'];
					foreach(explode(',',$paid_month) as $month)
					{
						$old_value = get_data('student_fee',$student_id,$month)['data'];
						if($old_value!=null)
						{
							$rid =$old_value.",".$rid;	
						}
						$res2 = update_data('student_fee',array($month=>$rid,'current_dues'=>$current_dues),$student_id,'student_id');
					}
				}
				$res['url'] ='receipt.php?receipt_id='.$res['id'];
				if($send_sms=='yes')
                {
				$sms = "Dear $student_name \nRs. $paid_amount received successfully against $paid_month Your current due is $current_dues. \nRegards $inst_name Via Bine";
                $te_id = '1507163688594295451';
                // send_msg($student_mobile, $sms, $te_id);
                }
				echo json_encode($res);
				break;
			
			case "pay_fee" :
				extract($_POST);
				unset($_POST['send_sms']);
				$current_dues = $total-$paid_amount;
				$student =get_data('student', $student_id)['data'];				
				$student_name =$student['student_name'];				
				$student_mobile =$student['student_mobile'];				
				$_POST['current_dues'] = $current_dues = sprintf("%.2f", $current_dues);
				$res = insert_data('receipt',$_POST);
			
				if($res['status']=='success')
				{
					$rid = $res['id'];
					foreach(explode(',',$paid_month) as $month)
					{
						$old_value = get_data('student_fee',$student_id,$month,'student_id')['data'];
						
						if($old_value!=null and $month=='other_month')
						{
							$rid =$old_value.",".$rid;	
						}
						$res2 = update_data('student_fee',array($month=>$rid,'current_dues'=>$current_dues),$student_id,'student_id');
					}
				}
				$res['url'] ='receipt.php?receipt_id='.$res['id'];
				if($send_sms=='yes')
                {
				$sms = "Dear $student_name \nRs. $paid_amount received successfully against $paid_month Your current due is $current_dues. \nRegards $inst_name Via Bine";
                $te_id = '1507163688594295451';
                //// send_msg($student_mobile, $sms, $te_id);
                }
				echo json_encode($res);
				break;
			
				
			case "cancel_receipt" :
				extract($_POST);
				//print_r($_POST);
				$rid =$_POST['receipt_id'];
				$cancel_remarks =$_POST['cancel_remarks'];
				$cancel_at = date('Y-m-d h:i:s');
				$i =1;
				$student_id = get_data('receipt',$rid,'student_id')['data'];
				$paid_month = get_data('receipt',$rid,'paid_month')['data'];
				$new_dues = get_data('receipt',$rid,'previous_dues')['data'];
				$month_list = explode(",",$paid_month);
				foreach ($month_list as $colname)
				{
					$sql2 ="update student_fee set $colname = null, current_dues ='$new_dues' where student_id ='$student_id'";
					$res = mysqli_query($con,$sql2) or die("Update Student Month Error : ".mysqli_error($con));
					$i =$i+1;
				}
				if($i>1)
				{
				$cancel_data  = array('status'=>'CANCEL','cancel_by'=>$user_id,'cancel_at'=>$cancel_at,'cancel_remarks'=>$cancel_remarks);
				$res2 = update_data('receipt',$cancel_data,$rid);
				if($res2['status'] =='success'){
				$res2['msg'] = "Receipt No. $rid Cancelled Successfully";
				}
				echo json_encode($res2);
				}
				break;
			
			case "cancel_acctxn" :
				extract($_POST);
				//print_r($_POST);
				$txn_id =$_POST['txn_id'];
				$cancel_remarks =$_POST['cancel_remarks'];
				$cancel_at = date('Y-m-d h:i:s');
				
				$cancel_data  = array('status'=>'CANCEL','cancel_by'=>$user_id,'cancel_at'=>$cancel_at,'cancel_remarks'=>$cancel_remarks);
				$res = update_data('account_txn',$cancel_data,$txn_id);
				if($res['status'] =='success'){
				$res['msg'] = "Txn No. $txn_id Cancelled Successfully";
				}
				echo json_encode($res);
				break;
					
						
			case "update_area" :
				extract($_POST);
				$_POST['status'] ='ACTIVE';
				$res =update_data('transport_area',$_POST,$id);
				$res['url'] ='add_area';
				echo json_encode($res);
				break;
			
			case "update_trip" :
				extract($_POST);
				$_POST['status'] ='ACTIVE';
				$res =update_data('trip_details',$_POST,$id);
				echo json_encode($res);
				break;
			
			case "update_holiday" :
				extract($_POST);
				$_POST['status'] ='ACTIVE';
				$res =update_data('holiday',$_POST,$id);
				echo json_encode($res);
				break;
			
			case "bulk_import" :
				extract($_POST);
				echo "<pre>";
				$res = csv_import($table,$pkey);
				print_r($res);
				//echo "<script> window.location='bulk_import.php?res=".json_encode($res)."' </script>";
				break;
			
			case "bulk_export" :
			    if($_SESSION['user_type']=='Admin')
				{
				    $status = $_GET['status'];
				    csv_export($_REQUEST['table']);
				}
				break;
			
			case "create_tc" :
				extract($_POST);
				
				$res = update_data('tbl_tc',$_POST, $student_admission,'student_admission');
				$link = encode('student_admission='.$_POST['student_admission']);
				//print_r($res);
				if($res['status'] =='success')
				{
				update_data('student', array('status'=>'BLOCK'),$_POST['student_admission'], 'student_admission');
				$url ='print_tc?link='.$link;
				echo "<script> window.location='$url' </script>";
				}
				break;
			
			
			case "update_user" :
				$_POST['user_name'] =remove_space($_POST['user_name']);
				$_POST['user_pass'] =md5($_POST['user_pass']);
				$res =update_data('user',$_POST,$_POST['id']);
				$res['url'] ='add_user';
				echo json_encode($res);
				break;
			

			Case "update_subject" :
				extract($_POST);
				$sub = remove_space($subject_name);
				$_POST['subject_column'] = $sub;
				$_POST['status']='ACTIVE';
				$_POST['student_class'] = implode(',',$_POST['student_class']);
				$res = update_data('subject',$_POST, $id);
				if($res['status']=='success' and $subject_type=='Scholastic')
				{
				add_column('exam', $sub.'_pt' , 'float(6,2)' ,'default 0.00') ;
				add_column('exam', $sub.'_nb' , 'float(6,2)','default 0.00');
				add_column('exam', $sub.'_se' , 'float(6,2)','default 0.00');
				add_column('exam', $sub.'_mo' , 'float(6,2)','default 0.00');	
				}	
				else{
					add_column('co_scholastic', $sub, 'varchar(255)','' );				
				}
				$res['url'] ='subject_setting';
				echo json_encode($res);
				break;
			
				
			Case "delete_subject" :
				if($user_type=='Admin')
				{
				extract($_POST);
				$sub_id = $_POST['id'];
				$sub = get_data('subject',$sub_id,'subject_column')['data'];
				$sub_type = get_data('subject',$sub_id,'subject_type')['data'];
				if($sub_type=='Scholastic')
				{
					remove_column('exam', $sub.'_pt');
					remove_column('exam', $sub.'_nb');
					remove_column('exam', $sub.'_se');
					remove_column('exam', $sub.'_mo');
				}
				else{
					remove_column('co_scholastic', $sub);
				}
				$res = delete_data('subject',$sub_id);	
				echo json_encode($res);	
				}				
				break;
						
			case "select_subject" :
				extract($_POST);
				$scls = xss_clean($class_name);
				$sql = "select * from subject where find_in_set('$scls',student_class)"; 
				$sub =direct_sql($sql); 
				foreach($sub['data'] as $sub)
				{
					echo "<option value='".$sub['id']."'>". $sub['subject_name'] ."</option>";
				}
				break;
			
			Case "marks_entry" :
				echo "<pre>";
				print_r($_POST);
				extract($_POST);
				$ct = count($_POST['student_id']);
				for($i=0; $i<$ct; $i++)
				{
					$student_id = $_POST['student_id'][$i];
					$student_admission = $_POST['student_admission'][$i];
					$exam_name=$_POST['exam_name'];
					$subject =remove_space($_POST['subject']);
					$se = $subject."_se";
					$mo = $subject."_mo";
					$nb = $subject."_nb";
					$adata =array('student_admission' => $student_admission, 'student_id'=>$student_id, 'exam_name'=>$exam_name);
					insert_data('exam',$adata);
					
					$data = array($se=>$_POST[$se][$i], $mo=>$_POST[$mo][$i], $nb=>$_POST[$nb][$i], 'student_id' =>$_POST['student_id'][$i],'status'=>'updated');			
					//print_r($data);
					$where =array('student_admission' =>$student_admission, 'exam_name' =>$exam_name);
					$res = update_multi_data('exam',$data,$where);
				}
				break;
				
			case "marks_upload" :
				extract($_POST);
				//print_r($_POST);
    			if(!empty($_FILES['file']['name']) && in_array($_FILES['file']['type'], $csvMimes)){
    			$change =$new=0;
    			    if(is_uploaded_file($_FILES['file']['tmp_name'])){
    						
    				// Open uploaded CSV file with read-only mode
    				echo $csvFile = fopen($_FILES['file']['tmp_name'], 'r');
    				echo $col_list= array_map('remove_space',fgetcsv($csvFile));
    			    }
    			}
				$res = marksimport($table,$pkey,$remove);
				//echo json_encode($res);
				echo "<script> window.location='marks_upload.php?res=".json_encode($res)."' </script>";
				break;
			

			case "update_enquiry" :
			    extract($_POST);
				$_POST['status'] ='ACTIVE';
				$_POST['app_no'] =$app_no= 'E'. date('ym'). str_pad($id, 4, "0", STR_PAD_LEFT);
				$res =update_data('enquiry',$_POST,$_POST['id']);
				$res['url'] ='manage_enquiry';
				$sms = "Dear $student_name, \nYour Application for Admission in class $student_class submitted successfully with application no is $app_no \nRegards \n$inst_name Via Bine";
                $te_id = '1507163688616454544';
                // send_msg($student_mobile, $sms,$te_id);
				echo json_encode($res);
				break;
				
			case "update_material" :
				$_POST['status'] ='ACTIVE';
				$res =update_data('study_material',$_POST,$_POST['id']);
				$res['url'] ='add_study_material';
				echo json_encode($res);
				break;
			
			case "save_photo" :
				$baseFromJavascript = $_POST['student_photo']; //your data in base64 'data:image/png....';
                $base_to_php = explode(',', $baseFromJavascript);
                $data = base64_decode($base_to_php[1]);
                $file_name = date('ymdhis')."_".rnd_str(5).".png";	
                $filepath = "upload/image.png "; //.$file_name; // or image.jpg
                file_put_contents($filepath,$data);
                rename($filepath, 'upload/'.$file_name);
                $res['msg'] = "The file ". $file_name. " has been uploaded.";
                $res['id'] = $file_name;
				$res['status'] ='success';
				echo json_encode($res);
				break;
			
			
			/*---------------LIBRARY MANAGMENT ----------------*/
			
			
			case "update_book_cat" :
				$res =update_data('book_cat',$_POST,$_POST['id']);
				$res['url'] ='book_cat';
				echo json_encode($res);
				break;
				
			case "update_book_pub" :
				$res =update_data('book_pub',$_POST,$_POST['id']);
				$res['url'] ='book_cat';
				echo json_encode($res);
				break;
			
			case "update_book" :
				$res =update_data('book_list',$_POST,$_POST['id']);
				//$res['url'] ='book_list';
				echo json_encode($res);
				break;
				
			case "search_book" :
			    extract($_POST);
			    $sql = "select accession_no, book_name, book_no from book_list where cat_id = '$cat_id' and book_name like '%$search_value%' or accession_no like '%$search_value%' or book_no like '%$search_value%'" ;
			    $res = direct_sql($sql);
			    echo json_encode($res);
				break;
				
			case "issue_book" :
			    extract($_POST);
			    $_POST['issue_date'] =$today =  date('Y-m-d');
			    $_POST['issue_by'] = $user_id ;
			    $_POST['status'] ='ISSUED';
			    $_POST['valid_till'] = date("Y-m-d", strtotime($today ." +$max_day_allow day") );
				$res =insert_data('book_txn',$_POST);
				update_data('book_list', array('status' => 'ISSUED'), $book_id);
				$res['url'] ='issue_book.php';
				echo json_encode($res);
				break;
				
			case "return_book" :
			    extract($_POST);
			    $_POST['status'] ='RETURN';
			    if($book_fine !=='')
			    {
			        $_POST['fine_date'] = date('Y-m-d');
			    }
			    $res =update_data('book_txn',$_POST,$id);
				update_data('book_list', array('status' => 'AVAILABLE'), $book_id);
				$res['url'] ='book_return.php';
				echo json_encode($res);
				break;
			
			/*---------------Account MANAGMENT ----------------*/
			
			
			case "update_account_head" :
				$res =update_data('account_head',$_POST,$_POST['id']);
				$res['url'] ='exp_head';
				echo json_encode($res);
				break;
				
			case "exp_entry" :
				$res =insert_data('account_txn',$_POST);
				$res['url'] ='exp_head';
				echo json_encode($res);
				break;
				
			case "exp_update" :
			    extract($_POST);
				$res =update_data('account_txn',$_POST,$id);
				$res['url'] ='manage_account';
				echo json_encode($res);
				break;
			
			case "update_admit_card" :
				$res =update_data('admit_card',$_POST,$_POST['id']);
				$res['url'] ='admit_card';
				echo json_encode($res);
				break;
			
			case "admin_txn" :
			    extract($_POST);
			    $_POST['status'] ='ACTIVE';
				$res =update_data('admin_txn',$_POST,$_POST['id']);
				$res['url'] ='admin_txn';
				echo json_encode($res);
				break;
			
			case "cancel_admin_txn" :
				extract($_POST);
				//print_r($_POST);
				$txn_id =$_POST['txn_id'];
				$cancel_remarks =$_POST['cancel_remarks'];
				$cancel_at = date('Y-m-d h:i:s');
				
				$cancel_data  = array('status'=>'CANCEL','cancel_by'=>$user_id,'cancel_at'=>$cancel_at,'cancel_remarks'=>$cancel_remarks);
				$res = update_data('admin_txn',$cancel_data,$txn_id);
				if($res['status'] =='success'){
				$res['msg'] = "Txn No. $txn_id Cancelled Successfully";
				}
				echo json_encode($res);
				break;
			
			case "update_holiday" :
				$res =update_data('holiday',$_POST,$_POST['id']);
				$res['url'] ='add_holiday';
				echo json_encode($res);
				break;
				
			case "last_roll" :
			    extract($_REQUEST);
			    echo $res = last_roll($student_class, $student_section);
				//echo json_encode($res);
				break;
			
			case "sl":
			    extract($_REQUEST);
			    $sl = short_url($url);
			    echo $sl;
			    break;
				
			case "backup":
				// Example usage
				downloadAllMySQLTables($host_name, $db_user, $db_password, $db_name);
				break;
			
			case "inc_entry" :
				$res =insert_data('inc_details',$_POST);
				$res['url'] ='misc_income';
				echo json_encode($res);
				break;
				
			case "inc_update" :
			    extract($_POST);
				$res =update_data('inc_details',$_POST,$id);
				$res['url'] ='misc_income';
				echo json_encode($res);
				break;
			
			case "cancel_inctxn" :
				extract($_POST);
				//print_r($_POST);
				$txn_id =$_POST['txn_id'];
				$cancel_remarks =$_POST['cancel_remarks'];
				$cancel_at = date('Y-m-d h:i:s');
				
				$cancel_data  = array('status'=>'CANCEL','cancel_by'=>$user_id,'cancel_at'=>$cancel_at,'cancel_remarks'=>$cancel_remarks);
				$res = update_data('inc_details',$cancel_data,$txn_id);
				if($res['status'] =='success'){
				$res['msg'] = "Txn No. $txn_id Cancelled Successfully";
				}
				echo json_encode($res);
				break;
			
			default :
				echo "<script> alert('Invalid Action'); window.location ='".$_SERVER['HTTP_REFERER']."' </script>";	
				
				
		}

}
?>