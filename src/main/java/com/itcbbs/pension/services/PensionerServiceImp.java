package com.itcbbs.pension.services;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.itcbbs.pension.dao.Pensioner;
import com.itcbbs.pension.dao.PensionerHistory;
import com.itcbbs.pension.repository.PenHistoryRepository;
import com.itcbbs.pension.repository.PensionerRepository;
import jakarta.transaction.Transactional;

@Service
public class PensionerServiceImp implements PensionerService {
	
	@Autowired
	PensionerRepository pensionerRepo;
	
	@Autowired
	PenHistoryRepository penHistoryRepo;
	
	@Transactional
	public Pensioner partialUpdatePensioner(Integer recordid, Pensioner pensionerObj) {
		Pensioner existing = pensionerRepo.findById(recordid)
	            .orElseThrow(() -> new RuntimeException("Invalid ID: " + recordid));

	    // Only update non-null fields
	   

	   // if (pensionerObj.getGender() != null)
	   //     existing.setGender(pensionerObj.getGender());
	    
	 // String fields
	    if (pensionerObj.getPpozonecode() != null)
	        existing.setPpozonecode(pensionerObj.getPpozonecode());

	    if (pensionerObj.getUnitid() != null)
	        existing.setUnitid(pensionerObj.getUnitid());

	    if (pensionerObj.getUnitname() != null)
	        existing.setUnitname(pensionerObj.getUnitname());

	    if (pensionerObj.getPensionerid() != null)
	        existing.setPensionerid(pensionerObj.getPensionerid());

	    if (pensionerObj.getPensiontypecode() != null)
	        existing.setPensiontypecode(pensionerObj.getPensiontypecode());

	    if (pensionerObj.getOldpponumber() != null)
	        existing.setOldpponumber(pensionerObj.getOldpponumber());

	    if (pensionerObj.getPponumber() != null)
	        existing.setPponumber(pensionerObj.getPponumber());

	    if (pensionerObj.getDebitzonecode() != null)
	        existing.setDebitzonecode(pensionerObj.getDebitzonecode());

	    if (pensionerObj.getEmpname() != null)
	        existing.setEmpname(pensionerObj.getEmpname());

	    if (pensionerObj.getGender() != null)
	        existing.setGender(pensionerObj.getGender());

	    if (pensionerObj.getScreasoncode() != null)
	        existing.setScreasoncode(pensionerObj.getScreasoncode());

	    if (pensionerObj.getDepartmentcode() != null)
	        existing.setDepartmentcode(pensionerObj.getDepartmentcode());

	    if (pensionerObj.getDepartmentname() != null)
	        existing.setDepartmentname(pensionerObj.getDepartmentname());

	    if (pensionerObj.getDesignationcode() != null)
	        existing.setDesignationcode(pensionerObj.getDesignationcode());

	    if (pensionerObj.getDesignationname() != null)
	        existing.setDesignationname(pensionerObj.getDesignationname());

	    if (pensionerObj.getStaffcategorycode() != null)
	        existing.setStaffcategorycode(pensionerObj.getStaffcategorycode());

	    if (pensionerObj.getMaritalstatuscode() != null)
	        existing.setMaritalstatuscode(pensionerObj.getMaritalstatuscode());

	    if (pensionerObj.getIfsccode() != null)
	        existing.setIfsccode(pensionerObj.getIfsccode());

	    if (pensionerObj.getPpbaccountnumber() != null)
	        existing.setPpbaccountnumber(pensionerObj.getPpbaccountnumber());

	    if (pensionerObj.getBranchname() != null)
	        existing.setBranchname(pensionerObj.getBranchname());

	    if (pensionerObj.getRelhsnumber() != null)
	        existing.setRelhsnumber(pensionerObj.getRelhsnumber());

	    if (pensionerObj.getAadharno() != null)
	        existing.setAadharno(pensionerObj.getAadharno());

	    if (pensionerObj.getDependentname() != null)
	        existing.setDependentname(pensionerObj.getDependentname());

	    if (pensionerObj.getDependentrelation() != null)
	        existing.setDependentrelation(pensionerObj.getDependentrelation());

	    // Date fields
	    if (pensionerObj.getDateofbirth() != null)
	        existing.setDateofbirth(pensionerObj.getDateofbirth());

	    if (pensionerObj.getDateofappointment() != null)
	        existing.setDateofappointment(pensionerObj.getDateofappointment());

	    if (pensionerObj.getCessationdate() != null)
	        existing.setCessationdate(pensionerObj.getCessationdate());

	    if (pensionerObj.getDeathdate() != null)
	        existing.setDeathdate(pensionerObj.getDeathdate());

	    if (pensionerObj.getPensionstartdate() != null)
	        existing.setPensionstartdate(pensionerObj.getPensionstartdate());

	    if (pensionerObj.getEfpdate() != null)
	        existing.setEfpdate(pensionerObj.getEfpdate());

	    if (pensionerObj.getDependentdob() != null)
	        existing.setDependentdob(pensionerObj.getDependentdob());

	    // Numeric fields
	    if (pensionerObj.getNetqualifyingservice() != 0)
	        existing.setNetqualifyingservice(pensionerObj.getNetqualifyingservice());

	    if (pensionerObj.getBankid() != 0)
	        existing.setBankid(pensionerObj.getBankid());

	    if (pensionerObj.getPdlastbasicpay() != 0)
	        existing.setPdlastbasicpay(pensionerObj.getPdlastbasicpay());

	    if (pensionerObj.getPensionamount() != 0)
	        existing.setPensionamount(pensionerObj.getPensionamount());

	    if (pensionerObj.getEfpamount() != 0)
	        existing.setEfpamount(pensionerObj.getEfpamount());

	    if (pensionerObj.getNfpamount() != 0)
	        existing.setNfpamount(pensionerObj.getNfpamount());

	    if (pensionerObj.getCommutedpension() != 0)
	        existing.setCommutedpension(pensionerObj.getCommutedpension());
	   
	    
		//pensionerObj.setRecordid(recordid);  // ensure JPA knows it's an update
	    return pensionerRepo.save(existing);                    	   		
	}

