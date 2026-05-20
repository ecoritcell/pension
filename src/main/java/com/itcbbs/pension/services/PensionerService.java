package com.itcbbs.pension.services;

import java.util.List;

import com.itcbbs.pension.dao.Pensioner;

public interface PensionerService {
	

	public Pensioner partialUpdatePensioner(Integer recordid, Pensioner pensionerObj);
	
	/* public Pensioner checkPensioner(Pensioner pensionerObj); */
	public List<Pensioner> getAllPensioners(int currentpage,int page_size);
	
	public int getPensionerCount();
	
	public List<Pensioner> getPensionerDetails(String ppono);
	
	public Pensioner updateWithHistory(Integer recordid, Pensioner pensionerObj);
}
