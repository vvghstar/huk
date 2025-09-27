
-- 新增的辅助字段赋值操作
UPDATE 
	t_bond_basic_info 
SET 
	iss_end_date_year=CAST(YEAR(iss_end_date) as UNSIGNED INTEGER),
	iss_end_date_month=CAST(concat(YEAR(iss_end_date), lpad(month(iss_end_date), 2, '0')) as UNSIGNED INTEGER),
	iss_end_date_day=CAST(concat(YEAR(iss_end_date), lpad(month(iss_end_date), 2, '0'), lpad(DAY(iss_end_date), 2, '0')) as UNSIGNED INTEGER);
-- 新增的辅助字段加入索引
CREATE INDEX tb_basic_info_iedy_index ON t_bond_basic_info (iss_end_date_year);
CREATE INDEX tb_basic_info_iedm_index ON t_bond_basic_info (iss_end_date_month);
CREATE INDEX tb_basic_info_iedd_index ON t_bond_basic_info (iss_end_date_day);

SELECT 
 iss_end_date,
 iss_end_date_year,
 iss_end_date_month,
 iss_end_date_day,
 CAST(YEAR(iss_end_date) as UNSIGNED INTEGER),
 CAST(concat(YEAR(iss_end_date), lpad(month(iss_end_date), 2, '0')) as UNSIGNED INTEGER),
 CAST(concat(YEAR(iss_end_date), lpad(month(iss_end_date), 2, '0'), lpad(DAY(iss_end_date), 2, '0')) as UNSIGNED INTEGER)
FROM t_bond_basic_info
############################  按交易场所 START       ############################################################################################################################################
-- 按交易场所--按月份 -- 查询过去12月
-- 查询查询过去12月虚拟时间段 为了显示全12个月，因为可能主表中没有最近12个月中某几个月，这个表要与主表右连接
WITH virtual_time_period AS (
	SELECT 
		row_number() over (ORDER BY time_period.year_month_int DESC)  AS rank1, time_period.year_month_int
	FROM
	(
		select CAST(concat(YEAR(date_sub(NOW(), interval 12 month)), lpad(month(date_sub(NOW(), interval 12 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 11 month)), lpad(month(date_sub(NOW(), interval 11 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 10 month)), lpad(month(date_sub(NOW(), interval 10 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 9 month)), lpad(month(date_sub(NOW(), interval 9 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 8 month)), lpad(month(date_sub(NOW(), interval 8 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 7 month)), lpad(month(date_sub(NOW(), interval 7 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 6 month)), lpad(month(date_sub(NOW(), interval 6 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 5 month)), lpad(month(date_sub(NOW(), interval 5 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 4 month)), lpad(month(date_sub(NOW(), interval 4 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 3 month)), lpad(month(date_sub(NOW(), interval 3 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 2 month)), lpad(month(date_sub(NOW(), interval 2 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 1 month)), lpad(month(date_sub(NOW(), interval 1 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
	) time_period
),
-- 查询所需字段的基础表 查询过去12月
base_tab AS (
	SELECT 
		rank1,
		iss_end_date,       -- 发行日
		iss_end_date_year,  -- 发行日(年)
		iss_end_date_month, -- 发行日(年月)
		iss_end_date_day,   -- 发行日(年月日)
		iss_status,         -- 发行状态:0-发行中 1-已上市 2-延迟发行 3-取消发行
		bond_short_name,    -- 债券简称
		actu_iss_amut,      -- 发行规模
		sec_mar_par,        -- 交易市场 1, 2 合并为“交易所”；3 = 银行间
		CASE WHEN sec_mar_par in ('1','2') THEN '1'
				 WHEN sec_mar_par = '3' THEN '3' 
		END AS sec_mar_par_modify                -- 交易市场 1=交易所;3 = 银行间
		FROM t_bond_basic_info
		INNER JOIN virtual_time_period
			ON virtual_time_period.year_month_int=iss_end_date_month
	WHERE iss_status IN (0, 1)
		AND sec_mar_par IN ('1','2','3')
),
-- 通过(月份排名与交易市场)分组，并统计每种交易市场下的最近12个月下的发行规模
conver_tab AS (
	SELECT 
		sec_mar_par_modify, 
		rank1, 
		MAX(iss_end_date_month) AS iss_end_date_month,
		SUM(actu_iss_amut) AS actu_iss_amut 
	FROM base_tab 
	GROUP BY sec_mar_par_modify, rank1
	ORDER BY rank1
),
-- 统计每种交易市场下最近12个月下的发行规模  行转列操作
show_tab AS (
	SELECT iss_end_date_month AS yearMonth, -- 年月份
					IFNULL(MAX( CASE sec_mar_par_modify WHEN '3' THEN IFNULL(actu_iss_amut, 0) END ), 0 ) interBankAmt,  -- 银行间金额
					IFNULL(MAX( CASE sec_mar_par_modify WHEN '1' THEN IFNULL(actu_iss_amut, 0) END ), 0 ) excAmt   -- 交易所金额
		FROM  conver_tab 
		GROUP BY iss_end_date_month
),
final_tab AS (
	SELECT virtual_time_period.year_month_int AS yearMonth, -- 年月份
				IFNULL( interBankAmt, 0 ) AS interBankAmt,       -- 银行间金额
				IFNULL( excAmt, 0 ) AS excAmt   -- 交易所金额
	FROM virtual_time_period 
	LEFT JOIN  show_tab ON yearMonth = virtual_time_period.year_month_int
	ORDER BY virtual_time_period.year_month_int
)
select * from final_tab
;



-- 按交易场所--按年份 -- 查询过去5年
-- 查询过去5年虚拟时间段 为了显示全5年，因为可能主表中没有最近5年中某几个年，这个表要与主表右连接
WITH virtual_time_period AS (
	SELECT 
		row_number() over (ORDER BY time_period.year_int DESC)  AS rank1, time_period.year_int
	FROM
	(
		select CAST(concat(YEAR(date_sub(NOW(), interval 5 year))) as UNSIGNED INTEGER) AS year_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 4 year))) as UNSIGNED INTEGER) AS year_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 3 year))) as UNSIGNED INTEGER) AS year_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 2 year))) as UNSIGNED INTEGER) AS year_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 1 year))) as UNSIGNED INTEGER) AS year_int
	) time_period
),
-- 查询所需字段的基础表 查询过去5年
base_tab AS (
	SELECT 
		rank1,
		iss_end_date,       -- 发行日
		iss_end_date_year,  -- 发行日(年)
		iss_end_date_month, -- 发行日(年月)
		iss_end_date_day,   -- 发行日(年月日)
		iss_status,         -- 发行状态:0-发行中 1-已上市 2-延迟发行 3-取消发行
		bond_short_name,    -- 债券简称
		actu_iss_amut,      -- 发行规模
		sec_mar_par,        -- 交易市场 1, 2 合并为“交易所”；3 = 银行间
		CASE WHEN sec_mar_par in ('1','2') THEN '1'
				 WHEN sec_mar_par = '3' THEN '3' 
		END AS sec_mar_par_modify                -- 交易市场 1=交易所;3 = 银行间
		FROM t_bond_basic_info
		INNER JOIN virtual_time_period
			ON virtual_time_period.year_int=iss_end_date_year
	WHERE iss_status IN (0, 1)
		AND sec_mar_par IN ('1','2','3')
),
-- 通过(年份排名与交易市场)分组，并统计每种交易市场下的最近5年下的发行规模
conver_tab AS (
	SELECT 
		sec_mar_par_modify, 
		rank1, 
		MAX(iss_end_date_year) AS iss_end_date_year,
		SUM(actu_iss_amut) AS actu_iss_amut 
	FROM base_tab 
	GROUP BY sec_mar_par_modify, rank1
	ORDER BY rank1
),
-- 统计每种交易市场下最近5年下的发行规模  行转列操作
show_tab AS (
	SELECT iss_end_date_year AS yearMonth, -- 年份
					IFNULL(MAX( CASE sec_mar_par_modify WHEN '3' THEN IFNULL(actu_iss_amut, 0) END ), 0 ) interBankAmt,  -- 银行间金额
					IFNULL(MAX( CASE sec_mar_par_modify WHEN '1' THEN IFNULL(actu_iss_amut, 0) END ), 0 ) excAmt   -- 交易所金额
		FROM  conver_tab 
		GROUP BY iss_end_date_year
),
final_tab AS (
	SELECT virtual_time_period.year_int AS yearMonth, -- 年份
				IFNULL( interBankAmt, 0 ) AS interBankAmt,       -- 银行间金额
				IFNULL( excAmt, 0 ) AS excAmt   -- 交易所金额
	FROM virtual_time_period 
	LEFT JOIN  show_tab ON yearMonth = virtual_time_period.year_int
	ORDER BY virtual_time_period.year_int
)
select * from final_tab
;
############################  按交易场所 END        ############################################################################################################################################





