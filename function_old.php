<?php
require_once('op_lib.php');
if(isset($_SESSION['db_name']))
{
	$db_name =$_SESSION['db_name'];
}

function studentcount($class, $section=null)
{
	if($section ==null)
	{
		$res = get_all('student','*',array('status'=>'ACTIVE','student_class'=>$class));
	}
	else{
		$res = get_all('student','*',array('status'=>'ACTIVE','student_class'=>$class,'student_section'=>$section));
	}
	return $res['count'];
}


function get_fee($student_id, $fee_id)
		{
		global $con;
		$fee=0.00;
		$student = get_data('student',$student_id,null)['data'];
		$fee = get_data('fee_head',$fee_id)['data'];
		$col_name = remove_space($fee['fee_name']);
		
			if($col_name =='transport_fee')
				{
					if($student['student_type'] =='TRANSPORT') 
						{
							$fee = get_data('transport_area',$student['area_id'],'area_fee')['data'];
						} 
					else {$fee = 0;}
				}
		else if ($col_name =='previous_dues'){$fee=0;} 
		else if ($col_name =='hostel_fee') 
				{
					if($student['student_type'] =='HOSTELER') 
						{
							$fee = get_data('fee_details',$student['student_class'],$col_name,'student_class')['data'];
						} 
					else {$fee = 0;}
					
				}
		else if($fee['fee_type'] =='STUDENT')
				{
					$fee = get_data('student_fee',$student_id,$col_name,'student_id')['data'];
				}
			else{
					$fee = get_data('fee_details',$student['student_class'],$col_name,'student_class')['data'];
				}
		return $fee;
		}

function monthly_fee($student_id, $month_name)
	{
		global $con;
		//$fee['total']=0;
		$student = get_data('student',$student_id,null)['data'];
		extract($student);
		$sql ="select * from fee_head where find_in_set ('$finance_type', finance_type) and find_in_set( '$admission_type',admission_type) and find_in_set('$month_name', fee_month) and find_in_set('$student_class', student_class) and find_in_set('$student_type', student_type) and status='ACTIVE'";
		//$sql ="select * from fee_head where finance_type ='NORMAL' and find_in_set( '$admission_type',admission_type) and find_in_set('$month_name', fee_month) and find_in_set('$student_type', student_type) and status='ACTIVE'";
		$res = direct_sql($sql);
		
		if($res['count']>0)
		{
			$total =0;
			foreach($res['data'] as $row)
			{
				$fee['id'] = $row['id'];
				$fee['name'] =$row['fee_name'];
				$fee['col_name']=$col_name = remove_space($row['fee_name']);
				$fee['amount'] = $fee_amount= get_fee($student_id,$row['id']);
				$total =$total +$fee['amount'];
				$all_fee['fee'][$col_name] =$fee_amount;
			}
			$all_fee['fee']['total']=$total;
			$all_fee['student_id']=$student_id;
			$all_fee['admission'] =$student['student_admission'];
			$all_fee['month']=$month_name;
			
		}
		return $all_fee;
	}


function create_check($name, $value =null, $class='fee-month' , $checked=null )
{
	$id = remove_space($name);
	$check = "<div class='checkbox'><input type='checkbox' name ='$id' id='$id' value='$value' class='$class' $checked ><label for='$id'>$name</label></div>";
	echo $check;
}


function array_add($all)
	{
		$total =array();
		$key_list =array();
		  foreach($all as $tmp)
		  {
			$key_list = array_merge($key_list,array_keys($tmp));
		  }
		  
		  $col_list= array_unique($key_list);
		  
		  foreach($col_list as $col_name)
		  {
			$total[$col_name] = array_sum( array_column($all,$col_name));
		  }
      	return $total;
    }
	
