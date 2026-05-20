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
	public RbiDMA insertUpdateNewRbiDMS(RbiDMA rbidmsObj) {	
		
		RbiDMA savedRbiObj =  rbiRepo.save(rbidmsObj);
		return savedRbiObj;
	}

	@Transactional
	public boolean deleteRbiDMSByRecordId(int record_id) {
		
		 if (rbiRepo.existsByRecordid(record_id)) {
		        rbiRepo.deleteByRecordid(record_id);
		        return true;
		    }
		    return false;
	}
	@Transactional
	public List<String> getExistingRbiDmaPeriodByBankidAndYear(int bankid, String year){
		
		List<String> existingPeriodList = rbiRepo.getExistingRbiDmaPeriodByBankidAndYear(bankid,year);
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
 