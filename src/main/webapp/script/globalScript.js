function formatCustomDate(strdate){
	
	var formattedDate = "";
	if(strdate.length == 8){
		
		let year = strdate.substring(0,4);
		let month = strdate.substring(4,6);
		let date = strdate.substring(6,8);
		formattedDate = date + "-" + month + "-" + year;
	}
		
	return formattedDate;
}


function formatToUIDate(strdate){
	
	var formattedDate = "";
	if(strdate.length == 8){
		
		let year = strdate.substring(0,4);
		let month = strdate.substring(4,6);
		let date = strdate.substring(6,8);
		formattedDate = year + "-" + month + "-" + date;
	}
		
	return formattedDate;
}