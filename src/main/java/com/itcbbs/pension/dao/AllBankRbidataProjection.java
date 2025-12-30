package com.itcbbs.pension.dao;

public interface AllBankRbidataProjection {

	int getBankid();
	String getBankname();
	String getRbidmaperiod();
	String getTransdate();
	String getSettlementdate();
	String getReceiptamt();
	String getPaymentamt();
	String getNetpaidamt();
}