function subject_list($class_name)
{
	$scls = xss_clean($class_name);
	//$list =array();
	$sql = "select * from subject where find_in_set('$scls',student_class) and status <>'AUTO' "; 
	$sub =direct_sql($sql); 
	foreach($sub['data'] as $sub)
	{
		$list[] = $sub['id'];
	}
	return $list;
}
function nmonth_fee($sid, $marr)
	{
		//$marr = explode(',',$mlist);
		$all = array();
		foreach($marr as $month)
		{
			if(get_data('student_fee',$sid, remove_space($month),'student_id')['data']==null)
			{
			$all[$month] =monthly_fee($sid,$month)['fee'];
			}
		}
		return array_add($all);
	}

function get_marks($student_admission, $exam_name, $subject)
{
	global $con;
	$sql ="select * from exam where student_admission  ='$student_admission' and exam_name like '$exam_name' ";
	$res = direct_sql($sql);
		if ($res['count'] ==1)
		{
		$row =$res['data'][0];
		$data['pt']	 = $row[$subject.'_pt'];
		$data['mo']	 = $row[$subject.'_mo'];		
		$data['se']	 = $row[$subject.'_se'];		
		$data['nb']	 = $row[$subject.'_nb'];
		$data['total'] =$data['nb']+$data['se']+$data['mo'] +$data['pt'];
		}
		else{
		$data['pt']	 = 0;		
		$data['mo']	 = 0;		
		$data['se']	 = 0;		
		$data['nb']	 = 0;
		$data['total'] = 0;
		}
	return $data;
}

function marksimport($table, $pkey='id', $remove =null) // Import CSV FILE to Table
	{
		 // Allowed mime types
   		 $csvMimes = array('text/x-comma-separated-values', 'text/comma-separated-values', 'application/octet-stream', 'application/vnd.ms-excel', 'application/x-csv', 'text/x-csv', 'text/csv', 'application/csv', 'application/excel', 'application/vnd.msexcel', 'text/plain');
    
    	// Validate whether selected file is a CSV file
    	if(!empty($_FILES['file']['name']) && in_array($_FILES['file']['type'], $csvMimes)){
			$change =$new=0;
			if(is_uploaded_file($_FILES['file']['tmp_name'])){
						
				// Open uploaded CSV file with read-only mode
				echo $csvFile = fopen($_FILES['file']['tmp_name'], 'r');
				echo $col_list= array_map('remove_space',fgetcsv($csvFile));
			
				while(($line = fgetcsv($csvFile)) !== FALSE){
					$all_data = array_combine($col_list,$line);
				
					$search[$pkey] =trim($all_data[$pkey]);
					$search_result = get_all($table,'*', $search, $pkey);
					foreach (explode(',', $remove) as $rcol)
					{
						unset($all_data[$rcol]);
					}					
					
					echo $table;
					echo $all_data[$pkey];
					$search_result = get_data($table,$all_data[$pkey],null,$pkey);
						echo "<pre>";
					//	print_r($search_result);
						if($search_result['count']<1)
						{
							$res= insert_data($table,$all_data);
							if($res['id']!=0)
							{
								$new++;	
							}
							
						}
						else{
							//echo $all_data[$pkey];
							$res =update_data($table,$all_data, $all_data[$pkey],$pkey);
							if($res['status']=='success')
							{
								$change++;
							}
							
						}
						print_r($res);
						$res = array( 'status'=>'success', 'change'=>$change ,'new'=>$new ,'msg'=>'Data has been imported successfully.'); 
				}
			}
			
		}
		else{
			$res = array( 'status'=>'error', 'change'=>$change ,'new'=>$new ,'msg'=>'Please upload a valid CSV file.'); 
			}
		return  $res;
	}	
	
