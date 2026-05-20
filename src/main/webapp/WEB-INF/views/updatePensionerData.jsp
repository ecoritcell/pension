<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link rel="stylesheet" href="./css/updatepensioner.css">
<link rel="stylesheet" href="./css/headerfooter.css">
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<script src="./script/globalScript.js"></script>
<title>Pension Master View/Update Form</title>
</head>
<body>
	
	<!-- Header -->
    <jsp:include page="header.jsp" />
    
    <main class="page">
	<div id="div_main_content">
		<div class="form-container">
			<p class="headerp">VIEW/UPDATE PENSIONER DETAILS</p>							
			<form name="PenDetailFetch" id="penDetailFetch" action="${pageContext.request.contextPath}/update" modelAttribute="pensioner">
				<fieldset>
					<legend>PPO DETAILS</legend>
					<table class="table" style="width: 100%">								    				    							
					<TR class="success">
						<TD>			
							<div class="form-group has-success"> 								
								<input name="RECORD_ID" id="record_id" type="hidden" class="form-control" /> 
						 	</div>
						</TD>						
						<TD>			
							<div class="form-group has-success"> 
								<label>PPO No (OLD):<code><i class="fa fa-asterisk"></i></code></label>
								<input name="OLD_PPONO" id="old_ppono" type="text" class="form-control" onblur="getPensionDetail(this.value)" placeholder="Enter PPO No (OLD)" /> 
						 	</div>
						</TD>
						<TD>			
							<div class="form-group has-success">
								<label>PPO No (New):<code><i class="fa fa-asterisk"></i></code></label>
								<input name="PPO_NUMBER" id="ppo_number" type="text" class="form-control" placeholder="Enter New PPO Number" />    
							</div>
						</TD>						
						<TD>
							<div class="form-group has-success">
								<label>PPO Zone Code:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="PPOZONE_CODE" id="ppozone_code" type="text" class="form-control" placeholder="Enter PPO Zone Code" />
							</div>
						</TD>
						<TD>			
							<div class="form-group has-success">
								<label>Unit ID:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="UNIT_ID" id="unit_id" type="text" class="form-control" placeholder="Enter Unit ID" /> 
							</div>
						</TD>						
						<TD>			
							<div class="form-group has-success">
								<label>Unit Name:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="UNIT_NAME" id="unit_name" type="text" class="form-control" placeholder="Enter Unit Name" /> 
							</div>
						</TD>																										
						<TD>			
							<div class="form-group has-success">
								<label>Pensioner ID:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="PENSIONER_ID" id="pensioner_id" type="text" class="form-control" placeholder="Enter Pensioner ID" /> 
							</div>
						</TD>
						<TD>			
							<div class="form-group has-success">
								<label>Debit Zone Code:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="DEBITZONE_CODE" id="debitzone_code" type="text" class="form-control" placeholder="Enter Debit Zone Code" />   
							</div>
						</TD>						
							<TD>			
								<div class="form-group has-success">
									<label>Pension Type Code:<code><i class="fa fa-asterisk"></i></code></label>
									<input name="PENSIONTYPE_CODE" id="pensiontype_code" type="text" class="form-control" placeholder="Enter Pension Type Code" />         
								</div>
							</TD>	
						</TR>
						</table>
						</fieldset></br>
						<fieldset>
							<legend>EMPLOYEE DETAILS</legend>
						<table class="table" style="width: 100%">												
						<TR class="success">
																																																				
						<TD>			
							<div class="form-group has-success">
								<label>Employee Name:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="EMP_NAME" id="emp_name" type="text" class="form-control" placeholder="Enter Employee Name" /> 
							</div>
						</TD>
						<TD>			
							<div class="form-group has-success">
								<label>Gender:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="GENDER" id="gender" type="text" class="form-control" placeholder="Enter Gender" />    
							</div>
						</TD>
						<TD>			
							<div class="form-group has-success">
								<label>Date of Birth:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="DATEOF_BIRTH" id="dateof_birth" type="date" class="form-control" /> 
							</div>
						</TD>																				
						<TD>			
							<div class="form-group has-success">
								<label>Date of Appointment:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="DATEOF_APPOINTMENT" id="dateof_appointment" type="date" class="form-control" /> 
							</div>
						</TD>
						<TD>			
							<div class="form-group has-success">
								<label>Cessation Date:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="CESSATION_DATE" id="cessation_date" type="date" class="form-control" />  
							</div>
						</TD>
						<TD>			
							<div class="form-group has-success">
								<label>Cessation Reason Code:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="SCREASON_CODE" id="screason_code" type="text" class="form-control" placeholder="Enter Cessation Reason Code" />
							</div>
						</TD>						
						</TR>
						<TR>
						<TD>			
							<div class="form-group has-success">
								<label>Death Date:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="DEATH_DATE" id="death_date" type="date" class="form-control" /> 
							</div>
						</TD>							
						<TD>			
							<div class="form-group has-success">
								<label>Marital Status Code:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="MARITALSTATUS_CODE" id="maritalstatus_code" type="text" class="form-control" placeholder="Enter Marital Status Code" /> 
							</div>
						</TD>																			
						<TD>			
							<div class="form-group has-success">
								<label>Net Qualifying Service:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="QUALIFYING_SERVICE" id="qualifying_service" type="number" class="form-control" placeholder="Enter Net Qualifying Service" />
							</div>
						</TD>
						<TD>			
							<div class="form-group has-success">
								<label>PD Last Basic Pay:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="PDLAST_BASICPAY" id="pdlast_basicpay" type="number" class="form-control" placeholder="Enter PD Last Basic Pay" /> 
							</div>
						</TD>
						<TD>			
							<div class="form-group has-success">
								<label>RELHS Number:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="RELHS_NUMBER" id="relhs_number" type="text" class="form-control" placeholder="Enter RELHS Number" />   
							</div>
						</TD>																														
						<TD>		
							<div class="form-group has-success">
								<label>Aadhar No:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="AADHAR_NO" id="aadhar_no" type="text" class="form-control" placeholder="Enter Aadhar No" />   
							</div>
						</TD>																																																																	
						</TR>
						</table>
						</fieldset></br>
						<fieldset>
							<legend>SERVICE DETAILS</legend>
						<table class="table" style="width: 100%">
						<TR class="success">																				
						<TD>			
							<div class="form-group has-success">
								<label>Department Code:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="DEPARTMENT_CODE" id="department_code" type="text" class="form-control" placeholder="Enter Department Code" />  
							</div>
						</TD>
						<TD>			
							<div class="form-group has-success">
								<label>Department Name:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="DEPARTMENT_NAME" id="department_name" type="text" class="form-control" placeholder="Enter Department Name" /> 
							</div>
						</TD>
						<TD>			
							<div class="form-group has-success">
								<label>Designation Code:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="DESIGNATION_CODE" id="designation_code" type="text" class="form-control" placeholder="Enter Designation Code" /> 
							</div>
						</TD>
						<TD>
							<div class="form-group has-success">
								<label>Designation Name:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="DESIGNATION_NAME" id="designation_name" type="text" class="form-control" placeholder="Enter Designation Name" />  
							</div>
						</TD>
						<TD>			
							<div class="form-group has-success">
								<label>Staff Category Code:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="STAFFCATEGORY_CODE" id="staffcategory_code" type="text" class="form-control" placeholder="Enter Staff Category Code" /> 
							</div>
						</TD>
						</TR>
						</table>
						</fieldset></br>
						<fieldset>
							<legend>PENSION DETAILS</legend>
						<table class="table" style="width: 100%">
						<TR class="success">																																	
						<TD>			
							<div class="form-group has-success">
								<label>Pension Start Date:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="PENSIONSTART_DATE" id="pensionstart_date" type="date" class="form-control" />                                              
							</div>
						</TD>
						<TD>			
							<div class="form-group has-success">
								<label>Pension Amount:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="PENSION_AMOUNT" id="pension_amount" type="number" class="form-control" placeholder="Enter Pension Amount" />  
							</div>
						</TD>
						<TD>			
							<div class="form-group has-success">
								<label>EFP Amount:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="EFP_AMOUNT" id="efp_amount" type="number" class="form-control" placeholder="Enter EFP Amount" />  
							</div>
						</TD>																														
						<TD>			
							<div class="form-group has-success">
								<label>EFP Date:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="EFP_DATE" id="efp_date" type="date" class="form-control" />                                              
							</div>
						</TD>
						<TD>			
							<div class="form-group has-success">
								<label>NFP Amount:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="NFP_AMOUNT" id="nfp_amount" type="number" class="form-control" placeholder="Enter NFP Amount" />  
							</div>
						</TD>
						</TR>
						<TR class="success">
							<TD>			
								<div class="form-group has-success">
									<label>Commuted Pension:<code><i class="fa fa-asterisk"></i></code></label>
									<input name="COMMUTED_PENSION" id="commuted_pension" type="number" class="form-control" placeholder="Enter Commuted Pension" />  
								</div>
							</TD>							
						<TD>			
							<div class="form-group has-success">
								<label>Dependent Name:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="DEPENDENT_NAME" id="dependent_name" type="text" class="form-control" placeholder="Enter Dependent Name" />  
							</div>
						</TD>
						<TD>			
							<div class="form-group has-success">
								<label>Dependent DOB:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="DEPENDENT_DOB" id="dependent_dob" type="date" class="form-control" />                                              
							</div>
						</TD>
						<TD>			
							<div class="form-group has-success">
								<label>Dependent Relation:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="DEPENDENT_RELATION" id="dependent_relation" type="text" class="form-control" placeholder="Enter Dependent Relation" /> 
							</div>
						</TD>
						</TR>
						</table>
						</fieldset></br>
						<fieldset>
							<legend>BANK DETAILS</legend>
						<table class="table" style="width: 100%">																										
						<TR class="success">
						<TD>			
							<div class="form-group has-success">
								<label>Bank ID:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="BANK_ID" id="bank_id" type="number" class="form-control" placeholder="Enter Bank ID" />                                              
							</div>
						</TD>
						<TD>			
							<div class="form-group has-success">
								<label>IFSC Code:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="IFSC_CODE" id="ifsc_code" type="text" class="form-control" placeholder="Enter IFSC Code" />                                              
							</div>
						</TD>
						<TD>			
							<div class="form-group has-success">
								<label>Branch Name:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="BRANCH_NAME" id="branch_name" type="text" class="form-control" placeholder="Enter Branch Name" />   
							</div>
						</TD>						
						<TD>			
							<div class="form-group has-success">
								<label>PPB Account Number:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="PPBACCOUNT_NUMBER" id="ppbaccount_number" type="text" class="form-control" placeholder="Enter PPB Account Number" />  
							</div>
						</TD>																											
						</table>
						</fieldset>																						
