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
import com.itcbbs.pension.dao.Scroll;
import com.itcbbs.pension.dao.ScrollStage;


@Repository
public interface ScrollStageRepository extends JpaRepository<ScrollStage, Integer> {

	
	@Override
	public List<ScrollStage> findAll();
		
	/*
	 * @Procedure(procedureName = "getMaxYearMonthForBank") String
	 * getMaxYearMonthForBank(int bankid);
	 */
	

	@Procedure(procedureName = "getScrollStageDataCountByBankAndSYM")
	int getScrollStageDataCountByBankAndSYM(int bankid, String scrollYearMonth);
	
	@Procedure(procedureName = "getStageScrollDataByBankidAndSYM")
	List<ScrollStage> getStageScrollDataByBankAndYearmonth(int bankid, String scrollYearMonth, int pagesize, int offset);
	
	
	
	@Procedure(procedureName = "confirmScrollDataByBankidAndSYM")
	String confirmScrollDataByBankidAndSYM(int bankid, String scrollYearMonth);
	
	@Procedure(procedureName = "deleteStageScrollDataByBankAndSYM")
	String deleteStageScrollDataByBankAndSYM(int bankid, String scrollYearMonth);
	
	/*
	 * @Query(value =
	 * "CALL getBankWiseReportByPrevAndCurrMonth(:pre_scrollyearmonth,:curr_crollyearmonth)"
	 * , nativeQuery = true) List<BankWiseReportProjection>
	 * getBankWiseReportByPrevAndCurrMonth(@Param("pre_scrollyearmonth") String
	 * pre_scrollyearmonth,@Param("curr_crollyearmonth") String
	 * curr_crollyearmonth);
	 */
	
	
	
	/*
	 * @Procedure(procedureName = "getEmployeeEarningsByFromAndToYearmonth")
	 * List<Scroll> getEmployeeEarningsByFromAndToYearmonth(String pponumber, String
	 * fromToYearMonth);
	 * 
	 * @Procedure(procedureName = "getBankWiseAdditionalPensionCount") int
	 * getBankWiseAdditionalPensionCount(int bankid, String scrollyearmonth);
	 * 
	 * @Query(value =
	 * "CALL getBankWiseAdditionalPension(:bank_id,:yearmonth,:P_limit,:p_offset)",
	 * nativeQuery = true) List<AdditionalPensionProjection>
	 * getBankWiseAdditionalPension(@Param("bank_id") int bankid,@Param("yearmonth")
	 * String scrollyearmonth,
	 * 
	 * @Param("P_limit") int pagesize,@Param("p_offset") int offset);
	 */	
	
}


