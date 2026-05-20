<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1" />
<link rel="stylesheet" href="./css/headerfooter.css">
<link rel="stylesheet" href="./css/employeeEarningReport.css">
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<title>Insert title here</title>
</head>
<body>
	<!-- Header -->
    <jsp:include page="header.jsp" />
    
    <main class="page">

		<div id="div_scrollform">
			<h3	style="text-align: center; text-decoration: underline; padding: 0px; margin: 0px;">Employee Earning Report</h3>

			<form id="scrollform" action="">
				<table>
					<tr>
						<td>
							<label for="txt_pponumber" class="label-design">Enter PPO Number:</label>
							<input type="text" id="txt_pponumber" class="input-design" required>							
						</td>
					
						<td>
							<label for="txt_from_yearmonth" class="label-design">From YearMonth ( <span class="span-design">YYYYMM</span> ):</label>
							<input type="text" id="txt_from_yearmonth" class="input-design" placeholder="YYYYMM" maxlength="6" pattern="\d{6}" 
							title="Please enter exactly 6 digits" oninput="this.value = this.value.replace(/[^0-9]/g, '')" required>							
						</td>
						<td>
							<label for="txt_to_yearmonth" class="label-design">To YearMonth ( <span class="span-design">YYYYMM</span> ):</label>
							<input type="text" id="txt_to_yearmonth" class="input-design" placeholder="YYYYMM" maxlength="6" pattern="\d{6}" 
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
			
			<table id="tbl_data" class="rounded-table">
				<thead>
					<tr>
						<th>Sl No.</th>
						<th>Scroll Year Month</th>
						<th>Pay Period</th>
						<th>Pensioners Name</th>
						<th>Employee Name</th>
						<th>IFSC Code</th>
						<th>Account No.</th>						
						<th>Basic</th>
						<th>Commutation</th>
						<th>Residual</th>
						<th>Dearness Relief</th>
						<th>Medical</th>
						<th>Additional</th>
						<th>Personal Pension</th>
						<th>Other Payment</th>
						<th>Total Pension</th>
						<th>Recovery</th>
						<th>Incometax</th>
						<th>Net Pension</th>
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

const txtFromYearmonth = document.getElementById('txt_from_yearmonth');
const txtToYearmonth = document.getElementById('txt_to_yearmonth');
const txtPponumber = document.getElementById('txt_pponumber');

function submitClicked(){

	let fromyearmonth =  $(txtFromYearmonth).val().trim();
	let toyearmonth =  $(txtToYearmonth).val().trim();
	let pponumber =  $(txtPponumber).val().trim();
	if(fromyearmonth == null || fromyearmonth.length != 6){		
		alert("Enter Valid From Scroll Year Month.");
	}else if(toyearmonth == null || toyearmonth.length != 6){
		alert("Enter Valid To Scroll Year Month.");		
	}else if(pponumber == null || pponumber.length == 0){
		alert("Enter PPO Number.");		
	}else{
		
		var $tableDataBody = $("#tbl_data_body");		    
		$tableDataBody.find("tr").remove();			
		
		$.ajax({
	        url: "${pageContext.request.contextPath}/scroll/getEmplyeeEarningsFromAndToMonth",
	        type: "GET",
	        data:{fromYearMonth:fromyearmonth,
	        	  toYearMonth:toyearmonth,
	        	  ppoNumber:pponumber},
	        success: function (response) {
	        		        	
	        	let status = response.status;
	        	if(status == "data exist"){
	        		
	        		let slno = 0;
	        		$.each(response.data, function(index, item) {		
	        			
	        			slno ++;
	        			var tableRow = "<tr>" +
	        			"<td>" + slno + "</td>" +
	        			"<td>" + item.scrollyearmonth + "</td>" +
	        			"<td>" + item.payperiod + "</td>" +
	        			"<td>" + item.pensionersname + "</td>" +
	        			"<td>" + item.employeename + "</td>" +
	        			"<td>" + item.ifsccode + "</td>" +
	        			"<td>" + item.accountnumber + "</td>" +
	        			"<td>" + item.basicpension + "</td>" +
	        			"<td>" + item.commutation + "</td>" +
	        			"<td>" + item.residualpension + "</td>" +
	        			"<td>" + item.dearnessrelief + "</td>" +
	        			"<td>" + item.medicalallowance + "</td>" +
	        			"<td>" + item.additionalpension + "</td>" +
	        			"<td>" + item.personalpension + "</td>" +
	        			"<td>" + item.otherpayment + "</td>" +
	        			"<td>" + item.totalpension + "</td>" +
	        			"<td>" + item.recovery + "</td>" +
	        			"<td>" + item.incometax + "</td>" +
	        			"<td>" + item.netpension + "</td>" +
	        			"</tr>";
	        			
	        			$tableDataBody.append(tableRow);
	        		
					})
										
	        	}else if(status == "no data"){
	        		
	        		var tableRow = "<tr>" +
	        		"<td colspan='19'>No Data Found. </td>"+
	        		"</tr>";	        			        		
	        		$tableDataBody.append(tableRow);	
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



</script>




</html>