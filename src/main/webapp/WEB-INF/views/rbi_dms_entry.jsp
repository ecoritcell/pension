<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link rel="stylesheet" href="./css/rbidmsentry.css">
<link rel="stylesheet" href="./css/headerfooter.css">
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<script src="./script/globalScript.js"></script>
<title>RBI DMS Entry Form</title>
</head>
<body>
	
	<!-- Header -->
    <jsp:include page="header.jsp" />
    
    <main class="page">
    
	<div id="div_main_content">
		<div id="div-form-container" class="form-container">
			<p class="headerp" id="title-para">ADD RBI DMS DETAIL</p>
			<form name="RBIDMSSubmit" id="rbiDMSSubmit" action="#">
			
				<table class="table" style="width: 100%;">

					<TR class="success">
						<td hidden="true">
							<input type="text" id="txt_recordid" name="txt_recordid" hidden="true">
						</td>
						<TD>							
							<div class="form-group has-success">
								<label>Bank Name:<code><i class="fa fa-asterisk"></i></code></label> 
								<select id="banks" name="banks" onchange="bankChanged(this)">
							  		<option value="-1">-- Select --</option>						  
								</select>
							</div>
						</TD>
						
						<td>
							<div class="form-group has-success">
								<label>Year:<code><i class="fa fa-asterisk"></i></code></label>
								<input class="input-design" type="text" id="txt_year" name ="txt_year"  placeholder="YYYY" maxlength="4" pattern="\d{4}" 
								title="Please enter year" oninput="this.value = this.value.replace(/[^0-9]/g, '')" onblur="yearChanged(this)" required>
							</div>
						</td>
						
						<TD>
							<div class="form-group has-success">
								<label>Month:<code><i class="fa fa-asterisk"></i></code></label>
								<select id="rbidmamonth" name="rbidmamonth" onchange="rbidmaMonthChanged(this)">
							  		<option value="-1">-- Select --</option>						  
								</select>
							</div>
						</TD>
						
					</TR>
					
					<TR class="success" >
						
						<TD>
							<div class="form-group has-success" >
								<label>Transaction Date:<code>
										<i class="fa fa-asterisk"></i>
									</code></label> <input name="trans_date" id="trans_date" type="date"
									class="form-control" placeholder="Enter Transaction Date"
									required />
							</div>
														
						</TD>
						
						<TD>
							<div class="form-group has-success">
								<label>Settlement Date:<code>
										<i class="fa fa-asterisk"></i>
									</code></label> <input name="settlmnt_date" id="settlmnt_date" type="date"
									class="form-control" placeholder="Enter Settlement Date"
									required />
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
						<TD>
							<div class="form-group has-success">
								<label>Payment Amount:<code><i class="fa fa-asterisk"></i></code></label> 
									<input name="payment_amt" id="payment_amt" type="text" oninput="this.value = this.value.replace(/(?!^)-|[^0-9-]/g, '')" class="form-control" 
									placeholder="Enter Payment Amount" required />
							</div>
						</TD>
					
						<TD>
							<div class="form-group has-success">
								<label>Net Amount Paid:<code> <i class="fa fa-asterisk"></i></code></label> 
								<input name="net_paid" id="net_paid" type="text" class="form-control" oninput="this.value = this.value.replace(/(?!^)-|[^0-9-]/g, '')" class="form-control"
									placeholder="Enter Net Paid Amount" required />
							</div>
						</TD>

					</TR>
					
					<tr class="success">
					
					
						<TD colspan="3" class="formheader" align="center" style="text-align: right; vertical-align: bottom;">
							<br>
							<div style="display: flex; gap:10px; justify-content: center; align-content: center;">
								
								<div id="div-submit" class="form-group">
									<button class="custom_button" type="button" onclick="performAction('submit')">SUBMIT</button>
								</div>
								
								<div id="div-update" class="form-group" style="display: none;">
									<button class="custom_button" type="button" onclick="performAction('update')">UPDATE</button>
								</div>
															
								<div id="div-clear" class="form-group">
									<button class="custom_button" type="button" onclick="clearform()">CLEAR</button>
								</div>
							</div>
									
							
						</TD>
						<!-- <TD class="formheader" align="center" style="text-align: left; vertical-align: bottom;">
							<br>
							<div class="form-group">
								<button class="custom_button" type="button" onclick="clearform()">CLEAR</button>
							</div>							
						</TD>
						
						<TD class="formheader" align="center" style="text-align: left; vertical-align: bottom;">
							<br>
							<div class="form-group">
								<button class="custom_button" type="button" onclick="updateClicked()">CLEAR</button>
							</div>							
						</TD> -->
						
					</tr>
				</table>
				<!-- <small id="db_check_msg"></small><br> -->
			</form>
		</div>
		
		<div id="div_tbl_scroll" class="form-container">
				<div>
					<table id="tbl_scroll" class="custom-rounded-table">
					<thead id = "tbl_scroll_head">
							<tr>
								<th>SL NO.</th>
								<th>DATE OF TRANSACTIONS</th>
								<th>DATE OF SETTLEMENT</th>
								<th>RECEIPT AMOUNT</th>
								<th>PAYMENT AMOUNT</th>
								<th>NET AMOUNT</th>
								<th>EDIT</th>
								<th>DELETE</th>
							</tr>
					</thead>
					<tbody id="tbl_scroll_body"></tbody>
					<tfoot id="tbl_scroll_footer"></tfoot>
					</table>
				</div>
				
				<div id="confirm_div">					
					<div id="div_btn_container" hidden="true">
						<button id="btn_confirm" class="custom_button" onclick="btnConfirmClicked()">Confirm</button>
					</div>
				</div>
		</div>
		
	</div>		
	</main>
