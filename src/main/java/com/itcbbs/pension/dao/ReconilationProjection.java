package com.itcbbs.pension.dao;

public interface ReconilationProjection {
	
	int getBankid();
	String getBankname();
	String getScrollyearmonth();
	String getBanktransactiondate();
	String getRbidmaperiod();
	String getTransdate();
	long getTotalbankrecovery();
	long getTotalbanknet();
	long getTotalrbirecovery();
	long getTotalrbinet();
	
}
