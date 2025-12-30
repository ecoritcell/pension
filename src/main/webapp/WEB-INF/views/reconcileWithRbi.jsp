<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<meta name="viewport" content="width=device-width, initial-scale=1" />
<link rel="stylesheet" href="./css/headerfooter.css">
<link rel="stylesheet" href="./css/reconcileWithRbi.css">
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
</head>
<body>
	<!-- Header -->
    <jsp:include page="header.jsp" />
    
    <main class="page">
		<div id="div_main_content">
		
			<h3	style="text-align: center; text-decoration: underline; padding: 0px; margin: 0px;">RECONCILATION WITH RBI</h3>
			<div id="div_scrollform">
			
				<div>
				<form id="scrollform" action="">
						<table>
							<tr>
								<td>
									<label for="txt_yearmonth" class="label-design">Enter Period ( <span class="span-design">YYYYMM</span> ):</label> 
									<input type="text" id="txt_yearmonth" class="input-design"
									placeholder="YYYYMM" maxlength="6" pattern="\d{6}"
									title="Please enter exactly 6 digits"
									oninput="this.value = this.value.replace(/[^0-9]/g, '')"
									required>
								</td>

								<td>
									<button id="btn_submit" type="button" onclick="submitClicked()" class="btn-design">Submit</button>
								</td>								
							</tr>
						</table>
					</form>
					</div>
					<div>
						<table>							
							<tr>		
								<td>
									<button id="btn_download" onclick="downloadCliked()"  class="btn-download-design" title="click to download"></button>
								</td>								
							</tr>
						</table>
					</div>
					
			</div>

			<div id="div_tbl_scroll" >
				<table id="tbl_scroll">
				<thead id = "tbl_scroll_head">
						<tr>
							<th>SL NO.</th>							
							<th>BANK NAME</th>
							
							<th>SCROLL PERIOD</th>
							<th>RBI PERIOD</th>
							
							<th>BANK TRANSACTION DATE</th>
							<th>RBI TRANSACTION DATE</th>
							
							<th>BANK RECOVERY</th>
							<th>RBI RECOVERY</th>
							
							<th>BANK PAYMENT</th>														
							<th>RBI PAYMENT</th>
							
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


const txtYearmonth = document.getElementById('txt_yearmonth');
const bank = document.getElementById('banks');

const scrollTblBody = $("#tbl_scroll_body");
const scrollTblFooter = $("#tbl_scroll_footer");


function submitClicked(){

	let yearmonth =  $(txtYearmonth).val().trim();
	if(yearmonth != null && yearmonth.length != 6){		
		alert("Enter Valid Period.");
	}else{
		
		$(scrollTblBody).find("tr").remove();
		$(scrollTblFooter).find("tr").remove();
				
		$.ajax({
	        url: "${pageContext.request.contextPath}/rbidms/getReconcilationReportForPeriod",
	        type: "GET",
	        data:{yearmonth:yearmonth},
	        contentType: "application/json",
	        success: function (response) {
	        		     
	        	if(response.status == "success"){	        		
	        		if(response.msg == "data exist"){
	        				        				                    
	                 // Build HTML
	                 	let slno = 0; 	
	                 	let designclass = "unmatched_design";
	                    $.each(response.data, function (index, item) {
	                       
	                    	slno ++;
	                    	
	                    	if(item.scrollyearmonth != null && item.scrollyearmonth.length !=0 && 
	                    			item.banktransactiondate != null && item.banktransactiondate.length !=0 && 
	                    			item.rbidmaperiod != null && item.rbidmaperiod.length !=0 && 
	                    			item.transdate != null && item.transdate.length !=0 &&
	                    			item.scrollyearmonth == item.rbidmaperiod && item.banktransactiondate == item.transdate &&
	                    			item.totalbankrecovery == item.totalrbirecovery && item.totalbanknet == item.totalrbinet){
	                    		
	                    		designclass = "matched_design";
	                    		
	                    	}else{
	                    		
	                    		designclass = "unmatched_design";
	                    	}
	                    	
	                    	var tableRow = "<tr class='"+designclass+"'>"+
	                        "<td>"+slno+"</td>"+
	                        "<td>"+item.bankname+"</td>"+
	                        
	                        "<td>"+item.scrollyearmonth+"</td>"+
	                        "<td>"+item.rbidmaperiod+"</td>"+

	                        "<td>"+item.banktransactiondate+"</td>"+
	                        "<td>"+item.transdate+"</td>"+

	                        "<td>"+item.totalbankrecovery+"</td>"+
	                        "<td>"+item.totalrbirecovery+"</td>"+

	                        
	                        "<td>"+item.totalbanknet+"</td>"+	                        
	                        "<td>"+item.totalrbinet+"</td>"+
	                        "</tr>";
	                    	
	                        $(scrollTblBody).append(tableRow);	
	                    });
						
	        			
						
		        	}else{

		        		var tableRow = "<tr>" +
		        		"<td colspan='11' style='text-align: center;'>No Data Found. </td>"+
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

function downloadCliked(){

	let yearmonth =  $(txtYearmonth).val().trim();
	if(yearmonth != null && yearmonth.length != 6){		
		alert("Enter Valid Period.");
	}else{
			  
		/* let url = "/report/downloadRbiPdfReport?rbiperiod=" + yearmonth;
		// Open in new tab (to trigger download)
		window.open(url, "_blank"); */
	}
}
</script>

</html>