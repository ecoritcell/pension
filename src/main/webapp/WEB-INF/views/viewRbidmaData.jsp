<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="./css/headerfooter.css">
<link rel="stylesheet" href="./css/viewRbidmaData.css">
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<script src="./script/globalScript.js"></script>
</head>
<body>
	<!-- Header -->
    <jsp:include page="header.jsp" />
    
    <main class="page">
		<div id="div_main_content">
			<div id="div_scrollform">
			
				<h3 style="text-align: center;text-decoration: underline; padding: 0px;margin: 0px;">VIEW BANK WISE RBI DMA DATA</h3>
			
				<form id="scrollform" action="">
				<table>
					<tr>
						<td>
							<label for="banks" class="label-design">Select Bank:</label>
							<select id="banks" name="banks" class="select-design">
							  <option value="-1">-- Select --</option>						  
							</select>
						</td>
						
						<td>
							<label for="txt_yearmonth" class="label-design">Enter Period ( <span class="span-design">YYYYMM</span> ): </label>
							<input type="text" id="txt_yearmonth" class="input-design" placeholder="YYYYMM" maxlength="6" pattern="\d{6}" 
							title="Please enter exactly 6 digits" oninput="this.value = this.value.replace(/[^0-9]/g, '')" required>
						</td>
						
						<td>						 
							  <button id="btn_submit" type="button" onclick="submitClicked()" class="btn-design">Submit</button>
						</td>
					 </tr>
				</table>
				</form>
			</div>
			
			<div id="div_tbl_scroll">
				<table id="tbl_scroll" class="rounded-table">
				<thead id = "tbl_scroll_head">
						<tr>
							<th>SL NO.</th>
							<th>DATE OF TRANSACTIONS</th>
							<th>DATE OF SETTLEMENT</th>
							<th>RECEIPT AMOUNT</th>
							<th>PAYMENT AMOUNT</th>
							<th>NET AMOUNT</th>
						</tr>
				</thead>
				<tbody id="tbl_scroll_body"></tbody>
				<tfoot id="tbl_scroll_footer"></tfoot>
				</table>
			</div>			
		</div>
	</main>


	<!-- Footer -->
    <%-- <jsp:include page="footer.jsp" /> --%>
</body>

<script type="text/javascript">

$(document).ready(function(){
	
	loadAllBank();
});


const txtYearmonth = document.getElementById('txt_yearmonth');
const bank = document.getElementById('banks');

const scrollTblBody = $("#tbl_scroll_body");
const scrollTblFooter = $("#tbl_scroll_footer");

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


function submitClicked(){

	let bank_id = $(bank).val().trim();
	let yearmonth =  $(txtYearmonth).val().trim();
	if(bank_id == "-1"){
		alert("Select bank.");
	}
	else if(yearmonth != null && yearmonth.length != 6){		
		alert("Enter Valid Scroll Year Month.");
	}else{
		
		$(scrollTblBody).find("tr").remove();
		$(scrollTblFooter).find("tr").remove();
				
		$.ajax({
	        url: "${pageContext.request.contextPath}/rbidms/getRbiDmaDataByBankidAndPeriod",
	        type: "GET",
	        data:{bankid:bank_id,rbidmaperiod:yearmonth,isconfirmd:1},
	        contentType: "application/json",
	        success: function (response) {
	        		     
	        	if(response.status == "success"){	        		
	        		if(response.msg == "data exist"){
	        			
		        		let slno = 0;
		        		var receipt_amt = 0;
		            	var payment_amt = 0;
		            	var net_amt = 0;
		        		$.each(response.data, function(index, item) {		
		        			
		        			slno ++;
		        			receipt_amt += receipt_amt;
		            		payment_amt += item.paymentamt;
		            		net_amt += item.netpaidamt;
		            		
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
	            			
	            		}
						
		        	}else{

		        		
		        		var tableRow = "<tr>" +
		        		"<td colspan='6' style='text-align: center;'>No Data Found. </td>"+
		        		"</tr>";	        		
		        		
		        		$(scrollTblBody).append(tableRow);	
		        	}	
	        	}else{	        		
	        		alert(response.msg);
	        	}	        	
				
	        },
	        error: function () {
	            alert("Something went wrong!");
	        }
	    });
	}	
} 



</script>

</html>