<!--						<TD>
							<div class="form-group has-success">
								<label>RBI DMA Period:<code>
										<i class="fa fa-asterisk"></i>
									</code></label>
								<select id="rbidmayearmonth" name="rbidmayearmonth" onchange="rbidmaYearMonthChanged(this)">
							  		<option value="-1">-- Select --</option>						  
								</select>
							</div>
						</TD>												
					</TR>					
					<TR class="success">																		
						<TD>
							<div class="form-group has-success">
								<label>Receipt Amount:<code><i class="fa fa-asterisk"></i></code></label> 								
								<input name="receipt_amt" id="receipt_amt" type="text" oninput="this.value = this.value.replace(/(?!^)-|[^0-9-]/g, '')" class="form-control" 
								placeholder="Enter Receipt Amount" required />
								
							</div>
						</TD>						
						
					</TR>-->
					</br>
					<table class="table" style="width: 100%">
						<TR>																		
						<TD class="formheader" align="center" style="text-align: right; vertical-align: bottom;">
							<div class="form-group">
								<button class="custom_button" type="button" onclick="submitClicked()" >SUBMIT</button>
							</div>							
						</TD>
						<TD class="formheader" align="center" style="text-align: left; vertical-align: bottom;">
							<div class="form-group">
								<button class="custom_button" type="button" onclick="clearform()" >CLEAR</button>
							</div>
						</TD>
					</TR>
				</table>
				<!-- <small id="db_check_msg"></small><br> -->
			</form>
		</div>								
	</div>		
	</main>
