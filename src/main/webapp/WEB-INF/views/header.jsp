<%
    if (session.getAttribute("loggedInUser") == null) {
        response.sendRedirect(request.getContextPath() + "/login");
    }
%>

<header class="nav">
<nav>
		<div class="nav-top">
			<div id="div-left">
				<img alt="" src="./images/IRLogo3.png" >
				<span>Pension Reconcilation</span>
			</div>
			<div id="div-middle">
				<p id="title-1">East Coast Railway</p>
				<p id="title-2">Bhubaneswar</p>
			</div>
			<div id="div-right">
				<div class="profile-container">
		            <!-- Profile Icon -->
		            <img src="images/profile_icon_2.png" alt="Profile" class="profile-icon" id="profileIcon">
		
		            <!-- Profile Dropdown -->
		            <div class="profile-menu" id="profileMenu">
		                <div class="menu-arrow"></div>
		                <div class="menu-header">
		                    <img src="images/profile_icon_2.png" alt="Profile" class="menu-avatar">
		                    <div class="menu-user-info">
		                        <div class="user-name">John Doe</div>
		                        <div class="user-email">john.doe@example.com</div>
		                    </div>
		                </div>
		                <hr>
		                <ul>
		                    <li><a href="#">Edit Profile</a></li>
		                    <li><a href="#">Change Password</a></li>
		                    <li><a href="logout" class="logout" style="color: #d9534f;">Logout</a></li>
		                </ul>
		            </div>
        		</div>
			</div>
			
		</div>
		<div class="nav-inner">						
			<ul class="menu">
				<!-- <li><a class="active" href="#home">Home</a> -->
				<li><a href="${pageContext.request.contextPath}/dashboard">Home</a></li>
				<li><a href="#">Pension Master</a>
					<ul class="submenu">
						<!-- <li><a href="#web">Update Pension Master</a></li>
						<li><a href="#mobile">Add Pension Master</a></li> -->
						<li><a href="${pageContext.request.contextPath}/updatePensionerData">View/Update Pension Master</a></li>
						<li><a href="${pageContext.request.contextPath}/showPensionerMaster">View Pension Master</a></li>
					</ul>
				</li>
				<li><a href="#">Scroll</a>
					<ul class="submenu">
						<li><a href="${pageContext.request.contextPath}/addScrollData">Add Scroll Data</a></li>
						<li><a href="${pageContext.request.contextPath}/viewScrollData">View Scroll Data</a></li>
					</ul>
				</li>
				<li><a href="#">RBI DMS</a>
					<ul class="submenu">
						<li><a href="${pageContext.request.contextPath}/addRbiDmsData">Add Bank Wise RBI Data</a></li>
						<li><a href="${pageContext.request.contextPath}/viewRbidmaData">View Bank Wise RBI Data</a></li>
						<li><a href="${pageContext.request.contextPath}/allBankRbidmaData">All Bank RBI Data</a></li>
					</ul>
				</li>
				<li><a href="#about">Reports</a>
					<ul class="submenu">
						<li><a href="${pageContext.request.contextPath}/bankWiseReport">Bank Wise Report</a></li>
						<li><a href="${pageContext.request.contextPath}/bankWiseAddPayReport">Bank Wise Additional Pensioner's Report</a></li>
						<li><a href="${pageContext.request.contextPath}/stoppedAndNewPenReport">Consolidated Stopped and New Pensioner's Report</a></li>
						<li><a href="${pageContext.request.contextPath}/newPensionersReport">Bank Wise New Pensioner's Report</a></li>
						<li><a href="${pageContext.request.contextPath}/stoppedPensionersReport">Bank Wise Stopped Pensioner's Report</a></li>
						<li><a href="${pageContext.request.contextPath}/employeeEarningReport">Employee Earning Report</a></li>
						<li><a href="${pageContext.request.contextPath}/reconcileWithRbi">Reconciliation with RBI </a></li>
						<li><a href="${pageContext.request.contextPath}/bankWiseBasicReconcile">Bank wise Basic reconciliation</a></li>
						<li><a href="${pageContext.request.contextPath}/bankWiseMultiplePaymentList">Bank wise Multiple Payment List(In a Scroll) </a></li>
						<li><a href="${pageContext.request.contextPath}/bankWiseMultiplePaymentListSamePayPeriod">Bank wise Multiple Payment List(Same Pay Period)</a></li>
					</ul></li>
				<li><a href="#contact">Contact</a>
					<ul class="submenu">
						<li><a href="#email">Email</a></li>
						<li><a href="#phone">Phone</a></li>
					</ul></li>
			</ul>
		</div>
	</nav>
</header>

<div id="pageLoader">
    <div class="loader"></div>
</div>

<script>
    const profileIcon = document.getElementById('profileIcon');
    const profileMenu = document.getElementById('profileMenu');

    profileIcon.addEventListener('click', (e) => {
        e.stopPropagation();
        profileMenu.style.display = profileMenu.style.display === 'block' ? 'none' : 'block';
    });

    // Hide when clicking outside
    document.addEventListener('click', (e) => {
        if (!profileMenu.contains(e.target) && !profileIcon.contains(e.target)) {
            profileMenu.style.display = 'none';
        }
    });
    
    function showLoader() { document.getElementById("pageLoader").style.display = "flex"; }
    function hideLoader() { document.getElementById("pageLoader").style.display = "none"; }
    
</script>

