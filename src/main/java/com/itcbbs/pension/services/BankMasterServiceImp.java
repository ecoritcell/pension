package com.itcbbs.pension.services;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.itcbbs.pension.dao.BankMaster;
import com.itcbbs.pension.repository.BankMasterRepository;

@Service
public class BankMasterServiceImp implements BankMasterService{

	@Autowired 
	private BankMasterRepository bmr;

	@Transactional
	public List<BankMaster> getAllBankMaster() {		
		List<BankMaster> bankMasterList = bmr.findAll();	
		return bankMasterList;
	}
	
	
}
