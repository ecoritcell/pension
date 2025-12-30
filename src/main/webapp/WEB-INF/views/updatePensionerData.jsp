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
			
				<table class="table" style="width: 100%">

					<TR class="success">
						<TD>			
						<div class="form-group has-success"> 
								<label>PPO No(OLD):<code><i class="fa fa-asterisk"></i></code></label>
								<input name="OLD_PPONO" id="old_ppono" type="text" class="form-control" onblur="getPensionDetail(this.value)" placeholder="Enter PPO No(OLD)"  required />                                              
						 </div>
						</TD>						
						<TD>
							<div class="form-group has-success">
								<label>PPO Zone Code:<code><i class="fa fa-asterisk"></i></code></label>
								<input name="PPOZONE_CODE" id="ppozone_code" type="text" class="form-control" placeholder="Enter PPO Zone Code" required />
							</div>
						</TD>
						<TD>			
																   				<div class="form-group has-success">
																                      <label>Unit ID:<code><i class="fa fa-asterisk"></i></code></label>
																                      <input name="UNIT_ID" id="unit_id" type="text" class="form-control" placeholder="Enter Unit ID" required />                                              
																                   </div>
													</TD>
													<TD>			
																   				<div class="form-group has-success">
																                      <label>Unit Name:<code><i class="fa fa-asterisk"></i></code></label>
																                      <input name="UNIT_NAME" id="unit_name" type="text" class="form-control" placeholder="Enter Unit Name" required />                                              
																                   </div>
													</TD>							
													<TD>			
																   				<div class="form-group has-success">
																                      <label>Pensioner ID:<code><i class="fa fa-asterisk"></i></code></label>
																                      <input name="PENSIONER_ID" id="pensioner_id" type="text" class="form-control" placeholder="Enter Pensioner ID" required />                                              
																                   </div>
													</TD>
													
													</TR>
													<TR class="success">
														<TD>			
															<div class="form-group has-success">
																<label>Pension Type Code:<code><i class="fa fa-asterisk"></i></code></label>
																<input name="PENSIONTYPE_CODE" id="pensiontype_code" type="text" class="form-control" placeholder="Enter Pension Type Code" required />                                              
															</div>
														</TD>							
													<TD>			
																   				<div class="form-group has-success">
																                      <label>PPO Number (New):<code><i class="fa fa-asterisk"></i></code></label>
																                      <input name="PPO_NUMBER" id="ppo_number" type="text" class="form-control" placeholder="Enter PPO Number" />                                              
																                   </div>
													</TD>
													
													<TD>			
																   				<div class="form-group has-success">
																                      <label>Debit Zone Code:<code><i class="fa fa-asterisk"></i></code></label>
																                      <input name="DEBITZONE_CODE" id="debitzone_code" type="text" class="form-control" placeholder="Enter Debit Zone Code" required />                                              
																                   </div>
													</TD>
													<TD>			
																   				<div class="form-group has-success">
																                      <label>Employee Name:<code><i class="fa fa-asterisk"></i></code></label>
																                      <input name="EMP_NAME" id="emp_name" type="text" class="form-control" placeholder="Enter Employee Name" required />                                              
																                   </div>
													</TD>
													<TD>			
																   				<div class="form-group has-success">
																                      <label>Gender:<code><i class="fa fa-asterisk"></i></code></label>
																                      <input name="GENDER" id="gender" type="text" class="form-control" placeholder="Enter Gender" required />                                              
																                   </div>
													</TD>
													
													</TR>
																   <TR class="success">							
													<TD>			
																   				<div class="form-group has-success">
																                      <label>Cessation Reason Code:<code><i class="fa fa-asterisk"></i></code></label>
																                      <input name="SCREASON_CODE" id="screason_code" type="text" class="form-control" placeholder="Enter Cessation Reason Code" required />                                              
																                   </div>
													</TD>
													<TD>			
																   				<div class="form-group has-success">
																                      <label>Date of Birth:<code><i class="fa fa-asterisk"></i></code></label>
																                      <input name="DATEOF_BIRTH" id="dateof_birth" type="date" class="form-control" placeholder="Bank Account No."  />                                              
																                   </div>
													</TD>
																				
													<TD>			
																   				<div class="form-group has-success">
																                      <label>Date of Appointment:<code><i class="fa fa-asterisk"></i></code></label>
																                      <input name="DATEOF_APPOINTMENT" id="dateof_appointment" type="date" class="form-control" placeholder="Main Bank"  />                                              
																                   </div>
													</TD>
													<TD>			
																   				<div class="form-group has-success">
																                      <label>Cessation Date:<code><i class="fa fa-asterisk"></i></code></label>
																                      <input name="CESSATION_DATE" id="cessation_date" type="date" class="form-control" placeholder="Payee Branch"  />                                              
																                   </div>
													</TD>
													<TD>			
																   				<div class="form-group has-success">
																                      <label>Death Date:<code><i class="fa fa-asterisk"></i></code></label>
																                      <input name="DEATH_DATE" id="death_date" type="date" class="form-control" placeholder="IFSC Payee Branch"  />                                              
																                   </div>
													</TD>
													</TR>
																   <TR class="success">							
													<TD>			
																   				<div class="form-group has-success">
																                      <label>Net Qualifying Service:<code><i class="fa fa-asterisk"></i></code></label>
																                      <input name="QUALIFYING_SERVICE" id="qualifying_service" type="number" class="form-control" placeholder="Payee Branch Address" required />                                              
																                   </div>
													</TD>
													<TD>			
																   				<div class="form-group has-success">
																                      <label>Department Code:<code><i class="fa fa-asterisk"></i></code></label>
																                      <input name="DEPARTMENT_CODE" id="department_code" type="text" class="form-control" placeholder="CPPC Address" required />                                              
																                   </div>
													</TD>
													<TD>			
																   				<div class="form-group has-success">
																                      <label>Department Name:<code><i class="fa fa-asterisk"></i></code></label>
																                      <input name="DEPARTMENT_NAME" id="department_name" type="text" class="form-control" placeholder="Date of Birth" required />                                              
																                   </div>
													</TD>
													<TD>			
																				<div class="form-group has-success">
																					<label>Designation Code:<code><i class="fa fa-asterisk"></i></code></label>
																					<input name="DESIGNATION_CODE" id="designation_code" type="text" class="form-control" placeholder="Date of Birth" required />                                              
																				</div>
													</TD>							
													<TD>			
																   				<div class="form-group has-success">
																                      <label>Designation Name:<code><i class="fa fa-asterisk"></i></code></label>
																                      <input name="DESIGNATION_NAME" id="designation_name" type="text" class="form-control" placeholder="Date of Death" required />                                              
																                   </div>
													</TD>
													</TR>
													<TR class="success">
													<TD>			
																   				<div class="form-group has-success">
																                      <label>Staff Category Code:<code><i class="fa fa-asterisk"></i></code></label>
																                      <input name="STAFFCATEGORY_CODE" id="staffcategory_code" type="text" class="form-control" placeholder="Basic Pension" required />                                              
																                   </div>
													</TD>
																				
													<TD>			
																   				<div class="form-group has-success">
																                      <label>Pension Start Date:<code><i class="fa fa-asterisk"></i></code></label>
																                      <input name="PENSIONSTART_DATE" id="pensionstart_date" type="date" class="form-control" placeholder="Commutation"  />                                              
																                   </div>
													</TD>
													<TD>			
																   				<div class="form-group has-success">
																                      <label>Marital Status Code:<code><i class="fa fa-asterisk"></i></code></label>
																                      <input name="MARITALSTATUS_CODE" id="maritalstatus_code" type="text" class="form-control" placeholder="Reduced Pension" required />                                              
																                   </div>
													</TD>
													<TD>			
																   				<div class="form-group has-success">
																                      <label>Bank ID:<code><i class="fa fa-asterisk"></i></code></label>
																                      <input name="BANK_ID" id="bank_id" type="number" class="form-control" placeholder="DR in %" required />                                              
																                   </div>
													</TD>
													<TD>			
																   				<div class="form-group has-success">
																                      <label>IFSC Code:<code><i class="fa fa-asterisk"></i></code></label>
																                      <input name="IFSC_CODE" id="ifsc_code" type="text" class="form-control" placeholder="Fixed Med. Allowance" required />                                              
																                   </div>
													</TD>
													</TR>
													<TR class="success">							
													<TD>			
																   				<div class="form-group has-success">
																                      <label>PPB Account Number:<code><i class="fa fa-asterisk"></i></code></label>
																                      <input name="PPBACCOUNT_NUMBER" id="ppbaccount_number" type="text" class="form-control" placeholder="Age Allowance" required />                                              
																                   </div>
													</TD>
																				
													<TD>			
																   				<div class="form-group has-success">
																                      <label>Branch Name:<code><i class="fa fa-asterisk"></i></code></label>
																                      <input name="BRANCH_NAME" id="branch_name" type="text" class="form-control" placeholder="Pension Start Date" required />                                              
																                   </div>
													</TD>
													
													<TD>			
																   				<div class="form-group has-success">
																                      <label>PD Last Basic Pay:<code><i class="fa fa-asterisk"></i></code></label>
																                      <input name="PDLAST_BASICPAY" id="pdlast_basicpay" type="number" class="form-control" placeholder="Commutation Start Date" required />                                              
																                   </div>
													</TD>
													<TD>			
																   				<div class="form-group has-success">
																                      <label>Pension Amount:<code><i class="fa fa-asterisk"></i></code></label>
																                      <input name="PENSION_AMOUNT" id="pension_amount" type="number" class="form-control" placeholder="LC Submission Date" required />                                              
																                   </div>
													</TD>
													<TD>			
																				<div class="form-group has-success">
																					<label>EFP Amount:<code><i class="fa fa-asterisk"></i></code></label>
																					<input name="EFP_AMOUNT" id="efp_amount" type="number" class="form-control" placeholder="LC Submission Date" required />                                              
																				</div>
													</TD>
													</TR>
													<TR class="success">													
													<TD>			
																				<div class="form-group has-success">
																					<label>EFP Date:<code><i class="fa fa-asterisk"></i></code></label>
																					<input name="EFP_DATE" id="efp_date" type="date" class="form-control" placeholder="LC Submission Date"  />                                              
																				</div>
													</TD>
													<TD>			
														<div class="form-group has-success">
															<label>NFP Amount:<code><i class="fa fa-asterisk"></i></code></label>
															<input name="NFP_AMOUNT" id="nfp_amount" type="number" class="form-control" placeholder="LC Submission Date" required />                                              
														</div>
													</TD>
													<TD>			
														<div class="form-group has-success">
															<label>RELHS Number:<code><i class="fa fa-asterisk"></i></code></label>
															<input name="RELHS_NUMBER" id="relhs_number" type="text" class="form-control" placeholder="LC Submission Date" required />                                              
														</div>
													</TD>													
													
									<TD>		
													<div class="form-group has-success">
															<label>Aadhar No:<code><i class="fa fa-asterisk"></i></code></label>
															<input name="AADHAR_NO" id="aadhar_no" type="text" class="form-control" placeholder="Enter PPO No(OLD)"  required />                                              
													</div>
									</TD>
									<TD>			
															<div class="form-group has-success">
																	<label>Commuted Pension:<code><i class="fa fa-asterisk"></i></code></label>
																	<input name="COMMUTED_PENSION" id="commuted_pension" type="number" class="form-control" placeholder="Enter PPO No(OLD)"  required />                                              
															 </div>
									</TD>
									</TR>
									<TR class="success">
									<TD>			
															<div class="form-group has-success">
																	<label>Dependent Name:<code><i class="fa fa-asterisk"></i></code></label>
																	<input name="DEPENDENT_NAME" id="dependent_name" type="text" class="form-control" placeholder="Enter PPO No(OLD)"  required />                                              
															 </div>
									</TD>
									<TD>			
															<div class="form-group has-success">
																	<label>Dependent DOB:<code><i class="fa fa-asterisk"></i></code></label>
																	<input name="DEPENDENT_DOB" id="dependent_dob" type="date" class="form-control" placeholder="Enter PPO No(OLD)"  required />                                              
															 </div>
									</TD>
									<TD>			
															<div class="form-group has-success">
																	<label>Dependent Relation:<code><i class="fa fa-asterisk"></i></code></label>
																	<input name="DEPENDENT_RELATION" id="dependent_relation" type="text" class="form-control" placeholder="Enter PPO No(OLD)"  required />                                              
															 </div>
									</TD>
														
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
						
						<TD>
							<div class="form-group has-success">
								<label>Transaction Date:<code>
										<i class="fa fa-asterisk"></i>
									</code></label> <input name="trans_date" id="trans_date" type="date"
									class="form-control" placeholder="Enter Transaction Date"
									required />
							</div>
						</TD>
					</TR>
					
					<TR class="success">
						
						<TD>
							<div class="form-group has-success">
								<label>Settlement Date:<code>
										<i class="fa fa-asterisk"></i>
									</code></label> <input name="settlmnt_date" id="settlmnt_date" type="date"
									class="form-control" placeholder="Enter Settlement Date"
									required />
							</div>
						</TD>
						
						<TD>
							<div class="form-group has-success">
								<label>Receipt Amount:<code><i class="fa fa-asterisk"></i></code></label> 								
								<input name="receipt_amt" id="receipt_amt" type="text" oninput="this.value = this.value.replace(/(?!^)-|[^0-9-]/g, '')" class="form-control" 
								placeholder="Enter Receipt Amount" required />
								
							</div>
						</TD>
						<TD>
							<div class="form-group has-success">
								<label>Payment Amount:<code><i class="fa fa-asterisk"></i></code></label> 
									<input name="payment_amt" id="payment_amt" type="text" oninput="this.value = this.value.replace(/(?!^)-|[^0-9-]/g, '')" class="form-control" 
									placeholder="Enter Payment Amount" required />
							</div>
						</TD>
						
					</TR>
					<TR class="success">
						<TD>
							<div class="form-group has-success">
								<label>Net Amount Paid:<code> <i class="fa fa-asterisk"></i></code></label> 
								<input name="net_paid" id="net_paid" type="text" class="form-control" oninput="this.value = this.value.replace(/(?!^)-|[^0-9-]/g, '')" class="form-control"
									placeholder="Enter Net Paid Amount" required />
							</div>
						</TD>-->
						</TR>
											<TR class="success">
												<TD></TD>
						<TD class="formheader" align="center" style="text-align: right; vertical-align: bottom;">
							<div class="form-group">
								<button class="custom_button" type="button" onclick="submitClicked()" disabled>SUBMIT</button>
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



