<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="./css/headerfooter.css">
<link rel="stylesheet" href="./css/bank_wise_basic_reconciliation.css">
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
</head>
<body>
	<!-- Header -->
    <jsp:include page="header.jsp" />
    
    <main class="page">
		<div id="div_main_content">
			<div id="div_scrollform">
			
				<h3 style="text-align: center;text-decoration: underline; padding: 0px;margin: 0px;">Bank Wise Basic Reconciliation</h3>
			
				<form id="scrollform" action="">
				<table>
					<tr>
						<td>
							<label for="banks" class="label-design">Select Bank:</label>
							<select id="banks" name="banks" class="select-design">
							  <option value="-1">-- Select --</option>
							  <option value="0">All Bank</option>						  
							</select>
						</td>
						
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
			
			<div id="div_tbl_scroll">
				<table id="tbl_scroll" class="rounded-table">
				<thead id = "tbl_scroll_head">
						<tr>
							<th>SL NO.</th>
							<th>BANK NAME</th>
							<th>NO. OF PPO'S <br> BASIC MATCHED</th>
							<th>NO. OF PPO'S <br> BASIC NOT MATCHED</th>
							<th>NO. OF PPO'S <br> PRESENT IN SCROLL BUT NOT PRESENT IN MASTER</th>									
						</tr>
				</thead>
				<tbody id="tbl_scroll_body">	</tbody>
				<tfoot id="tbl_scroll_footer"></tfoot>
				</table>
			</div>
		</div>	
	</main>


	<!-- Popup Overlay -->
	<div id="popupOverlay" class="overlay" onclick="closePopup()"></div>

	<!-- Popup Window -->
	<div id="popupWindow" class="popup">
	    <div id="popupWindow-container"  >
	    	<div id="popup-top-div">
	    		<span class="close-btn" onclick="closePopup()">&times;</span>	
				<p id="popup-bank-name" class='title-design'></p>
				<p id="popup-title" class='title-design'></p>
	    	</div>
		    
		    <div id="popup-middle-div">
		    	<table id="tbl_detail" class="rounded-table">
					<thead id = "tbl_detail_head">	</thead>
					<tbody id="tbl_detail_body">	</tbody>
					<tfoot id="tbl_detail_footer"></tfoot>
				</table>		
		    	
		    </div>	    
			
			<div id="pagination_div" hidden="true">		
					<div id="div_left">
						<span id="span_tot_records"></span> 
					</div>
									
					<div id="div_right" >
						<div id="div_right_container" >
							<span id="span_page_info">Page:</span>
							<button id="btn_previous" onclick="btnPreviousClicked(this)">Previous</button>
							<button id="btn_next" onclick="btnNextClicked(this)">Next</button>
						</div>				
				</div>
			</div>	
	    </div>
	</div>

	<!-- Footer -->
   <%--  <jsp:include page="footer.jsp" /> --%>

</body>

<script type="text/javascript">

let current_page = 0;
const pagesize = ${pagesize};
let total_no_records = 0;
let current_cat = "";
let current_bankid = "-1";

const txtYearmonth = document.getElementById('txt_yearmonth');
const bank = document.getElementById('banks');

const pagination_div =  document.getElementById("pagination_div");
const span_tot_records =  document.getElementById("span_tot_records");
const span_page_info =  document.getElementById("span_page_info"); 

$(document).ready(function(){
	
	$(pagination_div).hide();
	loadAllBank();
});


