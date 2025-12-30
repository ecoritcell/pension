package com.itcbbs.pension.services;

import java.util.List;

import com.itcbbs.pension.dao.Pensioner;

public interface PensionerService {
	
	public Pensioner insertNewPensioner(Pensioner pensionerObj);

	/* public Pensioner checkPensioner(Pensioner pensionerObj); */
	public List<Pensioner> getAllPensioners();
	
	public int getPensionerCount();
	
	public List<Pensioner> getPensionerDetails(String ppono);
}
