package com.itcbbs.pension.services;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collector;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.itcbbs.pension.dao.AdditionalPensionProjection;
import com.itcbbs.pension.dao.BankWiseReportProjection;
import com.itcbbs.pension.dao.BasicMatchedProjection;
import com.itcbbs.pension.dao.BasicReconcilationProjection;
import com.itcbbs.pension.dao.MasterProjection;
import com.itcbbs.pension.dao.MissingpposProjection;
import com.itcbbs.pension.dao.Scroll;
import com.itcbbs.pension.dao.ScrollProjection;
import com.itcbbs.pension.dao.ScrollStage;
import com.itcbbs.pension.dao.StoppedNewReportProjection;
import com.itcbbs.pension.repository.ScrollRepository;
import com.itcbbs.pension.repository.ScrollStageRepository;

@Service
public class ScrollServiceImp implements ScrollService {

	@Autowired
	ScrollRepository sr;

	@Autowired
	ScrollStageRepository ssr;

	@Transactional
	public String getMaxScrollYearMonthForBank(int bankid) {
		String maxYearMonth = sr.getMaxYearMonthForBank(bankid);
		if (maxYearMonth == null)
			maxYearMonth = "";
		return maxYearMonth;
	}

	@Transactional
	public List<ScrollStage> saveCompleteScroll(List<ScrollStage> scrollObjects) {
		List<ScrollStage> savedScrollObjects = ssr.saveAll(scrollObjects);
		return savedScrollObjects;
	}

	@Transactional
	public int getScrollStageDataCountByBankAndSYM(int bankid, String yearMonth) {

		int total_rec = ssr.getScrollStageDataCountByBankAndSYM(bankid, yearMonth);
		return total_rec;
	}

	@Transactional
	public List<ScrollStage> getStageScrollDataByBankAndYearmonth(int bankid, String scrolYearMonth, int currentpage,
			int page_size) {

		List<ScrollStage> stageScrollData = ssr.getStageScrollDataByBankAndYearmonth(bankid, scrolYearMonth, page_size,
				currentpage * page_size);
		return stageScrollData;
	}

	@Transactional
	public int getScrollDataCountByBankidAndPeriod(int bankid, String yearMonth) {

		int total_rec = sr.getScrollDataCountByBankidAndPeriod(bankid, yearMonth);
		return total_rec;
	}

	@Transactional
	public List<Scroll> getScrollDataByBankidAndPeriod(int bankid, String yearMonth, int currentpage, int page_size) {

		List<Scroll> scrollData = sr.getScrollDataByBankidAndPeriod(bankid, yearMonth, page_size,
				currentpage * page_size);
		return scrollData;
	}

	@Transactional
	public int getMultiplePaymentInScrollCount(int bankId, String period) {

		int total_rec = sr.getMultiplePaymentInScrollCount(bankId, period);
		return total_rec;
	}

	@Transactional
	public List<Scroll> getMultiplePaymentInScroll(int bankid, String scrollYearMonth, int currentpage, int page_size) {

		List<Scroll> scrollData = sr.getMultiplePaymentInScroll(bankid, scrollYearMonth, page_size,
				currentpage * page_size);
		return scrollData;
	}

	@Transactional
	public int getMultiplePaymentInScrollSamePayperiodCount(int bankId, String period) {

		int total_rec = sr.getMultiplePaymentInScrollSamePayperiodCount(bankId, period);
		return total_rec;
	}

	@Transactional
	public List<Scroll> getMultiplePaymentInScrollSamePayperiod(int bankid, String scrollYearMonth, int currentpage,
			int page_size) {

		List<Scroll> scrollData = sr.getMultiplePaymentInScrollSamePayperiod(bankid, scrollYearMonth, page_size,
				currentpage * page_size);
		return scrollData;
	}

	@Transactional
	public String confirmScrollDataBybankidAndSYM(int bankid, String yearmonth) {

		String msg = ssr.confirmScrollDataByBankidAndSYM(bankid, yearmonth);
		return msg;

	}

	@Transactional
	public String deleteStageScrollDataByBankAndSYM(int bankid, String yearmonth) {

		String msg = ssr.deleteStageScrollDataByBankAndSYM(bankid, yearmonth);
		return msg;

	}

	@Transactional
	public List<BankWiseReportProjection> getBankWiseReportByPrevAndCurrMonth(String prevScrollYearMonth,
			String currScrollYearMonth) {

		List<BankWiseReportProjection> bankWiseReportData = sr.getBankWiseReportByPrevAndCurrMonth(prevScrollYearMonth,
				currScrollYearMonth);
		return bankWiseReportData;
	}

	@Transactional
	public List<Scroll> getEmployeeEarningByFromToYearmonth(String pponumber, String fromtoyearMonth) {
		List<Scroll> scrollData = sr.getEmployeeEarningsByFromAndToYearmonth(pponumber, fromtoyearMonth);
		return scrollData;
	}

