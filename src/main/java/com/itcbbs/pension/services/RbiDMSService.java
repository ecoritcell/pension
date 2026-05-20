package com.itcbbs.pension.services;


import java.sql.Date;
import java.util.List;
import com.itcbbs.pension.dao.AllBankRbidataProjection;
import com.itcbbs.pension.dao.RbiDMA;
import com.itcbbs.pension.dao.ReconilationProjection;

public interface RbiDMSService {

	public RbiDMA  insertUpdateNewRbiDMS(RbiDMA rbidmsObj);	
	public boolean  deleteRbiDMSByRecordId(int record_id);	
	public List<String> getExistingRbiDmaPeriodByBankidAndYear(int bankid, String year);
	public List<RbiDMA> getRbiDmaDataByBankidAndPeriod(int bankid, String rbi_period, int isconfirmed);
	
	public int checkRbiRecordExistOrNot(int bankid, String period, String trnsdate);
	public int confirmRbiDatByBankAndPeriod(int bankid, String period);
	
	public List<AllBankRbidataProjection>getAllBankRbiDataByPeriod(String rbiperiod);
	public List<ReconilationProjection> getReconcilationReportForPeriod(String period);
	
}
