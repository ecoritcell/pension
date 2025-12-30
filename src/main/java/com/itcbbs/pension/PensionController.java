package com.itcbbs.pension;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.itcbbs.pension.util.AppConstants;

import jakarta.servlet.http.HttpSession;

@Controller
public class PensionController {

	@GetMapping("/login")
	public String index(Model model) {
		/* model.addAttribute("msg", "Welcome to Spring Boot with JSP!"); */
		return "index";
	}

	@RequestMapping("/dashboard")
	public String dashboard(Model model) {
		/* model.addAttribute("msg", "Welcome to Spring Boot with JSP!"); */
		 return "dashboard"; 
	}
	
	@RequestMapping("/addScrollData")
	public String addScrollData(Model model) {
		/* model.addAttribute("msg", "Welcome to Spring Boot with JSP!"); */
		model.addAttribute("pagesize", AppConstants.PAGE_SIZE);
		 return "addScrollData"; 
	}
	
	@RequestMapping("/viewScrollData")
	public String viewScrollData(Model model) {
		/* model.addAttribute("msg", "Welcome to Spring Boot with JSP!"); */
		model.addAttribute("pagesize", AppConstants.PAGE_SIZE);
		 return "/viewScrollData"; 
	}
	
	
	@RequestMapping("/bankWiseReport")
	public String bankWiseReport(Model model) {
		/* model.addAttribute("msg", "Welcome to Spring Boot with JSP!"); */
		 return "bankWiseReport"; 
	}
	
	@RequestMapping("/bankWiseAddPayReport")
	public String bankWiseAddPayReport(Model model) {
		/* model.addAttribute("msg", "Welcome to Spring Boot with JSP!"); */
		model.addAttribute("pagesize", AppConstants.PAGE_SIZE);
		return "bankWiseAddPayReport"; 
	}
	
	@RequestMapping("/stoppedAndNewPenReport")
	public String stoppedAndNewPenReport(Model model) {
		/* model.addAttribute("msg", "Welcome to Spring Boot with JSP!"); */
		model.addAttribute("pagesize", AppConstants.PAGE_SIZE);
		return "stoppedAndNewPenReport"; 
	}
	
	@RequestMapping("/newPensionersReport")
	public String newPensionersReport(Model model) {
		/* model.addAttribute("msg", "Welcome to Spring Boot with JSP!"); */
		model.addAttribute("pagesize", AppConstants.PAGE_SIZE);
		return "newPensionersReport"; 
	}
	
	@RequestMapping("/stoppedPensionersReport")
	public String stoppedPensionersReport(Model model) {
		/* model.addAttribute("msg", "Welcome to Spring Boot with JSP!"); */
		model.addAttribute("pagesize", AppConstants.PAGE_SIZE);
		return "stoppedPensionersReport"; 
	}
	
	@RequestMapping("/employeeEarningReport")
	public String employeeEarningReport(Model model) {
		/* model.addAttribute("msg", "Welcome to Spring Boot with JSP!"); */
		 return "employeeEarningReport"; 
	}
	
	@RequestMapping("/addRbiDmsData")
	public String addRbiDmsData(Model model) {
		/* model.addAttribute("msg", "Welcome to Spring Boot with JSP!"); */
		 return "rbi_dms_entry"; 
	}

	
	
	@RequestMapping("/viewRbidmaData")
	public String viewRbidmaData(Model model) {
		/* model.addAttribute("msg", "Welcome to Spring Boot with JSP!"); */
		 return "viewRbidmaData"; 
	}
	
	@RequestMapping("/allBankRbidmaData")
	public String allBankRbidmaData(Model model) {
		/* model.addAttribute("msg", "Welcome to Spring Boot with JSP!"); */
		 return "allBankRbidmaData"; 
	}
	
	@RequestMapping("/reconcileWithRbi")
	public String reconcileWithRbi(Model model) {
		/* model.addAttribute("msg", "Welcome to Spring Boot with JSP!"); */
		 return "reconcileWithRbi"; 
	}
	
	@RequestMapping("/bankWiseBasicReconcile")
	public String bankWiseBasicReconcile(Model model) {
		/* model.addAttribute("msg", "Welcome to Spring Boot with JSP!"); */
		model.addAttribute("pagesize", AppConstants.PAGE_SIZE);
		 return "bank_wise_basic_reconcile"; 
	}
	
	
	@RequestMapping("/bankWiseMultiplePaymentList")
	public String bankWiseMultiplePaymentList(Model model) {
		/* model.addAttribute("msg", "Welcome to Spring Boot with JSP!"); */
		model.addAttribute("pagesize", AppConstants.PAGE_SIZE);
		 return "multiple_paymentlist_inascroll"; 
	}
	
	@RequestMapping("/bankWiseMultiplePaymentListSamePayPeriod")
	public String bankWiseMultiplePaymentListSamePayPeriod(Model model) {
		/* model.addAttribute("msg", "Welcome to Spring Boot with JSP!"); */
		model.addAttribute("pagesize", AppConstants.PAGE_SIZE);
		 return "multiple_paymentlist_inascroll_sameperiod"; 
	}
	
	//Pension Mater Pages
	@RequestMapping("/updatePensionerData")
	public String updatePensionerData(Model model) {
		/* model.addAttribute("msg", "Welcome to Spring Boot with JSP!"); */
		model.addAttribute("pagesize", AppConstants.PAGE_SIZE);
		 return "updatePensionerData";
	}

	@RequestMapping("/showPensionerMaster")
	public String showPensionerMaster(Model model) {
		/* model.addAttribute("msg", "Welcome to Spring Boot with JSP!"); */
		model.addAttribute("pagesize", AppConstants.PAGE_SIZE);
		 return "showPensionerMaster"; 
	}
	
	
	//Logout
	 @GetMapping("/logout")
	 public String logout(HttpSession session) {
		 session.invalidate();  // remove all session data
	     return "redirect:/login";
	 }
}
