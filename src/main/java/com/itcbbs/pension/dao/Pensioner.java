package com.itcbbs.pension.dao;

import java.sql.Date;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name="pensionmaster")
public class Pensioner {
	
	
	  @Id
	  @GeneratedValue(strategy = GenerationType.IDENTITY)
	  private int recordid;
	  private String ppozonecode;
	  private String unitid;
	  private String unitname;
	  private String pensionerid;
	  private String pensiontypecode;
	  private String oldpponumber;
	  private String pponumber;
	  private String debitzonecode;
	  private String empname;
	  private String gender;
	  private String screasoncode;
	  private Date dateofbirth; //date
	  private Date dateofappointment; //date
	  private Date cessationdate; //date
	  private Date deathdate;//date
	  private double netqualifyingservice;
	  private String departmentcode;
	  private String departmentname;
	  private String designationcode;
	  private String designationname;
	  private String staffcategorycode;
	  private Date pensionstartdate; //date
	  private String maritalstatuscode;
	  private int bankid;
	  private String ifsccode;
	  private String ppbaccountnumber;
	  private String branchname;
	  private int pdlastbasicpay;
	  private int pensionamount;
	  private int efpamount;	  
	  private Date efpdate; //date
	  private int nfpamount;
	  private String relhsnumber;
	  private String aadharno;
	  private int commutedpension;
	  private String dependentname;
	  private Date dependentdob; //date
	  private String dependentrelation;
	  private Date lastupdated; //date
	  private Date creationdate; //date


	  		 	  		 	  	  
	  public Pensioner() {
		super();
		// TODO Auto-generated constructor stub
	}



	  public int getRecordid() {
		  return recordid;
	  }



	  public void setRecordid(int recordid) {
		  this.recordid = recordid;
	  }



	  public String getPpozonecode() {
		  return ppozonecode;
	  }



	  public void setPpozonecode(String ppozonecode) {
		  this.ppozonecode = ppozonecode;
	  }



	  public String getUnitid() {
		  return unitid;
	  }



	  public void setUnitid(String unitid) {
		  this.unitid = unitid;
	  }



	  public String getUnitname() {
		  return unitname;
	  }



	  public void setUnitname(String unitname) {
		  this.unitname = unitname;
	  }



	  public String getPensionerid() {
		  return pensionerid;
	  }



	  public void setPensionerid(String pensionerid) {
		  this.pensionerid = pensionerid;
	  }



	  public String getPensiontypecode() {
		  return pensiontypecode;
	  }



	  public void setPensiontypecode(String pensiontypecode) {
		  this.pensiontypecode = pensiontypecode;
	  }



	  public String getOldpponumber() {
		  return oldpponumber;
	  }



	  public void setOldpponumber(String oldpponumber) {
		  this.oldpponumber = oldpponumber;
	  }



	  public String getPponumber() {
		  return pponumber;
	  }



	  public void setPponumber(String pponumber) {
		  this.pponumber = pponumber;
	  }



	  public String getDebitzonecode() {
		  return debitzonecode;
	  }



	  public void setDebitzonecode(String debitzonecode) {
		  this.debitzonecode = debitzonecode;
	  }



	  public String getEmpname() {
		  return empname;
	  }



	  public void setEmpname(String empname) {
		  this.empname = empname;
	  }



	  public String getGender() {
		  return gender;
	  }



	  public void setGender(String gender) {
		  this.gender = gender;
	  }



	  public String getScreasoncode() {
		  return screasoncode;
	  }



	  public void setScreasoncode(String screasoncode) {
		  this.screasoncode = screasoncode;
	  }



	  public Date getDateofbirth() {
		  return dateofbirth;
	  }



	  public void setDateofbirth(Date dateofbirth) {
		  this.dateofbirth = dateofbirth;
	  }



	  public Date getDateofappointment() {
		  return dateofappointment;
	  }



	  public void setDateofappointment(Date dateofappointment) {
		  this.dateofappointment = dateofappointment;
	  }



	  public Date getCessationdate() {
		  return cessationdate;
	  }



	  public void setCessationdate(Date cessationdate) {
		  this.cessationdate = cessationdate;
	  }



	  public Date getDeathdate() {
		  return deathdate;
	  }



	  public void setDeathdate(Date deathdate) {
		  this.deathdate = deathdate;
	  }



	  public double getNetqualifyingservice() {
		  return netqualifyingservice;
	  }



	  public void setNetqualifyingservice(double netqualifyingservice) {
		  this.netqualifyingservice = netqualifyingservice;
	  }



	  public String getDepartmentcode() {
		  return departmentcode;
	  }



	  public void setDepartmentcode(String departmentcode) {
		  this.departmentcode = departmentcode;
	  }



	  public String getDepartmentname() {
		  return departmentname;
	  }



	  public void setDepartmentname(String departmentname) {
		  this.departmentname = departmentname;
	  }



	  public String getDesignationcode() {
		  return designationcode;
	  }



	  public void setDesignationcode(String designationcode) {
		  this.designationcode = designationcode;
	  }



	  public String getDesignationname() {
		  return designationname;
	  }



	  public void setDesignationname(String designationname) {
		  this.designationname = designationname;
	  }



	  public String getStaffcategorycode() {
		  return staffcategorycode;
	  }



