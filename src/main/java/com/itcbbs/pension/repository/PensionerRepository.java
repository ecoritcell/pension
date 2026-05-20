package com.itcbbs.pension.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.query.Procedure;
import org.springframework.stereotype.Repository;

import com.itcbbs.pension.dao.Pensioner;

@Repository
public interface PensionerRepository extends JpaRepository<Pensioner, Integer>{
	
	@Override
	public List<Pensioner> findAll();
	
	@Procedure(procedureName = "getAllPensioners")
	List<Pensioner> getAllPensioners(int pagesize, int offset);
	
	@Procedure(procedureName = "getPensionerDetails")
	List<Pensioner> getPensionerDetails(String ppono);

	@Procedure(procedureName = "getPensionerCount")
	public int getPensionerCount();

}
