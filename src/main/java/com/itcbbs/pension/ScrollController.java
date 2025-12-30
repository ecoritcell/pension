package com.itcbbs.pension;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.time.LocalDate;
import java.time.YearMonth;
import java.time.format.DateTimeFormatter;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import com.itcbbs.pension.dao.AdditionalPensionProjection;
import com.itcbbs.pension.dao.BankWiseReportProjection;
import com.itcbbs.pension.dao.BasicMatchedProjection;
import com.itcbbs.pension.dao.BasicReconcilationProjection;
import com.itcbbs.pension.dao.MissingpposProjection;
import com.itcbbs.pension.dao.Scroll;
import com.itcbbs.pension.dao.ScrollStage;
import com.itcbbs.pension.dao.StoppedNewReportProjection;
import com.itcbbs.pension.repository.BankMasterRepository;
import com.itcbbs.pension.services.ScrollService;
import com.itcbbs.pension.util.AppConstants;

@RestController
@RequestMapping("/scroll")
public class ScrollController {

	@Autowired 
	ScrollService ss;	
	
	@GetMapping("/getYearMonthListByBankid")
    public List<String> getYearMonthListByBankid(@RequestParam("bankid") int  bankid) {
		
		List<String> yearMonthList = new ArrayList<>();
		System.out.println("getYearMonthListByBankid = " +bankid);
		String maxYearMonth= ss.getMaxScrollYearMonthForBank(bankid); 
		if(maxYearMonth.length() == 0) {

			LocalDate currentDate = LocalDate.now();
			// Formatter for Year-Month text (e.g. "2025-09" or "Sep-2025")
			DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyyMM");

			// Print last 6 months including current month
			for (int i = 5; i >= 0; i--) {
				LocalDate pastDate = currentDate.minusMonths(i);
				String yearMonth = pastDate.format(formatter);
				System.out.println(yearMonth);
				yearMonthList.add(yearMonth);
			}
		}else {
			
			// Example input string
	        String input = maxYearMonth;  // Jan-2025

	        // Formatter for output
	        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyyMM");

	        // Parse the input into YearMonth
	        YearMonth start = YearMonth.parse(input,formatter);
	        
	        // Get current year-month
	        YearMonth current = YearMonth.now();

	        // Loop from start till current
	        YearMonth temp = start.plusMonths(1);
	        while (!temp.isAfter(current)) {	            
	            String strYearMonth = temp.format(formatter);
	            System.out.println("strYearMonth = "+strYearMonth);
	            yearMonthList.add(strYearMonth);
	            temp = temp.plusMonths(1);
	        }
			
		}
		
        return yearMonthList;
    }
	
	
	@GetMapping("/getScrollDataByBankidAndPeriod")
    public HashMap<String, Object>getScrollDataByBankidAndPeriod(@RequestParam("bankid") int  bankid,
    															@RequestParam("scrollYearMonth") String  yearmonth,
    															@RequestParam("currentpage")int currentpage ) {
		
	
		System.out.println("getScrollDataByBankidAndPeriod bankid = " +bankid + " Year Month = "+yearmonth+" Currentpage ="+currentpage);
		HashMap<String, Object> respoonse = new HashMap<>();		
		try {
			
			int total_rec = ss.getScrollDataCountByBankidAndPeriod(bankid, yearmonth);
			System.out.println("total_rec = "+total_rec);
			if(total_rec>0) {
				
				List<Scroll> scrollData= ss.getScrollDataByBankidAndPeriod(bankid,yearmonth,currentpage,AppConstants.PAGE_SIZE); 
				if(scrollData.size() >0)
				{
					System.out.println("data exist");
					respoonse.put("status", "success");
					respoonse.put("msg", "data exist");
					respoonse.put("data", scrollData);
					respoonse.put("total_record",total_rec);
				}
				else {
					System.out.println("no data");
					respoonse.put("status", "success");
					respoonse.put("msg", "no data");
				}
			}else {
				
				System.out.println("no data");
				respoonse.put("status", "success");
				respoonse.put("msg", "no data");
			}
			
		} catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
			respoonse.put("status", "error");
			respoonse.put("msg", "exception occured.");
			
		}
		
		
        return respoonse;
    }
	
	@GetMapping("/getMultiplePaymentInScroll")
    public HashMap<String, Object>getMultiplePaymentInScroll(@RequestParam("bankid") int  bankid,
    															@RequestParam("scrollYearMonth") String  yearmonth,
    															@RequestParam("currentpage")int currentpage ) {
		
	
		System.out.println("getMultiplePaymentInScroll bankid = " +bankid + " Year Month = "+yearmonth+" Currentpage ="+currentpage);
		HashMap<String, Object> respoonse = new HashMap<>();		
		try {
			
			int total_rec = ss.getMultiplePaymentInScrollCount(bankid, yearmonth);
			System.out.println("total_rec = "+total_rec);
			if(total_rec>0) {
				
				List<Scroll> scrollData= ss.getMultiplePaymentInScroll(bankid,yearmonth,currentpage,AppConstants.PAGE_SIZE); 
				if(scrollData.size() >0)
				{
					System.out.println("data exist");
					respoonse.put("status", "success");
					respoonse.put("msg", "data exist");
					respoonse.put("data", scrollData);
					respoonse.put("total_record",total_rec);
				}
				else {
					System.out.println("no data");
					respoonse.put("status", "success");
					respoonse.put("msg", "no data");
				}
			}else {
				
				System.out.println("no data");
				respoonse.put("status", "success");
				respoonse.put("msg", "no data");
			}
			
		} catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
			respoonse.put("status", "error");
			respoonse.put("msg", "exception occured.");
			
		}
		
		
        return respoonse;
    }
	
	@GetMapping("/getMultiplePaymentInScrollSameperiod")
    public HashMap<String, Object>getMultiplePaymentInScrollSameperiod(@RequestParam("bankid") int  bankid,
    															@RequestParam("scrollYearMonth") String  yearmonth,
    															@RequestParam("currentpage")int currentpage ) {
		
	
		System.out.println("getMultiplePaymentInScrollSameperiod bankid = " +bankid + " Year Month = "+yearmonth+" Currentpage ="+currentpage);
		HashMap<String, Object> respoonse = new HashMap<>();		
		try {
			
			int total_rec = ss.getMultiplePaymentInScrollSamePayperiodCount(bankid, yearmonth);
			System.out.println("total_rec = "+total_rec);
			if(total_rec>0) {
				
				List<Scroll> scrollData= ss.getMultiplePaymentInScrollSamePayperiod(bankid,yearmonth,currentpage,AppConstants.PAGE_SIZE); 
				if(scrollData.size() >0)
				{
					System.out.println("data exist");
					respoonse.put("status", "success");
					respoonse.put("msg", "data exist");
					respoonse.put("data", scrollData);
					respoonse.put("total_record",total_rec);
				}
				else {
					System.out.println("no data");
					respoonse.put("status", "success");
					respoonse.put("msg", "no data");
				}
			}else {
				
				System.out.println("no data");
				respoonse.put("status", "success");
				respoonse.put("msg", "no data");
			}
			
		} catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
			respoonse.put("status", "error");
			respoonse.put("msg", "exception occured.");
			
		}
		
		
        return respoonse;
    }
	
	
	
	  @GetMapping("/getBankWiseBasicReconciliationSummary") public HashMap<String, Object>getBankWiseBasicReconciliationSummary(@RequestParam("bankid") int
	  bankid, @RequestParam("scrollYearMonth") String yearmonth) {
	  
	  
	  System.out.println("getBankWiseBasicReconciliationSummary bankid = " +bankid
	  + " Year Month = "+yearmonth); HashMap<String, Object> respoonse = new
	  HashMap<>(); try {
	  
		  int total_rec = ss.getScrollDataCountByBankidAndPeriod(bankid, yearmonth);
		  System.out.println("total_rec = "+total_rec); if(total_rec>0) {
		  
			  List<BasicReconcilationProjection> scrollData= null; 
			  if(bankid == 0)
				  scrollData = ss.getAllBankBasicReconciliation(yearmonth); 
			  else 
				  scrollData =  ss.getBankwiseBasicReconcilationForPeriod(bankid,yearmonth);
			  
			  if(scrollData.size() >0) { 
				  System.out.println("data exist");
				  respoonse.put("status", "success"); 
				  respoonse.put("msg", "data exist");
				  respoonse.put("data", scrollData); 
			  } else { 
				  System.out.println("no data");
				  respoonse.put("status", "success");
				  respoonse.put("msg", "no data"); 
			  } 
		  }else {
		  
			  System.out.println("no data"); respoonse.put("status", "success");
			  respoonse.put("msg", "no data"); 
		  }
	  
	  } catch (Exception e) { // TODO: handle exception e.printStackTrace();
	  
		  respoonse.put("status", "error"); 
		  respoonse.put("msg", "exception occured.");
	  
	  }
	  	  
	  return respoonse; 
}
	 
	
	
	
	@GetMapping("/getMatchedBasicDetail")
    public HashMap<String, Object>getMatchedBasicDetail(@RequestParam("bankid") int  bankid, @RequestParam("scrollYearMonth") String  yearmonth,
    		@RequestParam("currentpage")int currentpage) {
		
	
		System.out.println("getMatchedBasicDetail bankid = " +bankid + " Year Month = "+yearmonth);
		HashMap<String, Object> respoonse = new HashMap<>();		
		try {
			
			List<BasicMatchedProjection> data= ss.getMatchedBasicDetail(bankid,yearmonth,currentpage,AppConstants.PAGE_SIZE); 
			if(data.size() >0)
			{
				System.out.println("data exist");
				respoonse.put("status", "success");
				respoonse.put("msg", "data exist");
				respoonse.put("data", data);
				/* respoonse.put("total_record",total_rec); */
			}
			else {
				System.out.println("no data");
				respoonse.put("status", "success");
				respoonse.put("msg", "no data");
			}
			
			/*
			 * int total_rec = ss.getMatchedBasicDetailCount(bankid, yearmonth);
			 * System.out.println("total_rec = "+total_rec); if(total_rec>0) {
			 * 
			 * List<BasicMatchedProjection> data=
			 * ss.getMatchedBasicDetail(bankid,yearmonth,currentpage,AppConstants.PAGE_SIZE)
			 * ; if(data.size() >0) { System.out.println("data exist");
			 * respoonse.put("status", "success"); respoonse.put("msg", "data exist");
			 * respoonse.put("data", data); respoonse.put("total_record",total_rec); } else
			 * { System.out.println("no data"); respoonse.put("status", "success");
			 * respoonse.put("msg", "no data"); } }else {
			 * 
			 * System.out.println("no data"); respoonse.put("status", "success");
			 * respoonse.put("msg", "no data"); }
			 */
			
		} catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
			respoonse.put("status", "error");
			respoonse.put("msg", "exception occured.");
		}		
		
        return respoonse;
    }
	
	@GetMapping("/getUnmatchedBasicDetail")
    public HashMap<String, Object>getUnmatchedBasicDetail(@RequestParam("bankid") int  bankid, @RequestParam("scrollYearMonth") String  yearmonth,
    		@RequestParam("currentpage")int currentpage) {
		
	
		System.out.println("getUnmatchedBasicDetail bankid = " +bankid + " Year Month = "+yearmonth);
		HashMap<String, Object> respoonse = new HashMap<>();		
		try {
			
			List<BasicMatchedProjection> data= ss.getUnmatchedBasicDetail(bankid,yearmonth,currentpage,AppConstants.PAGE_SIZE); 
			if(data.size() >0)
			{
				System.out.println("data exist");
				respoonse.put("status", "success");
				respoonse.put("msg", "data exist");
				respoonse.put("data", data);
			}
			else {
				System.out.println("no data");
				respoonse.put("status", "success");
				respoonse.put("msg", "no data");
			}
			
			/*
			 * int total_rec = ss.getUnmatchedBasicDetailCount(bankid, yearmonth);
			 * System.out.println("total_rec = "+total_rec); if(total_rec>0) {
			 * 
			 * List<BasicMatchedProjection> data=
			 * ss.getUnmatchedBasicDetail(bankid,yearmonth,currentpage,AppConstants.
			 * PAGE_SIZE); if(data.size() >0) { System.out.println("data exist");
			 * respoonse.put("status", "success"); respoonse.put("msg", "data exist");
			 * respoonse.put("data", data); respoonse.put("total_record",total_rec); } else
			 * { System.out.println("no data"); respoonse.put("status", "success");
			 * respoonse.put("msg", "no data"); } }else {
			 * 
			 * System.out.println("no data"); respoonse.put("status", "success");
			 * respoonse.put("msg", "no data"); }
			 */
			
		} catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
			respoonse.put("status", "error");
			respoonse.put("msg", "exception occured.");
		}		
		
        return respoonse;
    }
	
	@GetMapping("/getPposInMasterNotInScroll")
    public HashMap<String, Object>getPposInMasterNotInScroll(@RequestParam("bankid") int  bankid, @RequestParam("scrollYearMonth") String  yearmonth,
    		@RequestParam("currentpage")int currentpage) {
		
	
		System.out.println("getPposInMasterNotInScroll bankid = " +bankid + " Year Month = "+yearmonth);
		HashMap<String, Object> respoonse = new HashMap<>();		
		try {
			
			int total_rec = ss.getPposInMasterNotinScrollCount(bankid, yearmonth);
			System.out.println("total_rec = "+total_rec);
			if(total_rec>0) {
				
				List<MissingpposProjection> data= ss.getPposInMasterNotinScroll(bankid,yearmonth,currentpage,AppConstants.PAGE_SIZE); 
				if(data.size() >0)
				{
					System.out.println("data exist");
					respoonse.put("status", "success");
					respoonse.put("msg", "data exist");
					respoonse.put("data", data);
					respoonse.put("total_record",total_rec);
				}
				else {
					System.out.println("no data");
					respoonse.put("status", "success");
					respoonse.put("msg", "no data");
				}
			}else {
				
				System.out.println("no data");
				respoonse.put("status", "success");
				respoonse.put("msg", "no data");
			}
			
		} catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
			respoonse.put("status", "error");
			respoonse.put("msg", "exception occured.");
		}		
		
        return respoonse;
    }
	
	
	@GetMapping("/getPposInScrollNotInMaster")
    public HashMap<String, Object>getPposInScrollNotInMaster(@RequestParam("bankid") int  bankid, @RequestParam("scrollYearMonth") String  yearmonth,
    		@RequestParam("currentpage")int currentpage) {
		
	
		System.out.println("getPposInScrollNotInMaster bankid = " +bankid + " Year Month = "+yearmonth);
		HashMap<String, Object> respoonse = new HashMap<>();		
		try {
			
			List<MissingpposProjection> data= ss.getPposInScrollNotInMaster(bankid,yearmonth,currentpage,AppConstants.PAGE_SIZE); 
			if(data.size() >0)
			{
				System.out.println("data exist");
				respoonse.put("status", "success");
				respoonse.put("msg", "data exist");
				respoonse.put("data", data);
			}
			else {
				System.out.println("no data");
				respoonse.put("status", "success");
				respoonse.put("msg", "no data");
			}
			
			/*
			 * int total_rec = ss.getPposInScrollNotInMasterCount(bankid, yearmonth);
			 * System.out.println("total_rec = "+total_rec); if(total_rec>0) {
			 * 
			 * List<MissingpposProjection> data=
			 * ss.getPposInScrollNotInMaster(bankid,yearmonth,currentpage,AppConstants.
			 * PAGE_SIZE); if(data.size() >0) { System.out.println("data exist");
			 * respoonse.put("status", "success"); respoonse.put("msg", "data exist");
			 * respoonse.put("data", data); respoonse.put("total_record",total_rec); } else
			 * { System.out.println("no data"); respoonse.put("status", "success");
			 * respoonse.put("msg", "no data"); } }else {
			 * 
			 * System.out.println("no data"); respoonse.put("status", "success");
			 * respoonse.put("msg", "no data"); }
			 */
			
		} catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
			respoonse.put("status", "error");
			respoonse.put("msg", "exception occured.");
		}		
		
        return respoonse;
    }
	
	@GetMapping("/getStageScrollDataByBankAndYM")
    public HashMap<String, Object>getStageScrollDataByBankAndYM(@RequestParam("bankid") int  bankid,
    															@RequestParam("yearmonth") String  yearmonth,
    															@RequestParam("currentpage")int currentpage ) {
		
		System.out.println("getStageScrollDataByBankAndYM bankid = " +bankid + " Year Month = "+yearmonth+"Currentpage ="+currentpage);
		HashMap<String, Object> respoonse = new HashMap<>();		
		int total_rec = ss.getScrollStageDataCountByBankAndSYM(bankid, yearmonth);
		if(total_rec>0) {
			
			List<ScrollStage> stageScrollData= ss.getStageScrollDataByBankAndYearmonth(bankid,yearmonth,currentpage,AppConstants.PAGE_SIZE); 
			if(stageScrollData.size() >0)
			{
				System.out.println("data exist");
				respoonse.put("status", "data exist");
				respoonse.put("data", stageScrollData);
				respoonse.put("total_record",total_rec);
			}
			else {
				System.out.println("no data");
				respoonse.put("status", "no data");
			}
		}else {
			
			System.out.println("no data");
			respoonse.put("status", "no data");
		}
		
        return respoonse;
    }
	
	@GetMapping("/getBankWiseAdditionalPension")
    public HashMap<String, Object>getBankWiseAdditionalPension(@RequestParam("bankid") int  bankid,
    															@RequestParam("scrollYearMonth") String  yearmonth,
    															@RequestParam("currentpage")int currentpage ) {
		
		System.out.println("getBankWiseAdditionalPension bankid = " +bankid + " Year Month = "+yearmonth+" Currentpage ="+currentpage);
		HashMap<String, Object> respoonse = new HashMap<>();		
		int total_rec = ss.getBankWiseAdditionalPensionCount(bankid, yearmonth);
		System.out.println("total_rec = "+total_rec);
		if(total_rec>0) {
			
			List<AdditionalPensionProjection> scrollData= ss.getBankWiseAdditionalPension(bankid, yearmonth, currentpage,AppConstants.PAGE_SIZE); 
			if(scrollData.size() >0)
			{
				System.out.println("data exist");
				respoonse.put("status", "success");
				respoonse.put("msg", "data exist");
				respoonse.put("data", scrollData);
				respoonse.put("total_record",total_rec);
			}
			else {
				
				System.out.println("no data");
				respoonse.put("status", "success");
				respoonse.put("msg", "no data");
			}
		}else {
			
			System.out.println("no data");
			respoonse.put("status", "success");
			respoonse.put("msg", "no data");
		}
		
        return respoonse;
    }
	
	
	@GetMapping("/getBankWiseNewPensioners")
    public HashMap<String, Object>getBankWiseNewPensioners(@RequestParam("bankid") int  bankid,@RequestParam("scrollYearMonth") String  yearmonth,int currentpage) {
		
		System.out.println("getBankWiseNewPensioners bankid = " +bankid + " Year Month = "+yearmonth+" Currentpage ="+currentpage);
		HashMap<String, Object> respoonse = new HashMap<>();		
		
		try {
			DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyyMM");		    
		    YearMonth cur_yearmonth = YearMonth.parse(yearmonth, formatter);
		    YearMonth pre_yearmonth = cur_yearmonth.minusMonths(1);
		    String str_prev_yearmonth = pre_yearmonth.format(formatter);
		    
		    int total_rec = ss.getBankWiseNewPensionersCount(bankid, str_prev_yearmonth,yearmonth);
			System.out.println("total_rec = "+total_rec);
			if(total_rec>0) {
				
				List<Scroll> scrollData= ss.getBankWiseNewPensioners(bankid, str_prev_yearmonth,yearmonth, currentpage,AppConstants.PAGE_SIZE); 
				if(scrollData.size() >0)
				{
					System.out.println("data exist");
					respoonse.put("status", "success");
					respoonse.put("msg", "data exist");
					respoonse.put("data", scrollData);
					respoonse.put("total_record",total_rec);
				}
				else {
					
					System.out.println("no data");
					respoonse.put("status", "success");
					respoonse.put("msg", "no data");
				}
			}else {
				
				System.out.println("no data");
				respoonse.put("status", "success");
				respoonse.put("msg", "no data");
			}
			
			
		} catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
			respoonse.put("status", "error");
			respoonse.put("msg", "Some exception occured");			
		}
		
        return respoonse;
    }
	
	
	@GetMapping("/getBankWiseStoppedPensioners")
    public HashMap<String, Object>getBankWiseStoppedPensioners(@RequestParam("bankid") int  bankid,@RequestParam("scrollYearMonth") String  yearmonth,int currentpage) {
		
		System.out.println("getBankWiseStoppedPensioners bankid = " +bankid + " Year Month = "+yearmonth+" Currentpage ="+currentpage);
		HashMap<String, Object> respoonse = new HashMap<>();		
		
		try {
			DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyyMM");		    
		    YearMonth cur_yearmonth = YearMonth.parse(yearmonth, formatter);
		    YearMonth pre_yearmonth = cur_yearmonth.minusMonths(1);
		    String str_prev_yearmonth = pre_yearmonth.format(formatter);
		    
		    int total_rec = ss.getBankWiseStoppedPensionersCount(bankid, str_prev_yearmonth,yearmonth);
			System.out.println("total_rec = "+total_rec);
			if(total_rec>0) {
				
				List<Scroll> scrollData= ss.getBankWiseStoppedPensioners(bankid, str_prev_yearmonth,yearmonth, currentpage,AppConstants.PAGE_SIZE); 
				if(scrollData.size() >0)
				{
					System.out.println("data exist");
					respoonse.put("status", "success");
					respoonse.put("msg", "data exist");
					respoonse.put("data", scrollData);
					respoonse.put("total_record",total_rec);
				}
				else {
					
					System.out.println("no data");
					respoonse.put("status", "success");
					respoonse.put("msg", "no data");
				}
			}else {
				
				System.out.println("no data");
				respoonse.put("status", "success");
				respoonse.put("msg", "no data");
			}
			
			
		} catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
			respoonse.put("status", "error");
			respoonse.put("msg", "Some exception occured");			
		}
		
        return respoonse;
    }
	
	@GetMapping("/consolidatedStoppedAndNewPensioners")
    public HashMap<String, Object>consolidatedStoppedAndNewPensioners(@RequestParam("scrollYearMonth") String  str_curr_yearmonth) {
		
		System.out.println("getBankWiseNewPensioners Current Year Month = "+str_curr_yearmonth);
		HashMap<String, Object> respoonse = new HashMap<>();				
		try {
			
			DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyyMM");		    
		    YearMonth cur_yearmonth = YearMonth.parse(str_curr_yearmonth, formatter);
		    YearMonth pre_yearmonth = cur_yearmonth.minusMonths(1);
		    String str_prev_yearmonth = pre_yearmonth.format(formatter);
		    
			List<StoppedNewReportProjection> scrollData= ss.getConsolidatedNewAndClosedPensioners(str_prev_yearmonth,str_curr_yearmonth); 
			if(scrollData.size() >0)
			{
				System.out.println("data exist");
				respoonse.put("status", "success");
				respoonse.put("msg", "data exist");
				respoonse.put("data", scrollData);
			}
			else {
				
				System.out.println("no data");
				respoonse.put("status", "success");
				respoonse.put("msg", "no data");
			}
			
		} catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
			respoonse.put("status", "error");
			respoonse.put("msg", "Something went wrong, please try later !");
		}
		
		
        return respoonse;
    }
	
	@GetMapping("/getBankWiseReportByPrevAndCurrMonth")
    public HashMap<String, Object>getBankWiseReportByYearmonth(@RequestParam("scrollYearMonth") String  str_curryearmonth) {
		
		HashMap<String, Object> respoonse = new HashMap<>();		
		System.out.println("getBankWiseReportByYearmonth = " +str_curryearmonth);
				
		
		try {
		
			DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyyMM");		    
		    YearMonth cur_yearmonth = YearMonth.parse(str_curryearmonth, formatter);
		    YearMonth pre_yearmonth = cur_yearmonth.minusMonths(1);
		    String str_prev_yearmonth = pre_yearmonth.format(formatter);
		    System.out.println("str_prev_yearmonth = "+str_prev_yearmonth+" str_curryearmonth"+str_curryearmonth);
		    		    
			List<BankWiseReportProjection> bankWiseReportData= ss.getBankWiseReportByPrevAndCurrMonth(str_prev_yearmonth,str_curryearmonth); 
			if(bankWiseReportData.size() >0)
			{
				System.out.println("data exist");
				respoonse.put("status", "success");
				respoonse.put("msg", "data exist");
				respoonse.put("data", bankWiseReportData);
			}
			else {
				System.out.println("no data");
				respoonse.put("status", "success");				
				respoonse.put("msg", "no data");
			}
			
		} catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
			respoonse.put("status", "error");				
			respoonse.put("msg", "Exception occured.");
		}		
			
        return respoonse;
    }
	
	@GetMapping("/getEmplyeeEarningsFromAndToMonth")
    public HashMap<String, Object>getEmplyeeEarningsFromAndToMonth(@RequestParam("fromYearMonth") String  fromyearmonth,
    															   @RequestParam("toYearMonth") String  toyearmonth,
    															   @RequestParam("ppoNumber") String  pponumber) {
		
		
		System.out.println("getEmplyeeEarningsFromAndToMonth fromyearmonth = " +fromyearmonth+"toYearmonth="+toyearmonth+"PPONumber = "+pponumber);

		HashMap<String, Object> respoonse = new HashMap<>();
		
		HashMap<String, Object> fromToMap =  checkAndGenerateFromAndToString(fromyearmonth,toyearmonth);
		String status =  (String)fromToMap.get("status");
		if(status.equals("success")) {
			
			String fromtoyearmonth =  (String)fromToMap.get("data");
			List<Scroll> scrollData= ss.getEmployeeEarningByFromToYearmonth(pponumber,fromtoyearmonth); 
			if(scrollData.size() >0)
			{
				System.out.println("data exist");
				respoonse.put("status", "data exist");
				respoonse.put("data", scrollData);
			}
			else {
				System.out.println("no data");
				respoonse.put("status", "no data");				
			}
			
		}else {
			
			respoonse.put("status", status);
		}
        return respoonse;
    }
	
	@PostMapping("/confirmScrollDataBybankidAndSYM")
    public HashMap<String, Object>confirmScrollData(@RequestBody Map<String, Object> request) {
		
		HashMap<String, Object> respoonse = new HashMap<>();
		respoonse.put("status", "error");
		
		try {
			
			int bankid = 0;
			String strbankid = (String) request.get("bankid");
		    String yearmonth = (String) request.get("scrollyearmonth");
		    if(strbankid !=null && strbankid.length()>0)
		    	bankid = Integer.parseInt(strbankid);
		    else
		    	return respoonse;
		    
		    if(yearmonth ==null || yearmonth.length() == 0)
		    	return respoonse;
		    
		    System.out.println("confirmScrollData bankid= "+bankid +"scrollyearmonth ="+yearmonth);
							
			String msg= ss.confirmScrollDataBybankidAndSYM(bankid, yearmonth); 
			System.out.println("msg =" +msg);

			if(msg.equals("Data inserted successfully."))
			{
				respoonse.put("status", "success");
				respoonse.put("message", msg);
			}
			else {
				
				respoonse.put("status", "error");
				respoonse.put("message", msg);
			}
			
			
		} catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
			respoonse.put("status", "error");
			respoonse.put("message", "exception occured");
		}
		
		
			
        return respoonse;
    }
	
	
	@PostMapping("/deleteScrollDataBybankidAndSYM")
    public HashMap<String, Object>deleteScrollDataBybankidAndSYM(@RequestBody Map<String, Object> request) {
		
		HashMap<String, Object> respoonse = new HashMap<>();		
		respoonse.put("status", "error");


		try {
			
			int bankid = 0;
			String strbankid = (String) request.get("bankid");
		    String yearmonth = (String) request.get("scrollyearmonth");
		    if(strbankid !=null && strbankid.length()>0)
		    	bankid = Integer.parseInt(strbankid);
		    else
		    	return respoonse;
		    
		    if(yearmonth ==null || yearmonth.length() == 0)
		    	return respoonse;
		    	
		    System.out.println("deleteScrollDataBybankidAndSYM bankid= "+bankid +"scrollyearmonth ="+yearmonth);

			String msg= ss.deleteStageScrollDataByBankAndSYM(bankid, yearmonth); 
			System.out.println("msg =" +msg);

			if(msg.equals("Data deleted successfully.")){
				respoonse.put("status", "success");
				respoonse.put("message", msg);
			}
			else {			
				respoonse.put("status", "error");
				respoonse.put("message", msg);
			}
			
		} catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
			respoonse.put("status", "error");
			respoonse.put("message", "exception occured");
			
		}
		
			
        return respoonse;
    }
	
	
	@PostMapping("/uploadScrollData")
    public Map<String, Object> uploadScrollData(@RequestParam("scroll-file") MultipartFile file,
    										@RequestParam("banks") String bankid,
    										@RequestParam("scrollyearmonth") String scrollYearMonth) {
		
		Map<String, Object> response = new HashMap<>();
		response.put("status", "error");
		
		if(bankid == "-1") { 
			response.put("message", "Select Bank !");
			return response;
		}
		else if(scrollYearMonth == "-1") {
			response.put("message", "Select scroll year and month !");
			return response;
		}
		else if (file.isEmpty()) {
			response.put("mesage", "Select scroll file !");
			return response;
		}
		else {
			
			 try (BufferedReader reader = new BufferedReader(new InputStreamReader(file.getInputStream(), StandardCharsets.UTF_8))) {

			        String line;
			        String[] orgColNames =  {"TRANSACTION DATE","TRANSACTION NUMBER",
			        		"PENSION TYPE","PENSIONERS NAME","PPO NUMBER","NEW PPO NUMBER",
			        		"EMPLOYEE NAME","RAILWAY NAME","PAY PERIOD","BASIC","COMMUTATION",
			        		"RESIDUAL PENSION","DEARNESS PENSION","MEDICAL ALLOWNCES","RECOVERY",
			        		"ADDITIONAL PENSION","OTHER PAYMENT","PERSONAL PENSION","DEARNESS RELIEF",
			        		"TOTAL PENSION","IFSC CODE","ACCOUNT NUMBER","NET PENSION","INCOME TAX","CPPC BRANCH CODE",
			        		"CPPC BRANCH NAME","PAY BRANCH CODE","PAY BRANCH NAME"};

			        // ✅ Read the header row
			        line = reader.readLine();
			        
			        String[] headerColumns = null;
			        if(line  != null)
			        	headerColumns = line.split(",");  	
			        else {
			        	response.put("message", "It's an empty file. \n Select file with data.");
						return response;
			        }
			        if(headerColumns != null && headerColumns.length != orgColNames.length) {
			        	
			        	response.put("message", "Number of columns must be " + orgColNames.length + "!");
						return response;
			        }			        

			        List<String> uploadedColList = Arrays.asList(headerColumns);
			        Set<String> uploadedColSet = new HashSet<>(uploadedColList);			       
			        if(uploadedColSet.size() != orgColNames.length) {
			        	response.put("message", "Duplicate columns exist in the file.\n Please remove duplicate column and reupload !");
						return response;
			        }			        
			        
			        Set<String> orgColSet = new HashSet<>(Arrays.asList(orgColNames));
			        System.out.println("orgColSet size = "+orgColSet.size());
			        System.out.println("uploadedColSet size = "+uploadedColSet.size());
			        System.out.println("orgColSet = "+orgColSet);
			        System.out.println("uploadedColSet = "+uploadedColSet);

			        
			        boolean isEqual = orgColSet.equals(uploadedColSet);
			        System.out.println("isEqual = "+isEqual);
			        if(!isEqual) {			        
			        	response.put("message", "Column names are not as expected!. \n Give column names properly and re-upload.");
						return response;			        	
			        }
			        

			        ScrollStage scrollObj = null;
			        int index = -1;
			        String []rowvalues = null;
			        int rowcount = 1;
			        int temp = 0;
			        int rowValueLength = -1;
			        
			        int uploadedColListSize = uploadedColList.size();
			        System.out.println("uploadedColListSize = "+uploadedColListSize);
			        List<ScrollStage> listScroll = new ArrayList<>();
			        while ((line = reader.readLine()) != null) {

			        	rowcount ++;
			        	rowvalues = line.split(",",-1);
			        	rowValueLength = rowvalues.length;
			        	if(uploadedColListSize != rowValueLength) {
			        		response.put("message", "Data header count and row values count doesn't match for row number ="+rowcount);
							return response;
			        	}
			        	
			        	
			        	scrollObj = new ScrollStage();
			        	scrollObj.setScrollyearmonth(scrollYearMonth);
			        	scrollObj.setBankid(Integer.parseInt(bankid));			       			        
			        	
			        	index = uploadedColList.indexOf("CPPC BRANCH CODE");			        	
			        	if(rowValueLength > index)
			        		scrollObj.setCppcbranchcode(rowvalues[index].trim());
			        	
			        	index = uploadedColList.indexOf("CPPC BRANCH NAME");
			        	if(rowValueLength > index)
			        		scrollObj.setCppcbranchname(rowvalues[index].trim());
			        	
			        	index = uploadedColList.indexOf("PAY BRANCH CODE");
			        	if(rowValueLength > index)
			        		scrollObj.setPaybranchcode(rowvalues[index].trim());
			        	
			        	index = uploadedColList.indexOf("PAY BRANCH NAME");
			        	if(rowValueLength > index)
			        		scrollObj.setPaybranchname(rowvalues[index].trim());
			        	
			        	index = uploadedColList.indexOf("ACCOUNT NUMBER");
			        	if(rowValueLength >= index)
			        		scrollObj.setAccountnumber(rowvalues[index].trim());
			        	
			        	index = uploadedColList.indexOf("IFSC CODE");
			        	if(rowValueLength >= index)
			        		scrollObj.setIfsccode(rowvalues[index].trim());
			        	
			        	index = uploadedColList.indexOf("PENSIONERS NAME");
			        	if(rowValueLength >= index)
			        		scrollObj.setPensionersname(rowvalues[index].trim());
			        	
			        	index = uploadedColList.indexOf("EMPLOYEE NAME");
			        	if(rowValueLength >= index)
			        		scrollObj.setEmployeename(rowvalues[index].trim());
			        	
			        	index = uploadedColList.indexOf("PPO NUMBER");
			        	if(rowValueLength >= index)
			        		scrollObj.setPponumber(rowvalues[index].trim());
			        	
			        	index = uploadedColList.indexOf("NEW PPO NUMBER");
			        	if(rowValueLength >= index)
			        		scrollObj.setNewpponumber(rowvalues[index].trim());
			        	
			        	index = uploadedColList.indexOf("RAILWAY NAME");
			        	if(rowValueLength >= index)
			        		scrollObj.setNameofrailway(rowvalues[index].trim());
			        	
			        	index = uploadedColList.indexOf("PENSION TYPE");
			        	if(rowValueLength >= index)
			        		scrollObj.setPensiontype(rowvalues[index].trim());
			        	
			        	index = uploadedColList.indexOf("BASIC");
			        	if(rowValueLength >= index) {
			        		
			        		 temp = getIntervalue(rowvalues[index].trim());
			        		 if(temp == -121212) {
			        			response.put("message", "BASIC at row " + rowcount+ "should be number or blank.");
								return response;			        	
			        		 }
			        		scrollObj.setBasicpension(temp);
			        	}
			        		
			        	index = uploadedColList.indexOf("DEARNESS PENSION");
			        	if(rowValueLength >= index) {
			        		
			        		 temp = getIntervalue(rowvalues[index].trim());
			        		 if(temp == -121212) {
			        			response.put("message", "DEARNESS PENSION at row " + rowcount+ "should be number or blank.");
								return response;
			        		 }
			        		 scrollObj.setDearnesspension(temp);
			        	}
			        		
			        	
			        	index = uploadedColList.indexOf("COMMUTATION");
			        	if(rowValueLength >= index) {
			        		 temp = getIntervalue(rowvalues[index].trim());
			        		 if(temp == -121212) {
			        			response.put("message", "COMMUTATION at row " + rowcount+ "should be number or blank.");
								return response;
			        		 }
			        		scrollObj.setCommutation(temp);
			        	}
			        	
			        	index = uploadedColList.indexOf("RESIDUAL PENSION");
			        	if(rowValueLength >= index) {
			        		 temp = getIntervalue(rowvalues[index].trim());
			        		 if(temp == -121212) {
			        			response.put("message", "RESIDUAL PENSION at row " + rowcount+ "should be number or blank.");
								return response;
			        		 }
			        		scrollObj.setResidualpension(temp);
			        	}
			        	
			        	index = uploadedColList.indexOf("ADDITIONAL PENSION");
			        	if(rowValueLength >= index) {
			        		 temp = getIntervalue(rowvalues[index].trim());
			        		 if(temp == -121212) {
			        			response.put("message", "ADDITIONAL PENSION at row " + rowcount+ "should be number or blank.");
								return response;
			        		 }
			        		scrollObj.setAdditionalpension(temp);
			        	}
			        	index = uploadedColList.indexOf("DEARNESS RELIEF");
			        	if(rowValueLength >= index) {
			        		 temp = getIntervalue(rowvalues[index].trim());
			        		 if(temp == -121212) {
			        			response.put("message", "DEARNESS RELIEF at row " + rowcount+ "should be number or blank.");
								return response;
			        		 }
			        		scrollObj.setDearnessrelief(temp);
			        	}
			        	index = uploadedColList.indexOf("PERSONAL PENSION");
			        	if(rowValueLength >= index) {			        	
			        		 temp = getIntervalue(rowvalues[index].trim());
			        		 if(temp == -121212) {
			        			response.put("message", "PERSONAL PENSION at row " + rowcount+ "should be number or blank.");
								return response;			    
			        		 }
			        		scrollObj.setPersonalpension(temp);
			        	}
			        	
			        	index = uploadedColList.indexOf("MEDICAL ALLOWNCES");
			        	if(rowValueLength >= index) {
			        		 temp = getIntervalue(rowvalues[index].trim());
			        		 if(temp == -121212) {			        			
			        			response.put("message", "MEDICAL ALLOWNCES at row " + rowcount+ "should be number or blank.");
								return response;
			        		 }
			        		 scrollObj.setMedicalallowance(temp);
			        	}
			        	
			        	index = uploadedColList.indexOf("OTHER PAYMENT");
			        	if(rowValueLength >= index) {
			        		 temp = getIntervalue(rowvalues[index].trim());
			        		 if(temp == -121212) {
			        			response.put("message", "OTHER PAYMENT at row " + rowcount+ "should be number or blank.");
								return response; 
			        		 }
			        		scrollObj.setOtherpayment(temp);
			        	}
			        	
			        	index = uploadedColList.indexOf("TOTAL PENSION");
			        	if(rowValueLength >= index) {
			        		 temp = getIntervalue(rowvalues[index].trim());
			        		 if(temp == -121212) {
			        			response.put("message", "TOTAL PENSION at row " + rowcount+ "should be number or blank.");
								return response; 
			        		 }
			        		scrollObj.setTotalpension(temp);
			        	}
			        	
			        	index = uploadedColList.indexOf("RECOVERY");
			        	if(rowValueLength >= index) {
			        		 temp = getIntervalue(rowvalues[index].trim());
			        		 if(temp == -121212) {
			        			response.put("message", "RECOVERY at row " + rowcount+ "should be number or blank.");
								return response; 
			        		 }
			        		scrollObj.setRecovery(temp);
			        	}
			        	
			        	index = uploadedColList.indexOf("INCOME TAX");
			        	if(rowValueLength >= index) {
			        		temp = getIntervalue(rowvalues[index].trim());
			        		 if(temp == -121212) {
			        			response.put("message", "INCOME TAX at row " + rowcount+ "should be number or blank.");
								return response; 
			        		 }
			        		scrollObj.setIncometax(temp);
			        	}
			        	index = uploadedColList.indexOf("NET PENSION");
			        	if(rowValueLength >= index) {			        	
			        		temp = getIntervalue(rowvalues[index].trim());
			        		 if(temp == -121212) {
			        			response.put("message", "NET PENSION at row " + rowcount+ "should be number or blank.");
								return response; 
			        		 }
			        		scrollObj.setNetpension(temp);
			        	}
			        	
			        	index = uploadedColList.indexOf("PAY PERIOD");
			        	if(rowValueLength >= index)
			        		scrollObj.setPayperiod(rowvalues[index].trim());
			        	
			        	index = uploadedColList.indexOf("TRANSACTION NUMBER");
			        	if(rowValueLength >= index)
			        		scrollObj.setBanktransactionnumber(rowvalues[index].trim());
			        	
			        	index = uploadedColList.indexOf("TRANSACTION DATE");
			        	if(rowValueLength >= index)
			        		scrollObj.setBanktransactiondate(rowvalues[index].trim());
			        	
			        	listScroll.add(scrollObj);			        	
			        }
			        
			        ss.saveCompleteScroll(listScroll);
					/* List<Scroll> savedScroll = ss.saveCompleteScroll(listScroll); */ 
			        response.put("status", "success");
			        response.put("message", "success");
					/* response.put("scrolls", savedScroll); */ 
					return response; 			        


			    } catch (IOException e) {
			        System.out.println(e.toString());
			    	e.printStackTrace();
			        
			        response.put("message", "Exception occured. Please try again !");			        
			    }
		}		
        return response;
    }
	
	
		
	public int getIntervalue(String val) {
		
		int intvalue = 0;
		try {					
			if(val != null && val.length() > 0) {
				intvalue = Integer.parseInt(val);
			}
		} catch (Exception e) {
			// TODO: handle exception
			intvalue = -121212;
			System.out.println(e.toString());
			e.printStackTrace();		
		}
		
		return intvalue;
		
	}
	
	public HashMap<String, Object> checkAndGenerateFromAndToString(String fromyearmonth,String toyearmonth) {
		
		
		HashMap<String, Object> response = new HashMap<>();
		String msg = "";

		try {
			
	        // Formatter for output
	        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyyMM");

	        // Parse input
	        YearMonth start = YearMonth.parse(fromyearmonth, formatter);
	        YearMonth end = YearMonth.parse(toyearmonth, formatter);
	        
	        // Calculate number of months
	        long noofmonths = ChronoUnit.MONTHS.between(start, end) +1;
	        System.out.println("noofmonths = "+noofmonths);
	        if(noofmonths < 1 ) {
	        	msg = "From period should be less than To period";
	        }else if(noofmonths >12) {
	        	msg = "You can't see data for more than 12 months";
	        }else {
	        	
	        	msg = "success";
	        	List<String> yearmonthList = new ArrayList<>();
	        	do {
	        		
	        		String strYearMonth = start.format(formatter);
	        		yearmonthList.add(strYearMonth);
	        		start = start.plusMonths(1);
	        		
				} while (!start.isAfter(end));
	        	

	        	String finalYearmonthList =   String.join(",", yearmonthList);	
	        	System.out.println("finalYearmonthList = "+finalYearmonthList);
	        	response.put("data", finalYearmonthList);
	        	
	        }
			
		} catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
			msg = "Exception occured.";
			
		}
		
        
        response.put("status", msg);
		
		return response;
		
	}
	
	
}
