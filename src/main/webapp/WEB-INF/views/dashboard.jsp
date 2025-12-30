<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1" />
<link rel="stylesheet" href="./css/headerfooter.css">
<link rel="stylesheet" href="./css/dashboard.css">
<title>Dashboard</title>
</head>

<body>

	<!-- Header -->
    <jsp:include page="header.jsp" />
	<main class="page">
		
		<!-- <div id="div_main_content">
			<table class="table-desig">
				<tr>
					<td>
						<div class="container-div">
							<p>Pension Disbursing Banks</p>
							<ul>
								<li><a>Item 1</a> </li>
								<li><a>Item 1</a> </li>
								<li><a>Item 1</a> </li>
								<li><a>Item 1</a> </li>
								<li><a>Item 1</a> </li>
								<li><a>Item 1</a> </li>
							</ul>
						</div>						
					</td>
					<td>
						<div class="container-div">
							<p>Title</p>
							<ul>
							<li><a>Item 1</a> </li>
							<li><a>Item 1</a> </li>
							<li><a>Item 1</a> </li>
							<li><a>Item 1</a> </li>
							<li><a>Item 1</a> </li>
							<li><a>Item 1</a> </li>
						</ul>
						</div>						
					</td>
					
				</tr>
				<tr>
					<td>
						<div class="container-div">
							<p>Title</p>
							<ul>
							<li><a>Item 1</a> </li>
							<li><a>Item 1</a> </li>
							<li><a>Item 1</a> </li>
							<li><a>Item 1</a> </li>
							<li><a>Item 1</a> </li>
							<li><a>Item 1</a> </li>
						</ul>
						</div>						
					</td>
					<td>
						<div class="container-div">
							<p>Title</p>
							<ul>
							<li><a>Item 1</a> </li>
							<li><a>Item 1</a> </li>
							<li><a>Item 1</a> </li>
							<li><a>Item 1</a> </li>
							<li><a>Item 1</a> </li>
							<li><a>Item 1</a> </li>
						</ul>
						</div>						
					</td>
					
				</tr>
			
			</table>
			
		</div> -->
		
	</main>



	<!-- Footer -->
    <%-- <jsp:include page="footer.jsp" /> --%>
</body>

<script type="text/javascript">

/* $(document).ready(function(){
	
	loadAllBank();
}); */


/* function loadAllBank(){

	$('#banks option[value!="-1"]').remove();
	
	$.ajax({
        url: "/bankmaster/getAllBankMaster",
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
} */

</script>
</html>