<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<meta name="viewport" content="width=device-width, initial-scale=1" />
<link rel="stylesheet" href="./css/headerfooter.css">
<link rel="stylesheet" href="./css/viewScrollData.css">
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
</head>
<body>
	<!-- Header -->
    <jsp:include page="header.jsp" />
    
    <main class="page">
		<div id="div_main_content">
			<div id="div_scrollform">
				<h3 style="text-align: center;text-decoration: underline; padding: 0px;margin: 0px;">MULTIPLE PAYMENT IN A SCROLL (SAME PAY PERIOD)</h3>
			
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
							<label for="txt_yearmonth" class="label-design">Scroll YearMonth ( <span class="span-design">YYYYMM</span> ):</label>
							<input type="text" id="txt_yearmonth" class="input-design" placeholder="YYYYMM" maxlength="6" pattern="\d{6}" 
							title="Please enter exactly 6 digits" oninput="this.value = this.value.replace(/[^0-9]/g, '')" required >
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
							<th>SCROLL ID</th>
							<th>SCROLL YEAR MONTH</th>
							<th>BANK ID</th>
							<th>TRANSACTION DATE</th>
							<th>TRANSACTION NUMBER</th>
							<th>PENSION TYPE</th>
							<th>PENSIONERS NAME</th>
							<th>PPO NUMBER</th>
							<th>NEW PPO NUMBER</th>
							<th>EMPLOYEE NAME</th>
							<th>RAILWAY NAME</th>
							<th>PAY PERIOD</th>
							<th>BASIC</th>
							<th>COMMUTATION</th>
							<th>RESIDUAL PENSION</th>
							<th>DEARNESS PENSION</th>
							<th>MEDICAL ALLOWNCES</th>
							<th>RECOVERY</th>
							<th>ADDITIONAL PENSION</th>
							<th>OTHER PAYMENT</th>
							<th>PERSONAL PENSION</th>
							<th>DEARNESS RELIEF</th>
							<th>TOTAL PENSION</th>
							<th>IFSC CODE</th>
							<th>ACCOUNT NUMBER</th>
							<th>NET PENSION</th>
							<th>INCOME TAX</th>
							<th>CPPC BRANCH CODE</th>
							<th>CPPC BRANCH NAME</th>
							<th>PAY BRANCH CODE</th>
							<th>PAY BRANCH NAME</th>
						</tr>
				</thead>
				<tbody id="tbl_scroll_body">	</tbody>
				<tfoot id="tbl_scroll_footer"></tfoot>
				</table>
				
			
		</div>

		<div id="confirm_div" style="display: none;">		
			
			<div id="div_left">
				<span id="span_tot_records"> sf</span> 
			</div>
							
			<div id="div_pagination" >
				<div id="div_pageination_container" >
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

const div_confirm =  document.getElementById("confirm_div");
const span_tot_records =  document.getElementById("span_tot_records");
const span_page_info =  document.getElementById("span_page_info");
const scrollTblBody = document.getElementById("tbl_scroll_body");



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
	
		    
	$(scrollTblBody).find("tr").remove();

	let bankid = $("#banks").val().trim();
	let scrollYearMonth = $("#txt_yearmonth").val().trim();
	
	if(bankid == "-1")
		alert("Select Bank.");
	else if(scrollYearMonth == null || scrollYearMonth.length !=6)
		alert("Select Scroll Year Month.");
	else{
		
		$.ajax({
	        url: "${pageContext.request.contextPath}/scroll/getMultiplePaymentInScrollSameperiod",
	        type: "GET",	        
	        data:{bankid:bankid,scrollYearMonth:scrollYearMonth,currentpage: current_page},
	        success: function (response) {
	        	if(response.status == "success"){
	        		
	        		if(response.msg == "data exist"){
	        			
	        			total_no_records = response.total_record;
		        		let no_of_pages = Math.ceil(total_no_records/pagesize);
		        		
		        		let totrec_txt = "Total No. of Record in scroll: "+ total_no_records;
		        		$(span_tot_records).text(totrec_txt);
		        		$(span_tot_records).show();
		        		
		        		let page_txt = "Pages("+(current_page+1)+"/"+no_of_pages+")";
		        		$(span_page_info).text(page_txt);
		        		$(div_confirm).show();
		        		
		        		
		        		renderScrollData(response.data);
		        		
	        		}else{
	        			var tableRow = "<tr>" +
	        			"<td colspan='32' style='text-align: center;'> No Data Found. </td>" +
	        			"</tr>";	        			
	        			$(scrollTblBody).append(tableRow);
	        			
	        			$(div_confirm).hide();

	        		}
	        	}	        		
	        	else{
	        		
	        		alert(response.message);
	        	}        				        	      
	        },
	        error: function () {	
	        	
	            alert("Something went wrong.Try after sometime !");
	        }
	    });
	}	
}

function renderScrollData(scrollData){

	let slno = current_page*pagesize;
	$.each(scrollData, function(index, item) {			
		
		slno ++;
		var tableRow = "<tr>" +
		"<td>" + slno + "</td>" +
		"<td>" + item.recordid + "</td>" +
		"<td>" + item.scrollyearmonth + "</td>" +
		"<td>" + item.bankid + "</td>" +
		"<td>" + item.banktransactiondate + "</td>" +
		"<td>" + item.banktransactionnumber + "</td>" +
		"<td>" + item.pensiontype + "</td>" +
		"<td>" + item.pensionersname + "</td>" +
		
		"<td>" + item.pponumber + "</td>" +
		"<td>" + item.newpponumber + "</td>" +
		"<td>" + item.employeename + "</td>" +
		"<td>" + item.nameofrailway + "</td>" +
		"<td>" + item.payperiod + "</td>" +
		"<td>" + item.basicpension + "</td>" +
		
		"<td>" + item.commutation + "</td>" +
		"<td>" + item.residualpension + "</td>" +
		"<td>" + item.dearnesspension + "</td>" +
		"<td>" + item.medicalallowance + "</td>" +
		"<td>" + item.recovery + "</td>" +
		"<td>" + item.additionalpension + "</td>" +
		"<td>" + item.otherpayment + "</td>" +
		"<td>" + item.personalpension + "</td>" +
		"<td>" + item.dearnessrelief + "</td>" +
		"<td>" + item.totalpension + "</td>" +
		"<td>" + item.ifsccode + "</td>" +
		"<td>" + item.accountnumber + "</td>" +
		
		"<td>" + item.netpension + "</td>" +
		"<td>" + item.incometax + "</td>" +
		"<td>" + item.cppcbranchcode + "</td>" +
		"<td>" + item.cppcbranchname + "</td>" +
		"<td>" + item.paybranchcode + "</td>" +
		"<td>" + item.paybranchname + "</td>" +
		"</tr>";
		
		$(scrollTblBody).append(tableRow);
	});
}

function clearForm(){

	$('#banks').val('-1');
	$('#scrollyearmonth option[value!="-1"]').remove();
	fileInput.value = '';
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