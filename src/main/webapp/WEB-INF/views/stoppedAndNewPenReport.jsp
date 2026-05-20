<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="./css/headerfooter.css">
<link rel="stylesheet" href="./css/stoppedAndNewPenReport.css">
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>

</head>
<body>
	<!-- Header -->
    <jsp:include page="header.jsp" />
    
    <main class="page">
		<div id="div_scrollform">
			<h3	style="text-align: center; text-decoration: underline; padding: 0px; margin: 0px;">Consolidated Stopped and New Pensioner's Report</h3>

			<form id="scrollform" action="">
				<table>
					<tr>
						<td>
							<label for="txt_yearmonth" class="label-design">Enter Scroll YearMonth (<span class="span-design">YYYYMM</span>):</label>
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
		
		<div id="div_content">
			
			<table id="tbl_data" class="rounded-table">
				<thead>
					<tr>
						<th>Sl No.</th>
						<th>Bank Name</th>
						<th>No. of Stopped Pensioners</th>
						<th>No. of New Pensioners</th>
					</tr>
				</thead>
				<tbody id="tbl_data_body"></tbody>
			</table>
			
		</div>
		
	</main>

	<!-- Footer -->
    <%-- <jsp:include page="footer.jsp" /> --%>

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
				
		
		$.ajax({
	        url: "${pageContext.request.contextPath}/scroll/consolidatedStoppedAndNewPensioners",
	        type: "GET",
	        data:{scrollYearMonth:yearmonth},
	        success: function (response) {
	        		        	
	        	if(response.status == "success"){
	        		if(response.msg == "data exist"){
		        		
		        		let slno = 0;
		        		$.each(response.data, function(index, item) {		
		        			
		        			slno ++;		        					        			
		        			var tableRow = "<tr>" +
		        			"<td>" + slno + "</td>" +
		        			"<td>" + item.bankname + "</td>" +
		        			"<td>" + item.stopped_count + "</td>" +
		        			"<td>" + item.new_count + "</td>" +
		        			"</tr>";
		        			
		        			$tableDataBody.append(tableRow);
		        		
						})
												
		        	}else{
		        		
		        		var tableRow = "<tr>" +
		        		"<td colspan='4'>No Data Found. </td>"+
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