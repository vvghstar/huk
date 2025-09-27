
ALTER TABLE `t_tq_issueregister`
ADD COLUMN `registerenddate_year`  int NULL COMMENT '注册有效终止日-年' AFTER `registerenddate`,
ADD COLUMN `registerenddate_month`  int NULL COMMENT '注册有效终止日-年月' AFTER `registerenddate_year`,
ADD COLUMN `registerenddate_day`  int NULL COMMENT '注册有效终止日-年月日' AFTER `registerenddate_month`;

-- 新增的辅助字段赋值操作
UPDATE 
	t_tq_issueregister 
SET 
	registerenddate_year=CAST(YEAR(registerenddate) as UNSIGNED INTEGER),
	registerenddate_month=CAST(concat(YEAR(registerenddate), lpad(month(registerenddate), 2, '0')) as UNSIGNED INTEGER),
	registerenddate_day=CAST(concat(YEAR(registerenddate), lpad(month(registerenddate), 2, '0'), lpad(DAY(registerenddate), 2, '0')) as UNSIGNED INTEGER);
-- 新增的辅助字段加入索引
CREATE INDEX t_tq_issueregister_ry_index ON t_tq_issueregister (registerenddate_year);
CREATE INDEX t_tq_issueregister_rm_index ON t_tq_issueregister (registerenddate_month);
CREATE INDEX t_tq_issueregister_rd_index ON t_tq_issueregister (registerenddate_day);

SELECT 
 registerenddate,
 registerenddate_year,
 registerenddate_month,
 registerenddate_day,
 CAST(YEAR(registerenddate) as UNSIGNED INTEGER),
 CAST(concat(YEAR(registerenddate), lpad(month(registerenddate), 2, '0')) as UNSIGNED INTEGER),
 CAST(concat(YEAR(registerenddate), lpad(month(registerenddate), 2, '0'), lpad(DAY(registerenddate), 2, '0')) as UNSIGNED INTEGER)
FROM t_tq_issueregister

select * from t_tq_issueregister
select * from t_tq_issueregister_link
############################  按交易场所 START       ############################################################################################################################################
-- 按交易场所--交易所 -- 查询过去12月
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
base_tab_0 AS (
	SELECT 
		vtp.rank1,
		tti.bondiriid,
		tti.registerlimit,            -- 注册额度(亿元)
		tti.registerenddate,          -- 注册有效终止日
		tti.registerenddate_month     -- 注册有效终止日(年月)
		FROM t_tq_issueregister tti
		INNER JOIN virtual_time_period vtp
			ON vtp.year_month_int = tti.registerenddate_month
		INNER JOIN t_tq_issueregister_link ttil
			ON ttil.bondiriid = tti.bondiriid
),
base_tab_1 AS (
	SELECT 	
		ttil.bondiriid,
		(SUM(tbbi.new_size) / 10000) as new_size          -- 当前债券规模(亿元)
		FROM t_bond_basic_info tbbi
		INNER JOIN t_tq_issueregister_link ttil
			ON ttil.bond_uni_code = tbbi.bond_uni_code
		WHERE tbbi.del_status<>1 
			AND tbbi.iss_status=1
			AND tbbi.sec_mar_par IN ('1','2')
		GROUP BY ttil.bondiriid
),
base_tab AS (
	SELECT 
		one.rank1,
		one.bondiriid,
		one.registerlimit,                             -- 注册额度(亿元)
		two.new_size,                                  -- 已使用额度(亿元)
		one.registerenddate,                           -- 注册有效终止日
		one.registerenddate_month                      -- 注册有效终止日(年月)
		FROM base_tab_0 one
		INNER JOIN base_tab_1 two
			ON one.bondiriid = two.bondiriid
),
-- 通过(月份排名与注册额度)分组，并统计每种交易市场下的最近12个月下的注册额度
conver_tab AS (
	SELECT 
		registerenddate_month, 
		SUM(registerlimit) AS registerlimit,                -- 总注册额度(亿元)
		SUM(new_size) AS new_size                          -- 已使用额度(亿元)
	FROM base_tab 
	GROUP BY registerenddate_month
	ORDER BY registerenddate_month
)
select * from conver_tab
-- 统计每种交易市场下最近12个月下的发行规模  行转列操作
show_tab AS (
	SELECT 	registerenddate_month AS yearMonth, 
		registerlimit,                                                           -- 总注册额度(亿元)
		new_size as newSize,                                                     -- 已使用额度(亿元)
		(registerlimit - new_size)  as balance,                                  -- 剩余额度(亿元)
		((registerlimit - new_size) / registerlimit)  as balancePercent          -- 剩余额度占比
		
	FROM  conver_tab 
),
final_tab AS (
	SELECT virtual_time_period.year_month_int AS yearMonth, -- 年月份
				IFNULL( newSize, 0 ) AS newSize,                -- 已使用额度(亿元)
				IFNULL( balance, 0 ) AS balance,                -- 剩余额度(亿元)
				IFNULL( balancePercent, 0 ) AS balancePercent   -- 剩余额度占比
	FROM virtual_time_period 
	LEFT JOIN  show_tab ON yearMonth = virtual_time_period.year_month_int
	ORDER BY virtual_time_period.year_month_int
)
select * from final_tab
;


