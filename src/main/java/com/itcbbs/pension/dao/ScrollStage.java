package com.itcbbs.pension.dao;

import java.sql.Date;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "scroll_stage")
public class ScrollStage {

	@Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
	private long recordid;
	private String scrollyearmonth; 
	private int bankid; 
	private String cppcbranchcode;  
	private String cppcbranchname; 
	private String paybranchcode;
	private String paybranchname;   
	private String accountnumber;  
	private String ifsccode;	
	private String pensionersname;	
	private String employeename;  
	private String pponumber;  
	private String newpponumber;  
	private String nameofrailway;  
	private String pensiontype;  
	private int basicpension; 
	private int dearnesspension; 
	private int commutation;
	private int residualpension; 
	private int additionalpension; 
	private int dearnessrelief; 
	private int personalpension; 
	private int medicalallowance; 
	private int otherpayment; 
	private int totalpension; 
	private int recovery; 
	private int incometax; 
	private int netpension; 
	private String payperiod;  
	private String banktransactionnumber;  
	private String banktransactiondate;  
	private Date creationdate; 
	private Date lastupdated;
	public ScrollStage() {
		super();
		// TODO Auto-generated constructor stub
	}
	public long getRecordid() {
		return recordid;
	}
	public void setRecordid(long recordid) {
		this.recordid = recordid;
	}
	public String getScrollyearmonth() {
		return scrollyearmonth;
	}
	public void setScrollyearmonth(String scrollyearmonth) {
		this.scrollyearmonth = scrollyearmonth;
	}
	public int getBankid() {
		return bankid;
	}
	public void setBankid(int bankid) {
		this.bankid = bankid;
	}
	public String getCppcbranchcode() {
		return cppcbranchcode;
	}
	public void setCppcbranchcode(String cppcbranchcode) {
		this.cppcbranchcode = cppcbranchcode;
	}
	public String getCppcbranchname() {
		return cppcbranchname;
	}
	public void setCppcbranchname(String cppcbranchname) {
		this.cppcbranchname = cppcbranchname;
	}
	public String getPaybranchcode() {
		return paybranchcode;
	}
	public void setPaybranchcode(String paybranchcode) {
		this.paybranchcode = paybranchcode;
	}
	public String getPaybranchname() {
		return paybranchname;
	}
	public void setPaybranchname(String paybranchname) {
		this.paybranchname = paybranchname;
	}
	public String getAccountnumber() {
		return accountnumber;
	}
	public void setAccountnumber(String accountnumber) {
		this.accountnumber = accountnumber;
	}
	public String getIfsccode() {
		return ifsccode;
	}
	public void setIfsccode(String ifsccode) {
		this.ifsccode = ifsccode;
	}
	public String getPensionersname() {
		return pensionersname;
	}
	public void setPensionersname(String pensionersname) {
		this.pensionersname = pensionersname;
	}
	public String getEmployeename() {
		return employeename;
	}
	public void setEmployeename(String employeename) {
		this.employeename = employeename;
	}
	public String getPponumber() {
		return pponumber;
	}
	public void setPponumber(String pponumber) {
		this.pponumber = pponumber;
	}
	public String getNewpponumber() {
		return newpponumber;
	}
	public void setNewpponumber(String newpponumber) {
		this.newpponumber = newpponumber;
	}
	public String getNameofrailway() {
		return nameofrailway;
	}
	public void setNameofrailway(String nameofrailway) {
		this.nameofrailway = nameofrailway;
	}
	public String getPensiontype() {
		return pensiontype;
	}
	public void setPensiontype(String pensiontype) {
		this.pensiontype = pensiontype;
	}
	public int getBasicpension() {
		return basicpension;
	}
	public void setBasicpension(int basicpension) {
		this.basicpension = basicpension;
	}
	public int getDearnesspension() {
		return dearnesspension;
	}
	public void setDearnesspension(int dearnesspension) {
		this.dearnesspension = dearnesspension;
	}
	public int getCommutation() {
		return commutation;
	}
	public void setCommutation(int commutation) {
		this.commutation = commutation;
	}
	public int getResidualpension() {
		return residualpension;
	}
	public void setResidualpension(int residualpension) {
		this.residualpension = residualpension;
	}
	public int getAdditionalpension() {
		return additionalpension;
	}
	public void setAdditionalpension(int additionalpension) {
		this.additionalpension = additionalpension;
	}
	public int getDearnessrelief() {
		return dearnessrelief;
	}
	public void setDearnessrelief(int dearnessrelief) {
		this.dearnessrelief = dearnessrelief;
	}
	public int getPersonalpension() {
		return personalpension;
	}
	public void setPersonalpension(int personalpension) {
		this.personalpension = personalpension;
	}
	public int getMedicalallowance() {
		return medicalallowance;
	}
	public void setMedicalallowance(int medicalallowance) {
		this.medicalallowance = medicalallowance;
	}
	public int getOtherpayment() {
		return otherpayment;
	}
	public void setOtherpayment(int otherpayment) {
		this.otherpayment = otherpayment;
	}
	public int getTotalpension() {
		return totalpension;
	}
	public void setTotalpension(int totalpension) {
		this.totalpension = totalpension;
	}
	public int getRecovery() {
		return recovery;
	}
	public void setRecovery(int recovery) {
		this.recovery = recovery;
	}
	public int getIncometax() {
		return incometax;
	}
	public void setIncometax(int incometax) {
		this.incometax = incometax;
	}
	public int getNetpension() {
		return netpension;
	}
	public void setNetpension(int netpension) {
		this.netpension = netpension;
	}
	public String getPayperiod() {
		return payperiod;
	}
	public void setPayperiod(String payperiod) {
		this.payperiod = payperiod;
	}
	public String getBanktransactionnumber() {
		return banktransactionnumber;
	}
	public void setBanktransactionnumber(String banktransactionnumber) {
		this.banktransactionnumber = banktransactionnumber;
	}
	public String getBanktransactiondate() {
		return banktransactiondate;
	}
	public void setBanktransactiondate(String banktransactiondate) {
		this.banktransactiondate = banktransactiondate;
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
		return "Scroll [recordid=" + recordid + ", scrollyearmonth=" + scrollyearmonth + ", bankid=" + bankid
				+ ", bankname="  + ", cppcbranchcode=" + cppcbranchcode + ", cppcbranchname=" + cppcbranchname
				+ ", paybranchcode=" + paybranchcode + ", paybranchname=" + paybranchname + ", accountnumber="
				+ accountnumber + ", ifsccode=" + ifsccode + ", pensionersname=" + pensionersname + ", employeename="
				+ employeename + ", pponumber=" + pponumber + ", newpponumber=" + newpponumber + ", nameofrailway="
				+ nameofrailway + ", pensiontype=" + pensiontype + ", basicpension=" + basicpension
				+ ", dearnesspension=" + dearnesspension + ", commutation=" + commutation + ", residualpension="
				+ residualpension + ", additionalpension=" + additionalpension + ", dearnessrelief=" + dearnessrelief
				+ ", personalpension=" + personalpension + ", medicalallowance=" + medicalallowance + ", otherpayment="
				+ otherpayment + ", totalpension=" + totalpension + ", recovery=" + recovery + ", incometax="
				+ incometax + ", netpension=" + netpension + ", payperiod=" + payperiod + ", banktransactionnumber="
				+ banktransactionnumber + ", banktransactiondate=" + banktransactiondate + ", creationdate="
				+ creationdate + ", lastupdated=" + lastupdated + "]";
	}
	
	
}
