package com.itcbbs.pension.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import com.itcbbs.pension.dao.BankMaster;

@Repository
public interface BankMasterRepository extends JpaRepository<BankMaster, Integer>{

	@Override
	public List<BankMaster> findAll();	
	
}
