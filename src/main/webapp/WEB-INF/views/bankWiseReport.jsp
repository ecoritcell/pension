<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="./css/headerfooter.css">
<link rel="stylesheet" href="./css/bankWiseReport.css">
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
</head>
<body>
	<!-- Header -->
    <jsp:include page="header.jsp" />
    
    <main class="page">

		<div id="div_scrollform">
			<h3	style="text-align: center; text-decoration: underline; padding: 0px; margin: 0px;">Bank Wise Report</h3>

			<form id="scrollform" action="">
				<table>
					<tr>
						<td>
							<label for="txt_yearmonth" class="label-design">Enter Scroll Period ( <span class="span-design">YYYYMM</span> ):</label>
							<input class="input-design" type="text" id="txt_yearmonth" placeholder="YYYYMM" maxlength="6" pattern="\d{6}" 
							title="Please enter exactly 6 digits" oninput="this.value = this.value.replace(/[^0-9]/g, '')" required>							
						</td>
						<td>
							<button id="btn_submit" type="button" onclick="submitClicked()" class="btn-design">Submit</button>
						</td>
					</tr>
				</table>
			</form>
		</div>
		
		<div id="div_content">
			
			<table id="tbl_data" class="tableDesign">
				<thead>
					<tr>
						<th colspan="3"></th>
						<th colspan="6">PREVIOUS MONTH SCROLL DATA</th>
						<th colspan="6">CURRENT MONTH SCROLL DATA</th>
						<th colspan="1"></th>
					</tr>
					<tr>
						<th>Sl No.</th>
						<th>Bank ID</th>
						<th>Bank Name</th>
						<th>Total No. of Records</th>
						<th>Total No. of Unique PPO</th>
						<th>Total No. of Unique Bank Account No.</th>
						<th>Total No. of Over payment Recovered</th>
						<th>Total Amount of Over Payment Recovered</th>
						<th>Total Amount of Net Pension</th>
						
						<th>Total No. of Records</th>
						<th>Total No. of Unique PPO</th>
						<th>Total No. of Unique Bank Account No.</th>
						<th>Total No. of Over Payment Recovered</th>
						<th>Total Amount of Over Payment Recovered</th>
						<th>Total Amount of Net Pension</th>
						
						<th>No. of New Pensioners</th>
					</tr>
				</thead>
				<tbody id="tbl_data_body"></tbody>
				<tfoot id="tbl_data_foot"></tfoot>
			</table>
			
			
		</div>
		
	</main>

	<!-- Footer -->
   <%--  <jsp:include page="footer.jsp" /> --%>

</body>

<script type="text/javascript">

const txtYearmonth = document.getElementById('txt_yearmonth'); 

