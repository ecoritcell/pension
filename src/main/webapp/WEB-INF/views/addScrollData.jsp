<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<meta name="viewport" content="width=device-width, initial-scale=1" />
<link rel="stylesheet" href="./css/headerfooter.css">
<link rel="stylesheet" href="./css/addScrollData.css">
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
</head>
<body>
	<!-- Header -->
    <jsp:include page="header.jsp" />
    
    <!-- Main content -->
    <main class="page">
		<div id="div_main_content">
			<div id="div_scrollform">
				<h3 style="text-align: center;text-decoration: underline; padding: 0px;margin: 0px;">ADD SCROLL DATA</h3>
			
				<form id="scrollform" action="" >
				<table id="table-form">
					<tr>
						<td>
							<label for="banks" class="label-design">Select Bank:</label>
							<select id="banks" name="banks" onchange="bankChanged(this)" class="select-design">
							  <option value="-1">-- Select --</option>						  
							</select>
						</td>
						
						<td>
							<label for="scrollyearmonth" class="label-design">Select Scroll Month:</label>
							<select id="scrollyearmonth" name="scrollyearmonth" onchange="scrollYearMonthChanged(this)" class="select-design">
							  <option value="-1">-- Select --</option>						  
							</select>
						</td>
						
						<td>
							<label for="scroll-file" class="label-design">Select Scroll:</label>
							 <input type="file" id="scroll-file" name="scroll-file" accept=".csv, text/csv" disabled="disabled" class="input-design">
							 <!-- <p id="error-message" style="color: red;"></p> -->
						</td>
						<td>						 
							  <button id="btn_upload" type="button" onclick="uploadClicked()" disabled="disabled" class="btn-design">Upload</button>
						</td>
					 </tr>
					 <tr>
					 	<td></td>
					 	<td></td>
					 	<td><span id="error-message" style="color: red;font-size: 12px;"></span></td>
					 	<td></td>
					 </tr>
				</table>
				</form>
			</div>		
			<div id="div_tbl_scroll">
				<table id="tbl_scroll" class="tableDesign">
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

		<div id="confirm_div">		
			
			<div id="div_left">
				<span id="span_tot_records"></span> 
			</div>
				
			<div id="div_btn_container">
				<button id="btn_confirm" class="btnDesign"  disabled="disabled" onclick="btnConfirmClicked()">Confirm</button>
				<button id="btn_delete" class="btnDesign" disabled="disabled" onclick="btnDeleteClicked()">Delete</button>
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
const fileInput = document.getElementById('scroll-file');
const errorMessage = document.getElementById('error-message');
const btnupload =  document.getElementById("btn_upload");
const btnconfirm =  document.getElementById("btn_confirm");
const btndelete =  document.getElementById("btn_delete");

const div_pageination_container =  document.getElementById("div_pageination_container");
const span_tot_records =  document.getElementById("span_tot_records");
const span_page_info =  document.getElementById("span_page_info");