-- 按交易场所--银行间 -- 查询过去12月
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
base_tab_0 AS (
	SELECT 
		vtp.rank1,
		tti.bondiriid,
		tti.registerlimit,            -- 注册额度(亿元)
		tti.registerenddate,          -- 注册有效终止日
		tti.registerenddate_month     -- 注册有效终止日(年月)
		FROM t_tq_issueregister tti
		INNER JOIN virtual_time_period vtp
			ON vtp.year_month_int = tti.registerenddate_month
		INNER JOIN t_tq_issueregister_link ttil
			ON ttil.bondiriid = tti.bondiriid
),
base_tab_1 AS (
	SELECT 	
		ttil.bondiriid,
		(SUM(tbbi.new_size) / 10000) as new_size          -- 当前债券规模(亿元)
		FROM t_bond_basic_info tbbi
		INNER JOIN t_tq_issueregister_link ttil
			ON ttil.bond_uni_code = tbbi.bond_uni_code
		WHERE tbbi.del_status<>1 
			AND tbbi.iss_status=1
			AND tbbi.sec_mar_par IN ('3')
		GROUP BY ttil.bondiriid
),
base_tab AS (
	SELECT 
		one.rank1,
		one.bondiriid,
		one.registerlimit,                             -- 注册额度(亿元)
		two.new_size,                                  -- 已使用额度(亿元)
		one.registerenddate,                           -- 注册有效终止日
		one.registerenddate_month                      -- 注册有效终止日(年月)
		FROM base_tab_0 one
		INNER JOIN base_tab_1 two
			ON one.bondiriid = two.bondiriid
),
-- 通过(月份排名与注册额度)分组，并统计每种交易市场下的最近12个月下的注册额度
conver_tab AS (
	SELECT 
		registerenddate_month, 
		SUM(registerlimit) AS registerlimit,                -- 总注册额度(亿元)
		SUM(new_size) AS new_size                          -- 已使用额度(亿元)
	FROM base_tab 
	GROUP BY registerenddate_month
	ORDER BY registerenddate_month
),
-- 统计每种交易市场下最近12个月下的发行规模  行转列操作
show_tab AS (
	SELECT 	registerenddate_month AS yearMonth, 
		registerlimit,                                                           -- 总注册额度(亿元)
		new_size as newSize,                                                     -- 已使用额度(亿元)
		(registerlimit - new_size)  as balance,                                  -- 剩余额度(亿元)
		((registerlimit - new_size) / registerlimit)  as balancePercent          -- 剩余额度占比
		
	FROM  conver_tab 
),
final_tab AS (
	SELECT virtual_time_period.year_month_int AS yearMonth, -- 年月份
				IFNULL( newSize, 0 ) AS newSize,                -- 已使用额度(亿元)
				IFNULL( balance, 0 ) AS balance,                -- 剩余额度(亿元)
				IFNULL( balancePercent, 0 ) AS balancePercent   -- 剩余额度占比
	FROM virtual_time_period 
	LEFT JOIN  show_tab ON yearMonth = virtual_time_period.year_month_int
	ORDER BY virtual_time_period.year_month_int
)
select * from final_tab
;
############################  按交易场所 END       ############################################################################################################################################