</body>

<script type="text/javascript">

const form = document.getElementById("rbiDMSSubmit");	
const scrollTblBody = $("#tbl_scroll_body");
const scrollTblFooter = $("#tbl_scroll_footer");
const confirmDiv = $("#div_btn_container");

let slno = 0;
let receipt_amt = 0;
let payment_amt = 0;
let net_amt = 0;

$(document).ready(function(){	
	loadAllBank();
});

function loadAllBank(){

	$('#banks option[value!="-1"]').remove();
	
	$.ajax({
        url: "${pageContext.request.contextPath}/bankmaster/getAllBankMaster",
        type: "GET",
        contentType: "application/json",
        success: function (response) {
        	
			$.each(response, function(index, bankMaster) {				
				let option = '<option value="'+bankMaster.bankid+'">'+bankMaster.bankname+'</option>';
				$('#banks').append(option);				
			})        	        
        },
        error: function () {
            alert("Something went wrong!");
        }
    });
}

function bankChanged(ele){
	
	clearTableData();
	$('#txt_year').val("");
	$('#rbidmamonth option[value!="-1"]').remove();

	
}

function yearChanged(ele){
	
	clearTableData();
	$('#rbidmamonth option[value!="-1"]').remove();
	let bank_id = $("#banks").val().trim();	
	let year = $(ele).val().trim();
	
	if(bank_id == null || bank_id == "-1")
		alert("Select bank.");
	else if(year == null || year.length != 4)
		alert("Enter valid year.");
	else
		loadRbiDmaPeriod(bank_id,year);
}

function loadRbiDmaPeriod(bank_id,year){
	
	
	if(bank_id.length > 0 && bank_id !="-1" && year.length == 4){
		
		$.ajax({
	        url: "${pageContext.request.contextPath}/rbidms/getExistingRbiDmaPeriodByBankidAndYear",
	        type: "GET",
	        data:{bankid: bank_id, dma_year: year},
	        contentType: "application/json",        
	        success: function (response) {
	        	
	            if (response.status === "success") {
	            	
	            	$.each(response.data, function(index, rbidmaperiod) {			
	            		
	    				let option = '<option value="'+rbidmaperiod+'">'+rbidmaperiod+'</option>';
	    				$('#rbidmamonth').append(option);				
	    			})   
	            	
	            } else {
	                alert("Error: Failed to save.");
	            }
	        },
	        error: function () {
	            alert("Something went wrong!");
	        }
	    });
	}else{
		
		alert("Inavlid bank or year.");
	}
	
}



