SELECT  
	tbpi.bond_uni_code AS bondUniCode,                                                                                                                             -- 债券统一编码(t_bond_basic_info)
	tbbi.com_uni_code AS comUniCode,                                                                                                                               -- 发行人统一编码(t_bond_basic_info)
	tbbi.bond_code AS bondCode,                                                                                                                                    -- 债券代码(t_bond_basic_info)
	tbbi.bond_short_name AS bondShortName,                                                                                                                         -- 债券简称(t_bond_basic_info)
	tbbi.iss_sta_par AS issStaPar,                                                                                                                                 -- 发行状态标签(t_bond_basic_info)
	tbbi.iss_name AS issName,                                                                                                                                      -- 发行人(t_bond_basic_info)
	CONCAT(IFNULL(tbpi.plan_iss_scale, '--'), ' ', IFNULL(tbpi.actu_fir_iss_amut, '--'))  AS issAmut,                                                              -- 发行规模(t_bond_primary_info)
	tbpi.bond_matu_des AS bondMatuDes,                                                                                                                             -- 期限(t_bond_primary_info)
	tbbi.sec_mar_par AS secMarPar,                                                                                                                                 -- 市场(t_bond_basic_info)
	CONCAT(IFNULL(tbbi.iss_cred_level, '--'), ' / ', IFNULL(tbbi.bond_cred_level, '--'))  AS credLevel,                                                            -- 主体/债项评级(t_bond_basic_info)
	CONCAT(IFNULL(tbpi.did_interval_low, '--'), '-', IFNULL(tbpi.did_interval_sup, '--'), ' ', IFNULL(tbbi.iss_coup_rate, '--')) AS didInterval,                   -- 利率(t_bond_basic_info;t_bond_primary_info)
	
	CASE tbpi.iss_cls_type 
	WHEN 0 
	THEN 
		IF(DATE_FORMAT(tbpi.stop_bid_start_date,"%m/%d") = DATE_FORMAT(NOW(),"%m/%d"), 
			IFNULL(DATE_FORMAT(tbpi.stop_bid_start_date,"%H:%i"), '--'), 
			IFNULL(DATE_FORMAT(tbpi.stop_bid_start_date,"%m/%d %H:%i"), '--')) 
	WHEN 1 
	THEN 
		IF(DATE_FORMAT(tbpi.book_start_date,"%m/%d") = DATE_FORMAT(NOW(),"%m/%d"), 
			IFNULL(DATE_FORMAT(tbpi.book_start_date,"%H:%i"), '--'), 
			IFNULL(DATE_FORMAT(tbpi.book_start_date,"%m/%d %H:%i"), '--'))
	ELSE
	 '--'
	END AS biddingStartDate,                                                                                                                                        -- 招标时间(t_bond_primary_info)
	CASE tbpi.iss_cls_type 
	WHEN 0 
	THEN 
		IF(DATE_FORMAT(tbpi.stop_bid_end_date,"%m/%d") = DATE_FORMAT(NOW(),"%m/%d"), 
			IFNULL(DATE_FORMAT(tbpi.stop_bid_end_date,"%H:%i"), '--'), 
			IFNULL(DATE_FORMAT(tbpi.stop_bid_end_date,"%m/%d %H:%i"), '--')) 
	WHEN 1 
	THEN 
		IF(DATE_FORMAT(tbpi.book_end_date,"%m/%d") = DATE_FORMAT(NOW(),"%m/%d"), 
			IFNULL(DATE_FORMAT(tbpi.book_end_date,"%H:%i"), '--'), 
			IFNULL(DATE_FORMAT(tbpi.book_end_date,"%m/%d %H:%i"), '--'))
	ELSE
	 '--'
	END AS biddingEndDate,                                                                                                                                         -- 截标时间(t_bond_primary_info)
	DATE_FORMAT(tbbi.list_date,"%Y-%m-%d") AS listDate,                                                                                                            -- 上市日期(t_bond_basic_info)
	CONCAT(DATE_FORMAT(tbbi.iss_start_date,"%m/%d"), '-', DATE_FORMAT(tbbi.iss_end_date,"%m/%d")) AS issDate,                                                                                                    -- 发行日期(t_bond_basic_info)
	tbbi.unde_name AS undeName                                                                                                                                     -- 主承销商(t_bond_basic_info)
FROM t_bond_basic_info tbbi 
JOIN t_bond_primary_info tbpi
ON tbbi.bond_uni_code=tbpi.bond_uni_code
