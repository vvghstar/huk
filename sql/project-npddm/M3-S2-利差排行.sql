############################  证监会概览产业债利差 START        ############################################################################################################################################

select 
	row_number() over (ORDER BY interest_date desc)  AS rank1,
	com_uni_name as comUniName,
	com_rating as comRating,
	CASE
	WHEN enterprise_type = 1 THEN
	 '中央国有企业'
	WHEN enterprise_type = 2 THEN
	 '地方国有企业'
	WHEN enterprise_type = 3 THEN
	 '集体企业'
	WHEN enterprise_type = 4 THEN
	 '中外合资企业'
	WHEN enterprise_type = 5 THEN
	 '外商独资企业'
	WHEN enterprise_type = 6 THEN
	 '民营企业'
	WHEN enterprise_type = 7 THEN
	 '公众企业'
	WHEN enterprise_type = 8 THEN
	 '国有企业'
	WHEN enterprise_type = 9 THEN
	 '民营相对控股企业'
	WHEN enterprise_type = 10 THEN
	 '国有相对控股企业'
	WHEN enterprise_type = 11 THEN
	 '其他分类'
	WHEN enterprise_type = 12 THEN
	 '中资企业' 
	ELSE '中资企业'
	END as enterpriseType,
	industry_name1 as industryName1,
	credit_interest as creditInterest
FROM com_interest_indu_hist  
where is_deleted =0 
	and credit_interest is not null 
	and  interest_date = STR_TO_DATE('2020-12-31','%Y-%m-%d')
ORDER BY interest_date desc;

############################  证监会概览产业债利差 END        ############################################################################################################################################


############################  证监会概览-利差排行-城投债 START        ############################################################################################################################################

select 
	row_number() over (ORDER BY interest_date desc)  AS rank1,
	com_uni_name as comUniName,
	com_rating as comRating,
	area_name1 as areaName1,
	real_ctrl_name as realCtrlName,
	credit_interest as creditInterest
from com_interest_ctz_hist 
where is_deleted =0 
	and credit_interest is not null   
	and  interest_date = STR_TO_DATE('2020-12-31','%Y-%m-%d')
ORDER BY interest_date desc;

############################  证监会概览-利差排行-城投债 END        ############################################################################################################################################
