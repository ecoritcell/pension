package com.itcbbs.pension.dao;

public interface BankWiseReportProjection {

	
	 long getBankid();
	String getBankname();
	int getPrev_mon_tot_record();
	int getPrev_mon_tot_ppo();
	int getPrev_mon_tot_accountno();
	int getPrev_mon_noof_over_pay();
	int getPrev_mon_over_pay_amt();
	long getPer_month_tot_netpension();
	
	int getCurr_mon_tot_record();
	int getCurr_mon_tot_ppo();
	int getCurr_mon_tot_accountno();
	int getCurr_mon_noof_over_pay();
	int getCurr_mon_over_pay_amt();
	long getCurr_month_tot_netpension();	
	int getNew_pensionsers();
	
}
