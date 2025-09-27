
-- 新增的辅助字段赋值操作
UPDATE 
	t_bond_basic_info 
SET 
	actu_end_date_year=CAST(YEAR(actu_end_date) as UNSIGNED INTEGER),
	actu_end_date_month=CAST(concat(YEAR(actu_end_date), lpad(month(actu_end_date), 2, '0')) as UNSIGNED INTEGER),
	actu_end_date_day=CAST(concat(YEAR(actu_end_date), lpad(month(actu_end_date), 2, '0'), lpad(DAY(actu_end_date), 2, '0')) as UNSIGNED INTEGER);
-- 新增的辅助字段加入索引
CREATE INDEX tb_basic_info_aedy_index ON t_bond_basic_info (actu_end_date_year);
CREATE INDEX tb_basic_info_aedm_index ON t_bond_basic_info (actu_end_date_month);
CREATE INDEX tb_basic_info_aedd_index ON t_bond_basic_info (actu_end_date_day);

SELECT 
 actu_end_date,
 actu_end_date_year,
 actu_end_date_month,
 actu_end_date_day,
 CAST(YEAR(actu_end_date) as UNSIGNED INTEGER),
 CAST(concat(YEAR(actu_end_date), lpad(month(actu_end_date), 2, '0')) as UNSIGNED INTEGER),
 CAST(concat(YEAR(actu_end_date), lpad(month(actu_end_date), 2, '0'), lpad(DAY(actu_end_date), 2, '0')) as UNSIGNED INTEGER)
FROM t_bond_basic_info