############################  按主体类型 START       ############################################################################################################################################
-- 按主体类型--按月份 -- 查询过去12月
-- 查询查询过去12月虚拟时间段 为了显示全12个月，因为可能主表中没有最近12个月中某几个月，这个表要与主表右连接
WITH virtual_time_period AS (
	SELECT 
		row_number() over (ORDER BY time_period.year_month_int DESC)  AS rank1, time_period.year_month_int
	FROM
	(
		select CAST(concat(YEAR(date_sub(NOW(), interval 12 month)), lpad(month(date_sub(NOW(), interval 12 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 11 month)), lpad(month(date_sub(NOW(), interval 11 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 10 month)), lpad(month(date_sub(NOW(), interval 10 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 9 month)), lpad(month(date_sub(NOW(), interval 9 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 8 month)), lpad(month(date_sub(NOW(), interval 8 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 7 month)), lpad(month(date_sub(NOW(), interval 7 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 6 month)), lpad(month(date_sub(NOW(), interval 6 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 5 month)), lpad(month(date_sub(NOW(), interval 5 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 4 month)), lpad(month(date_sub(NOW(), interval 4 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 3 month)), lpad(month(date_sub(NOW(), interval 3 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 2 month)), lpad(month(date_sub(NOW(), interval 2 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 1 month)), lpad(month(date_sub(NOW(), interval 1 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
	) time_period
),
-- 查询所需字段的基础表 查询过去12月
base_tab AS (
	SELECT 
		vtp.rank1,
		tb.iss_end_date,       -- 发行日
		tb.iss_end_date_year,  -- 发行日(年)
		tb.iss_end_date_month, -- 发行日(年月)
		tb.iss_end_date_day,   -- 发行日(年月日)
		tb.iss_status,         -- 发行状态:0-发行中 1-已上市 2-延迟发行 3-取消发行
		tb.bond_short_name,    -- 债券简称
		tb.actu_iss_amut,      -- 发行规模
		tci.com_chi_name,      -- 发行人
		tci.is_city_annex      -- 是否城投公司 0:否 1:是
		FROM t_bond_basic_info tb
		INNER JOIN virtual_time_period vtp
			ON vtp.year_month_int=tb.iss_end_date_month
		INNER JOIN t_com_info tci
			ON tci.com_uni_code=tb.com_uni_code
	WHERE tb.iss_status IN (0, 1)
		AND tci.is_city_annex IN (0, 1)
),
-- 通过(月份排名与是否城投公司)分组，并统计每种'是否城投公司'下的最近12个月下的发行规模
conver_tab AS (
	SELECT 
		is_city_annex, 
		rank1, 
		MAX(iss_end_date_month) AS iss_end_date_month,
		SUM(actu_iss_amut) AS actu_iss_amut 
	FROM base_tab 
	GROUP BY is_city_annex, rank1
	ORDER BY rank1
),
-- 统计每种'是否城投公司'下最近12个月下的发行规模  行转列操作
show_tab AS (
	SELECT  iss_end_date_month AS yearMonth, -- 年月份
					IFNULL(MAX( CASE is_city_annex WHEN 1 THEN IFNULL(actu_iss_amut, 0) END ), 0 ) urbanAmt,    -- 城投金额
					IFNULL(MAX( CASE is_city_annex WHEN 0 THEN IFNULL(actu_iss_amut, 0) END ), 0 ) noUrbanAmt   -- 非城投金额
		FROM  conver_tab 
		GROUP BY iss_end_date_month
),
final_tab AS (
	SELECT virtual_time_period.year_month_int AS yearMonth, -- 年月份
				IFNULL( urbanAmt, 0 ) urbanAmt,                   -- 城投金额
				IFNULL( noUrbanAmt, 0 ) AS noUrbanAmt             -- 非城投金额
	FROM virtual_time_period 
	LEFT JOIN  show_tab ON yearMonth = virtual_time_period.year_month_int
	ORDER BY virtual_time_period.year_month_int
)
select * from final_tab
;



-- 按主体类型--按年份 -- 查询过去5年
-- 查询过去5年虚拟时间段 为了显示全5年，因为可能主表中没有最近5年中某几个年，这个表要与主表右连接
WITH virtual_time_period AS (
	SELECT 
		row_number() over (ORDER BY time_period.year_int DESC)  AS rank1, time_period.year_int
	FROM
	(
		select CAST(concat(YEAR(date_sub(NOW(), interval 5 year))) as UNSIGNED INTEGER) AS year_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 4 year))) as UNSIGNED INTEGER) AS year_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 3 year))) as UNSIGNED INTEGER) AS year_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 2 year))) as UNSIGNED INTEGER) AS year_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 1 year))) as UNSIGNED INTEGER) AS year_int
	) time_period
),
-- 查询所需字段的基础表 查询过去5年
base_tab AS (
	SELECT 
		vtp.rank1,
		tb.iss_end_date,       -- 发行日
		tb.iss_end_date_year,  -- 发行日(年)
		tb.iss_end_date_month, -- 发行日(年月)
		tb.iss_end_date_day,   -- 发行日(年月日)
		tb.iss_status,         -- 发行状态:0-发行中 1-已上市 2-延迟发行 3-取消发行
		tb.bond_short_name,    -- 债券简称
		tb.actu_iss_amut,      -- 发行规模
		tci.com_chi_name,      -- 发行人
		tci.is_city_annex      -- 是否城投公司 0:否 1:是
		FROM t_bond_basic_info tb
		INNER JOIN virtual_time_period vtp
			ON vtp.year_int=tb.iss_end_date_year
		INNER JOIN t_com_info tci
			ON tci.com_uni_code=tb.com_uni_code
	WHERE tb.iss_status IN (0, 1)
		AND tci.is_city_annex IN (0, 1)
),
-- 通过(年份排名与是否城投公司)分组，并统计每种'是否城投公司'下的最近5年下的发行规模
conver_tab AS (
	SELECT 
		is_city_annex, 
		rank1, 
		MAX(iss_end_date_year) AS iss_end_date_year,
		SUM(actu_iss_amut) AS actu_iss_amut 
	FROM base_tab 
	GROUP BY is_city_annex, rank1
	ORDER BY rank1
),
-- 统计每种'是否城投公司'下最近5年下的发行规模  行转列操作
show_tab AS (
	SELECT  iss_end_date_year AS yearMonth, -- 年份
					IFNULL(MAX( CASE is_city_annex WHEN 1 THEN IFNULL(actu_iss_amut, 0) END ), 0 ) urbanAmt,    -- 城投金额
					IFNULL(MAX( CASE is_city_annex WHEN 0 THEN IFNULL(actu_iss_amut, 0) END ), 0 ) noUrbanAmt   -- 非城投金额
		FROM  conver_tab 
		GROUP BY iss_end_date_year
),
final_tab AS (
	SELECT virtual_time_period.year_int AS yearMonth, -- 年份
				IFNULL( urbanAmt, 0 ) AS urbanAmt,          -- 城投金额
				IFNULL( noUrbanAmt, 0 ) AS noUrbanAmt       -- 非城投金额
	FROM virtual_time_period 
	LEFT JOIN  show_tab ON yearMonth = virtual_time_period.year_int
	ORDER BY virtual_time_period.year_int
)
select * from final_tab
;
############################  按主体类型 END        ############################################################################################################################################