</body>

<script type="text/javascript">

	//const txtPponumber = document.getElementById('old_ppono');
	
	function getPensionDetail(pponumber){
						
		console.log('pponumber = '+pponumber);
		//$("#emp_name").val("hi");
		if(pponumber.trim() == null || pponumber.trim().length == 0){
			alert("Enter PPO Number.");		
		}else{
			
			$.ajax({
		        url: "${pageContext.request.contextPath}/pensionmaster/getPensionerDetails",
		        type: "GET",
		        data:{pponoold:pponumber},
		        success: function (response) {
		        		        	
		        	let status = response.msg;
					
					//console.log(status); 
		        	if(status == "data exist" && response.data.length == 1){
						const item=response.data[0];
						console.log(status); 
						console.log("item = " + JSON.stringify(item));   
						               
		        		//$.each(response.data, function(index, item) {
							//console.log(item.dobretiree);        
							$("#old_ppono").val(item.oldpponumber);
							$("#record_id").val(item.recordid);
													$("#ppozone_code").val(item.ppozonecode);
													$("#unit_id").val(item.unitid);
													$("#unit_name").val(item.unitname);
													$("#pensioner_id").val(item.pensionerid);
													$("#pensiontype_code").val(item.pensiontypecode);
													$("#ppo_number").val(item.pponumber);
													$("#debitzone_code").val(item.debitzonecode);
													$("#emp_name").val(item.empname);
													$("#gender").val(item.gender);
													$("#screason_code").val(item.screasoncode);
													$("#dateof_birth").val(item.dateofbirth);
													$("#dateof_appointment").val(item.dateofappointment);
													$("#cessation_date").val(item.cessationdate);
													$("#death_date").val(item.deathdate);
													$("#qualifying_service").val(item.netqualifyingservice);
													$("#department_code").val(item.departmentcode);
													$("#department_name").val(item.departmentname);
													$("#designation_code").val(item.designationcode);
													$("#designation_name").val(item.designationname);
													$("#staffcategory_code").val(item.staffcategorycode);
													$("#pensionstart_date").val(item.pensionstartdate);
													$("#maritalstatus_code").val(item.maritalstatuscode);
													$("#bank_id").val(item.bankid);
													$("#ifsc_code").val(item.ifsccode);
													$("#ppbaccount_number").val(item.ppbaccountnumber);
													$("#branch_name").val(item.branchname);
													$("#pdlast_basicpay").val(item.pdlastbasicpay);
													$("#pension_amount").val(item.pensionamount);
													$("#efp_amount").val(item.efpamount);
													$("#efp_date").val(item.efpdate);
													$("#nfp_amount").val(item.nfpamount);
													$("#relhs_number").val(item.relhsnumber);
													$("#aadhar_no").val(item.aadharno);
													$("#commuted_pension").val(item.commutedpension);
													$("#dependent_name").val(item.dependentname);
													$("#dependent_dob").val(item.dependentdob);
													$("#dependent_relation").val(item.dependentrelation);	

																									        			
		        					        		
						//})
					}else if(status == "data exist" && response.data.length > 1){
						clearform();
						alert("Duplicate Data Found!");						
		        	}else if(status == "no data"){
		        		
		        		alert("No Data Found!");	        			        				        			
		        	}else{
		        		alert(status);
		        	}
					
		        },
		        error: function () {
		            alert("Something went wrong!");
		        }
		    });
		}	
		
	} 
                 