-- 某行业或区域的净融资数据越低（比如为负数），则视其风险越高。后端提供风险从高到低排名前十的'高风险行业'和'高风险区域'列表供下拉选择即可
############################  风险从高到低排名前十的'高风险行业'列表 START       ############################################################################################################################################
-- 风险从高到低排名前十的'高风险行业'列表 查询过去12月数据
-- 查询查询过去12月虚拟时间段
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
-- 查询发行数据 查询过去12月数据
base_iss_tab AS (
	SELECT 
		tb.iss_end_date,            -- 发行日
		tb.iss_end_date_year,       -- 发行日(年)
		tb.iss_end_date_month,      -- 发行日(年月)
		tb.iss_end_date_day,        -- 发行日(年月日)
		tb.iss_status,              -- 发行状态:0-发行中 1-已上市 2-延迟发行 3-取消发行
		tb.bond_short_name,         -- 债券简称
		tb.actu_iss_amut,           -- 发行规模
		tbic.indu_uni_name_sw2,     -- 申万一级行业类别
		tbic.indu_uni_code_sw2      -- 申万一级编码
		FROM t_bond_basic_info tb
		INNER JOIN virtual_time_period vtp
			ON vtp.year_month_int=tb.iss_end_date_month
		INNER JOIN t_bond_industry_classification_sw tbic
			ON tbic.com_uni_code=tb.com_uni_code
	WHERE tb.iss_status IN (0, 1)
),
-- 查询到期数据 查询过去12月数据
base_actu_tab AS (
	SELECT 
		tb.actu_end_date,            -- 到期日
		tb.actu_end_date_year,       -- 到期日(年)
		tb.actu_end_date_month,      -- 到期日(年月)
		tb.actu_end_date_day,        -- 到期日(年月日)
		tb.iss_status,               -- 发行状态:0-发行中 1-已上市 2-延迟发行 3-取消发行
		tb.bond_short_name,          -- 债券简称
		tb.actu_iss_amut,            -- 发行规模
		tbic.indu_uni_name_sw2,      -- 申万一级行业类别
		tbic.indu_uni_code_sw2       -- 申万一级编码
		FROM t_bond_basic_info tb
		INNER JOIN virtual_time_period vtp
		 	ON vtp.year_month_int=tb.actu_end_date_month
		INNER JOIN t_bond_industry_classification_sw tbic
			ON tbic.com_uni_code=tb.com_uni_code
	WHERE tb.iss_status IN (0, 1)
),
-- 通过(申万一级编码和发行月份)分组，并统计每种'申万一级编码'下不同发行月份的发行规模  查询发行数据
conver_iss_tab AS (
	SELECT 
		indu_uni_code_sw2 AS induLevel1Code,         -- 行业code
		MAX(indu_uni_name_sw2) AS induLevel1Name,    -- 行业类别
		iss_end_date_month AS month_int,             -- 发行月份
		IFNULL(SUM(actu_iss_amut), 0) AS totalIssueAmt          -- 总发行金额
	FROM base_iss_tab 
	GROUP BY indu_uni_code_sw2, iss_end_date_month
),
-- 通过(申万一级编码和到期月份)分组，并统计每种'申万一级编码'下不同到期月份的发行规模  查询到期数据
conver_actu_tab AS (
	SELECT 
		indu_uni_code_sw2 AS induLevel1Code,         -- 行业code
		actu_end_date_month AS month_int,            -- 到期月份
		IFNULL(SUM(actu_iss_amut), 0) AS totalMaturityAmt       -- 总到期金额
	FROM base_actu_tab 
	GROUP BY indu_uni_code_sw2, actu_end_date_month
),
-- 根据行业编码和月份关联发行和到期数据
iss_actu_join_tab AS (
	SELECT 
		cit.induLevel1Code,             -- 行业code
		cit.induLevel1Name,             -- 行业类别
		cit.month_int,                  -- 月份
		cit.totalIssueAmt,              -- 总发行金额
		IFNULL(cat.totalMaturityAmt, 0) 
		AS totalMaturityAmt,            -- 总到期金额
		(cit.totalIssueAmt - IFNULL(cat.totalMaturityAmt, 0)) 
		AS totalNetFinanceAmt           -- 总净融资额
	FROM conver_iss_tab cit
	LEFT JOIN conver_actu_tab cat
	ON cit.induLevel1Code=cat.induLevel1Code 
	AND cit.month_int=cat.month_int 
),
-- 查询所有行业中过去12月中最低的总净融资额的行业列表
show_tab AS (
	SELECT 
		induLevel1Code,             		-- 行业code
		MAX(induLevel1Name) 
			AS induLevel1Name,              -- 行业类别
		MIN(totalNetFinanceAmt) 
			AS totalNetFinanceAmt           -- 总净融资额
	FROM iss_actu_join_tab 
	GROUP BY induLevel1Code
),
-- 查询行业列表以总净融资额从低到高排名
final_tab AS (
	SELECT 
		row_number() over (ORDER BY totalNetFinanceAmt ASC)  AS rank1,
		induLevel1Code,             		-- 行业code
		induLevel1Name,                     -- 行业类别
		totalNetFinanceAmt                  -- 总净融资额
	FROM show_tab
)
-- 查询风险从高到低排名前十的'高风险行业'列表
select * from final_tab where rank1 <= 10
############################  风险从高到低排名前十的'高风险行业'列表 END        ############################################################################################################################################



