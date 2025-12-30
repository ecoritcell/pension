package com.itcbbs.pension.services;


import java.sql.Date;
import java.util.List;
import com.itcbbs.pension.dao.AllBankRbidataProjection;
import com.itcbbs.pension.dao.RbiDMA;
import com.itcbbs.pension.dao.ReconilationProjection;

public interface RbiDMSService {

	public RbiDMA  insertNewRbiDMS(RbiDMA rbidmsObj);	
	public List<String> getExistingRbiDmaPeriodByBankid(int bankid, String period_list);
	public List<RbiDMA> getRbiDmaDataByBankidAndPeriod(int bankid, String rbi_period, int isconfirmed);
	
	public int checkRbiRecordExistOrNot(int bankid, String period, String trnsdate);
	public int confirmRbiDatByBankAndPeriod(int bankid, String period);
	
	public List<AllBankRbidataProjection>getAllBankRbiDataByPeriod(String rbiperiod);
	public List<ReconilationProjection> getReconcilationReportForPeriod(String period);
	
}