function grade($per)
{
	if($per<=100 && $per >=91)
	{
		$grade ='A1';
	}
	elseif($per<91 && $per >=81)
	{
		$grade ='A2';
	}
	elseif($per<81 && $per >=71)
	{
		$grade ='B1';
	}
	elseif($per<71 && $per >=61)
	{
		$grade ='B2';
	}
	elseif($per<61 && $per >=51)
	{
		$grade ='C1';
	}
	elseif($per<51 && $per >=41)
	{
		$grade ='C2';
	}
	elseif($per<41 && $per >=33)
	{
		$grade ='D';
	}
	else{
		$grade ='E';
	}
	 //A1(91-100), A2(81-90), B1(71-80), B2(61-70), C1(51-60), C2(41-50), D(33-40), E(0-32)
	return $grade;
}

function duesmonthcount($student_id)
	{
		$ct =0;
		$list[] ='Prev Dues';
		$student =get_data('student',$student_id)['data'];
		global $month_list;
		
		if( $student['student_class'] =='I' || $student['student_class'] =='II' || $student['student_class'] =='III' || $student['student_class'] =='IV' || $student['student_class'] =='V')
            {
                $month_list = array ('March');
            }
        
        if ($student['student_class'] =='VI' || $student['student_class'] =='VII' || $student['student_class'] =='VIII')
            {
                 $month_list = array ('February','March');
            }
	     if ($student['student_class'] =='XI')
            {
                $month_list = array ('July','August','September','October','November','December','January','February','March');
            }
        // else{
            
        // }
		foreach($month_list as $month)
		{
			$x = get_data('student_fee',$student_id,remove_space($month),'student_id')['data'];
			if($x=='' || $x ==null)
			{
			$ct++;
			$list[] = $month;
			//$list =$list.", ".$month;
			}
		}
		$res['count'] =$ct;
		$res['list']=$list;
		return $res;
	}
	
	
function finaldues($student_id)
{
    $total = get_data('student_fee', $student_id, 'current_dues','student_id')['data'];
    $marr = duesmonthcount($student_id)['list'];
    
    foreach($marr as $mnth)
    {
    $res = monthly_fee($student_id, remove_space($mnth));
    //print_r($res);
    $total= $total +$res['fee']['total'];
    }
    
    return $total;
}

//echo finaldues(20);