function submitClicked(){

	let yearmonth =  $(txtYearmonth).val().trim();
	if(yearmonth != null && yearmonth.length != 6){		
		alert("Enter Valid Scroll Year Month.");
	}else{
		
		var $tableDataBody = $("#tbl_data_body");		    
		$tableDataBody.find("tr").remove();
		
		var $tableDataFoot = $("#tbl_data_foot");		    
		$tableDataFoot.find("tr").remove();
		
		
		$.ajax({
	        url: "${pageContext.request.contextPath}/scroll/getBankWiseReportByPrevAndCurrMonth",
	        type: "GET",
	        data:{scrollYearMonth:yearmonth},
	        success: function (response) {
	        		        	
	        	if(response.status == "success"){
	        		if(response.msg == "data exist"){
		        		
		        		let slno = 0;
		        		let prev_totpensioner = 0;
		        		let prev_totpensioners = 0;
		        		let prev_tot_acct_no = 0;
		        		let prev_no_of_overpay = 0;
		        		let prev_total_overpay = 0;
		        		let prev_total_netpension = 0;
		        		
		        		let curr_totpensioner = 0;
		        		let curr_totpensioners = 0;
		        		let curr_tot_acct_no = 0;
		        		let curr_no_of_overpay = 0;
		        		let curr_total_overpay = 0;
		        		let curr_total_netpension = 0;
		        		
		        		let tot_new_pensioners = 0;

		        		$.each(response.data, function(index, item) {		
		        			
		        			slno ++;
		        			
		        			prev_totpensioner +=item.prev_mon_tot_record;
		        			prev_totpensioners +=item.prev_mon_tot_ppo;
		        			prev_tot_acct_no += item.prev_mon_tot_accountno;
		        			prev_no_of_overpay += item.prev_mon_noof_over_pay;
			        		prev_total_overpay += item.prev_mon_over_pay_amt; 
			        		prev_total_netpension += item.per_month_tot_netpension;
			        		
			        		curr_totpensioner += item.curr_mon_tot_record;
			        		curr_totpensioners += item.curr_mon_tot_ppo;
			        		curr_tot_acct_no += item.curr_mon_tot_accountno;
			        		curr_no_of_overpay += item.curr_mon_noof_over_pay;
			        		curr_total_overpay += item.curr_mon_over_pay_amt;
			        		curr_total_netpension += item.curr_month_tot_netpension;
			        		
			        		tot_new_pensioners +=item.new_pensionsers;
		        			
		        			
		        			var tableRow = "<tr>" +
		        			"<td>" + slno + "</td>" +
		        			"<td>" + item.bankid + "</td>" +
		        			"<td>" + item.bankname + "</td>" +
		        			"<td>" + item.prev_mon_tot_record + "</td>" +
		        			"<td>" + item.prev_mon_tot_ppo + "</td>" +
		        			"<td>" + item.prev_mon_tot_accountno + "</td>" +
		        			"<td>" + item.prev_mon_noof_over_pay + "</td>" +
		        			"<td>" + item.prev_mon_over_pay_amt + "</td>" +
		        			"<td>" + item.per_month_tot_netpension + "</td>" +
		        			
		        			"<td>" + item.curr_mon_tot_record + "</td>" +
		        			"<td>" + item.curr_mon_tot_ppo + "</td>" +
		        			"<td>" + item.curr_mon_tot_accountno + "</td>" +
		        			"<td>" + item.curr_mon_noof_over_pay + "</td>" +
		        			"<td>" + item.curr_mon_over_pay_amt + "</td>" +
		        			"<td>" + item.curr_month_tot_netpension + "</td>" +
		        			
		        			"<td>" + item.new_pensionsers + "</td>" +
		        			"</tr>";
		        			
		        			$tableDataBody.append(tableRow);
		        		
						})
						
						var tableRow = "<tr>" +
		        		"<td colspan='3'>Total </td>"+
		        		"<td>"+prev_totpensioner+"</td>"+
		        		"<td>"+prev_totpensioners+"</td>"+
		        		"<td>"+prev_tot_acct_no+"</td>"+
		        		"<td>"+prev_no_of_overpay+"</td>"+
		        		"<td>"+prev_total_overpay+"</td>"+
		        		"<td>"+prev_total_netpension+"</td>"+
		        		
		        		"<td>"+curr_totpensioner+"</td>"+
		        		"<td>"+curr_totpensioners+"</td>"+
		        		"<td>"+curr_tot_acct_no+"</td>"+
		        		"<td>"+curr_no_of_overpay+"</td>"+
		        		"<td>"+curr_total_overpay+"</td>"+
		        		"<td>"+curr_total_netpension+"</td>"+
		        		
		        		"<td>"+tot_new_pensioners+"</td>"+
		        		
		        		"</tr>";	        		
		        		$tableDataFoot.append(tableRow);
						
		        	}else{
		        		
		        		var tableRow = "<tr>" +
		        		"<td colspan='14'>No Data Found. </td>"+
		        		"</tr>";	        		
		        		
		        		$tableDataBody.append(tableRow);	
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