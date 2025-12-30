package com.itcbbs.pension.dao;

public interface BasicReconcilationProjection {
	
	int getBankid();
	String getBankname();
	int getMatched();
	int getUnmatched();
	int getNotinmaster();
}
