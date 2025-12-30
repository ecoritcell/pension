package com.itcbbs.pension;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.itcbbs.pension.dao.BankMaster;
import com.itcbbs.pension.services.BankMasterService;

@RestController
@RequestMapping("/bankmaster")
public class BankMasterController {

	@Autowired
	private BankMasterService bms;
	
	@GetMapping("/getAllBankMaster")
    public List<BankMaster> getAllBankMaster() {
		System.out.println("getAllBankMaster called");
        return bms.getAllBankMaster();
    }
	
}