function all_income($from_date ='', $to_date ='' , $mode ='')
 {
     global $today;
     if($from_date =='')
     {
        $from_date =$today;
     }
      if($to_date =='')
     {
        $to_date =$today;
     }
      if($mode <> '')
     {
        $mode = " and payment_mode ='$mode'";
     }
    $res = get_all('fee_head','*',array('status'=>'ACTIVE'))['data'];
    $gt=0;
    //print_r($res);
    $res[]['fee_name']='paid_amount';
    foreach($res as $row)
    {
        $fee_name = remove_space($row['fee_name']);
        
        $sql = "select sum($fee_name) as total from receipt  where status ='PAID' and paid_date between '$from_date' and '$to_date' " .$mode ;
        $gt = $gt+direct_sql($sql)['data'][0]['total'];
        $total[$fee_name] = direct_sql($sql)['data'][0]['total'];
        
    }
        $a2['total'] = $total['paid_amount']; // Last Position
        $diff = $gt- $total['paid_amount'];
        $a1['previous_dues'] =$total['paid_amount'] - $diff; //Calculate Unmateched amount
        unset($total['paid_amount']); // To Remove from All Fee List
        $total = $a1 + $total +$a2;
    return $total;
 }
 
 
   function all_exp($from_date ='', $to_date ='' , $mode ='')
 {
     global $today;
     if($from_date =='')
     {
        $from_date =$today;
     }
      if($to_date =='')
     {
        $to_date =$today;
     }
      if($mode <> '')
     {
        $mode = " and txn_mode ='$mode'";
     }
        //$fee_name = remove_space($row['fee_name']);
        //$sql = "SELECT account_id, sum(txn_amount) as total FROM `account_txn` where status = 'ACTIVE' and txn_date BETWEEN '$from_date' and '$to_date' $mode group by account_id ";
        
        $sql= "select account_type, sum(txn_amount) as total from exp_details where status = 'ACTIVE' and txn_date BETWEEN '$from_date' and '$to_date' $mode GROUP by account_type"; 
        
        $res = direct_sql($sql);
        $gt =0;
        foreach($res['data'] as $row)
        {
            $acc_type = $row['account_type'];
            $gt = $gt+$row['total'];
            $total[$acc_type] = $row['total'];
        }
        $total['total'] = $gt;
        return $total;
 }
 
 function admin_income($from_date ='', $to_date ='' , $mode ='')
 {
     global $today;
     if($from_date =='')
     {
        $from_date =$today;
     }
      if($to_date =='')
     {
        $to_date =$today;
     }
      if($mode <> '')
     {
        $mode = " and payment_mode ='$mode'";
     }
    $res = get_all('fee_head','*',array('status'=>'ACTIVE'))['data'];
    $gt=0;
    //print_r($res);
    $res[]['fee_name']='paid_amount';
    foreach($res as $row)
    {
        $fee_name = remove_space($row['fee_name']);
        
        $sql = "select sum($fee_name) as total from receipt  where status ='PAID' and paid_date between '$from_date' and '$to_date' " .$mode ;
        $gt = $gt+direct_sql($sql)['data'][0]['total'];
        $total[$fee_name] = direct_sql($sql)['data'][0]['total'];
        
    }
        $a2['total'] = $total['paid_amount']; // Last Position
        $diff = $gt- $total['paid_amount'];
        $a1['previous_dues'] =$total['paid_amount'] - $diff; //Calculate Unmateched amount
        unset($total['paid_amount']); // To Remove from All Fee List
        $total = $a1 + $total +$a2;
    return $total;
 }
 
 
   function admin_exp($from_date ='', $to_date ='' , $mode ='')
 {
     global $today;
     if($from_date =='')
     {
        $from_date =$today;
     }
      if($to_date =='')
     {
        $to_date =$today;
     }
      if($mode <> '')
     {
        $mode = " and txn_mode ='$mode'";
     }
        //$fee_name = remove_space($row['fee_name']);
        //$sql = "SELECT account_id, sum(txn_amount) as total FROM `account_txn` where status = 'ACTIVE' and txn_date BETWEEN '$from_date' and '$to_date' $mode group by account_id ";
        
        $sql= "select account_type, sum(txn_amount) as total from exp_details where status = 'ACTIVE' and txn_date BETWEEN '$from_date' and '$to_date' $mode GROUP by account_type"; 
        
        $res = direct_sql($sql);
        $gt =0;
        foreach($res['data'] as $row)
        {
            $acc_type = $row['account_type'];
            $gt = $gt+$row['total'];
            $total[$acc_type] = $row['total'];
        }
        $total['total'] = $gt;
        return $total;
 }
 
 function last_roll( $student_class, $student_section)
 {
    $roll_no =1;
     $sql ="select max(student_roll) as student_roll from  student where student_class ='$student_class' and student_section ='$student_section' ";
     $res = direct_sql($sql);
     if($res['count'] ==1)
     {
        $roll_no =  $res['data'][0]['student_roll'];
         
     }
     return $roll_no +1; 
 }
 
 function monthly_collection_graph()
    {
        $cmonth = date('m');
        $sql = "SELECT student_class, count(id) as ct FROM `payment_book` where month(paid_date) ='$cmonth' group by student_class ";
        $result = direct_sql($sql);
        $rows = array();
        $table[] = array("Class","Paid","Total");
       
        foreach($result['data'] as $row)
        {
            $data =array();
            $data[] =$row['student_class'];
            $data[] =intval($row['ct']);
            $data[] =get_all('student', '*', array('student_class'=>$row['student_class']))['count'];
           
            $table[] =$data;
        }
        $jsonTable = json_encode($table);
        return $jsonTable;
    }
    