############################  获取高风险行业债券统计信息 START       ############################################################################################################################################
-- 获取高风险行业债券统计信息 查询过去12月数据
-- 查询查询过去12月虚拟时间段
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
-- 查询发行数据 查询过去12月数据
base_iss_tab AS (
	SELECT 
		tb.iss_end_date,            -- 发行日
		tb.iss_end_date_year,       -- 发行日(年)
		tb.iss_end_date_month,      -- 发行日(年月)
		tb.iss_end_date_day,        -- 发行日(年月日)
		tb.iss_status,              -- 发行状态:0-发行中 1-已上市 2-延迟发行 3-取消发行
		tb.bond_short_name,         -- 债券简称
		tb.actu_iss_amut,           -- 发行规模
		tbic.indu_uni_name_sw2,     -- 申万一级行业类别
		tbic.indu_uni_code_sw2      -- 申万一级编码
		FROM t_bond_basic_info tb
		INNER JOIN virtual_time_period vtp
			ON vtp.year_month_int=tb.iss_end_date_month
		INNER JOIN t_bond_industry_classification_sw tbic
			ON tbic.com_uni_code=tb.com_uni_code
	WHERE tb.iss_status IN (0, 1)
		AND tbic.indu_uni_name_sw2 IS NOT NULL
),
-- 查询到期数据 查询过去12月数据
base_actu_tab AS (
	SELECT 
		tb.actu_end_date,            -- 到期日
		tb.actu_end_date_year,       -- 到期日(年)
		tb.actu_end_date_month,      -- 到期日(年月)
		tb.actu_end_date_day,        -- 到期日(年月日)
		tb.iss_status,               -- 发行状态:0-发行中 1-已上市 2-延迟发行 3-取消发行
		tb.bond_short_name,          -- 债券简称
		tb.actu_iss_amut,            -- 发行规模
		tbic.indu_uni_name_sw2,      -- 申万一级行业类别
		tbic.indu_uni_code_sw2       -- 申万一级编码
		FROM t_bond_basic_info tb
		INNER JOIN virtual_time_period vtp
		 	ON vtp.year_month_int=tb.actu_end_date_month
		INNER JOIN t_bond_industry_classification_sw tbic
			ON tbic.com_uni_code=tb.com_uni_code
	WHERE tb.iss_status IN (0, 1)
		AND tbic.indu_uni_name_sw2 IS NOT NULL
),
-- 通过(申万一级编码和发行月份)分组，并统计每种'申万一级编码'下不同发行月份的发行规模  查询发行数据
conver_iss_tab AS (
	SELECT 
		indu_uni_code_sw2 AS induLevel1Code,         -- 行业code
		MAX(indu_uni_name_sw2) AS induLevel1Name,    -- 行业类别
		iss_end_date_month AS month_int,             -- 发行月份
		IFNULL(SUM(actu_iss_amut), 0) AS totalIssueAmt          -- 总发行金额
	FROM base_iss_tab 
	GROUP BY indu_uni_code_sw2, iss_end_date_month
),
-- 通过(申万一级编码和到期月份)分组，并统计每种'申万一级编码'下不同到期月份的发行规模  查询到期数据
conver_actu_tab AS (
	SELECT 
		indu_uni_code_sw2 AS induLevel1Code,         -- 行业code
		actu_end_date_month AS month_int,            -- 到期月份
		IFNULL(SUM(actu_iss_amut), 0) AS totalMaturityAmt       -- 总到期金额
	FROM base_actu_tab 
	GROUP BY indu_uni_code_sw2, actu_end_date_month
),
-- 根据行业编码和月份关联发行和到期数据
iss_actu_join_tab AS (
	SELECT 
		cit.induLevel1Code,             -- 行业code
		cit.induLevel1Name,             -- 行业类别
		cit.month_int,                  -- 月份
		cit.totalIssueAmt,              -- 总发行金额
		IFNULL(cat.totalMaturityAmt, 0) 
		AS totalMaturityAmt,            -- 总到期金额
		(cit.totalIssueAmt - IFNULL(cat.totalMaturityAmt, 0)) 
		AS totalNetFinanceAmt           -- 总净融资额
	FROM conver_iss_tab cit
	LEFT JOIN conver_actu_tab cat
	ON cit.induLevel1Code=cat.induLevel1Code 
	AND cit.month_int=cat.month_int 
),
-- 分组去重 所有行业code及名称的表
code_tab AS (
	SELECT 
		induLevel1Code,                        -- 行业code
		MAX(induLevel1Name) AS induLevel1Name  -- 行业类别
	FROM iss_actu_join_tab
	WHERE induLevel1Code IS NOT NULL
	GROUP BY induLevel1Code
),
-- 建立左表即 过去12月对应所有行业code及名称的表
show_tab AS (
	SELECT  virtual_time_period.year_month_int AS year_month_int,    -- 年月份
			code_tab.induLevel1Code AS induLevel1Code,               -- 行业code
			code_tab.induLevel1Name AS induLevel1Name                -- 行业类别
	FROM virtual_time_period  JOIN  code_tab
	WHERE code_tab.induLevel1Code = 480000
	ORDER BY virtual_time_period.year_month_int
),
-- 根据传入的行业code查询该行业中过去12月中总体情况
final_tab AS (
	SELECT  show_tab.year_month_int AS yearMonth,            -- 年月份
			show_tab.induLevel1Code AS induLevel1Code,           -- 行业code
			show_tab.induLevel1Name AS induLevel1Name,           -- 行业类别
			IFNULL(iajt.totalIssueAmt, 0)
			AS totalIssueAmt,                                    -- 总发行金额
			IFNULL(iajt.totalMaturityAmt, 0) 
			AS totalMaturityAmt,                                 -- 总到期金额
			IFNULL(iajt.totalNetFinanceAmt, 0)
			AS totalNetFinanceAmt                                -- 总净融资额
	FROM show_tab 
	LEFT JOIN  iss_actu_join_tab iajt
		ON iajt.month_int = show_tab.year_month_int
		AND show_tab.induLevel1Code = iajt.induLevel1Code
		AND iajt.induLevel1Code = 480000
	ORDER BY show_tab.year_month_int
)
-- 统计数据
select * from final_tab
############################  获取高风险行业债券统计信息 END        ############################################################################################################################################



