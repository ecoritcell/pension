<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<meta name="viewport" content="width=device-width, initial-scale=1" />
<link rel="stylesheet" href="./css/headerfooter.css">
<link rel="stylesheet" href="./css/allBankRbidmaData.css">
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<script src="./script/globalScript.js"></script>
</head>
<body>
	<!-- Header -->
    <jsp:include page="header.jsp" />
    
    <main class="page">
		<div id="div_main_content">
		
			<h3	style="text-align: center; text-decoration: underline; padding: 0px; margin: 0px;">ALL BANK RBI DMA DATA</h3>
			<div id="div_scrollform">
			
				<div>
				<form id="scrollform" action="">
						<table>
							<tr>
								<td><label for="txt_yearmonth" class="label-design">Enter Period (<span class="span-design">YYYYMM</span>):</label> 
								<input class = "input-design" type="text" id="txt_yearmonth"
									placeholder="YYYYMM" maxlength="6" pattern="\d{6}"
									title="Please enter exactly 6 digits"
									oninput="this.value = this.value.replace(/[^0-9]/g, '')"
									required></td>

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
									<button id="btn_download" onclick="downloadCliked()" class="btn-download-design" title="click to download"></button>
								</td>								
							</tr>
						</table>						
					</div>
										
			</div>
			
			<hr style="width: 100%">

			<div id="div_tbl_scroll" >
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

	$("#div_tbl_scroll").html("");
	let yearmonth =  $(txtYearmonth).val().trim();
	if(yearmonth != null && yearmonth.length != 6){		
		alert("Enter Valid Period.");
	}else{
		
		$(scrollTblBody).find("tr").remove();
		$(scrollTblFooter).find("tr").remove();
				
		$.ajax({
	         url: "${pageContext.request.contextPath}/rbidms/getAllBankRbiDataByPeriod",
	        type: "GET",
	        data:{rbidmaperiod:yearmonth},
	        contentType: "application/json",
	        success: function (response) {
	        		     
	        	if(response.status == "success"){	        		
	        		if(response.msg == "data exist"){
	        				        			
	        			let groupedData = {};
	                    $.each(response.data, function (i, item) {
	                        
	                    	if (!groupedData[item.bankid]) 
	                        {
	                            groupedData[item.bankid] = {
	                                bankName: item.bankname,
	                                records: []
	                            };
	                        }
	                        groupedData[item.bankid].records.push(item);
	                    });
	        			
	                    
	                 // Build HTML
	                    let html = "";
	                 	let slno = 0; 	
	                 	let receipt_amt = 0;
	                 	let payment_amt = 0;
	                 	let netpaid_amt = 0;
	                    $.each(groupedData, function (bankId, bankData) {
	                        html += "<h3>" + bankData.bankName + "</h3>";
	                        html += "<table border='1' cellpadding='5' cellspacing='0' >";
	                        html += "<tr><th>SL NO</th><th>DATE OF TRANSACTIONS</th><th>DATE OF SETTLEMENT</th><th>RECEIPT AMOUNT</th><th>PAYMENT AMOUNT</th><th>NET AMOUNT</th></tr>";
	                        
	                        slno = 0;
	                        receipt_amt = 0;
		                 	payment_amt = 0;
		                 	netpaid_amt = 0;
	                        $.each(bankData.records, function (i, rec) {
	                        	
	                        	slno ++;
	                        	receipt_amt += +rec.receiptamt;
	                        	payment_amt += +rec.paymentamt;
	                        	netpaid_amt += +rec.netpaidamt;
	                            html += "<tr>"+
	                            "<td>"+slno+"</td>"+
	                            "<td>"+formatCustomDate(rec.transdate)+"</td>"+
	                            "<td>"+formatCustomDate(rec.settlementdate)+"</td>"+
	                            "<td>"+rec.receiptamt+"</td>"+
	                            "<td>"+rec.paymentamt+"</td>"+
	                            "<td>"+rec.netpaidamt+"</td>" +
	                            "</tr>";
	                        });
	                        
	                        
	                        html += "<tr>"+
                            "<td colspan='3'>Total:</td>"+
                            "<td class='amtdesign'>"+receipt_amt+"</td>"+
                            "<td class='amtdesign'>"+payment_amt+"</td>"+
                            "<td class='amtdesign'>"+netpaid_amt+"</td>"+
                            "</tr>";	                        
	                        
	                        html += "</table><br/>";
	                    });
						
	                    $("#div_tbl_scroll").html(html);
	        			
						
		        	}else{

		        		 let html = "";
		        		 html += "<table border='1' cellpadding='5' cellspacing='0'>";
	                     html += "<tr><th>SL NO</th><th>DATE OF TRANSACTIONS</th><th>DATE OF SETTLEMENT</th><th>RECEIPT AMOUNT</th><th>PAYMENT AMOUNT</th><th>NET AMOUNT</th></tr>";
	                     html +=  "<tr><td colspan='6' style='text-align: center;'>No Data Found. </td></tr>";
	                     $("#div_tbl_scroll").html(html);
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
			  
		let url = "/report/downloadRbiPdfReport?rbiperiod=" + yearmonth;
		// Open in new tab (to trigger download)
		window.open(url, "_blank");
	}
}
</script>

</html>