############################  按企业性质 START       ############################################################################################################################################
-- 按企业性质--按月份 -- 查询过去12月
-- 查询查询过去12月虚拟时间段 为了显示全12个月，因为可能主表中没有最近12个月中某几个月，这个表要与主表右连接
WITH virtual_time_period AS (
	SELECT 
		row_number() over (ORDER BY time_period.year_month_int DESC)  AS rank1, time_period.year_month_int
	FROM
	(
		select CAST(concat(YEAR(date_sub(NOW(), interval 12 month)), lpad(month(date_sub(NOW(), interval 12 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 11 month)), lpad(month(date_sub(NOW(), interval 11 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 10 month)), lpad(month(date_sub(NOW(), interval 10 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 9 month)), lpad(month(date_sub(NOW(), interval 9 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 8 month)), lpad(month(date_sub(NOW(), interval 8 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 7 month)), lpad(month(date_sub(NOW(), interval 7 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 6 month)), lpad(month(date_sub(NOW(), interval 6 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 5 month)), lpad(month(date_sub(NOW(), interval 5 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 4 month)), lpad(month(date_sub(NOW(), interval 4 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 3 month)), lpad(month(date_sub(NOW(), interval 3 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 2 month)), lpad(month(date_sub(NOW(), interval 2 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 1 month)), lpad(month(date_sub(NOW(), interval 1 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
	) time_period
),
-- 查询所需字段的基础表 查询过去12月
base_tab AS (
	SELECT 
		vtp.rank1,
		tb.iss_end_date,       -- 发行日
		tb.iss_end_date_year,  -- 发行日(年)
		tb.iss_end_date_month, -- 发行日(年月)
		tb.iss_end_date_day,   -- 发行日(年月日)
		tb.iss_status,         -- 发行状态:0-发行中 1-已上市 2-延迟发行 3-取消发行
		tb.bond_short_name,    -- 债券简称
		tb.actu_iss_amut,      -- 发行规模
		tci.com_chi_name,      -- 发行人
		tci.com_attr_par,       -- 企业性质 1、8 = 央企；2 = 国企；4、6、9 = 民企；其他数字 = 其他
		CASE WHEN tci.com_attr_par in (1,8) THEN 1
			 WHEN tci.com_attr_par = 2 THEN 2 
			 WHEN tci.com_attr_par in (4,6,9) THEN 3
			 ELSE 4 END 
		AS com_attr_par_modify    -- 企业性质 1 = 央企；2 = 国企；3 = 民企；4 = 其他
		FROM t_bond_basic_info tb
		INNER JOIN virtual_time_period vtp
			ON vtp.year_month_int=tb.iss_end_date_month
		INNER JOIN t_com_info tci
			ON tci.com_uni_code=tb.com_uni_code
	WHERE tb.iss_status IN (0, 1)
),
-- 通过(月份排名与企业性质)分组，并统计每种'企业性质'下的最近12个月下的发行规模
conver_tab AS (
	SELECT 
		com_attr_par_modify, 
		rank1, 
		MAX(iss_end_date_month) AS iss_end_date_month,
		SUM(actu_iss_amut) AS actu_iss_amut 
	FROM base_tab 
	GROUP BY com_attr_par_modify, rank1
	ORDER BY rank1
),
-- 统计每种'企业性质'下最近12个月下的发行规模  行转列操作
show_tab AS (
	SELECT  iss_end_date_month AS yearMonth, -- 年月份
			IFNULL(MAX( CASE com_attr_par_modify WHEN 1 THEN IFNULL(actu_iss_amut, 0) END ), 0 ) centralAmt,    -- 央企
			IFNULL(MAX( CASE com_attr_par_modify WHEN 2 THEN IFNULL(actu_iss_amut, 0) END ), 0 ) stateAmt,      -- 国企
			IFNULL(MAX( CASE com_attr_par_modify WHEN 3 THEN IFNULL(actu_iss_amut, 0) END ), 0 ) privateAmt,    -- 民企
			IFNULL(MAX( CASE com_attr_par_modify WHEN 4 THEN IFNULL(actu_iss_amut, 0) END ), 0 ) otherAmt       -- 其他
	FROM  conver_tab 
	GROUP BY iss_end_date_month
),
final_tab AS (
	SELECT  virtual_time_period.year_month_int AS yearMonth, -- 年月份
			IFNULL( centralAmt, 0 ) AS centralAmt,    -- 央企
			IFNULL( stateAmt, 0 )   AS stateAmt,      -- 国企
			IFNULL( privateAmt, 0 ) AS privateAmt,    -- 民企
			IFNULL( otherAmt, 0 )   AS otherAmt       -- 其他
	FROM virtual_time_period 
	LEFT JOIN  show_tab ON yearMonth = virtual_time_period.year_month_int
	ORDER BY virtual_time_period.year_month_int
)
select * from final_tab
;



-- 按企业性质--按年份 -- 查询过去5年
-- 查询过去5年虚拟时间段 为了显示全5年，因为可能主表中没有最近5年中某几个年，这个表要与主表右连接
WITH virtual_time_period AS (
	SELECT 
		row_number() over (ORDER BY time_period.year_int DESC)  AS rank1, time_period.year_int
	FROM
	(
		select CAST(concat(YEAR(date_sub(NOW(), interval 5 year))) as UNSIGNED INTEGER) AS year_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 4 year))) as UNSIGNED INTEGER) AS year_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 3 year))) as UNSIGNED INTEGER) AS year_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 2 year))) as UNSIGNED INTEGER) AS year_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 1 year))) as UNSIGNED INTEGER) AS year_int
	) time_period
),
-- 查询所需字段的基础表 查询过去5年
base_tab AS (
	SELECT 
		vtp.rank1,
		tb.iss_end_date,       -- 发行日
		tb.iss_end_date_year,  -- 发行日(年)
		tb.iss_end_date_month, -- 发行日(年月)
		tb.iss_end_date_day,   -- 发行日(年月日)
		tb.iss_status,         -- 发行状态:0-发行中 1-已上市 2-延迟发行 3-取消发行
		tb.bond_short_name,    -- 债券简称
		tb.actu_iss_amut,      -- 发行规模
		tci.com_chi_name,      -- 发行人
		tci.com_attr_par,       -- 企业性质 1、8 = 央企；2 = 国企；4、6、9 = 民企；其他数字 = 其他
		CASE WHEN tci.com_attr_par in (1,8) THEN 1
			 WHEN tci.com_attr_par = 2 THEN 2 
			 WHEN tci.com_attr_par in (4,6,9) THEN 3
			 ELSE 4 END 
		AS com_attr_par_modify    -- 企业性质 1 = 央企；2 = 国企；3 = 民企；4 = 其他
		FROM t_bond_basic_info tb
		INNER JOIN virtual_time_period vtp
			ON vtp.year_int=tb.iss_end_date_year
		INNER JOIN t_com_info tci
			ON tci.com_uni_code=tb.com_uni_code
	WHERE tb.iss_status IN (0, 1)
),
-- 通过(年份排名与企业性质)分组，并统计每种'企业性质'下的最近5年下的发行规模
conver_tab AS (
	SELECT 
		com_attr_par_modify, 
		rank1, 
		MAX(iss_end_date_year) AS iss_end_date_year,
		SUM(actu_iss_amut) AS actu_iss_amut 
	FROM base_tab 
	GROUP BY com_attr_par_modify, rank1
	ORDER BY rank1
),
-- 统计每种'企业性质'下最近5年下的发行规模  行转列操作
show_tab AS (
	SELECT  iss_end_date_year AS yearMonth, -- 年月份
			IFNULL(MAX( CASE com_attr_par_modify WHEN 1 THEN IFNULL(actu_iss_amut, 0) END ), 0 ) centralAmt,    -- 央企
			IFNULL(MAX( CASE com_attr_par_modify WHEN 2 THEN IFNULL(actu_iss_amut, 0) END ), 0 ) stateAmt,      -- 国企
			IFNULL(MAX( CASE com_attr_par_modify WHEN 3 THEN IFNULL(actu_iss_amut, 0) END ), 0 ) privateAmt,    -- 民企
			IFNULL(MAX( CASE com_attr_par_modify WHEN 4 THEN IFNULL(actu_iss_amut, 0) END ), 0 ) otherAmt       -- 其他
	FROM  conver_tab 
	GROUP BY iss_end_date_year
),
final_tab AS (
	SELECT  virtual_time_period.year_int AS yearMonth, -- 年月份
			IFNULL( centralAmt, 0 ) AS centralAmt,    -- 央企
			IFNULL( stateAmt, 0 )   AS stateAmt,      -- 国企
			IFNULL( privateAmt, 0 ) AS privateAmt,    -- 民企
			IFNULL( otherAmt, 0 )   AS otherAmt       -- 其他
	FROM virtual_time_period 
	LEFT JOIN  show_tab ON yearMonth = virtual_time_period.year_int
	ORDER BY virtual_time_period.year_int
)
select * from final_tab
;
############################  按企业性质 END        ############################################################################################################################################