############################  风险从高到低排名前十的'高风险区域'列表 START       ############################################################################################################################################
-- 风险从高到低排名前十的'高风险区域'列表 查询过去12月数据
-- 查询查询过去12月虚拟时间段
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
-- 查询发行数据 查询过去12月数据
base_iss_tab AS (
	SELECT 
		tb.iss_end_date,            -- 发行日
		tb.iss_end_date_year,       -- 发行日(年)
		tb.iss_end_date_month,      -- 发行日(年月)
		tb.iss_end_date_day,        -- 发行日(年月日)
		tb.iss_status,              -- 发行状态:0-发行中 1-已上市 2-延迟发行 3-取消发行
		tb.bond_short_name,         -- 债券简称
		tb.actu_iss_amut,           -- 发行规模
		cci.area_uni_code1,         -- 省份编码
		cci.area_name1              -- 省份名称
		FROM t_bond_basic_info tb
		INNER JOIN virtual_time_period vtp
			ON vtp.year_month_int=tb.iss_end_date_month
		INNER JOIN ctz_com_info cci
			ON cci.com_uni_code=tb.com_uni_code
	WHERE tb.iss_status IN (0, 1)
		AND cci.area_uni_code1 IS NOT NULL
),
-- 查询到期数据 查询过去12月数据
base_actu_tab AS (
	SELECT 
		tb.actu_end_date,            -- 到期日
		tb.actu_end_date_year,       -- 到期日(年)
		tb.actu_end_date_month,      -- 到期日(年月)
		tb.actu_end_date_day,        -- 到期日(年月日)
		tb.iss_status,               -- 发行状态:0-发行中 1-已上市 2-延迟发行 3-取消发行
		tb.bond_short_name,          -- 债券简称
		tb.actu_iss_amut,            -- 发行规模
		cci.area_uni_code1,         -- 省份编码
		cci.area_name1              -- 省份名称
		FROM t_bond_basic_info tb
		INNER JOIN virtual_time_period vtp
		 	ON vtp.year_month_int=tb.actu_end_date_month
		INNER JOIN ctz_com_info cci
			ON cci.com_uni_code=tb.com_uni_code
	WHERE tb.iss_status IN (0, 1)
		AND cci.area_uni_code1 IS NOT NULL
),
-- 通过(省份编码和发行月份)分组，并统计每种'省份编码'下不同发行月份的发行规模  查询发行数据
conver_iss_tab AS (
	SELECT 
		area_uni_code1 AS provinceUniCode,         -- 省份编码
		MAX(area_name1) AS provinceUniName,    -- 省份名称
		iss_end_date_month AS month_int,             -- 发行月份
		IFNULL(SUM(actu_iss_amut), 0) AS totalIssueAmt          -- 总发行金额
	FROM base_iss_tab 
	GROUP BY area_uni_code1, iss_end_date_month
),
-- 通过(省份编码和到期月份)分组，并统计每种'省份编码'下不同到期月份的发行规模  查询到期数据
conver_actu_tab AS (
	SELECT 
		area_uni_code1 AS provinceUniCode,         -- 省份编码
		actu_end_date_month AS month_int,            -- 省份名称
		IFNULL(SUM(actu_iss_amut), 0) AS totalMaturityAmt       -- 总到期金额
	FROM base_actu_tab 
	GROUP BY area_uni_code1, actu_end_date_month
),
-- 根据省份编码和月份关联发行和到期数据
iss_actu_join_tab AS (
	SELECT 
		cit.provinceUniCode,            -- 省份编码
		cit.provinceUniName,               -- 省份名称
		cit.month_int,                  -- 月份
		cit.totalIssueAmt,              -- 总发行金额
		IFNULL(cat.totalMaturityAmt, 0) 
		AS totalMaturityAmt,            -- 总到期金额
		(cit.totalIssueAmt - IFNULL(cat.totalMaturityAmt, 0)) 
		AS totalNetFinanceAmt           -- 总净融资额
	FROM conver_iss_tab cit
	LEFT JOIN conver_actu_tab cat
	ON cit.provinceUniCode=cat.provinceUniCode 
	AND cit.month_int=cat.month_int 
),
-- 查询所有省份中过去12月中最低的总净融资额的省份列表
show_tab AS (
	SELECT 
		provinceUniCode,             		-- 省份编码
		MAX(provinceUniName) 
			AS provinceUniName,                -- 省份名称
		MIN(totalNetFinanceAmt) 
			AS totalNetFinanceAmt           -- 总净融资额
	FROM iss_actu_join_tab 
	GROUP BY provinceUniCode
),
-- 查询省份列表以总净融资额从低到高排名
final_tab AS (
	SELECT 
		row_number() over (ORDER BY totalNetFinanceAmt ASC)  AS rank1,
		provinceUniCode,             		-- 省份编码
		provinceUniName,                       -- 省份名称
		totalNetFinanceAmt                  -- 总净融资额
	FROM show_tab
)
-- 查询风险从高到低排名前十的'高风险区域'列表
select * from final_tab where rank1 <= 10
############################  风险从高到低排名前十的'高风险区域'列表 END        ############################################################################################################################################