function new_admission_graph()
    {
        $cmonth = date('m');
        $sql = "SELECT student_class, count(id) as ct FROM student where month(created_at) ='$cmonth' and student_class <>'' group by month(created_at), student_class";
        $result = direct_sql($sql);
        $rows = array();
        $table[] = array("Class","Admission");
       
        foreach($result['data'] as $row)
        {
            $data =array();
            $data[] =$row['student_class'];
            $data[] =intval($row['ct']);
            $table[] =$data;
        }
        $jsonTable = json_encode($table);
        return $jsonTable;
    }
    
function income_exp_graph()
    {
        $td = date('d');
        
        $rows = array();
        $table[] = array("Date","Income","Expence","Balance");
       
        for($i=1; $i<=$td; $i++)
        {
            $dt = date('Y-m-'.$i);
            $data =array();
            $data[] =date($i.' M');
            $data[] =intval(all_income($dt, $dt)['total']);
            $data[] =intval(all_exp($dt, $dt)['total']);
            $data[] =intval(all_income($dt, $dt)['total'])-intval(all_exp($dt, $dt)['total']);
            $table[] =$data;
        }
        $jsonTable = json_encode($table);
        return $jsonTable;
    }

function short_url($long_url, $keyword ='')
    {
        if($keyword !='')
        {
            $keyword = "&keyword=".remove_space($keyword);
        }
        $timestamp = time();
        $signature = hash('sha512', $timestamp . 'lskfhz7yajzbtwpsh6j9cdnuhaadklwk' );
        
        //$api_url ="https://sl.morg.in/yourls-api.php?timestamp=$timestamp&signature=$signature&hash=sha512&action=shorturl&format=json&url=". $long_url.$keyword;
        $api_url ="https://sl.morg.in/yourls-api.php?username=offerplant&password=Plant!2017&action=shorturl&format=json&url=". $long_url.$keyword;
        
        $res = api_call($api_url);
        
        $data = json_decode($res,true);
        return $data['shorturl'];
        //return $data;
    }
    
function short($str, $size =15)
    {
        $out = strlen($str) > $size ? substr($str,0, $size)."..." : $str;
        return $out;
    }
    
     
function mask($text, $cr=2)
{
    return substr($text, 0, $cr) . '****' . substr($text, -$cr);
}


function update_payment($student_id, $amount) // for online payment 
    {
         $student = get_data('student', $student_id)['data'];
         $rdata['student_admission'] =$student['student_admission'];
         $rdata['student_id'] =$student['id'];
         $rdata['previous_dues'] = get_data('student_fee', $student_id,'current_dues','student_id')['data'];
         $dues_month = duesmonthcount($student_id);
         $paid_month = duesmonthcount($student_id)['list'];
         $all_fee = nmonth_fee($student_id,$dues_month['list']);
         foreach($all_fee as $key=>$value)
    		{
    		    $rdata[$key] =intval($value);	
    		}
    	 $total_dues = finaldues($student_id);
    	 $current_dues = $total_dues -$amount;
         $rdata['paid_month'] =implode(',',$dues_month['list']);
         $rdata['paid_amount'] = $amount;
         $rdata['current_dues'] = $current_dues = sprintf("%.2f", $current_dues);
         $rdata['paid_date'] =date('Y-m-d');
         $rdata['payment_mode'] ='ONLINE';
         $rdata['status'] ='PAID';
         
    	$res = insert_data('receipt', $rdata);
    	
    	print_r($rdata);
    	if($res['status']=='success')
    				{
    					$rid = $res['id'];
    					foreach($paid_month as $month)
    					{
    						if(remove_space($month)<>'previous_dues'){
        						$old_value = get_data('student_fee',$student_id,$month)['data'];
        						if($old_value!=null)
        						{
        							$rid =$old_value.",".$rid;	
        						}
        						$res2 = update_data('student_fee',array($month=>$rid,'current_dues'=>$current_dues),$student_id,'student_id');
        						print_r($res2);
    						}
    					}
    				}
            update_data('student_fee',array('current_dues' =>$current_dues),$student_id,'student_id');
    	return $res['id'];
        
    }

?>
