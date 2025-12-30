package com.itcbbs.pension;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.itcbbs.pension.dao.Pensioner;
import com.itcbbs.pension.dao.Scroll;
import com.itcbbs.pension.services.PensionerServiceImp;
import com.itcbbs.pension.util.AppConstants;

@RestController
@RequestMapping("/pensionmaster")

public class PensionerController {
	
	@Autowired
	PensionerServiceImp ps;
	
	@PostMapping("/insertpensioner")
	public Map<String, Object> insertPensioner(@RequestBody Pensioner pendao){
		
		System.out.println("Pensioner Name = "+pendao.getEmpname());
		Map<String, Object> response = new HashMap<>();
		
		Pensioner pensionerobj = ps.insertNewPensioner(pendao);
		 if(pensionerobj == null) {
			 response.put("status", "error");
			  response.put("message", "Exception occured");
		  } else {
		  
			  response.put("status", "success");
			  response.put("pensioner", pensionerobj);
		  }
		return response;
	}
	
	@GetMapping("/getAllPensioners")
	public Map<String, Object> getAllPensioners(@RequestParam("currentpage") int  currentpage ){
		
		System.out.println("inside getAllPensioners");		
		/* String currpage = (String) request.get("currentpage"); */
		System.out.println("currpage = "+currentpage);		
		
		Map<String, Object> response = new HashMap<>();
		response.put("status", "error");
		
		try {
			
			int total_pensioners = ps.getPensionerCount();
			System.out.println("total_rec = "+total_pensioners);
			if(total_pensioners>0) {
				System.out.println("total_rec = "+total_pensioners);				
				List<Pensioner> penList = ps.getAllPensioners();
				 if(penList == null) {
						System.out.println("total_rec = "+total_pensioners);
					 //System.out.println("penList size="+penList.size());
						//System.out.println("total_rec = "+total_pensioners);
					 response.put("status", "error");
					  response.put("message", "Exception occured");
				  } else {
				  
					  //System.out.println("penList size="+penList.size());
					  response.put("status", "success");
					  response.put("data", penList);
					  response.put("msg", "data exist");
					  response.put("tot_pen", total_pensioners);
				  }
			}else {
				
				System.out.println("no data");
				response.put("status", "success");
				response.put("msg", "no data");
			}
			
		} catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
			response.put("status", "error");
			response.put("msg", "exception occured.");			
		}
				
        return response;
    }		
		
	@GetMapping("/getPensionerDetails")
	public Map<String, Object> getPensionerDetails(@RequestParam("pponoold") String ppono ){
		
		System.out.println("inside getPensionerDetails");		
		/* String currpage = (String) request.get("currentpage"); */
		System.out.println("PPONo = "+ppono);		
		
		Map<String, Object> response = new HashMap<>();
		response.put("status", "error");
		
		List<Pensioner> penList = ps.getPensionerDetails(ppono);
		 if(penList == null || penList.size()==0) {
			  //System.out.println("penList size="+penList.size());

			  response.put("status", "error");
			  response.put("msg", "no data");
		  } else {
		  
			  System.out.println("penList size="+penList.size());
			  response.put("status", "success");
			  response.put("data", penList);
			  response.put("msg", "data exist");
		  }
		return response;
	}		  
}
