package com.itcbbs.pension.services;

import java.lang.String;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.data.jpa.repository.query.Procedure;

import com.itcbbs.pension.dao.AdditionalPensionProjection;
import com.itcbbs.pension.dao.BankWiseReportProjection;
import com.itcbbs.pension.dao.BasicMatchedProjection;
import com.itcbbs.pension.dao.BasicReconcilationProjection;
import com.itcbbs.pension.dao.MissingpposProjection;
import com.itcbbs.pension.dao.Scroll;
import com.itcbbs.pension.dao.ScrollStage;
import com.itcbbs.pension.dao.StoppedNewReportProjection;

public interface ScrollService {

	public List<String> getMonthsForBankAndYear(int bankid,String cal_year); 
	public List<ScrollStage> saveCompleteScroll(List<ScrollStage> scrollObjects); 
	public List<ScrollStage> getStageScrollDataByBankAndYearmonth(int bankid, String yearMonth,int currentpage,int page_size);
	public String confirmScrollDataBybankidAndSYM(int bankid, String yearmonth);
	public String deleteStageScrollDataByBankAndSYM(int bankid, String yearmonth);
	public List<BankWiseReportProjection> getBankWiseReportByPrevAndCurrMonth(String prevScrollYearMonth, String currScrollYearMonth);
	public List<Scroll> getEmployeeEarningByFromToYearmonth(String pponumber, String fromtoyearMonth);
	public int getScrollStageDataCountByBankAndSYM(int bankid, String yearMonth);
	public List<AdditionalPensionProjection> getBankWiseAdditionalPension(int  bankid, String scrollYearMonth,int page_size,int currentpage);
	public int getBankWiseAdditionalPensionCount(int bankid, String yearMonth);
	public List<StoppedNewReportProjection> getConsolidatedNewAndClosedPensioners(String prevScrollYearMonth, String currScrollYearMonth);
	
	public int getBankWiseNewPensionersCount(int  bankid, String prev_scrollYearMonth, String curr_scrollYearMonth);
	public List<Scroll> getBankWiseNewPensioners(int  bankid, String prev_scrollYearMonth, String curr_scrollYearMonth,int currentpage,int page_size);
	
	public int getBankWiseStoppedPensionersCount(int  bankid, String prev_scrollYearMonth, String curr_scrollYearMonth);
	public List<Scroll> getBankWiseStoppedPensioners(int  bankid, String prev_scrollYearMonth, String curr_scrollYearMonth,int currentpage,int page_size);
	
	
	//Fetch data from Scroll table
	public int getScrollDataCountByBankidAndPeriod(int bankid, String yearMonth);
	public List<Scroll> getScrollDataByBankidAndPeriod (int bankid, String yearMonth,int currentpage,int page_size);
	
	public int getMultiplePaymentInScrollCount(int bankId, String period);	  
	public List<Scroll> getMultiplePaymentInScroll(int bankid, String scrollYearMonth, int currentpage,int page_size);	  	 

	public int getMultiplePaymentInScrollSamePayperiodCount( int bankId, String period);
	public List<Scroll> getMultiplePaymentInScrollSamePayperiod(int bankid, String scrollYearMonth, int currentpage,int page_size);
	
  
	  
	
	//Get bank wise basic reconciliation summary
	/* public Map<String, Object> reconcileBasic(int bankid, String period); */
	
	public List<BasicReconcilationProjection> getAllBankBasicReconciliation(String period);
	public List<BasicReconcilationProjection> getBankwiseBasicReconcilationForPeriod(int bankid, String period);
	public List<BasicMatchedProjection> getMatchedBasicDetail(int bankid, String period,int currentpage,int page_size);

	/* public int getMatchedBasicDetailCount(int bankid, String period); */
	
	/* public int getUnmatchedBasicDetailCount(int bankid, String period); */	
	public List<BasicMatchedProjection> getUnmatchedBasicDetail(int bankid, String period,int p_limit, int p_offset);
	
	public int getPposInMasterNotinScrollCount(int bankid, String period);
	public List<MissingpposProjection> getPposInMasterNotinScroll(int bankid, String period,int currentpage,int page_size);
	
	/* public int getPposInScrollNotInMasterCount(int bankid, String period); */
	public List<MissingpposProjection> getPposInScrollNotInMaster(int bankid, String period,int currentpage,int page_size);
	
}
