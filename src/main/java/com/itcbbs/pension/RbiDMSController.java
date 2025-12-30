package com.itcbbs.pension;

import java.sql.Date;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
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
	
	
	@PostMapping("/insertdms")
	public Map<String, Object> insertDms(@RequestBody RbiDMA rbidao) {
		
		Map<String, Object> response = new HashMap<>();		
		try {
			
			int bankid = rbidao.getBankid();
			String period = rbidao.getRbidmaperiod();
			String transdate = rbidao.getTransdate();
			int isexist = rds.checkRbiRecordExistOrNot(bankid,period,transdate );
			if(isexist == 0 ) {
				
				RbiDMA rbiobj = rds.insertNewRbiDMS(rbidao);
				
				  if (rbiobj == null) { 
					  response.put("status", "error");
					  response.put("msg", "Exception occured");
				  } else {
				  
					  response.put("status", "success");
					  response.put("msg", "success");
					  response.put("data", rbiobj);
				  }
			}else {
				
				response.put("status", "record already exist");								
				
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
	
	@GetMapping("/getRbiDmaPeriodsByBankid")
	public Map<String, Object> getRbiDmaPeriods(@RequestParam("bankid") int  bankid) {

		Map<String, Object> response = new HashMap<>();		
		
		try {
			
			List<String> yearMonthList = new ArrayList<>();
			LocalDate currentDate = LocalDate.now();
			DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyyMM");

			// Get last 6 months including current month
			for (int i = 5; i >= 0; i--) {
				LocalDate pastDate = currentDate.minusMonths(i);
				String yearMonth = pastDate.format(formatter);
				yearMonthList.add(yearMonth);
			}
			
			String str_yearmonthcombined = String.join(",", yearMonthList);		
			List<String> existPeriodList = rds.getExistingRbiDmaPeriodByBankid(bankid,str_yearmonthcombined);
			yearMonthList.removeAll(existPeriodList);
			
			System.out.println("yearMonthList ="+yearMonthList);
			
			response.put("status", "success");
			response.put("data", yearMonthList);
			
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


