package com.itcbbs.pension.repository;

import java.util.List;
import java.util.Map;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.jpa.repository.query.Procedure;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.itcbbs.pension.dao.AdditionalPensionProjection;
import com.itcbbs.pension.dao.BankWiseReportProjection;
import com.itcbbs.pension.dao.BasicMatchedProjection;
import com.itcbbs.pension.dao.BasicReconcilationProjection;
import com.itcbbs.pension.dao.MasterProjection;
import com.itcbbs.pension.dao.MissingpposProjection;
import com.itcbbs.pension.dao.Scroll;
import com.itcbbs.pension.dao.ScrollProjection;
import com.itcbbs.pension.dao.StoppedNewReportProjection;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;

@Repository
public interface ScrollRepository extends JpaRepository<Scroll, Integer> {

	
	@Override
	public List<Scroll> findAll();
		
	@Procedure(procedureName = "getMonthsForBankAndYear")
	List<String> getMonthsForBankAndYear(int bankid, String calyear);
	
	  @Procedure(procedureName = "getScrollDataCountByBankidAndPeriod") 
	  int getScrollDataCountByBankidAndPeriod(int bankid, String scrollYearMonth);
	 
	
	
	  @Procedure(procedureName = "getScrollDataByBankidAndPeriod") 
	  List<Scroll> getScrollDataByBankidAndPeriod(int bankid, String scrollYearMonth, int pagesize, int offset);
	  
	  
	  @Procedure(procedureName = "multiplePaymentInScrollCount") 
	  int getMultiplePaymentInScrollCount(int bankId, String period);	  
	  
	  @Procedure(procedureName = "multiplePaymentInScroll") 
	  List<Scroll> getMultiplePaymentInScroll(int bankid, String scrollYearMonth, int pagesize, int offset);
	  
	  @Procedure(procedureName = "multiplePaymentInScrollSamePayperiodCount") 
	  int getMultiplePaymentInScrollSamePayperiodCount( int bankId, String period);
	  
	  @Procedure(procedureName = "multiplePaymentInScrollSamePayperiod") 
	  List<Scroll> getMultiplePaymentInScrollSamePayperiod(int bankid, String scrollYearMonth, int pagesize, int offset);
	 
	
	
	
	/*
	 * @Procedure(procedureName = "confirmScrollDataByBankidAndSYM") String
	 * confirmScrollDataByBankidAndSYM(int bankid, String scrollYearMonth);
	 */
	
	/*
	 * @Procedure(procedureName = "deleteStageScrollDataByBankAndSYM") String
	 * deleteStageScrollDataByBankAndSYM(int bankid, String scrollYearMonth);
	 */
	
	@Query(value = "CALL getConsolidatedNewAndClosedPensioners(:prev_yearmonth,:curr_yearmonth)", nativeQuery = true)
	List<StoppedNewReportProjection> getConsolidatedNewAndClosedPensioners(@Param("prev_yearmonth") String pre_scrollyearmonth,@Param("curr_yearmonth") String curr_scrollyearmonth);
	
	@Query(value = "CALL getBankWiseReportByPrevAndCurrMonth(:pre_scrollyearmonth,:curr_crollyearmonth)", nativeQuery = true)
	List<BankWiseReportProjection> getBankWiseReportByPrevAndCurrMonth(@Param("pre_scrollyearmonth") String pre_scrollyearmonth,@Param("curr_crollyearmonth") String scurr_crollyearmonth);
	
	
	@Procedure(procedureName = "getEmployeeEarningsByFromAndToYearmonth")
	List<Scroll> getEmployeeEarningsByFromAndToYearmonth(String pponumber, String fromToYearMonth);

	@Procedure(procedureName = "getBankWiseAdditionalPensionCount")
	int getBankWiseAdditionalPensionCount(int bankid, String scrollyearmonth);
	
	@Query(value = "CALL getBankWiseAdditionalPension(:bank_id,:yearmonth,:P_limit,:p_offset)", nativeQuery = true)
	List<AdditionalPensionProjection> getBankWiseAdditionalPension(@Param("bank_id") int bankid,@Param("yearmonth") String scrollyearmonth,
			@Param("P_limit") int pagesize,@Param("p_offset") int offset);
	
	@Procedure(procedureName = "getBankWiseNewPensioners")
	List<Scroll> getBankWiseNewPensioners(int bankid, String prev_yearmonth, String curr_yearmonth,int p_limit, int p_offset);
	
	@Procedure(procedureName = "getBankWiseStoppedPensioners")
	List<Scroll> getBankWiseStoppedPensioners(int bankid, String prev_yearmonth, String curr_yearmonth,int p_limit, int p_offset);
	
	@Procedure(procedureName = "getBankWiseNewPensionersCount")
	int getBankWiseNewPensionersCount(int bankid, String prev_yearmonth, String curr_yearmonth);
	
	@Procedure(procedureName = "getBankWiseStoppedPensionersCount")
	int getBankWiseStoppedPensionersCount(int bankid, String prev_yearmonth, String curr_yearmonth);
	
	
	//Bank wise reconciliation with master
	@Procedure(procedureName = "allBankBasicReconciliation")
	List<BasicReconcilationProjection> getAllBankBasicReconciliation(String period);
	
	@Procedure(procedureName = "bankWiseBasicReconciliation")
	List<BasicReconcilationProjection> getBankwiseBasicReconcilationForPeriod(int bankid, String period);
	
	/*
	 * @Procedure(procedureName = "matchedBasicDetailCount") int
	 * getMatchedBasicDetailCount(int bankid, String period);
	 */
	
	@Procedure(procedureName = "matchedBasicDetailNew")
	List<BasicMatchedProjection> getMatchedBasicDetail(int bankid, String period,int p_limit, int p_offset);
	
	/*
	 * @Procedure(procedureName = "unmatchedBasicDetailCount") int
	 * getUnmatchedBasicDetailCount(int bankid, String period);
	 */
	
	@Procedure(procedureName = "unmatchedBasicDetailNew")
	List<BasicMatchedProjection> getUnmatchedBasicDetail(int bankid, String period,int p_limit, int p_offset);
	
	@Procedure(procedureName = "pposInMasterNotinScrollCount")
	int getPposInMasterNotinScrollCount(int bankid, String period);
	
	@Procedure(procedureName = "pposInMasterNotinScroll")
	List<MissingpposProjection> getPposInMasterNotinScroll(int bankid, String period,int p_limit, int p_offset);
	
	/*
	 * @Procedure(procedureName = "pposInScrollNotInMasterCount") int
	 * getPposInScrollNotInMasterCount(int bankid, String period);
	 */
	
	@Procedure(procedureName = "pposInScrollNotInMasterNew")
	List<MissingpposProjection> getPposInScrollNotInMaster(int bankid, String period,int p_limit, int p_offset);
	
	
	@Procedure(procedureName = "getMasterDataForReconciliation")
	List<MasterProjection> getMasterDataForReconciliation(int bankid);
	
	@Procedure(procedureName = "getScrollDataForReconciliation")
	List<ScrollProjection> getScrollDataForReconciliation(int bankid, String period);
	
	
	
}