function rbidmaYearMonthChanged(ele){
	
	clearTableData();
	let bank_id = $("#banks").val().trim();
	let selected_period = $(ele).val().trim();
	if(bank_id == null || bank_id== "-1")
		alert("Select Bank.");
	else if(selected_period == null || selected_period == "-1")
		alert("Select RBI DMA Period.");
	else{
	
		
		$.ajax({
	        url: "${pageContext.request.contextPath}/rbidms/getRbiDmaDataByBankidAndPeriod",
	        type: "GET",
	        data:{bankid:bank_id,rbidmaperiod: selected_period,isconfirmd:0},
	        contentType: "application/json",
	        success: function (response) {	        	
	            if (response.status === "success") {
	            	slno = 0;
	            	receipt_amt = 0;
	            	payment_amt = 0;
	            	net_amt = 0;
	            	$.each(response.data, function(index, item) {				            		
	            		slno ++;
	            		receipt_amt +=item.receiptamt;
	            		payment_amt +=item.paymentamt;
	            		net_amt +=item.netpaidamt;
	            		var tableRow = "<tr>" +
	            		"<td>" + slno + "</td>" +
	            		"<td>" + formatCustomDate(item.transdate) + "</td>" +
	            		"<td>" + formatCustomDate(item.settlementdate) + "</td>" +
	            		"<td>" + item.receiptamt + "</td>" +
	            		"<td>" + item.paymentamt + "</td>" +
	            		"<td>" + item.netpaidamt + "</td>" +
	            		"</tr>";
	            		
	            		$(scrollTblBody).append(tableRow);			
	    			})   
	            		    			
	    			
            		if(slno >0){
            			
    	    			var tableFooter = "<tr>" +
                		"<td colspan='3' style='text-align: right;'>Total</td>" +
                		"<td id='receipt_amt_td'>" + receipt_amt + "</td>" +
                		"<td id='payment_amt_td'>" + payment_amt + "</td>" +
                		"<td id='net_amt_td'>" + net_amt + "</td>" +
                		"</tr>";
                		
                		$(scrollTblFooter).append(tableFooter);	
            			
            			$(confirmDiv).show();
            		}
            			
	    			
	            } else {
	                alert("Something went wrong!");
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
	//alert("Bank Name");
	let penPeriod =  document.getElementById("rbidmayearmonth").value.trim();
	let bankid =  document.getElementById("banks").value.trim();
	let transDate =  document.getElementById("trans_date").value.trim();
	let settlmntDate =  document.getElementById("settlmnt_date").value.trim();
	let receiptAmt =  document.getElementById("receipt_amt").value.trim();
	let paymentAmt =  document.getElementById("payment_amt").value.trim();
	let netpaidAmt =  document.getElementById("net_paid").value.trim();
	//let userName =  document.getElementById("username").value.trim();
	
	if(bankid.length==0 || bankid == '-1'){	
		alert("Select Bank Name");
	}
	else if(penPeriod.length==0 || penPeriod == '-1'){
		alert("Select Rbi Period");
	}
	else if(transDate.length==0){	
		alert("Select Transaction date.");
	}
	else if(settlmntDate.length==0){	
		alert("Select Settlement date.");
	}
	else if(receiptAmt.length==0){	
		alert("Enter receipt amount.");
	}
	else if(paymentAmt.length==0){	
		alert("Enter payment amount.");
	}
	else if(netpaidAmt.length==0){	
		alert("Enter net amount.");
	}
	else{
		
		transDate = transDate.replace(/-/g,"");
		settlmntDate = settlmntDate.replace(/-/g,"");
		var userData = {
			
				bankid: bankid,
				rbidmaperiod: penPeriod,
				transdate: transDate,
				settlementdate: settlmntDate,
				receiptamt: receiptAmt,
				paymentamt: paymentAmt,
				netpaidamt: netpaidAmt,
				
            };
		
		$.ajax({
            url: "${pageContext.request.contextPath}/newpensionmaster/insertpendata",
            type: "POST",
            contentType: "application/json",
            data: JSON.stringify(userData),
            success: function (response) {
            	
                if (response.status === "success") {
                	addNewRbiRecordToTheTable(response.data);
                	clerPartForm();
                	
                } else if(response.status === "record already exist"){
                	
                	alert("Record already exist for the selected date.");
                	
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

function addNewRbiRecordToTheTable(rbidmaObj){
	
	slno ++;
	receipt_amt +=rbidmaObj.receiptamt;
	payment_amt +=rbidmaObj.paymentamt;
	net_amt +=rbidmaObj.netpaidamt;
	var tableRow = "<tr>" +
	"<td>" + slno + "</td>" +
	"<td>" + formatCustomDate(rbidmaObj.transdate) + "</td>" +
	"<td>" + formatCustomDate(rbidmaObj.settlementdate)+ "</td>" +
	"<td>" + rbidmaObj.receiptamt + "</td>" +
	"<td>" + rbidmaObj.paymentamt + "</td>" +
	"<td>" + rbidmaObj.netpaidamt + "</td>" +
	"</tr>";
	$(scrollTblBody).append(tableRow);
	
	
	
	if(slno == 1){

		var tableFooter = "<tr>" +
		"<td colspan='3' style='text-align: right;'>Total</td>" +
		"<td id='receipt_amt_td'>" + receipt_amt + "</td>" +
		"<td id='payment_amt_td'>" + payment_amt + "</td>" +
		"<td id='net_amt_td'>" + net_amt + "</td>" +
		"</tr>";
		
		$(scrollTblFooter).append(tableFooter);	
	}else{
	
		$("#receipt_amt_td").text(receipt_amt);
		$("#payment_amt_td").text(payment_amt);
		$("#net_amt_td").text(net_amt); 
	}
	
	if(slno >0){
		
		$(confirmDiv).show();
	}
		

	
}

function btnConfirmClicked(){
	
	let penPeriod =  document.getElementById("rbidmayearmonth").value.trim();
	let bankid =  document.getElementById("banks").value.trim();
	
	if(bankid.length==0 || bankid == '-1'){	
		alert("Select Bank Name");
	}
	else if(penPeriod.length==0 || penPeriod == '-1'){
		alert("Select Rbi Period");
	}else{
		
		var inputData = {			
				bankid: bankid,
				rbidmaperiod: penPeriod,
	        };
		
		$.ajax({
	        url: "${pageContext.request.contextPath}/rbidms/confirmdma",
	        type: "POST",
	        contentType: "application/json",
	        data: JSON.stringify(inputData),
	        success: function (response) {
	        	
	            if (response.status === "success" && response.rowsupdated > 0) {
	            	alert("Data confirmed successfully !");
	            	
	            }else {
	            	
	            	alert("Something went wrong!");	                
	            }
	            
	            window.location.reload();	            
	        },
	        error: function () {
	            alert("Something went wrong!");
	            window.location.reload();

	        }
	    });
	}
	
	
	
}


function clearform(){
	
	$("#old_ppono").val("");
	$("#ppozone_code").val("");
									$("#unit_id").val("");
									$("#unit_name").val("");
									$("#pensioner_id").val("");
									$("#pensiontype_code").val("");
									$("#ppo_number").val();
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