############################  获取高风险区域债券统计信息 START       ############################################################################################################################################
-- 获取高风险区域债券统计信息 查询过去12月数据
-- 查询查询过去12月虚拟时间段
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
-- 查询发行数据 查询过去12月数据
base_iss_tab AS (
	SELECT 
		tb.iss_end_date,            -- 发行日
		tb.iss_end_date_year,       -- 发行日(年)
		tb.iss_end_date_month,      -- 发行日(年月)
		tb.iss_end_date_day,        -- 发行日(年月日)
		tb.iss_status,              -- 发行状态:0-发行中 1-已上市 2-延迟发行 3-取消发行
		tb.bond_short_name,         -- 债券简称
		tb.actu_iss_amut,           -- 发行规模
		cci.area_uni_code1,         -- 省份编码
		cci.area_name1              -- 省份名称
		FROM t_bond_basic_info tb
		INNER JOIN virtual_time_period vtp
			ON vtp.year_month_int=tb.iss_end_date_month
		INNER JOIN ctz_com_info cci
			ON cci.com_uni_code=tb.com_uni_code
	WHERE tb.iss_status IN (0, 1)
		AND cci.area_uni_code1 IS NOT NULL
),
-- 查询到期数据 查询过去12月数据
base_actu_tab AS (
	SELECT 
		tb.actu_end_date,            -- 到期日
		tb.actu_end_date_year,       -- 到期日(年)
		tb.actu_end_date_month,      -- 到期日(年月)
		tb.actu_end_date_day,        -- 到期日(年月日)
		tb.iss_status,               -- 发行状态:0-发行中 1-已上市 2-延迟发行 3-取消发行
		tb.bond_short_name,          -- 债券简称
		tb.actu_iss_amut,            -- 发行规模
		cci.area_uni_code1,         -- 省份编码
		cci.area_name1              -- 省份名称
		FROM t_bond_basic_info tb
		INNER JOIN virtual_time_period vtp
		 	ON vtp.year_month_int=tb.actu_end_date_month
		INNER JOIN ctz_com_info cci
			ON cci.com_uni_code=tb.com_uni_code
	WHERE tb.iss_status IN (0, 1)
		AND cci.area_uni_code1 IS NOT NULL
),
-- 通过(省份编码和发行月份)分组，并统计每种'省份编码'下不同发行月份的发行规模  查询发行数据
conver_iss_tab AS (
	SELECT 
		area_uni_code1 AS provinceUniCode,         -- 省份编码
		MAX(area_name1) AS provinceUniName,    -- 省份名称
		iss_end_date_month AS month_int,             -- 发行月份
		IFNULL(SUM(actu_iss_amut), 0) AS totalIssueAmt          -- 总发行金额
	FROM base_iss_tab 
	GROUP BY area_uni_code1, iss_end_date_month
),
-- 通过(省份编码和到期月份)分组，并统计每种'省份编码'下不同到期月份的发行规模  查询到期数据
conver_actu_tab AS (
	SELECT 
		area_uni_code1 AS provinceUniCode,         -- 省份编码
		actu_end_date_month AS month_int,            -- 省份名称
		IFNULL(SUM(actu_iss_amut), 0) AS totalMaturityAmt       -- 总到期金额
	FROM base_actu_tab 
	GROUP BY area_uni_code1, actu_end_date_month
),
-- 根据省份编码和月份关联发行和到期数据
iss_actu_join_tab AS (
	SELECT 
		cit.provinceUniCode,            -- 省份编码
		cit.provinceUniName,               -- 省份名称
		cit.month_int,                  -- 月份
		cit.totalIssueAmt,              -- 总发行金额
		IFNULL(cat.totalMaturityAmt, 0) 
		AS totalMaturityAmt,            -- 总到期金额
		(cit.totalIssueAmt - IFNULL(cat.totalMaturityAmt, 0)) 
		AS totalNetFinanceAmt           -- 总净融资额
	FROM conver_iss_tab cit
	LEFT JOIN conver_actu_tab cat
	ON cit.provinceUniCode=cat.provinceUniCode 
	AND cit.month_int=cat.month_int 
),
-- 分组去重 所有省份编码及名称的表
code_tab AS (
	SELECT 
		provinceUniCode,                    -- 省份编码
		MAX(provinceUniName) AS provinceUniName  -- 省份名称
	FROM iss_actu_join_tab
	WHERE provinceUniCode IS NOT NULL
	GROUP BY provinceUniCode
),
-- 建立左表即 过去12月对应所有省份编码及名称的表
show_tab AS (
	SELECT  virtual_time_period.year_month_int AS year_month_int,    -- 年月份
			code_tab.provinceUniCode AS provinceUniCode,             -- 省份编码
			code_tab.provinceUniName AS provinceUniName                   -- 省份名称
	FROM virtual_time_period  JOIN  code_tab
	WHERE code_tab.provinceUniCode=401202194
	ORDER BY virtual_time_period.year_month_int
),
-- 根据传入的省份编码查询该行业中过去12月中总体情况
final_tab AS (
	SELECT  show_tab.year_month_int AS yearMonth,            -- 年月份
			show_tab.provinceUniCode AS provinceUniCode,         -- 省份编码
			show_tab.provinceUniName AS provinceUniName,               -- 省份名称
			IFNULL(iajt.totalIssueAmt, 0)
			AS totalIssueAmt,                                    -- 总发行金额
			IFNULL(iajt.totalMaturityAmt, 0) 
			AS totalMaturityAmt,                                 -- 总到期金额
			IFNULL(iajt.totalNetFinanceAmt, 0)
			AS totalNetFinanceAmt                                -- 总净融资额
	FROM show_tab 
	LEFT JOIN  iss_actu_join_tab iajt
		ON iajt.month_int = show_tab.year_month_int
		AND show_tab.provinceUniCode = iajt.provinceUniCode
		AND iajt.provinceUniCode = 401202194
	ORDER BY show_tab.year_month_int
)
-- 统计数据
select * from final_tab
############################  获取高风险区域债券统计信息 END        ############################################################################################################################################









































































































