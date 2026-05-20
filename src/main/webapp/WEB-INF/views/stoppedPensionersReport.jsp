<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="./css/headerfooter.css">
<link rel="stylesheet" href="./css/stoppedPensionersReport.css">
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
</head>
<body>
	<!-- Header -->
    <jsp:include page="header.jsp" />
    
    <main class="page">
		<div id="div_main_content">
			<div id="div_scrollform">
			
				<h3 style="text-align: center;text-decoration: underline; padding: 0px;margin: 0px;">Bank Wise Stopped Pensionser's Report</h3>
			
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
							<label for="txt_yearmonth" class="label-design">Enter Scroll YearMonth ( <span class="span-design">YYYYMM</span> ):</label>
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
							<th>PPO NUMBER</th>
							<th>IFSC CODE</th>		
							<th>ACCOUNT NUMBER</th>							
							<th>PENSIONERS NAME</th>
							<th>EMPLOYEE NAME</th>
							<th>PAY PERIOD</th>
							<th>BASIC</th>
							<th>COMMUTATION</th>
							<th>RESIDUAL</th>
							<th>MEDICAL</th>
							<th>ADDITIONAL</th>
							<th>DEARNESS RELIEF</th>
							<th>RECOVERY</th>
							<th>GROSS PENSION</th>
							<th>INCOME TAX</th>
							<th>NET PENSION</th>
						</tr>
				</thead>
				<tbody id="tbl_scroll_body">	</tbody>
				<tfoot id="tbl_scroll_footer"></tfoot>
				</table>
			</div>
			
			<div id="confirm_div">		
				
				<div id="div_left">
					<span id="span_tot_records"></span> 
				</div>
								
				<div id="div_pagination" >
					<div id="div_pageination_container" hidden="true">
						<span id="span_page_info">Page:</span>
						<button id="btn_previous" onclick="btnPreviousClicked(this)">Previous</button>
						<button id="btn_next" onclick="btnNextClicked(this)">Next</button>
					</div>				
				</div>
				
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

let current_page = 0;
const pagesize = ${pagesize};
let total_no_records = 0;

const div_pageination_container =  document.getElementById("div_pageination_container");
const span_tot_records =  document.getElementById("span_tot_records");
const span_page_info =  document.getElementById("span_page_info");

const txtYearmonth = document.getElementById('txt_yearmonth');
const bank = document.getElementById('banks');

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
		
		var $tableDataBody = $("#tbl_scroll_body");		    
		$tableDataBody.find("tr").remove();
				
		$.ajax({
	        url: "${pageContext.request.contextPath}/scroll/getBankWiseStoppedPensioners",
	        type: "GET",
	        data:{bankid:bank_id,scrollYearMonth:yearmonth,currentpage:current_page},
	        success: function (response) {
	        		     
	        	if(response.status == "success"){	        		
	        		if(response.msg == "data exist"){
	        			
	        			total_no_records = response.total_record;
		        		let no_of_pages = Math.ceil(total_no_records/pagesize);
		        		
		        		let totrec_txt = "Total No. of Records: "+ total_no_records;
		        		$(span_tot_records).text(totrec_txt);
		        		$(span_tot_records).show();
		        		
		        		let page_txt = "Pages("+(current_page+1)+"/"+no_of_pages+")";
		        		$(span_page_info).text(page_txt);
		        		$(div_pageination_container).show();
	        			
		        		let slno = current_page*pagesize;
		        		
		        		$.each(response.data, function(index, item) {		
		        			
		        			slno ++;
		        			
		        			var tableRow = "<tr>" +
		        			"<td>" + slno + "</td>" +
		        			"<td>" + item.pponumber + "</td>" +
		        			"<td>" + item.ifsccode + "</td>" +
		        			"<td>" + item.accountnumber + "</td>" +
		        			"<td>" + item.pensionersname + "</td>" +
		        			"<td>" + item.employeename + "</td>" +
		        			"<td>" + item.payperiod + "</td>" +
		        			"<td>" + item.basicpension + "</td>" +
		        			"<td>" + item.commutation + "</td>" +
		        			"<td>" + item.residualpension + "</td>" +
		        			"<td>" + item.medicalallowance + "</td>" +
		        			"<td>" + item.additionalpension + "</td>" +
		        			"<td>" + item.dearnessrelief + "</td>" +
		        			"<td>" + item.recovery + "</td>" +
		        			"<td>" + item.totalpension + "</td>" +
		        			"<td>" + item.incometax + "</td>" +
		        			"<td>" + item.netpension + "</td>" +
		        			"</tr>";
		        			$tableDataBody.append(tableRow);
						})
						
		        	}else{

		        		$(div_pageination_container).hide();
		        		
		        		var tableRow = "<tr>" +
		        		"<td colspan='10'>No Data Found. </td>"+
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

function btnPreviousClicked(ele){
	
	if(current_page>0){
		current_page --;
		submitClicked();		
	}	
}

function btnNextClicked(ele){
	
	if(total_no_records !=0 && pagesize !=0){
		let no_of_pages = Math.ceil(total_no_records/pagesize)-1;
		if(current_page != no_of_pages){
			current_page ++;
			submitClicked();
		}	
	}	
}

</script>

</html>