package com.itcbbs.pension.repository;

import java.sql.Date;
import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.jpa.repository.query.Procedure;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.itcbbs.pension.dao.AdditionalPensionProjection;
import com.itcbbs.pension.dao.AllBankRbidataProjection;
import com.itcbbs.pension.dao.RbiDMA;
import com.itcbbs.pension.dao.ReconilationProjection;

@Repository
public interface RbiDMSRepository extends JpaRepository<RbiDMA, Integer>{

	@Override
	public List<RbiDMA> findAll();	
	
	public boolean existsByRecordid(int recordid);
	public void deleteByRecordid(int recordid);
	
	@Procedure(procedureName = "getExistingRbiDmaPeriodByBankidAndYear")
	List<String> getExistingRbiDmaPeriodByBankidAndYear(int bankid,String year);
	
	@Procedure(procedureName = "getRbiDmaDataByBankidAndPeriod")
	List<RbiDMA> getRbiDmaDataByBankidAndPeriod(int bankid, String rbi_period,int isconfirmed);
	
	@Procedure(procedureName = "checkRbiRecordExistOrNot")
	int checkRbiRecordExistOrNot(int bankid, String rbi_period,String trans_date);
	
	@Procedure(procedureName = "confirmRbiDatByBankAndPeriod")
	int confirmRbiDatByBankAndPeriod(int bankid, String rbi_period);
		
	@Query(value = "CALL getAllBankRbiDataByPeriod(:rbi_period)", nativeQuery = true)
	List<AllBankRbidataProjection> getAllBankRbiDataByPeriod(@Param("rbi_period") String rbiperiod);

	@Query(value = "CALL reconcilationReportForPeriod(:period)", nativeQuery = true)
	List<ReconilationProjection> reconcilationReportForPeriod(@Param("period") String period);
}
