package com.itcbbs.pension.services;

import java.sql.Date;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.itcbbs.pension.dao.AllBankRbidataProjection;
import com.itcbbs.pension.dao.RbiDMA;
import com.itcbbs.pension.dao.ReconilationProjection;
import com.itcbbs.pension.repository.RbiDMSRepository;
@Service
public class RbiDMSServiceImp implements RbiDMSService{

	@Autowired
	RbiDMSRepository rbiRepo;
	
	@Transactional
	public RbiDMA insertNewRbiDMS(RbiDMA rbidmsObj) {	
		
		RbiDMA savedRbiObj =  rbiRepo.save(rbidmsObj);
		return savedRbiObj;
	}

	@Transactional
	public List<String> getExistingRbiDmaPeriodByBankid(int bankid, String period_list){
		
		List<String> existingPeriodList = rbiRepo.getExistingRbiDmaPeriodByBankid(bankid,period_list);
		return existingPeriodList;
		
	}
	
	@Transactional
	public List<RbiDMA> getRbiDmaDataByBankidAndPeriod(int bankid, String rbi_period, int isconfirmed){
		List<RbiDMA> rbidmaList = rbiRepo.getRbiDmaDataByBankidAndPeriod(bankid,rbi_period,isconfirmed);	
		return rbidmaList;
	}

	@Transactional
	public int checkRbiRecordExistOrNot(int bankid, String period, String trnsdate) {
		
		int isexist = rbiRepo.checkRbiRecordExistOrNot(bankid,period,trnsdate);	
		return isexist;
		
	}
	
	@Transactional
	public int confirmRbiDatByBankAndPeriod(int bankid, String period) {
		
		int affected_rows = rbiRepo.confirmRbiDatByBankAndPeriod(bankid,period);	
		return affected_rows;
	}
	
	@Transactional
	public List<AllBankRbidataProjection> getAllBankRbiDataByPeriod(String rbiperiod){
		
		List<AllBankRbidataProjection> dataList = rbiRepo.getAllBankRbiDataByPeriod(rbiperiod);	
		return dataList;
	}
	
	@Transactional
	public List<ReconilationProjection> getReconcilationReportForPeriod(String period){
		List<ReconilationProjection> dataList = rbiRepo.reconcilationReportForPeriod(period);	
		return dataList;
		
	}

}
 