############################  按行业类别 START       ############################################################################################################################################
-- 按行业类别 本月以来
-- 查询本月以来虚拟时间段 即将本月以来所有日期（截止至昨日）
WITH virtual_time_period AS (
	SELECT 
			CAST(concat(YEAR(NOW()), lpad(month(NOW()), 2, '0'), '01') as UNSIGNED INTEGER) AS start_day, 
			-- 20211001  AS start_day, 
			CAST(concat(YEAR(NOW()), lpad(month(NOW()), 2, '0'), lpad(day(date_sub(NOW(), interval 1 day)), 2, '0')) as UNSIGNED INTEGER) AS end_day
),
-- 查询所需字段的基础表 查询本月以来
base_tab AS (
	SELECT 
		tb.iss_end_date,            -- 发行日
		tb.iss_end_date_year,       -- 发行日(年)
		tb.iss_end_date_month,      -- 发行日(年月)
		tb.iss_end_date_day,        -- 发行日(年月日)
		tb.iss_status,              -- 发行状态:0-发行中 1-已上市 2-延迟发行 3-取消发行
		tb.bond_short_name,         -- 债券简称
		tb.actu_iss_amut,           -- 发行规模
		tb.sec_mar_par,             -- 交易市场 1, 2 合并为“交易所”；3 = 银行间
		CASE WHEN tb.sec_mar_par in ('1','2') THEN '1'
				 WHEN tb.sec_mar_par = '3' THEN '3' 
		END AS sec_mar_par_modify,  -- 交易市场 1=交易所;3 = 银行间
		tbic.indu_uni_name_sw2,     -- 申万一级行业类别
		tbic.indu_uni_code_sw2      -- 申万一级编码
		FROM t_bond_basic_info tb
		INNER JOIN virtual_time_period vtp
			ON tb.iss_end_date_day >= vtp.start_day
			AND tb.iss_end_date_day <= vtp.end_day
		INNER JOIN t_bond_industry_classification_sw tbic
			ON tbic.com_uni_code=tb.com_uni_code
	WHERE tb.iss_status IN (0, 1)
		AND sec_mar_par IN ('1','2','3')
),
-- 通过(申万一级编码)分组，并统计每种'申万一级编码'下的本月以来下的发行规模
conver_tab AS (
	SELECT 
		indu_uni_code_sw2 AS induLevel1Code,         -- 行业code
		MAX(indu_uni_name_sw2) AS induLevel1Name,    -- 行业名称
		SUM(actu_iss_amut) AS totalAmt               -- 合计发行
	FROM base_tab 
	GROUP BY indu_uni_code_sw2
),
-- 通过(申万一级编码和交易市场)分组，并统计每种'申万一级编码'下不同交易市场发行规模
conver_tab_tmp AS (
	SELECT 
		indu_uni_code_sw2 AS induLevel1Code,         -- 行业code
		sec_mar_par_modify,                          -- 交易市场
		SUM(actu_iss_amut) AS actu_iss_amut          -- 发行金额
	FROM base_tab 
	GROUP BY indu_uni_code_sw2, sec_mar_par_modify
),
-- 通过(申万一级编码和交易市场)分组，并统计每种'申万一级编码'下不同交易市场发行规模  行转列操作
show_tab AS (
	SELECT  induLevel1Code,                        -- 行业code
			IFNULL(MAX( CASE sec_mar_par_modify WHEN '1' THEN IFNULL(actu_iss_amut, 0) END ), 0 ) 
		    AS excAmt,                               -- 交易所发行
			IFNULL(MAX( CASE sec_mar_par_modify WHEN '3' THEN IFNULL(actu_iss_amut, 0) END ), 0 ) 
		    AS interBankAmt                          -- 银行间发行
	FROM  conver_tab_tmp 
	GROUP BY induLevel1Code
),
final_tab AS (
	SELECT  
		row_number() over (ORDER BY ct.totalAmt DESC)  
		AS rank1,                                  -- 排名
		st.induLevel1Code,                         -- 行业code
		ct.induLevel1Name,                         -- 行业名称
		IFNULL( excAmt, 0 ) AS excAmt,             -- 交易所发行
		IFNULL( interBankAmt, 0 ) AS interBankAmt, -- 银行间发行
		ct.totalAmt                                -- 合计发行
	FROM show_tab st
	INNER JOIN  
		conver_tab ct 
	ON st.induLevel1Code = ct.induLevel1Code
	ORDER BY ct.totalAmt DESC
)
select * from final_tab
;