function rbidmaMonthChanged(ele){
	
	clearTableData();
	let bank_id = $("#banks").val().trim();
	let year = $("#txt_year").val().trim();
	let month = $(ele).val().trim();
	if(bank_id == null || bank_id== "-1")
		alert("Select Bank.");
	else if(year == null || year.length != 4 )
		alert("Enter valid year.");
	else if(month == null || month == "-1")
		alert("Select month.");
	else{
	
		let selected_period = year+month;
		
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
	            		
	            		"<td>" +
	      			    "<span onclick = editSpanCliked(this) title='Edit' style='cursor:pointer;' class='edit-btn' " +
	      			    "data-id='" + item.recordid + "'" +
	      			  	"data-bankid='" + item.bankid + "'" +
	      			  	"data-rbidmaperiod='" + item.rbidmaperiod + "'" +
	      			    "data-transdate='" + item.transdate + "'" +
	      			    "data-settlementdate='" + item.settlementdate + "'" +
	      			    "data-receiptamt=\"" + item.receiptamt + "\"" +
	      			    "data-paymentamt=\"" + item.paymentamt + "\"" +
	      			    "data-netpaidamt=\"" + item.netpaidamt + "\"" +      ">✏️</span>" +
      			        "</td>" +
              			"<td><a onclick='deleteClicked("+item.recordid+")'> <span title='Delete' style='cursor:pointer; margin-left:10px;'>🗑️</span> </a></td>"
	            		
	            		
	            		
	            		"</tr>";
	            		
	            		$(scrollTblBody).append(tableRow);			
	    			})   
	            		    			
	    			
            		if(slno >0){
            			
    	    			var tableFooter = "<tr>" +
                		"<td colspan='3' style='text-align: right;'>Total</td>" +
                		"<td id='receipt_amt_td'>" + receipt_amt + "</td>" +
                		"<td id='payment_amt_td'>" + payment_amt + "</td>" +
                		"<td id='net_amt_td'>" + net_amt + "</td>" +
                		"<td></td>" +
                		"<td></td>" +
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

function performAction(action)
{
	//alert("Bank Name");
	let recordid = document.getElementById("txt_recordid").value.trim();
	let bankid =  document.getElementById("banks").value.trim();
	let month =  document.getElementById("rbidmamonth").value.trim();
	let year =  document.getElementById("txt_year").value.trim();
	let transDate =  document.getElementById("trans_date").value.trim();
	let settlmntDate =  document.getElementById("settlmnt_date").value.trim();
	let receiptAmt =  document.getElementById("receipt_amt").value.trim();
	let paymentAmt =  document.getElementById("payment_amt").value.trim();
	let netpaidAmt =  document.getElementById("net_paid").value.trim();
	//let userName =  document.getElementById("username").value.trim();
	if(action === "update" && (recordid.length === 0 || recordid === "-1")){
		alert("Some eror occurred. Please try later !");	
	}		
	else if(bankid.length==0 || bankid == '-1'){	
		alert("Select Bank Name");
	}
	else if(year == null || year.length==0 || year.length != 4){
		alert("Enter valid year.");
	}
	else if(month.length==0 || month === '-1'){
		alert("Select month.");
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
		
		let penPeriod = year+month;
		transDate = transDate.replace(/-/g,"");
		settlmntDate = settlmntDate.replace(/-/g,"");
		var userData = {
			
				user_action:action,
				recordid: recordid,
				bankid: bankid,
				rbidmaperiod: penPeriod,
				transdate: transDate,
				settlementdate: settlmntDate,
				receiptamt: receiptAmt,
				paymentamt: paymentAmt,
				netpaidamt: netpaidAmt
				
            };
		
		$.ajax({
            url: "${pageContext.request.contextPath}/rbidms/insertUpdateDms",
            type: "POST",           
            data: userData,
            success: function (response) {
            	
                if (response.status === "success") {
                	
                	if(action === "submit"){
                		/* addNewRbiRecordToTheTable(response.data); */                		
                    	clerPartForm();	
                    	$("#rbidmamonth").trigger("change");
                	}else if(action === "update"){
                	
                		alert("Data updated successfully !");
                		clerPartForm();
                		$("#rbidmamonth").trigger("change");                		                		
                	}
                	                	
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

/* function addNewRbiRecordToTheTable(rbidmaObj){
	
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
	
	"<td>" +
	    "<span onclick = editSpanCliked(this) title='Edit' style='cursor:pointer;' class='edit-btn' " +
	    "data-id='" + item.recordid + "'" +
	  	"data-bankid='" + item.bankid + "'" +
	  	"data-rbidmaperiod='" + item.rbidmaperiod + "'" +
	    "data-transdate='" + item.transdate + "'" +
	    "data-settlementdate='" + item.settlementdate + "'" +
	    "data-receiptamt=\"" + item.receiptamt + "\"" +
	    "data-paymentamt=\"" + item.paymentamt + "\"" +
	    "data-netpaidamt=\"" + item.netpaidamt + "\"" +      ">✏️</span>" +
      "</td>" +
	"<td><a onclick='deleteClicked("+item.recordid+")'> <span title='Delete' style='cursor:pointer; margin-left:10px;'>🗑️</span> </a></td>"
	
	
	"</tr>";
	$(scrollTblBody).append(tableRow);
	
	
	
	if(slno == 1){

		var tableFooter = "<tr>" +
		"<td colspan='3' style='text-align: right;'>Total</td>" +
		"<td id='receipt_amt_td'>" + receipt_amt + "</td>" +
		"<td id='payment_amt_td'>" + payment_amt + "</td>" +
		"<td id='net_amt_td'>" + net_amt + "</td>" +
		"<td></td>" +
		"<td></td>" +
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
		

	
} */

function btnConfirmClicked(){

	let bankid =  document.getElementById("banks").value.trim();
	let year =  document.getElementById("txt_year").value.trim();
	let month =  document.getElementById("rbidmamonth").value.trim();
	
	if(bankid.length==0 || bankid == '-1'){	
		alert("Select Bank Name.");
	}
	else if(year == null ||  year.length==0 || year.length != 4){
		alert("Enter valid year.");
	}
	else if(month.length==0 || month == '-1'){
		alert("Select month.");
	}else{
		
		
		let penPeriod = year + month;
		
		let inputData = {			
				bankid: bankid,
				rbidmaperiod: penPeriod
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
function clerPartForm(){
	
	$("#title-para").html("ADD RBI DMS DETAIL");
	$("#txt_recordid").val("");
	
	$("#trans_date").val("");
	$("#settlmnt_date").val("");
	$("#receipt_amt").val("");
	$("#payment_amt").val("");
	$("#net_paid").val("");	
	
	$("#div-submit").css("display","block");
	$("#div-update").css("display","none");
}

function clearform(){
	
	
	$("#title-para").html("ADD RBI DMS DETAIL");
	$("#txt_recordid").val("");
	$("#banks").val("-1");
	$("#txt_year").val("");
	$("#rbidmamonth").val("-1");
	

	$("#trans_date").val("");
	$("#settlmnt_date").val("");
	$("#receipt_amt").val("");
	$("#payment_amt").val("");
	$("#net_paid").val("");	
	
	$("#div-submit").css("display","block");
	$("#div-update").css("display","none");

	
	clearTableData();
	
}

function clearTableData(){

	$(scrollTblBody).find("tr").remove();
	$(scrollTblFooter).find("tr").remove();
	$(confirmDiv).hide();

}

function editSpanCliked(ele){
	
	$("#title-para").html("UPDATE RBI DMS DETAIL");
	$("#div-submit").css("display","none");
	$("#div-update").css("display","block");
	
	let recordid =  $(ele).data('id');
	let bankid =  $(ele).data('bankid');
    let rbidmaperiod =  ""+$(ele).data('rbidmaperiod');
    let transdate =  formatToUIDate(""+$(ele).data('transdate'));
    let settlementdate = formatToUIDate(""+$(ele).data('settlementdate'));
    let receiptamt =$(ele).data('receiptamt');
    let paymentamt =  $(ele).data('paymentamt');
    let netpaidamt =  $(ele).data('netpaidamt');
    
    let year = "";
    let month = "";
    if(rbidmaperiod.length == 6){
    	
    	year = rbidmaperiod.slice(0,4);
    	month = rbidmaperiod.slice(-2);
    }
    
    
    $("#txt_recordid").val(recordid);
	$("#banks").val(bankid);
	$("#txt_year").val(year);
	$("#rbidmamonth").val(month);
	
	$("#trans_date").val(transdate);
	$("#settlmnt_date").val(settlementdate);
	$("#receipt_amt").val(receiptamt);
	$("#payment_amt").val(paymentamt);
	$("#net_paid").val(netpaidamt);	
    
    
}


function deleteClicked(recordid){
	
	console.log("recordid =" +recordid);
	var userData = {			
			user_action:"delete",
			recordid: recordid,			
        };
	
	$.ajax({
        url: "${pageContext.request.contextPath}/rbidms/insertUpdateDms",
        type: "POST",           
        data: userData,
        success: function (response) {
        	
            if (response.status === "success") {
            	
            	alert("Data deleted successfully !");
        		clerPartForm();
        		$("#rbidmamonth").trigger("change");  
            	                	
            }else {
            	
                alert("Error: failed to delete record.");
                window.location.reload();
            }
            
        },
        error: function () {
            alert("Something went wrong!");
            window.location.reload();

        }
    });
}

</script>
</html>