	@Transactional
	public List<Pensioner> getAllPensioners(int currentpage,int page_size){
		List<Pensioner> penList= null;
		try {			
			penList = pensionerRepo.getAllPensioners(page_size, currentpage*page_size);
			System.out.println("penList size="+penList.size());
		} catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
		}		
		return penList;
	}
	
	@Transactional
	public List<Pensioner> getPensionerDetails(String ppono) {
		List<Pensioner> penList = null;
		try {			
			penList = pensionerRepo.getPensionerDetails(ppono);
			System.out.println("penList size="+penList.size());
		} catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
		}		
		// TODO Auto-generated method stub
		return penList;
	}
	
	@Transactional
	public int getPensionerCount() {
		
		int penCount = pensionerRepo.getPensionerCount();
		return penCount;
	}
	
	
	@Transactional   // 🔐 atomic operation
	public Pensioner updateWithHistory(Integer recordid, Pensioner pensionerObj) {

	    // 1️⃣ Fetch existing record
	    Pensioner existing = pensionerRepo.findById(recordid)
	            .orElseThrow(() -> new RuntimeException("Record not found"));

	    // 2️⃣ Copy existing record → history table
	    PensionerHistory history = new PensionerHistory();

	    history.setPpozonecode(existing.getPpozonecode());
	    history.setUnitid(existing.getUnitid());
	    history.setUnitname(existing.getUnitname());
	    history.setPensionerid(existing.getPensionerid());
	    history.setPensiontypecode(existing.getPensiontypecode());
	    history.setOldpponumber(existing.getOldpponumber());
	    history.setPponumber(existing.getPponumber());
	    history.setDebitzonecode(existing.getDebitzonecode());
	    history.setEmpname(existing.getEmpname());
	    history.setGender(existing.getGender());
	    
	    history.setScreasoncode(existing.getScreasoncode());
	    history.setDepartmentcode(existing.getDepartmentcode());
	    history.setDepartmentname(existing.getDepartmentname());	    
	    history.setDesignationcode(existing.getDesignationcode());
	    history.setDesignationname(existing.getDesignationname());
	    history.setStaffcategorycode(existing.getStaffcategorycode());
	    history.setMaritalstatuscode(existing.getMaritalstatuscode());
	    history.setIfsccode(existing.getIfsccode());
	    history.setPpbaccountnumber(existing.getPpbaccountnumber());
	    history.setBranchname(existing.getBranchname());
	    history.setRelhsnumber(existing.getRelhsnumber());
	    history.setAadharno(existing.getAadharno());
	    history.setDependentname(existing.getDependentname());
	    history.setDependentrelation(existing.getDependentrelation());

	    // Date fields
	    
	    history.setDateofbirth(existing.getDateofbirth());
	    history.setDateofappointment(existing.getDateofappointment());
	    history.setCessationdate(existing.getCessationdate());
	    history.setDeathdate(existing.getDeathdate());
	    history.setPensionstartdate(existing.getPensionstartdate());
	    history.setEfpdate(existing.getEfpdate());
	    history.setDependentdob(existing.getDependentdob());

	    // Numeric fields	    
	    history.setNetqualifyingservice(existing.getNetqualifyingservice());
	    history.setBankid(existing.getBankid());
	    history.setPdlastbasicpay(existing.getPdlastbasicpay());
	    history.setPensionamount(existing.getPensionamount());
	    history.setEfpamount(existing.getEfpamount());
	    history.setNfpamount(existing.getNfpamount());
	    history.setCommutedpension(existing.getCommutedpension());
	    
	    history.setRecordid(existing.getRecordid());

	    penHistoryRepo.save(history);

	    // 3️⃣ Update ONLY changed fields
	    if (pensionerObj.getPpozonecode() != null)
	        existing.setPpozonecode(pensionerObj.getPpozonecode());

	    if (pensionerObj.getUnitid() != null)
	        existing.setUnitid(pensionerObj.getUnitid());

	    if (pensionerObj.getUnitname() != null)
	        existing.setUnitname(pensionerObj.getUnitname());

	    if (pensionerObj.getPensionerid() != null)
	        existing.setPensionerid(pensionerObj.getPensionerid());

	    if (pensionerObj.getPensiontypecode() != null)
	        existing.setPensiontypecode(pensionerObj.getPensiontypecode());

	    if (pensionerObj.getOldpponumber() != null)
	        existing.setOldpponumber(pensionerObj.getOldpponumber());

	    if (pensionerObj.getPponumber() != null)
	        existing.setPponumber(pensionerObj.getPponumber());

	    if (pensionerObj.getDebitzonecode() != null)
	        existing.setDebitzonecode(pensionerObj.getDebitzonecode());

	    if (pensionerObj.getEmpname() != null)
	        existing.setEmpname(pensionerObj.getEmpname());

	    if (pensionerObj.getGender() != null)
	        existing.setGender(pensionerObj.getGender());

	    if (pensionerObj.getScreasoncode() != null)
	        existing.setScreasoncode(pensionerObj.getScreasoncode());

	    if (pensionerObj.getDepartmentcode() != null)
	        existing.setDepartmentcode(pensionerObj.getDepartmentcode());

	    if (pensionerObj.getDepartmentname() != null)
	        existing.setDepartmentname(pensionerObj.getDepartmentname());

	    if (pensionerObj.getDesignationcode() != null)
	        existing.setDesignationcode(pensionerObj.getDesignationcode());

	    if (pensionerObj.getDesignationname() != null)
	        existing.setDesignationname(pensionerObj.getDesignationname());

	    if (pensionerObj.getStaffcategorycode() != null)
	        existing.setStaffcategorycode(pensionerObj.getStaffcategorycode());

	    if (pensionerObj.getMaritalstatuscode() != null)
	        existing.setMaritalstatuscode(pensionerObj.getMaritalstatuscode());

	    if (pensionerObj.getIfsccode() != null)
	        existing.setIfsccode(pensionerObj.getIfsccode());

	    if (pensionerObj.getPpbaccountnumber() != null)
	        existing.setPpbaccountnumber(pensionerObj.getPpbaccountnumber());

	    if (pensionerObj.getBranchname() != null)
	        existing.setBranchname(pensionerObj.getBranchname());

	    if (pensionerObj.getRelhsnumber() != null)
	        existing.setRelhsnumber(pensionerObj.getRelhsnumber());

	    if (pensionerObj.getAadharno() != null)
	        existing.setAadharno(pensionerObj.getAadharno());

	    if (pensionerObj.getDependentname() != null)
	        existing.setDependentname(pensionerObj.getDependentname());

	    if (pensionerObj.getDependentrelation() != null)
	        existing.setDependentrelation(pensionerObj.getDependentrelation());

	    // Date fields
	    if (pensionerObj.getDateofbirth() != null)
	        existing.setDateofbirth(pensionerObj.getDateofbirth());

	    if (pensionerObj.getDateofappointment() != null)
	        existing.setDateofappointment(pensionerObj.getDateofappointment());

	    if (pensionerObj.getCessationdate() != null)
	        existing.setCessationdate(pensionerObj.getCessationdate());

	    if (pensionerObj.getDeathdate() != null)
	        existing.setDeathdate(pensionerObj.getDeathdate());

	    if (pensionerObj.getPensionstartdate() != null)
	        existing.setPensionstartdate(pensionerObj.getPensionstartdate());

	    if (pensionerObj.getEfpdate() != null)
	        existing.setEfpdate(pensionerObj.getEfpdate());

	    if (pensionerObj.getDependentdob() != null)
	        existing.setDependentdob(pensionerObj.getDependentdob());

	    // Numeric fields
	    if (pensionerObj.getNetqualifyingservice() != 0)
	        existing.setNetqualifyingservice(pensionerObj.getNetqualifyingservice());

	    if (pensionerObj.getBankid() != 0)
	        existing.setBankid(pensionerObj.getBankid());

	    if (pensionerObj.getPdlastbasicpay() != 0)
	        existing.setPdlastbasicpay(pensionerObj.getPdlastbasicpay());

	    if (pensionerObj.getPensionamount() != 0)
	        existing.setPensionamount(pensionerObj.getPensionamount());

	    if (pensionerObj.getEfpamount() != 0)
	        existing.setEfpamount(pensionerObj.getEfpamount());

	    if (pensionerObj.getNfpamount() != 0)
	        existing.setNfpamount(pensionerObj.getNfpamount());

	    if (pensionerObj.getCommutedpension() != 0)
	        existing.setCommutedpension(pensionerObj.getCommutedpension());

	    // (repeat for allowed fields)

	    // 4️⃣ Save updated record
	    return pensionerRepo.save(existing);
	}

		
	
}