function loadAllBank(){

	/* $('#banks option[value!="-1"]').remove(); */
	$('#banks option').not('[value="-1"], [value="0"]').remove();
	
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
	         url: "${pageContext.request.contextPath}/scroll/getBankWiseBasicReconciliationSummary",
	        type: "GET",
	        data:{bankid:bank_id,scrollYearMonth:yearmonth},
	        success: function (response) {
	        		     
	        	if(response.status == "success"){	        		
	        		if(response.msg == "data exist"){
		        		
	        			let slno =0;
		        		$.each(response.data, function(index, item) {		
		        			slno ++;
		        			
		        			var tableRow = "<tr>" +
		        			"<td class='cellstyle'>"+ slno + "</td>" +
		        			"<td>"+ item.bankname + "</td>" +
		        			"<td class='cellstyle-success'>" +"<a  class='anchor-style' onclick=\"openPopup('"+item.bankid+"_"+item.bankname+"_"+"matched')\">" + item.matched + "</a>"+ "</td>" +
		        			"<td class='cellstyle-error'>" +"<a class='anchor-style' onclick=\"openPopup('"+item.bankid+"_"+item.bankname+"_"+"notmatched')\">"  + item.unmatched+ "</a>" + "</td>" +
		        			"<td class='cellstyle'>" +"<a class='anchor-style' onclick=\"openPopup('"+item.bankid+"_"+item.bankname+"_"+"nimaster')\">" + item.notinmaster+ "</a>" + "</td>" +
		        			"</tr>";
		        			$tableDataBody.append(tableRow);
						})
						
		        	}else{
		        		
		        		var tableRow = "<tr>" +
		        		"<td colspan='5' class='cellstyle'>No Data Found. </td>"+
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

function closePopup() {
    document.getElementById("popupOverlay").style.display = "none";
    document.getElementById("popupWindow").style.display = "none";
    $(pagination_div).hide();
}



function openPopup(cat){
	
	current_page = 0;
	console.log("cat ="+cat)
	const result = cat.split("_");
	
	if(result.length != 3)
		return;
	
	current_bankid = result[0];
	let bankname = result[1]
	current_cat = result[2];
		
	let period =  $(txtYearmonth).val().trim();	
	$("#popup-bank-name").text(bankname);
		
	if(current_cat === 'matched')
		$("#popup-title").text("MATCHED BASIC FOR THE PERIOD - "+period);				
	else if (current_cat === 'notmatched')
		$("#popup-title").text("UN-MATCHED BASIC FOR THE PERIOD - "+period);
	else if(current_cat === 'niscroll')
		$("#popup-title").text("PPO's PRESENT IN MASTER BUT NOT PRESENT IN SCROLL - "+period);
	else if(current_cat === 'nimaster')
		$("#popup-title").text("PPO's PRESENT IN SCROLL BUT NOT PRESENT IN MASTERL - "+period);
	else
		$("#popup-title").text("");
	
	var $tableDetailHead = $("#tbl_detail_head");		    
	$tableDetailHead.find("tr").remove();

	if(current_cat === 'matched' || current_cat === "notmatched"){

		let tableRow = "<tr>" +
		"<th></th>" +
		"<th colspan='6'>PENSION MASTER DATA</th>" +
		"<th colspan='6'>SCROLLDATA</th>" +					
		"</tr>"; 
		$tableDetailHead.append(tableRow);

		tableRow = "<tr>" +
		"<th>SL NO.</td>" +
		"<th>EMP NAME</td>" +
		"<th>OLD PPO NO.</th>" +
		"<th>NEW PPO NO.</th>" +
		"<th>ACCT NO.</th>" +
		"<th>BASIC AMT</th>" +
		"<th>NFP AMT</th>" +
		
		
		"<th>EMP NAME</th>" +
		"<th>PENSIONER NAME</th>" +
		"<th>PPO NO.</th>" +
		"<th>ACCT NO</th>" +
		"<th>BASIC AMT</th>" +
		"<th>PENSION TYPE</th>" +
		"</tr>";
		
		$tableDetailHead.append(tableRow);
		
	}else if(current_cat === "niscroll" || current_cat === "nimaster"){
		
		let tableRow = "<tr>" +
		"<th>SL.NO</td>" +
		"<th>EMPLOYEE NAME</th>" +
		"<th>PENSIONERS NAME</th>" +
		"<th>PPO NUMBER</th>" +
		"<th>NEW PPO NUMBER</th>" +
		"<th>ACCT NUMBER</th>" +
		"<th>BASIC PENSION</th>" +
		"<th>PENSION TYPE</th>" +
		"<th>RAILWAY</th>" +
		"</tr>";
		$tableDetailHead.append(tableRow);
		
	}
	
    // Show popup
    document.getElementById("popupOverlay").style.display = "block";
    document.getElementById("popupWindow").style.display = "block";
    
    getDetailData();
    
   
    
	
}

function getDetailData(){
	
	var $tableDetailBody = $("#tbl_detail_body");		    
	$tableDetailBody.find("tr").remove();
	
	let tableRow = "<tr>" +
	"<td colspan='13' style='text-align: center;font-size: 20px;padding: 10px;color: red;'>Loading...</td>" +
	"</tr>";
	$tableDetailBody.append(tableRow);
	
	let url ="";
	if(current_cat === 'matched')
		url = "getMatchedBasicDetail";
	else if(current_cat === 'notmatched')
		url = "getUnmatchedBasicDetail"; 
	else if(current_cat === 'niscroll')
		url = "getPposInMasterNotInScroll"; 
	else if(current_cat === 'nimaster')
		url = "getPposInScrollNotInMaster"; 
	
	/* let bankid = $('#banks').val(); */
	let period =  $(txtYearmonth).val().trim();
	
	if(url.length == 0)
		return;		
	else if(current_bankid == null || current_bankid == '-1' || current_bankid.length == 0)
		return;
	else if (period == null || period.length != 6)
		return;
	
	let finalurl = "${pageContext.request.contextPath}" + "/scroll/"+url;
	 $.ajax({
	        url: finalurl,
	        type: "GET",
	        data:{bankid:current_bankid,scrollYearMonth:period,currentpage:current_page},
	        success: function (response) {
			
	        	$tableDetailBody.find("tr").remove();
	        	if(response.status == "success"){	        		
	        		if(response.msg == "data exist"){
		        		
	        			let bmpobj =  response.data[0];
	        			total_no_records = bmpobj.totrec;
		        		let no_of_pages = Math.ceil(total_no_records/pagesize);
		        		
		        		let totrec_txt = "Total No. of Records: "+ total_no_records;
		        		$(span_tot_records).text(totrec_txt);
		        		/* $(span_tot_records).show(); */
		        		
		        		let page_txt = "Pages("+(current_page+1)+"/"+no_of_pages+")";
		        		$(span_page_info).text(page_txt);
		        		
		        		$(pagination_div).show();
	        			
	        			
		        		let slno = current_page*pagesize;
		        		
		        		$.each(response.data, function(index, item) {		
		        			slno ++;
		        			
		        			if(current_cat === 'matched' || current_cat === 'notmatched'){
		        				
			        			var tableRow = "<tr>" +
			        			"<td>"+ slno + "</td>" +
			        			"<td>"+ item.empname +"</td>" +
			        			"<td>"+ item.oldpponumber +"</td>" +
			        			"<td>"+ item.newpponumber +"</td>" +
			        			"<td>"+ item.ppbaccountnumber+"</td>" +
			        			"<td>"+ item.pensionamount+"</td>" +
			        			"<td>"+ item.nfpamount+"</td>" +
			        			
			        			"<td>"+ item.employeename +"</td>" +
			        			"<td>"+ item.pensionersname +"</td>" +
			        			"<td>"+ item.pponumber +"</td>" +
			        			"<td>"+ item.accountnumber+"</td>" +
			        			"<td>"+ item.basicpension+"</td>" +
			        			"<td>"+ item.pensiontype+"</td>" +
			        			
			        			"</tr>";
			        			$tableDetailBody.append(tableRow);

		        			}else{
		        				
		        				var tableRow = "<tr>" +
			        			"<td>"+ slno + "</td>" +
			        			"<td>"+ item.employeename +"</td>" +
			        			"<td>"+ item.pensionersname +"</td>" +
			        			"<td>"+ item.pponumber +"</td>" +
			        			"<td>"+ item.newpponumber +"</td>" +
			        			"<td>"+ item.accountnumber+"</td>" +
			        			"<td>"+ item.basicpension+"</td>" +
			        			"<td>"+ item.pensiontype+"</td>" +
			        			"<td>"+ item.nameofrailway+"</td>" +
			        			"</tr>";
			        			$tableDetailBody.append(tableRow);
		        			}
						})
						
		        	}else{
		        		
		        		/* $(div_right_container).hide();
		        		$(span_tot_records).hide(); */
		        		$(pagination_div).hide();

		        		var tableRow = "<tr>" +
		        		"<td colspan='13' class='cellstyle'>No Data Found. </td>"+
		        		"</tr>";	        		
		        		
		        		$tableDetailBody.append(tableRow);	
		        	}	
	        	}else{
	        		
	        		/* $(div_right_container).hide();
	        		$(span_tot_records).hide(); */
	        		$tableDetailBody.find("tr").remove();
	        		$(pagination_div).hide();
	        		alert(response.msg);
	        		
	        	}	        	
				
	        },
	        error: function () {
	        	
	        	$tableDetailBody.find("tr").remove();
	        	$(pagination_div).hide();
        		/* $(div_right_container).hide();
        		$(span_tot_records).hide(); */

	            alert("Something went wrong!");
	        }
	    });	
}



function btnPreviousClicked(ele){
	
	if(current_page>0){
		current_page --;
		getDetailData();		
	}	
}

function btnNextClicked(ele){
	
	if(total_no_records !=0 && pagesize !=0){
		let no_of_pages = Math.ceil(total_no_records/pagesize)-1;
		if(current_page != no_of_pages){
			current_page ++;
			getDetailData();
		}	
	}	
}

</script>


</html>