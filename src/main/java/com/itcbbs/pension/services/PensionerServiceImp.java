package com.itcbbs.pension.services;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.itcbbs.pension.dao.Pensioner;
import com.itcbbs.pension.repository.PensionerRepository;
import jakarta.transaction.Transactional;

@Service
public class PensionerServiceImp implements PensionerService {
	
	@Autowired
	PensionerRepository pensionerRepo;
	
	@Transactional
	public Pensioner insertNewPensioner(Pensioner pensionerObj) {
		Pensioner savedPensinerObj = pensionerRepo.save(pensionerObj);
		return savedPensinerObj;
	}

	@Transactional
	public List<Pensioner> getAllPensioners(){
		List<Pensioner> penList= null;
		try {			
			penList = pensionerRepo.getAllPensioners();
			//System.out.println("penList size="+penList.size());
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
		
	
}