	  public void setStaffcategorycode(String staffcategorycode) {
		  this.staffcategorycode = staffcategorycode;
	  }



	  public Date getPensionstartdate() {
		  return pensionstartdate;
	  }



	  public void setPensionstartdate(Date pensionstartdate) {
		  this.pensionstartdate = pensionstartdate;
	  }



	  public String getMaritalstatuscode() {
		  return maritalstatuscode;
	  }



	  public void setMaritalstatuscode(String maritalstatuscode) {
		  this.maritalstatuscode = maritalstatuscode;
	  }



	  public int getBankid() {
		  return bankid;
	  }



	  public void setBankid(int bankid) {
		  this.bankid = bankid;
	  }



	  public String getIfsccode() {
		  return ifsccode;
	  }



	  public void setIfsccode(String ifsccode) {
		  this.ifsccode = ifsccode;
	  }



	  public String getPpbaccountnumber() {
		  return ppbaccountnumber;
	  }



	  public void setPpbaccountnumber(String ppbaccountnumber) {
		  this.ppbaccountnumber = ppbaccountnumber;
	  }



	  public String getBranchname() {
		  return branchname;
	  }



	  public void setBranchname(String branchname) {
		  this.branchname = branchname;
	  }



	  public int getPdlastbasicpay() {
		  return pdlastbasicpay;
	  }



	  public void setPdlastbasicpay(int pdlastbasicpay) {
		  this.pdlastbasicpay = pdlastbasicpay;
	  }



	  public int getPensionamount() {
		  return pensionamount;
	  }



	  public void setPensionamount(int pensionamount) {
		  this.pensionamount = pensionamount;
	  }



	  public int getEfpamount() {
		  return efpamount;
	  }



	  public void setEfpamount(int efpamount) {
		  this.efpamount = efpamount;
	  }



	  public Date getEfpdate() {
		  return efpdate;
	  }



	  public void setEfpdate(Date efpdate) {
		  this.efpdate = efpdate;
	  }



	  public int getNfpamount() {
		  return nfpamount;
	  }



	  public void setNfpamount(int nfpamount) {
		  this.nfpamount = nfpamount;
	  }



	  public String getRelhsnumber() {
		  return relhsnumber;
	  }



	  public void setRelhsnumber(String relhsnumber) {
		  this.relhsnumber = relhsnumber;
	  }



	  public String getAadharno() {
		  return aadharno;
	  }



	  public void setAadharno(String aadharno) {
		  this.aadharno = aadharno;
	  }



	  public int getCommutedpension() {
		  return commutedpension;
	  }



	  public void setCommutedpension(int commutedpension) {
		  this.commutedpension = commutedpension;
	  }



	  public String getDependentname() {
		  return dependentname;
	  }



	  public void setDependentname(String dependentname) {
		  this.dependentname = dependentname;
	  }



	  public Date getDependentdob() {
		  return dependentdob;
	  }



	  public void setDependentdob(Date dependentdob) {
		  this.dependentdob = dependentdob;
	  }



	  public String getDependentrelation() {
		  return dependentrelation;
	  }



	  public void setDependentrelation(String dependentrelation) {
		  this.dependentrelation = dependentrelation;
	  }



	  public Date getLastupdated() {
		  return lastupdated;
	  }



	  public void setLastupdated(Date lastupdated) {
		  this.lastupdated = lastupdated;
	  }



	  public Date getCreationdate() {
		  return creationdate;
	  }



	  public void setCreationdate(Date creationdate) {
		  this.creationdate = creationdate;
	  }



	  @Override
	  public String toString() {
		return "Pensioner [recordid=" + recordid + ", ppozonecode=" + ppozonecode + ", unitid=" + unitid + ", unitname="
				+ unitname + ", pensionerid=" + pensionerid + ", pensiontypecode=" + pensiontypecode + ", oldpponumber="
				+ oldpponumber + ", pponumber=" + pponumber + ", debitzonecode=" + debitzonecode + ", empname="
				+ empname + ", gender=" + gender + ", screasoncode=" + screasoncode + ", dateofbirth=" + dateofbirth
				+ ", dateofappointment=" + dateofappointment + ", cessationdate=" + cessationdate + ", deathdate="
				+ deathdate + ", netqualifyingservice=" + netqualifyingservice + ", departmentcode=" + departmentcode
				+ ", departmentname=" + departmentname + ", designationcode=" + designationcode + ", designationname="
				+ designationname + ", staffcategorycode=" + staffcategorycode + ", pensionstartdate="
				+ pensionstartdate + ", maritalstatuscode=" + maritalstatuscode + ", bankid=" + bankid + ", ifsccode="
				+ ifsccode + ", ppbaccountnumber=" + ppbaccountnumber + ", branchname=" + branchname
				+ ", pdlastbasicpay=" + pdlastbasicpay + ", pensionamount=" + pensionamount + ", efpamount=" + efpamount
				+ ", efpdate=" + efpdate + ", nfpamount=" + nfpamount + ", relhsnumber=" + relhsnumber + ", aadharno="
				+ aadharno + ", commutedpension=" + commutedpension + ", dependentname=" + dependentname
				+ ", dependentdob=" + dependentdob + ", dependentrelation=" + dependentrelation + ", lastupdated="
				+ lastupdated + ", creationdate=" + creationdate + "]";
	  }


}
