package com.itcbbs.pension;

import java.sql.Date;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.itcbbs.pension.dao.AllBankRbidataProjection;
import com.itcbbs.pension.dao.RbiDMA;
import com.itcbbs.pension.dao.ReconilationProjection;
import com.itcbbs.pension.services.RbiDMSService;

@RestController
@RequestMapping("/rbidms")
public class RbiDMSController {

	@Autowired
	RbiDMSService rds;
	
	
	@PostMapping("/insertUpdateDms")
	public Map<String, Object> insertUpdateDms(@RequestParam("user_action") String action, @ModelAttribute RbiDMA rbidao) {
		
		Map<String, Object> response = new HashMap<>();		
		try {
			
			System.out.println("user action = "+action);
			
			if(action.equalsIgnoreCase("submit")) {
				
				int bankid = rbidao.getBankid(); 
				String period = rbidao.getRbidmaperiod();
				String transdate = rbidao.getTransdate(); 
				int isexist =  rds.checkRbiRecordExistOrNot(bankid,period,transdate); 
				if(isexist == 0 ) {
				  
				  RbiDMA rbiobj = rds.insertUpdateNewRbiDMS(rbidao);				  
				  if (rbiobj == null) { 
					  response.put("status", "error"); 
					  response.put("msg", "Exception occured"); 
				  } else {				  
					  response.put("status", "success"); 
					  response.put("msg", "success");
					  response.put("data", rbiobj); 
				  } 
				}
				else {				  
				  response.put("status", "record already exist");				 
				}
				
			}else if(action.equalsIgnoreCase("update")) {
				
				RbiDMA rbiobj = rds.insertUpdateNewRbiDMS(rbidao);				  
				  if (rbiobj == null) { 
					  response.put("status", "error"); 
					  response.put("msg", "Exception occured");
					  
				  } else {				
					  
					  response.put("status", "success"); 
					  response.put("msg", "success");
					  response.put("data", rbiobj); 
				  } 
				
			}else if(action.equalsIgnoreCase("delete")) {
				
				System.out.println("rbidao.getRecordid() = " +rbidao.getRecordid());
				boolean isdeleted = rds.deleteRbiDMSByRecordId(rbidao.getRecordid());				  
				  if (isdeleted) { 
					  
					  response.put("status", "success"); 
					  response.put("msg", "success");
					  
				  } else {				
					  
					  response.put("status", "error"); 
					  response.put("msg", "Exception occured.");

				  } 
				
			}			
			  
		} catch (Exception e) {
			e.printStackTrace();
			response.put("status", "error");
			response.put("msg", "Exception occured");
			
		}
		  
		  return response;
		 
	}
	
	
	@PostMapping("/confirmdma")
	public Map<String, Object> confirmdma(@RequestBody Map<String, Object> request) {
		
		System.out.println("confirmdma called");
		Map<String, Object> response = new HashMap<>();		
		response.put("status", "error");
		try {
			
			int bankid = 0;
			String strbankid = (String) request.get("bankid");
		    String rbiperiod = (String) request.get("rbidmaperiod");
		    
		    if(strbankid == null || strbankid.length()==0 || strbankid.equals("-1"))
		    	return response;		    	
		    else if(rbiperiod != null && rbiperiod.length() != 6)
		    	return response;
		    else {
		    	
		    	bankid = Integer.parseInt(strbankid);
				int rowsaffected = rds.confirmRbiDatByBankAndPeriod(bankid,rbiperiod);
				if(rowsaffected > 0 ) {					
					
					 response.put("status", "success");
					 response.put("rowsupdated", rowsaffected);					  
					  
				}else {
					
					response.put("status", "success");
					response.put("rowsupdated", rowsaffected);								
				}
		    }
			  
		} catch (Exception e) {
			e.printStackTrace();
			response.put("status", "error");
			response.put("msg", "Exception occured");
			
		}
		  
		  return response;
		 
	}
	
	@GetMapping("/getExistingRbiDmaPeriodByBankidAndYear")
	public Map<String, Object> getRbiDmaPeriods(@RequestParam("bankid") int  bankid,@RequestParam("dma_year") String  year) {

		Map<String, Object> response = new HashMap<>();		
		
		try {
			
			List<String> monthList = new ArrayList<>(Arrays.asList("01","02","03","04","05","06","07","08","09","10","11","12"));
						
			List<String> existPeriodList = rds.getExistingRbiDmaPeriodByBankidAndYear(bankid,year);
			
			for (String month : existPeriodList) {
				if(monthList.contains(month))
					monthList.remove(month);
			}
			
			response.put("status", "success");
			response.put("data", monthList);
			
		} catch (Exception e) {
			response.put("status", "error");
			e.printStackTrace();
			
		}		
		
	    return response;
	}
	
	
	@GetMapping("/getRbiDmaDataByBankidAndPeriod")
	public Map<String, Object> getRbiDmaDataByBankidAndPeriod(@RequestParam("bankid") int  bankid,
															  @RequestParam("rbidmaperiod") String  rbidmaperiod,
															  @RequestParam("isconfirmd") int  isconfirmd) {

		System.out.println("getRbiDmaDataByBankidAndPeriod bankid = " +bankid+"rbidmaperiod = "+rbidmaperiod+"isconfirmd = "+isconfirmd);
		Map<String, Object> response = new HashMap<>();		
		
		try {
			
			List<RbiDMA> rbiDmaList = rds.getRbiDmaDataByBankidAndPeriod(bankid,rbidmaperiod,isconfirmd);
			response.put("status", "success");
			if(rbiDmaList.size() >0)
				response.put("msg", "data exist");
			else
				response.put("msg", "no data");
			
			response.put("data", rbiDmaList);
			
		} catch (Exception e) {
			response.put("status", "error");
			e.printStackTrace();
			
		}		
		
	    return response;
	}
	
	
	
	@GetMapping("/getAllBankRbiDataByPeriod")
	public Map<String, Object> getRbiDmaDataByBankidAndPeriod(@RequestParam("rbidmaperiod") String  rbidmaperiod) {

		System.out.println("getAllBankRbiDataByPeriod ="+rbidmaperiod);
		Map<String, Object> response = new HashMap<>();		
		
		try {
			
			List<AllBankRbidataProjection> dataList = rds.getAllBankRbiDataByPeriod(rbidmaperiod);
			response.put("status", "success");
			if(dataList.size() >0) {
				response.put("msg", "data exist");
				response.put("data", dataList);
			}				
			else
				response.put("msg", "no data");			
			
			
		} catch (Exception e) {
			response.put("status", "error");
			e.printStackTrace();
			
		}		
		
	    return response;
	}
	
	
	
	@GetMapping("/getReconcilationReportForPeriod")
	public Map<String, Object> getReconcilationReportForPeriod(@RequestParam("yearmonth") String  period) {

		System.out.println("getReconcilationReportForPeriod ="+period);
		Map<String, Object> response = new HashMap<>();		
		
		try {
			
			List<ReconilationProjection> dataList = rds.getReconcilationReportForPeriod(period);
			response.put("status", "success");
			if(dataList.size() >0) {
				
				response.put("msg", "data exist");
				response.put("data", dataList);
			}				
			else
				response.put("msg", "no data");			
			
			
		} catch (Exception e) {
			response.put("status", "error");
			e.printStackTrace();
			
		}		
		
	    return response;
	}
}


