############################  证监会概览-风险预警 START        ############################################################################################################################################

select 
	r.warning_date as warningDate,
	bond_short_name as bondShortName,
	CASE
	WHEN warning_type = 1 THEN
	 '到期'
	WHEN warning_type = 2 THEN
	 '行权'
	WHEN warning_type = 3 THEN
	 '付息' 
	ELSE '其他'
	END as warningType,
	com_chi_name as comChiName,
	w.tempName as tempName
from warning_bond_calendar r
LEFT JOIN (
select a.com_uni_code,a.bond_uni_code,GROUP_CONCAT(distinct com_label_name) tempName  from warning_bond_calendar_flow a 
inner join warning_com_label_map b on  a.com_uni_code= b.com_uni_code 
where  a.deleted =0 and asset_disposal =1 and negative =1   
GROUP BY a.com_uni_code,a.bond_uni_code) w on
w.bond_uni_code = r.bond_uni_code
where deleted =1 and public_status =1 and w.tempName is not null
order by warning_date desc;

############################  证监会概览-风险预警 END        ############################################################################################################################################