package com.itcbbs.pension;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.lowagie.text.*;
import com.lowagie.text.pdf.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.itcbbs.pension.dao.AllBankRbidataProjection;
import com.itcbbs.pension.services.RbiDMSService;

import jakarta.servlet.http.HttpServletResponse;

@Controller
@RequestMapping("/report")
public class PdfController {

	@Autowired
	RbiDMSService rds;
	
	@GetMapping("/downloadRbiPdfReport")
	public void downloadPdfReport(@RequestParam("rbiperiod") String rbiperiod, HttpServletResponse response) throws IOException {

	    response.setContentType("application/pdf");
	    response.setHeader("Content-Disposition", "attachment; filename=report_" + rbiperiod + ".pdf");

	    
	    try {

		    // Fetch data
		    List<AllBankRbidataProjection> dataList = rds.getAllBankRbiDataByPeriod(rbiperiod);		    

		    if(dataList.size()>0) {
		    	
		    	Map<String, List<AllBankRbidataProjection>> groupedData = new HashMap<>();
		    	for (AllBankRbidataProjection allBankRbidataProjection : dataList) {
		    		
		    		if(!groupedData.containsKey(allBankRbidataProjection.getBankname())){
		    			groupedData.put(allBankRbidataProjection.getBankname(), new ArrayList<>());
		    		}
		    		groupedData.get(allBankRbidataProjection.getBankname()).add(allBankRbidataProjection);					
				}
		    	
		    	System.out.println("groupedData = "+groupedData);
		    	
		    	 Document document = new Document();
		         PdfWriter.getInstance(document, response.getOutputStream());
		         document.open();
			     
		         Font titleFont = new Font(Font.HELVETICA, 16, Font.BOLD);
			     groupedData.forEach((bank,records)->{
			    	
						Paragraph title = new Paragraph("Name of the bank: " +bank + ", For Month: " + rbiperiod + ")",titleFont);
						title.setAlignment(Element.ALIGN_CENTER);
						document.add(title);
						document.add(new Paragraph(" "));

						PdfPTable table = new PdfPTable(6);
						table.setWidthPercentage(100f);
						/* table.setSpacingBefore(10f); */

						table.addCell("SL NO");
						table.addCell("DATE OF TRANSACTION");
						table.addCell("DATE OF SETTLEMENT");
						table.addCell("RECEIPT AMOUNT");
						table.addCell("PAYMENT AMOUNT");
						table.addCell("NET AMOUNT");

						int tempslno = 0;
						for (AllBankRbidataProjection row : records) {
							tempslno ++;							
							table.addCell(Integer.toString(tempslno));
							table.addCell(row.getTransdate());
							table.addCell(row.getSettlementdate());
							table.addCell(row.getReceiptamt());
							table.addCell(row.getPaymentamt());
							table.addCell(row.getNetpaidamt());
						}

						 document.add(table); 
			    	 
			     });
			    
		        document.close();
		    	
		    }else {
		    	
		    	 Document document = new Document();
		         PdfWriter.getInstance(document, response.getOutputStream());
		         document.open();
		         
		         Paragraph title = new Paragraph("No Data Found.");
			     title.setAlignment(Element.ALIGN_CENTER);
			     document.add(title);
			     document.close();
		    }
	    	

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	}
	
}