function submitClicked()
{	
	let recordid =  document.getElementById("record_id").value.trim();
	let oldppono =  document.getElementById("old_ppono").value.trim();
	let ppozonecode =  document.getElementById("ppozone_code").value.trim();	
	let unitid =  document.getElementById("unit_id").value.trim();
	let unitname =  document.getElementById("unit_name").value.trim();
	let pensionerid =  document.getElementById("pensioner_id").value.trim();
	let pensiontypecode =  document.getElementById("pensiontype_code").value.trim();	 
	let pponumber =  document.getElementById("ppo_number").value.trim();
	let debitzonecode =  document.getElementById("debitzone_code").value.trim();
	let empname =  document.getElementById("emp_name").value.trim();
	let genderpen =  document.getElementById("gender").value.trim();
	//console.log("Gender = "+genderpen);
	let screasoncode =  document.getElementById("screason_code").value.trim();
	let dateofbirth =  document.getElementById("dateof_birth").value.trim();
	let dateofappointment =  document.getElementById("dateof_appointment").value.trim();
	let cessationdate =  document.getElementById("cessation_date").value.trim();
	let deathdate =  document.getElementById("death_date").value.trim();
	let qualifyingservice =  document.getElementById("qualifying_service").value.trim();	       	      	
	let departmentcode =  document.getElementById("department_code").value.trim();
	let departmentname =  document.getElementById("department_name").value.trim();
	let designationcode =  document.getElementById("designation_code").value.trim();
	let designationname =  document.getElementById("designation_name").value.trim();
	let staffcategorycode =  document.getElementById("staffcategory_code").value.trim();
	let pensionstartdate =  document.getElementById("pensionstart_date").value.trim();
	let maritalstatuscode =  document.getElementById("maritalstatus_code").value.trim();
	let bankid =  document.getElementById("bank_id").value.trim();
	let ifsccode =  document.getElementById("ifsc_code").value.trim();
	let ppbaccountnumber =  document.getElementById("ppbaccount_number").value.trim();
	let branchname =  document.getElementById("branch_name").value.trim();
	let pdlastbasicpay =  document.getElementById("pdlast_basicpay").value.trim();
	let pensionamount =  document.getElementById("pension_amount").value.trim();
	let efpamount =  document.getElementById("efp_amount").value.trim();
	let efpdate =  document.getElementById("efp_date").value.trim();
	let nfpamount =  document.getElementById("nfp_amount").value.trim();
	let relhsnumber =  document.getElementById("relhs_number").value.trim();
	let aadharno =  document.getElementById("aadhar_no").value.trim();
	let commutedpension =  document.getElementById("commuted_pension").value.trim();
	let dependentname =  document.getElementById("dependent_name").value.trim();
	let dependentdob =  document.getElementById("dependent_dob").value.trim();
	let dependentrelation =  document.getElementById("dependent_relation").value.trim();
	
	if(pponumber.length==0){	
		alert("Enter PPO No.");
	}
	else if(ppbaccountnumber.length==0){	
		alert("Enter Bank Account No.");
	}
	else if(empname.length==0){	
		alert("Enter Employee Name.");
	}
	else if(pensionerid.length==0){	
		alert("Enter Pensioner ID.");
	}
	else if(pensiontypecode.length==0){	
		alert("Enter Pension Type Code.");
	}
	else{
		//alert(recordid);
		//transDate = transDate.replace(/-/g,"");
		//settlmntDate = settlmntDate.replace(/-/g,"");
		var pensionerData = {
				recordid: recordid,
				oldpponumber: oldppono,
				ppozonecode: ppozonecode,
				unitid: unitid,
				unitname: unitname,
				pensionerid: pensionerid,
				pensiontypecode: pensiontypecode,
				pponumber: pponumber,
				debitzonecode: debitzonecode,
				bankid: bankid,
				empname: empname,
				gender: genderpen,
				screasoncode: screasoncode,
				dateofbirth: dateofbirth,
				dateofappointment: dateofappointment,
				cessationdate: cessationdate,				
				deathdate: deathdate,
				netqualifyingservice: qualifyingservice,
				departmentcode: departmentcode,
				departmentname: departmentname,
				designationcode: designationcode,
				designationname: designationname,
				staffcategorycode: staffcategorycode,
				pensionstartdate: pensionstartdate,
				maritalstatuscode: maritalstatuscode,
				ifsccode: ifsccode,
				ppbaccountnumber: ppbaccountnumber,
				branchname: branchname,
				pdlastbasicpay: pdlastbasicpay,
				pensionamount: pensionamount,
				efpamount: efpamount,
				efpdate: efpdate,
				nfpamount: nfpamount,
				relhsnumber: relhsnumber,
				aadharno: aadharno,
				commutedpension: commutedpension,
				dependentname: dependentname,
				dependentdob: dependentdob,
				dependentrelation :dependentrelation,				
            };
		
		$.ajax({
            url: "/pensionmaster/updatePensioner",
            type: "POST",
            contentType: "application/json",
            data: JSON.stringify(pensionerData),
            success: function (response) {
				//alert("Hello");
                if (response.status === "success") {
					alert("Pensioner Details Updated.");
                	clearform();
                	
                } else {
                    alert("Error: Failed to save");
                    window.location.reload();
                }
                
            },
            error: function () {
                alert("Something went wrong!");
                window.location.reload();

            }
        });
	}
}