############################  按主体类型 START       ############################################################################################################################################
-- 按主体类型--城投 -- 查询过去12月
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
base_tab_0 AS (
	SELECT 
		vtp.rank1,
		tti.bondiriid,
		tti.registerlimit,            -- 注册额度(亿元)
		tti.registerenddate,          -- 注册有效终止日
		tti.registerenddate_month     -- 注册有效终止日(年月)
		FROM t_tq_issueregister tti
		INNER JOIN virtual_time_period vtp
			ON vtp.year_month_int = tti.registerenddate_month
		INNER JOIN t_tq_issueregister_link ttil
			ON ttil.bondiriid = tti.bondiriid
),
base_tab_1 AS (
	SELECT 	
		ttil.bondiriid,
		(SUM(tbbi.new_size) / 10000) as new_size          -- 当前债券规模(亿元)
		FROM t_bond_basic_info tbbi
		INNER JOIN t_tq_issueregister_link ttil
			ON ttil.bond_uni_code = tbbi.bond_uni_code
		INNER JOIN t_com_info tci
			ON tbbi.com_uni_code = tci.com_uni_code
		WHERE tbbi.del_status<>1 
			AND tbbi.iss_status=1
			AND tci.is_city_annex=1
		GROUP BY ttil.bondiriid
),
base_tab AS (
	SELECT 
		one.rank1,
		one.bondiriid,
		one.registerlimit,                             -- 注册额度(亿元)
		two.new_size,                                  -- 已使用额度(亿元)
		one.registerenddate,                           -- 注册有效终止日
		one.registerenddate_month                      -- 注册有效终止日(年月)
		FROM base_tab_0 one
		INNER JOIN base_tab_1 two
			ON one.bondiriid = two.bondiriid
),
-- 通过(月份排名与注册额度)分组，并统计每种交易市场下的最近12个月下的注册额度
conver_tab AS (
	SELECT 
		registerenddate_month, 
		SUM(registerlimit) AS registerlimit,                -- 总注册额度(亿元)
		SUM(new_size) AS new_size                          -- 已使用额度(亿元)
	FROM base_tab 
	GROUP BY registerenddate_month
	ORDER BY registerenddate_month
),
-- 统计每种交易市场下最近12个月下的发行规模  行转列操作
show_tab AS (
	SELECT 	registerenddate_month AS yearMonth, 
		registerlimit,                                                           -- 总注册额度(亿元)
		new_size as newSize,                                                     -- 已使用额度(亿元)
		(registerlimit - new_size)  as balance,                                  -- 剩余额度(亿元)
		((registerlimit - new_size) / registerlimit)  as balancePercent          -- 剩余额度占比
		
	FROM  conver_tab 
),
final_tab AS (
	SELECT virtual_time_period.year_month_int AS yearMonth, -- 年月份
				IFNULL( newSize, 0 ) AS newSize,                -- 已使用额度(亿元)
				IFNULL( balance, 0 ) AS balance,                -- 剩余额度(亿元)
				IFNULL( balancePercent, 0 ) AS balancePercent   -- 剩余额度占比
	FROM virtual_time_period 
	LEFT JOIN  show_tab ON yearMonth = virtual_time_period.year_month_int
	ORDER BY virtual_time_period.year_month_int
)
select * from final_tab
;


-- 按主体类型--非城投 -- 查询过去12月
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
base_tab_0 AS (
	SELECT 
		vtp.rank1,
		tti.bondiriid,
		tti.registerlimit,            -- 注册额度(亿元)
		tti.registerenddate,          -- 注册有效终止日
		tti.registerenddate_month     -- 注册有效终止日(年月)
		FROM t_tq_issueregister tti
		INNER JOIN virtual_time_period vtp
			ON vtp.year_month_int = tti.registerenddate_month
		INNER JOIN t_tq_issueregister_link ttil
			ON ttil.bondiriid = tti.bondiriid
),
base_tab_1 AS (
	SELECT 	
		ttil.bondiriid,
		(SUM(tbbi.new_size) / 10000) as new_size          -- 当前债券规模(亿元)
		FROM t_bond_basic_info tbbi
		INNER JOIN t_tq_issueregister_link ttil
			ON ttil.bond_uni_code = tbbi.bond_uni_code
		INNER JOIN t_com_info tci
			ON tbbi.com_uni_code = tci.com_uni_code
		WHERE tbbi.del_status<>1 
			AND tbbi.iss_status=1
			AND tci.is_city_annex=0
		GROUP BY ttil.bondiriid
),
base_tab AS (
	SELECT 
		one.rank1,
		one.bondiriid,
		one.registerlimit,                             -- 注册额度(亿元)
		two.new_size,                                  -- 已使用额度(亿元)
		one.registerenddate,                           -- 注册有效终止日
		one.registerenddate_month                      -- 注册有效终止日(年月)
		FROM base_tab_0 one
		INNER JOIN base_tab_1 two
			ON one.bondiriid = two.bondiriid
),
-- 通过(月份排名与注册额度)分组，并统计每种交易市场下的最近12个月下的注册额度
conver_tab AS (
	SELECT 
		registerenddate_month, 
		SUM(registerlimit) AS registerlimit,                -- 总注册额度(亿元)
		SUM(new_size) AS new_size                          -- 已使用额度(亿元)
	FROM base_tab 
	GROUP BY registerenddate_month
	ORDER BY registerenddate_month
),
-- 统计每种交易市场下最近12个月下的发行规模  行转列操作
show_tab AS (
	SELECT 	registerenddate_month AS yearMonth, 
		registerlimit,                                                           -- 总注册额度(亿元)
		new_size as newSize,                                                     -- 已使用额度(亿元)
		(registerlimit - new_size)  as balance,                                  -- 剩余额度(亿元)
		((registerlimit - new_size) / registerlimit)  as balancePercent          -- 剩余额度占比
		
	FROM  conver_tab 
),
final_tab AS (
	SELECT virtual_time_period.year_month_int AS yearMonth, -- 年月份
				IFNULL( newSize, 0 ) AS newSize,                -- 已使用额度(亿元)
				IFNULL( balance, 0 ) AS balance,                -- 剩余额度(亿元)
				IFNULL( balancePercent, 0 ) AS balancePercent   -- 剩余额度占比
	FROM virtual_time_period 
	LEFT JOIN  show_tab ON yearMonth = virtual_time_period.year_month_int
	ORDER BY virtual_time_period.year_month_int
)
select * from final_tab
;
############################  按主体类型 END       ############################################################################################################################################



