package com.itcbbs.pension.dao;

import java.sql.Date;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "bankmaster")
public class BankMaster {

	@Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
	private int bankid;
	private String bankcode;
	private String bankname;
	private Date creationdate;
	private Date lastupdated;
	
	public BankMaster() {
		super();
		// TODO Auto-generated constructor stub
	}

	public int getBankid() {
		return bankid;
	}

	public void setBankid(int bankid) {
		this.bankid = bankid;
	}

	public String getBankcode() {
		return bankcode;
	}

	public void setBankcode(String bankcode) {
		this.bankcode = bankcode;
	}

	public String getBankname() {
		return bankname;
	}

	public void setBankname(String bankname) {
		this.bankname = bankname;
	}

	public Date getCreationdate() {
		return creationdate;
	}

	public void setCreationdate(Date creationdate) {
		this.creationdate = creationdate;
	}

	public Date getLastupdated() {
		return lastupdated;
	}

	public void setLastupdated(Date lastupdated) {
		this.lastupdated = lastupdated;
	}

	@Override
	public String toString() {
		return "BankMaster [bankid=" + bankid + ", bankcode=" + bankcode + ", bankname=" + bankname + ", creationdate="
				+ creationdate + ", lastupdated=" + lastupdated + "]";
	}
	  
	
}