function clearform(){
	$("#record_id").val("");
	$("#old_ppono").val("");
	$("#ppozone_code").val("");
									$("#unit_id").val("");
									$("#unit_name").val("");
									$("#pensioner_id").val("");
									$("#pensiontype_code").val("");
									$("#ppo_number").val("");
									$("#debitzone_code").val("");
									$("#emp_name").val("");
									$("#gender").val("");
									$("#screason_code").val("");
									$("#dateof_birth").val("");
									$("#dateof_appointment").val("");
									$("#cessation_date").val("");
									$("#death_date").val("");
									$("#qualifying_service").val("");
									$("#department_code").val("");
									$("#department_name").val("");
									$("#designation_code").val("");
									$("#designation_name").val("");
									$("#staffcategory_code").val("");
									$("#pensionstart_date").val("");
									$("#maritalstatus_code").val("");
									$("#bank_id").val("");
									$("#ifsc_code").val("");
									$("#ppbaccount_number").val("");
									$("#branch_name").val("");
									$("#pdlast_basicpay").val("");
									$("#pension_amount").val("");
									$("#efp_amount").val("");
									$("#efp_date").val("");
									$("#nfp_amount").val("");
									$("#relhs_number").val("");
									$("#aadhar_no").val("");
									$("#commuted_pension").val("");
									$("#dependent_name").val("");
									$("#dependent_dob").val("");
									$("#dependent_relation").val("");														
}

</script>
</html>