fileInput.addEventListener('change', (event) => {
  const file = event.target.files[0];
  if (file && file.type !== 'text/csv') {
    errorMessage.textContent = 'Invalid file type. Please upload a CSV file.';
    fileInput.value = ''; // Clear the input
  } else {
    errorMessage.textContent = ''; // Clear any previous error
  }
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
	 
	$('#scrollyearmonth option[value!="-1"]').remove();	
	let bank_id = $(ele).val();
	if(bank_id == null)
		bank_id = 0;
	var bankidData = {
			bankid: bank_id			
        };

	$.ajax({
        url: "${pageContext.request.contextPath}/scroll/getYearMonthListByBankid",
        type: "GET",
        data:{bankid: bank_id},
        success: function (response) {
        	
        	$.each(response, function(index, yearmonth) {				
				let option = '<option value="'+yearmonth+'">'+yearmonth+'</option>';
				$('#scrollyearmonth').append(option);				
			})        	
        },
        error: function () {
            alert("Something went wrong.Try after sometime !");
        }
    });
	
}

function scrollYearMonthChanged(ele){	
	getDataFromServer();
}

function getDataFromServer(){
		
	var $scrollTblBody = $("#tbl_scroll_body");		    
	$scrollTblBody.find("tr").remove();

	
	let  bank_id = $('#banks').val();	
	let scrollyearmonth = $("#scrollyearmonth").val();
	if(bank_id == "-1")
		alert("Select Bank.");
	else if(scrollyearmonth == "-1")
		alert("Select Scroll Year Month.");
	else{
		
		$.ajax({
	        url: "${pageContext.request.contextPath}/scroll/getStageScrollDataByBankAndYM",
	        type: "GET",
	        data:{bankid: bank_id, yearmonth: scrollyearmonth, currentpage: current_page},
	        success: function (response) {
	        	let status = response.status;	        	
		        	if(status == "no data"){
		        		
		        		$(div_pageination_container).hide();
		        		$(span_tot_records).hide();
		        		btnupload.disabled = false;
		        		fileInput.disabled = false;
		        		
		        		btnconfirm.disabled = true;
		        		btndelete.disabled = true;		        		
		        		
		        	}else{
		        		
		        		total_no_records = response.total_record;
		        		let no_of_pages = Math.ceil(total_no_records/pagesize);
		        		
		        		let totrec_txt = "Total No. of Record in scroll: "+ total_no_records;
		        		$(span_tot_records).text(totrec_txt);
		        		$(span_tot_records).show();
		        		
		        		let page_txt = "Pages("+(current_page+1)+"/"+no_of_pages+")";
		        		$(span_page_info).text(page_txt);
		        		$(div_pageination_container).show();
		        		
		        		
		        		btnupload.disabled = true;
		        		fileInput.disabled = true;
		        		renderScrollData(response.data);
		        		
		        		btnconfirm.disabled = false;
		        		btndelete.disabled = false;		        		

		        	}
				},
	        error: function () {
	            alert("Something went wrong.Try after sometime !");
	        }
	    });
		
		
	}	
	
}

function uploadClicked(){
	
	let bankid = $("#banks").val();
	let scrollYearMonth = $("#scrollyearmonth").val();
	let file = $("#scroll-file").val();
	console.log("file = "+file);
	if(bankid == "-1")
		alert("Select Bank.");
	else if(scrollYearMonth == "-1")
		alert("Select Scroll Year Month.");
	else if(file === "")
		alert("Select scroll file.");
	else{
		
		var formData = new FormData($("#scrollform")[0]);
		$.ajax({
	        url:  "${pageContext.request.contextPath}/scroll/uploadScrollData",
	        type: "POST",	        
	        data:formData,
	        contentType: false,
	        processData: false,
	        success: function (response) {
	        	clearForm();
	        	let status = response.status;
	        	if(status == "success"){
	        		
	        		/* btnconfirm.disabled = false;
	        		btndelete.disabled = false;	
	        		renderScrollData(response.scrolls); */	        		
	        		/* getDataFromServer(); */
	        		alert("Data uploaded successfully");
	        	}	        		
	        	else{
	        		
	        		/* btnconfirm.disabled = true;
	        		btndelete.disabled = true;	 */
	        		alert(response.message);
	        	}
        				        	      	
	        },
	        error: function () {
	        	clearForm();
	            alert("Something went wrong.Try after sometime !");
	        }
	    });
	}	
}

function renderScrollData(scrollData){

	var $scrollTblBody = $("#tbl_scroll_body");		    
	$scrollTblBody.find("tr").remove();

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
		
		$scrollTblBody.append(tableRow);
	});
}

function btnConfirmClicked(){
	
	let bank_id = $("#banks").val();
	let scroll_YearMonth = $("#scrollyearmonth").val();
	if(bank_id != "-1" && scroll_YearMonth != "-1"){
		
		var userData = {
				bankid: bank_id,
				scrollyearmonth: scroll_YearMonth
            };
		
		$.ajax({
	        url: "${pageContext.request.contextPath}/scroll/confirmScrollDataBybankidAndSYM",
	        type: "POST",	       
	        contentType: "application/json",
            data: JSON.stringify(userData),
	        success: function (response) {
	        	let status = response.status;
	        	if(status == "success"){
	        		alert("Data confirmed successfully!");
	        	}	        		
	        	else{
	        		
	        		alert("Something went wrong!");
	        	}
	        	
        		location.reload();
        				        	      	
	        },
	        error: function () {
	        	
	            alert("Something went wrong.Try after sometime !");
	            location.reload();
	        }
	    });
	}else{
		alert("Something went wrong! \\n Please try after sometime");
	}
}

function btnDeleteClicked(){

	let bank_id = $("#banks").val();
	let scroll_YearMonth = $("#scrollyearmonth").val();
	if(bank_id != "-1" && scroll_YearMonth != "-1"){
		
		var userData = {
				bankid: bank_id,
				scrollyearmonth: scroll_YearMonth
            };
		
		$.ajax({
	        url: "${pageContext.request.contextPath}/scroll/deleteScrollDataBybankidAndSYM",
	        type: "POST",	       
	        contentType: "application/json",
            data: JSON.stringify(userData),
	        success: function (response) {
	        	let status = response.status;
	        	if(status == "success"){
	        		alert("Data deleted successfully!");
	        	}	        		
	        	else{
	        		
	        		alert("Something went wrong!");
	        	}
	        	
        		location.reload();
        				        	      	
	        },
	        error: function () {
	        	
	            alert("Something went wrong.Try after sometime !");
	            location.reload();
	        }
	    });
	}else{
		alert("Something went wrong! \\n Please try after sometime");
	}
}



function clearForm(){

	$('#banks').val('-1');
	$('#scrollyearmonth option[value!="-1"]').remove();
	fileInput.value = '';
	errorMessage.textContent = ''; 
	btnupload.disabled = true;
	fileInput.disabled = true;
	
}

function btnPreviousClicked(ele){
		
	if(current_page>0){
		current_page --;
		getDataFromServer();		
	}	
}

function btnNextClicked(ele){
	
	if(total_no_records !=0 && pagesize !=0){
		let no_of_pages = Math.ceil(total_no_records/pagesize)-1;
		if(current_page != no_of_pages){
			current_page ++;
			getDataFromServer();
		}	
	}	
}

</script>

</html>