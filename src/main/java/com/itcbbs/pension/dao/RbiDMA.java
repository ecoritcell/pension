package com.itcbbs.pension.dao;

import java.sql.Date;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "rbidma")
public class RbiDMA {

	@Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
	  private Integer recordid;	  
	  private int bankid;
	  private String rbidmaperiod;
	  private String transdate;
	  private String settlementdate;
	  private int receiptamt;
	  private int paymentamt;
	  private int netpaidamt;
	  private int isconfirmed;
	  private Date creationdate;
	  private Date lastupdate;
	public RbiDMA() {
		super();
		// TODO Auto-generated constructor stub
	}

	
	public Integer getRecordid() {
		return recordid;
	}


	public void setRecordid(Integer recordid) {
		this.recordid = recordid;
	}


	public int getBankid() {
		return bankid;
	}
	public void setBankid(int bankid) {
		this.bankid = bankid;
	}

	public String getRbidmaperiod() {
		return rbidmaperiod;
	}
	public void setRbidmaperiod(String rbidmaperiod) {
		this.rbidmaperiod = rbidmaperiod;
	}
	public String getTransdate() {
		return transdate;
	}
	public void setTransdate(String transdate) {
		this.transdate = transdate;
	}
	public String getSettlementdate() {
		return settlementdate;
	}
	public void setSettlementdate(String settlementdate) {
		this.settlementdate = settlementdate;
	}
	public int getReceiptamt() {
		return receiptamt;
	}
	public void setReceiptamt(int receiptamt) {
		this.receiptamt = receiptamt;
	}
	public int getPaymentamt() {
		return paymentamt;
	}
	public void setPaymentamt(int paymentamt) {
		this.paymentamt = paymentamt;
	}
	public int getNetpaidamt() {
		return netpaidamt;
	}
	public void setNetpaidamt(int netpaidamt) {
		this.netpaidamt = netpaidamt;
	}
	public int getIsconfirmed() {
		return isconfirmed;
	}
	public void setIsconfirmed(int isconfirmed) {
		this.isconfirmed = isconfirmed;
	}
	public Date getCreationdate() {
		return creationdate;
	}
	public void setCreationdate(Date creationdate) {
		this.creationdate = creationdate;
	}
	public Date getLastupdate() {
		return lastupdate;
	}
	public void setLastupdate(Date lastupdate) {
		this.lastupdate = lastupdate;
	}
	@Override
	public String toString() {
		return "RbiDMA [recordid=" + recordid + ", bankid=" + bankid + ", rbidmaperiod=" + rbidmaperiod + ", transdate="
				+ transdate + ", settlementdate=" + settlementdate + ", receiptamt=" + receiptamt + ", paymentamt="
				+ paymentamt + ", netpaidamt=" + netpaidamt + ", isconfirmed=" + isconfirmed + ", creationdate="
				+ creationdate + ", lastupdate=" + lastupdate + "]";
	}
	
	  
	  
	  
}