-- 按行业类别 今年以来
-- 查询今年以来虚拟时间段 即将今年以来所有日期（截止至昨日）
WITH virtual_time_period AS (
	SELECT 
			CAST(concat(YEAR(NOW()), '01', '01') as UNSIGNED INTEGER) AS start_day, 
			-- 20211001  AS start_day, 
			CAST(concat(YEAR(NOW()), lpad(month(NOW()), 2, '0'), lpad(day(date_sub(NOW(), interval 1 day)), 2, '0')) as UNSIGNED INTEGER) AS end_day
),
-- 查询所需字段的基础表 查询今年以来
base_tab AS (
	SELECT 
		tb.iss_end_date,            -- 发行日
		tb.iss_end_date_year,       -- 发行日(年)
		tb.iss_end_date_month,      -- 发行日(年月)
		tb.iss_end_date_day,        -- 发行日(年月日)
		tb.iss_status,              -- 发行状态:0-发行中 1-已上市 2-延迟发行 3-取消发行
		tb.bond_short_name,         -- 债券简称
		tb.actu_iss_amut,           -- 发行规模
		tb.sec_mar_par,             -- 交易市场 1, 2 合并为“交易所”；3 = 银行间
		CASE WHEN tb.sec_mar_par in ('1','2') THEN '1'
				 WHEN tb.sec_mar_par = '3' THEN '3' 
		END AS sec_mar_par_modify,  -- 交易市场 1=交易所;3 = 银行间
		tbic.indu_uni_name_sw2,     -- 申万一级行业类别
		tbic.indu_uni_code_sw2      -- 申万一级编码
		FROM t_bond_basic_info tb
		INNER JOIN virtual_time_period vtp
			ON tb.iss_end_date_day >= vtp.start_day
			AND tb.iss_end_date_day <= vtp.end_day
		INNER JOIN t_bond_industry_classification_sw tbic
			ON tbic.com_uni_code=tb.com_uni_code
	WHERE tb.iss_status IN (0, 1)
		AND sec_mar_par IN ('1','2','3')
),
-- 通过(申万一级编码)分组，并统计每种'申万一级编码'下的今年以来下的发行规模
conver_tab AS (
	SELECT 
		indu_uni_code_sw2 AS induLevel1Code,         -- 行业code
		MAX(indu_uni_name_sw2) AS induLevel1Name,    -- 行业名称
		SUM(actu_iss_amut) AS totalAmt               -- 合计发行
	FROM base_tab 
	GROUP BY indu_uni_code_sw2
),
-- 通过(申万一级编码和交易市场)分组，并统计每种'申万一级编码'下不同交易市场发行规模
conver_tab_tmp AS (
	SELECT 
		indu_uni_code_sw2 AS induLevel1Code,         -- 行业code
		sec_mar_par_modify,                          -- 交易市场
		SUM(actu_iss_amut) AS actu_iss_amut          -- 发行金额
	FROM base_tab 
	GROUP BY indu_uni_code_sw2, sec_mar_par_modify
),
-- 通过(申万一级编码和交易市场)分组，并统计每种'申万一级编码'下不同交易市场发行规模  行转列操作
show_tab AS (
	SELECT  induLevel1Code,                        -- 行业code
			IFNULL(MAX( CASE sec_mar_par_modify WHEN '1' THEN IFNULL(actu_iss_amut, 0) END ), 0 ) 
		    AS excAmt,                               -- 交易所发行
			IFNULL(MAX( CASE sec_mar_par_modify WHEN '3' THEN IFNULL(actu_iss_amut, 0) END ), 0 ) 
		    AS interBankAmt                          -- 银行间发行
	FROM  conver_tab_tmp 
	GROUP BY induLevel1Code
),
final_tab AS (
	SELECT  
		row_number() over (ORDER BY ct.totalAmt DESC)  
		AS rank1,                                  -- 排名
		st.induLevel1Code,                         -- 行业code
		ct.induLevel1Name,                         -- 行业名称
		IFNULL( excAmt, 0 ) AS excAmt,             -- 交易所发行
		IFNULL( interBankAmt, 0 ) AS interBankAmt, -- 银行间发行
		ct.totalAmt                                -- 合计发行
	FROM show_tab st
	INNER JOIN  
		conver_tab ct 
	ON st.induLevel1Code = ct.induLevel1Code
	ORDER BY ct.totalAmt DESC
)
select * from final_tab
;
############################  按行业类别 END        ############################################################################################################################################