	@Transactional
	public int getBankWiseAdditionalPensionCount(int bankid, String yearMonth) {

		int total_rec = sr.getBankWiseAdditionalPensionCount(bankid, yearMonth);
		return total_rec;
	}

	@Transactional
	public List<AdditionalPensionProjection> getBankWiseAdditionalPension(int bankid, String scrollYearMonth,
			int currentpage, int page_size) {

		List<AdditionalPensionProjection> scrollData = sr.getBankWiseAdditionalPension(bankid, scrollYearMonth,
				page_size, currentpage * page_size);
		return scrollData;
	}

	@Transactional
	public List<StoppedNewReportProjection> getConsolidatedNewAndClosedPensioners(String prevScrollYearMonth,
			String currScrollYearMonth) {

		List<StoppedNewReportProjection> data = sr.getConsolidatedNewAndClosedPensioners(prevScrollYearMonth,
				currScrollYearMonth);
		return data;
	}

	@Transactional
	public int getBankWiseNewPensionersCount(int bankid, String prev_scrollYearMonth, String curr_scrollYearMonth) {

		int total_rec = sr.getBankWiseNewPensionersCount(bankid, prev_scrollYearMonth, curr_scrollYearMonth);
		return total_rec;
	}

	@Transactional
	public List<Scroll> getBankWiseNewPensioners(int bankid, String prev_scrollYearMonth, String curr_scrollYearMonth,
			int currentpage, int page_size) {

		List<Scroll> data = sr.getBankWiseNewPensioners(bankid, prev_scrollYearMonth, curr_scrollYearMonth, page_size,
				currentpage * page_size);
		return data;
	}

	@Transactional
	public int getBankWiseStoppedPensionersCount(int bankid, String prev_scrollYearMonth, String curr_scrollYearMonth) {

		int total_rec = sr.getBankWiseStoppedPensionersCount(bankid, prev_scrollYearMonth, curr_scrollYearMonth);
		return total_rec;
	}

	@Transactional
	public List<Scroll> getBankWiseStoppedPensioners(int bankid, String prev_scrollYearMonth,
			String curr_scrollYearMonth, int currentpage, int page_size) {

		List<Scroll> data = sr.getBankWiseStoppedPensioners(bankid, prev_scrollYearMonth, curr_scrollYearMonth,
				page_size, currentpage * page_size);
		return data;
	}

	@Transactional
	public List<BasicReconcilationProjection> getAllBankBasicReconciliation(String period) {

		List<BasicReconcilationProjection> data = sr.getAllBankBasicReconciliation(period);
		return data;
	}

	@Transactional
	public List<BasicReconcilationProjection> getBankwiseBasicReconcilationForPeriod(int bankid, String period) {

		List<BasicReconcilationProjection> data = sr.getBankwiseBasicReconcilationForPeriod(bankid, period);
		return data;

	}

	/*
	 * @Transactional public int getMatchedBasicDetailCount(int bankid, String
	 * period) {
	 * 
	 * int total_rec = sr.getMatchedBasicDetailCount(bankid, period); return
	 * total_rec; }
	 */

	@Transactional
	public List<BasicMatchedProjection> getMatchedBasicDetail(int bankid, String period, int currentpage,
			int page_size) {

		List<BasicMatchedProjection> data = sr.getMatchedBasicDetail(bankid, period, page_size,
				currentpage * page_size);
		return data;
	}

	/*
	 * @Transactional public int getUnmatchedBasicDetailCount(int bankid, String
	 * period) {
	 * 
	 * int total_rec = sr.getUnmatchedBasicDetailCount(bankid, period); return
	 * total_rec; }
	 */

	@Transactional
	public List<BasicMatchedProjection> getUnmatchedBasicDetail(int bankid, String period, int currentpage,
			int page_size) {

		List<BasicMatchedProjection> data = sr.getUnmatchedBasicDetail(bankid, period, page_size,currentpage * page_size);
		return data;
	}

	@Transactional
	public int getPposInMasterNotinScrollCount(int bankid, String period) {
		int total_rec = sr.getPposInMasterNotinScrollCount(bankid, period);
		return total_rec;
	}

	@Transactional
	public List<MissingpposProjection> getPposInMasterNotinScroll(int bankid, String period, int currentpage,
			int page_size) {

		List<MissingpposProjection> data = sr.getPposInMasterNotinScroll(bankid, period, page_size,
				currentpage * page_size);
		return data;
	}

	/*
	 * @Transactional public int getPposInScrollNotInMasterCount(int bankid, String
	 * period) { int total_rec = sr.getPposInScrollNotInMasterCount(bankid, period);
	 * return total_rec; }
	 */

	@Transactional
	public List<MissingpposProjection> getPposInScrollNotInMaster(int bankid, String period, int currentpage,
			int page_size) {
		List<MissingpposProjection> data = sr.getPposInScrollNotInMaster(bankid, period, page_size,
				currentpage * page_size);
		return data;
	}

}