############################  按行业类型 START       ############################################################################################################################################
-- 按行业类型--行业类型 -- 查询过去12月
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
base_tab_0 AS (
	SELECT 
		vtp.rank1,
		tti.bondiriid,
		tti.registerlimit,            -- 注册额度(亿元)
		tti.registerenddate,          -- 注册有效终止日
		tti.registerenddate_month     -- 注册有效终止日(年月)
		FROM t_tq_issueregister tti
		INNER JOIN virtual_time_period vtp
			ON vtp.year_month_int = tti.registerenddate_month
		INNER JOIN t_tq_issueregister_link ttil
			ON ttil.bondiriid = tti.bondiriid
),
base_tab_1 AS (
	SELECT 	
		ttil.bondiriid,
		(SUM(tbbi.new_size) / 10000) as new_size          -- 当前债券规模(亿元)
		FROM t_bond_basic_info tbbi
		INNER JOIN t_tq_issueregister_link ttil
			ON ttil.bond_uni_code = tbbi.bond_uni_code
		INNER JOIN t_bond_industry_classification_sw tbic
			ON tbic.com_uni_code=tbbi.com_uni_code
		WHERE tbbi.del_status<>1 
			AND tbbi.iss_status=1
			AND tbic.indu_uni_code_sw2=480000
		GROUP BY ttil.bondiriid
),
base_tab AS (
	SELECT 
		one.rank1,
		one.bondiriid,
		one.registerlimit,                             -- 注册额度(亿元)
		two.new_size,                                  -- 已使用额度(亿元)
		one.registerenddate,                           -- 注册有效终止日
		one.registerenddate_month                      -- 注册有效终止日(年月)
		FROM base_tab_0 one
		INNER JOIN base_tab_1 two
			ON one.bondiriid = two.bondiriid
),
-- 通过(月份排名与注册额度)分组，并统计每种交易市场下的最近12个月下的注册额度
conver_tab AS (
	SELECT 
		registerenddate_month, 
		SUM(registerlimit) AS registerlimit,                -- 总注册额度(亿元)
		SUM(new_size) AS new_size                          -- 已使用额度(亿元)
	FROM base_tab 
	GROUP BY registerenddate_month
	ORDER BY registerenddate_month
),
-- 统计每种交易市场下最近12个月下的发行规模  行转列操作
show_tab AS (
	SELECT 	registerenddate_month AS yearMonth, 
		registerlimit,                                                           -- 总注册额度(亿元)
		new_size as newSize,                                                     -- 已使用额度(亿元)
		(registerlimit - new_size)  as balance,                                  -- 剩余额度(亿元)
		((registerlimit - new_size) / registerlimit)  as balancePercent          -- 剩余额度占比
		
	FROM  conver_tab 
),
final_tab AS (
	SELECT virtual_time_period.year_month_int AS yearMonth, -- 年月份
				IFNULL( newSize, 0 ) AS newSize,                -- 已使用额度(亿元)
				IFNULL( balance, 0 ) AS balance,                -- 剩余额度(亿元)
				IFNULL( balancePercent, 0 ) AS balancePercent   -- 剩余额度占比
	FROM virtual_time_period 
	LEFT JOIN  show_tab ON yearMonth = virtual_time_period.year_month_int
	ORDER BY virtual_time_period.year_month_int
)
select * from final_tab
;
############################  按行业类型 END       ############################################################################################################################################