############################  按所属区域 START       ############################################################################################################################################
-- 按所属区域 本月以来
-- 查询本月以来虚拟时间段 即将本月以来所有日期（截止至昨日）
WITH virtual_time_period AS (
	SELECT 
			CAST(concat(YEAR(NOW()), lpad(month(NOW()), 2, '0'), '01') as UNSIGNED INTEGER) AS start_day, 
			-- 20211001  AS start_day, 
			CAST(concat(YEAR(NOW()), lpad(month(NOW()), 2, '0'), lpad(day(date_sub(NOW(), interval 1 day)), 2, '0')) as UNSIGNED INTEGER) AS end_day
),
-- 查询所需字段的基础表 查询本月以来
base_tab AS (
	SELECT 
		tb.iss_end_date,            -- 发行日
		tb.iss_end_date_year,       -- 发行日(年)
		tb.iss_end_date_month,      -- 发行日(年月)
		tb.iss_end_date_day,        -- 发行日(年月日)
		tb.iss_status,              -- 发行状态:0-发行中 1-已上市 2-延迟发行 3-取消发行
		tb.bond_short_name,         -- 债券简称
		tb.actu_iss_amut,           -- 发行规模
		tb.sec_mar_par,             -- 交易市场 1, 2 合并为“交易所”；3 = 银行间
		CASE WHEN tb.sec_mar_par in ('1','2') THEN '1'
				 WHEN tb.sec_mar_par = '3' THEN '3' 
		END AS sec_mar_par_modify,  -- 交易市场 1=交易所;3 = 银行间
		cci.area_uni_code1,         -- 省份编码
		cci.area_name1              -- 省份名称
		FROM t_bond_basic_info tb
		INNER JOIN virtual_time_period vtp
			ON tb.iss_end_date_day >= vtp.start_day
			AND tb.iss_end_date_day <= vtp.end_day
		INNER JOIN ctz_com_info cci
			ON cci.com_uni_code=tb.com_uni_code
	WHERE tb.iss_status IN (0, 1)
		AND sec_mar_par IN ('1','2','3')
),
-- 通过(省份编码)分组，并统计每种'省份编码'下的本月以来下的发行规模
conver_tab AS (
	SELECT 
		area_uni_code1 AS provinceUniCode,         -- 区域code
		MAX(area_name1) AS provinceUniName,    -- 区域名称
		SUM(actu_iss_amut) AS totalAmt                -- 合计发行
	FROM base_tab 
	GROUP BY area_uni_code1
),
-- 通过(省份编码和交易市场)分组，并统计每种'省份编码'下不同交易市场发行规模
conver_tab_tmp AS (
	SELECT 
		area_uni_code1 AS provinceUniCode,         -- 区域code
		sec_mar_par_modify,                           -- 交易市场
		SUM(actu_iss_amut) AS actu_iss_amut           -- 发行金额
	FROM base_tab 
	GROUP BY area_uni_code1, sec_mar_par_modify
),
-- 通过(省份编码和交易市场)分组，并统计每种'省份编码'下不同交易市场发行规模  行转列操作
show_tab AS (
	SELECT  provinceUniCode,                        -- 区域code
			IFNULL(MAX( CASE sec_mar_par_modify WHEN '1' THEN IFNULL(actu_iss_amut, 0) END ), 0 ) 
		    AS excAmt,                               -- 交易所发行
			IFNULL(MAX( CASE sec_mar_par_modify WHEN '3' THEN IFNULL(actu_iss_amut, 0) END ), 0 ) 
		    AS interBankAmt                          -- 银行间发行
	FROM  conver_tab_tmp 
	GROUP BY provinceUniCode
),
final_tab AS (
	SELECT  
		row_number() over (ORDER BY ct.totalAmt DESC)  
		AS rank1,                                  -- 排名
		st.provinceUniCode,                        -- 区域code
		ct.provinceUniName,                        -- 区域名称
		IFNULL( excAmt, 0 ) AS excAmt,             -- 交易所发行
		IFNULL( interBankAmt, 0 ) AS interBankAmt, -- 银行间发行
		ct.totalAmt                                -- 合计发行
	FROM show_tab st
	INNER JOIN  
		conver_tab ct 
	ON st.provinceUniCode = ct.provinceUniCode
	ORDER BY ct.totalAmt DESC
)
select * from final_tab
;


