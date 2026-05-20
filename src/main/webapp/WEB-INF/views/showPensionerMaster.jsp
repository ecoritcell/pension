<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Show pensioners' Data</title>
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
			<h3 style="text-align: center;text-decoration: underline; padding: 0px;margin: 0px;">VIEW PENSIONERS' DATA</h3>
			
			<div id="div_tbl_scroll">
				<table id="tbl_scroll" class="rounded-table">
				<thead id = "tbl_scroll_head">
						<tr>
							<th>SL NO.</th>
							<th>OLD PPO NUMBER</th>
							<th>PPO ZONE CODE</th>
							<th>UNIT ID</th>
							<th>UNIT NAME</th>
							<th>PENSIONER ID</th>
							<th>PENSION TYPE CODE</th>
							<th>NEW PPO NUMBER</th>
							<th>DEBIT ZONE CODE</th>							
							<th>EMP NAME</th>
							<th>GENDER</th>
							<th>SC REASON CODE</th>
							<th>DOB</th>
							<th>DOA</th>
							<th>CESSATION DATE</th>
							<th>DEATH DATE</th>
							<th>NET QUALIFYING SERVICE</th>
							<th>DEPARTMENT CODE</th>
							<th>DEPARTMENT NAME</th>							
							<th>DESIGNATION CODE</th>
							<th>DESIGNATION NAME</th>
							<th>STAFF CATEGORY CODE</th>
							<th>PENSION START DATE</th>
							<th>MARITAL STATUS CODE</th>
							<th>BANK ID</th>
							<th>IFSC CODE</th>
							<th>PPB ACCOUNT NUMBER</th>
							<th>BRANCH NAME</th>
							<th>PD LAST BASIC PAY</th>
							<th>PENSION AMOUNT</th>
							<th>EFP AMOUNT</th>
							<th>EFP DATE</th>
							<th>NFP AMOUNT</th>
							<th>RELHS NUMBER</th>
							<th>AADHAR NO</th>
							<th>COMMUTED PENSION</th>
							<th>DEPENDENT NAME</th>
							<th>DOB OF DEPENDENT PEN</th>
							<th>DEPENDENT RELATION</th>
																	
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


let current_page = 0;
const pagesize = ${pagesize};
let total_no_records = 0;

const div_confirm =  document.getElementById("confirm_div");
const span_tot_records =  document.getElementById("span_tot_records");
const span_page_info =  document.getElementById("span_page_info");
const pensionerTblBody = document.getElementById("tbl_scroll_body");

$(document).ready(function(){
	
	viewPensionersData();
});

function viewPensionersData(){
			   
	$(pensionerTblBody).find("tr").remove();
	console.log("pagesize =" +pagesize);
		
		$.ajax({
	        url: "${pageContext.request.contextPath}/pensionmaster/getAllPensioners",
	        type: "GET",	        
			contentType: "application/json",
	        data:{currentpage: current_page},
	        success: function (response) {
	        	if(response.status == "success"){
	        		
	        		if(response.msg == "data exist"){
	        			
	        			total_no_records = response.tot_pen;
						
		        		let no_of_pages = Math.ceil(total_no_records/pagesize);
		        		
		        		let totrec_txt = "Total No. of Record in Pension Master: "+ total_no_records;
		        		$(span_tot_records).text(totrec_txt);
		        		$(span_tot_records).show();
		        		
		        		let page_txt = "Pages("+(current_page+1)+"/"+no_of_pages+")";
		        		$(span_page_info).text(page_txt);
		        		$(div_confirm).show();
		        				        		
		        		renderPensionerData(response.data);
		        		
	        		}else{
	        			var tableRow = "<tr>" +
	        			"<td colspan='32' style='text-align: center;'> No Data Found. </td>" +
	        			"</tr>";	        			
	        			$(pensionerTblBody).append(tableRow);
	        			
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

function renderPensionerData(pensionerData){

	let slno = current_page*pagesize;
	console.log("current_page = "+current_page);
	$.each(pensionerData, function(index, item) {			
		
		slno ++;
		var tableRow = "<tr>" +
		"<td>" + slno + "</td>" +
		"<td>" + item.oldpponumber + "</td>" +
		"<td>" + item.ppozonecode + "</td>" +		
		"<td>" + item.unitid + "</td>" +
		"<td>" + item.unitname + "</td>" +
		"<td>" + item.pensionerid + "</td>" +
		"<td>" + item.pensiontypecode + "</td>" +
		"<td>" + item.pponumber + "</td>" +
		"<td>" + item.debitzonecode + "</td>" +
		"<td>" + item.empname + "</td>" +
		"<td>" + item.gender + "</td>" +				
		"<td>" + item.screasoncode + "</td>" +
		"<td>" + item.dateofbirth + "</td>" +
		"<td>" + item.dateofappointment + "</td>" +
		"<td>" + item.cessationdate + "</td>" +
		"<td>" + item.deathdate + "</td>" +
		"<td>" + item.netqualifyingservice + "</td>" +
		"<td>" + item.departmentcode + "</td>" +
		"<td>" + item.departmentname + "</td>" +
		"<td>" + item.designationcode + "</td>" +
		"<td>" + item.designationname + "</td>" +
		"<td>" + item.staffcategorycode + "</td>" +
		"<td>" + item.pensionstartdate + "</td>" +
		"<td>" + item.maritalstatuscode + "</td>" +
		"<td>" + item.bankid + "</td>" +
		"<td>" + item.ifsccode + "</td>" +
		"<td>" + item.ppbaccountnumber + "</td>" +
		"<td>" + item.branchname + "</td>" +
		"<td>" + item.pdlastbasicpay + "</td>" +
		"<td>" + item.pensionamount + "</td>" +
		"<td>" + item.efpamount + "</td>" +
		"<td>" + item.efpdate + "</td>" +
		"<td>" + item.nfpamount + "</td>" +
		"<td>" + item.relhsnumber + "</td>" +
		"<td>" + item.aadharno + "</td>" +
		"<td>" + item.commutedpension + "</td>" +
		"<td>" + item.dependentname + "</td>" +
		"<td>" + item.dependentdob + "</td>" +
		"<td>" + item.dependentrelation + "</td>" +							
		"</tr>";																																					
		$(pensionerTblBody).append(tableRow);
	});
}

function btnPreviousClicked(ele){
		
	if(current_page>0){
		current_page --;
		viewPensionersData();		
	}	
}

function btnNextClicked(ele){
	
	if(total_no_records !=0 && pagesize !=0){
		let no_of_pages = Math.ceil(total_no_records/pagesize)-1;
		if(current_page != no_of_pages){
			current_page ++;
			viewPensionersData();
		}	
	}	
}

</script>

</html>