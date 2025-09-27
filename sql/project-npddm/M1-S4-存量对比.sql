############################  存量对比 START       ############################################################################################################################################
-- 查询发行人迄今为止已发行债券的'交易所存量' '银行间存量' '存量债合计'以及对应的排名。默认按'存量债合计'排序排名
-- 查询所需字段的基础表
WITH base_tab AS (
	SELECT 
		com_uni_code,                            -- 发行人统一编码
		iss_name,                                -- 发行人
		bond_uni_code,                           -- 债券统一编码
		new_size,                                -- 最新规模
		actu_iss_amut,                           -- 发行规模
		if(new_size IS NOT NULL, new_size, if(actu_iss_amut IS NOT NULL, actu_iss_amut, 0.0000 ))
		AS actu_iss_amut_modify,                  -- 发行规模与最新规模 混合
		sec_mar_par,                             -- 交易市场 1, 2 合并为“交易所”；3 = 银行间
		CASE WHEN sec_mar_par in ('1','2') THEN '1'
				 WHEN sec_mar_par = '3' THEN '3' 
		END AS sec_mar_par_modify                -- 交易市场 1=交易所;3 = 银行间
	FROM t_bond_basic_info
	WHERE info_state = 1
		AND curr_status = 1
		AND del_status = 1
		AND sec_mar_par IN ('1','2','3')
		AND iss_name IS NOT NULL
),
-- 通过(发行人与交易市场)分组，并统计每个发行人不同交易市场下的存量规模和债券种类
conver_tab AS (
	SELECT 
		com_uni_code,                                      -- 发行人统一编码
		MAX(iss_name) AS iss_name,                         -- 发行人
		sec_mar_par_modify,                                -- 交易市场 1=交易所;3 = 银行间
		COUNT(bond_uni_code) AS bond_uni_code_kind,        -- 债券种类
		SUM(actu_iss_amut_modify) AS actu_iss_amut_modify  -- 存量规模
	FROM base_tab 
	GROUP BY com_uni_code, sec_mar_par_modify
),
-- 统计每个发行人不同交易市场下的存量规模  行转列操作
show_tab AS (
	SELECT 
		com_uni_code AS comUniCode,                           -- 主体唯一编码
		MAX(iss_name) AS comFullName,                         -- 主体全称
		IFNULL(MAX( CASE sec_mar_par_modify WHEN '1' THEN IFNULL(actu_iss_amut_modify, 0) END ), 0 ) 
		AS exchangeExistenceAmt,                              -- 交易所存量
		IFNULL(MAX( CASE sec_mar_par_modify WHEN '3' THEN IFNULL(actu_iss_amut_modify, 0) END ), 0 ) 
		AS interBankExistenceAmt,                             -- 银行间存量
		(IFNULL(MAX( CASE sec_mar_par_modify WHEN '1' THEN IFNULL(actu_iss_amut_modify, 0) END ), 0 ) + IFNULL(MAX( CASE sec_mar_par_modify WHEN '3' THEN IFNULL(actu_iss_amut_modify, 0) END ), 0 )) 
		AS totalExistenceAmt                                 -- 存量合计
	FROM  conver_tab 
	GROUP BY com_uni_code
),
-- 统计每个发行人不同交易市场下的存量规模  按'存量债合计'排序排名
final_tab AS (
	SELECT 
		row_number() over (ORDER BY totalExistenceAmt DESC)  
		AS rank1,                             -- 排名
		comUniCode,                           -- 主体唯一编码
		comFullName,                          -- 主体全称
		exchangeExistenceAmt,                 -- 交易所存量
		interBankExistenceAmt,                -- 银行间存量
		totalExistenceAmt                     -- 存量合计
	FROM show_tab 
)
select * from final_tab ORDER BY totalExistenceAmt DESC
;
############################  存量对比 END        ############################################################################################################################################