-- 按所属区域 今年以来
-- 查询今年以来虚拟时间段 即将今年以来所有日期（截止至昨日）
WITH virtual_time_period AS (
	SELECT 
			CAST(concat(YEAR(NOW()), '01', '01') as UNSIGNED INTEGER) AS start_day, 
			-- 20211001  AS start_day, 
			CAST(concat(YEAR(NOW()), lpad(month(NOW()), 2, '0'), lpad(day(date_sub(NOW(), interval 1 day)), 2, '0')) as UNSIGNED INTEGER) AS end_day
),
-- 查询所需字段的基础表 查询今年以来
base_tab AS (
	SELECT 
		tb.iss_end_date,            -- 发行日
		tb.iss_end_date_year,       -- 发行日(年)
		tb.iss_end_date_month,      -- 发行日(年月)
		tb.iss_end_date_day,        -- 发行日(年月日)
		tb.iss_status,              -- 发行状态:0-发行中 1-已上市 2-延迟发行 3-取消发行
		tb.bond_short_name,         -- 债券简称
		tb.actu_iss_amut,           -- 发行规模
		tb.sec_mar_par,             -- 交易市场 1, 2 合并为“交易所”；3 = 银行间
		CASE WHEN tb.sec_mar_par in ('1','2') THEN '1'
				 WHEN tb.sec_mar_par = '3' THEN '3' 
		END AS sec_mar_par_modify,  -- 交易市场 1=交易所;3 = 银行间
		cci.area_uni_code1,         -- 省份编码
		cci.area_name1              -- 省份名称
		FROM t_bond_basic_info tb
		INNER JOIN virtual_time_period vtp
			ON tb.iss_end_date_day >= vtp.start_day
			AND tb.iss_end_date_day <= vtp.end_day
		INNER JOIN ctz_com_info cci
			ON cci.com_uni_code=tb.com_uni_code
	WHERE tb.iss_status IN (0, 1)
		AND sec_mar_par IN ('1','2','3')
),
-- 通过(省份编码)分组，并统计每种'省份编码'下的今年以来下的发行规模
conver_tab AS (
	SELECT 
		area_uni_code1 AS provinceUniCode,         -- 区域code
		MAX(area_name1) AS provinceUniName,    -- 区域名称
		SUM(actu_iss_amut) AS totalAmt                -- 合计发行
	FROM base_tab 
	GROUP BY area_uni_code1
),
-- 通过(省份编码和交易市场)分组，并统计每种'省份编码'下不同交易市场发行规模
conver_tab_tmp AS (
	SELECT 
		area_uni_code1 AS provinceUniCode,         -- 区域code
		sec_mar_par_modify,                           -- 交易市场
		SUM(actu_iss_amut) AS actu_iss_amut           -- 发行金额
	FROM base_tab 
	GROUP BY area_uni_code1, sec_mar_par_modify
),
-- 通过(省份编码和交易市场)分组，并统计每种'省份编码'下不同交易市场发行规模  行转列操作
show_tab AS (
	SELECT  provinceUniCode,                        -- 区域code
			IFNULL(MAX( CASE sec_mar_par_modify WHEN '1' THEN IFNULL(actu_iss_amut, 0) END ), 0 ) 
		    AS excAmt,                               -- 交易所发行
			IFNULL(MAX( CASE sec_mar_par_modify WHEN '3' THEN IFNULL(actu_iss_amut, 0) END ), 0 ) 
		    AS interBankAmt                          -- 银行间发行
	FROM  conver_tab_tmp 
	GROUP BY provinceUniCode
),
final_tab AS (
	SELECT  
		row_number() over (ORDER BY ct.totalAmt DESC)  
		AS rank1,                                  -- 排名
		st.provinceUniCode,                        -- 区域code
		ct.provinceUniName,                        -- 区域名称
		IFNULL( excAmt, 0 ) AS excAmt,             -- 交易所发行
		IFNULL( interBankAmt, 0 ) AS interBankAmt, -- 银行间发行
		ct.totalAmt                                -- 合计发行
	FROM show_tab st
	INNER JOIN  
		conver_tab ct 
	ON st.provinceUniCode = ct.provinceUniCode
	ORDER BY ct.totalAmt DESC
)
select * from final_tab
;
############################  按所属区域 END        ############################################################################################################################################





































