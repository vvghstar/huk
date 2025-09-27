

############################  兑付日历 START       ############################################################################################################################################

-- 根据传入的月份统计出近三个月兑付总额列表 -- 查询近3月(包含当月)
-- 查询查询近3月(包含当月)虚拟时间段 
WITH virtual_time_period AS (
	SELECT 
		row_number() over (ORDER BY time_period.year_month_int DESC)  AS rank1, time_period.year_month_int
	FROM
	(
		select CAST(concat(YEAR(date_sub(NOW(), interval 2 month)), lpad(month(date_sub(NOW(), interval 2 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(date_sub(NOW(), interval 1 month)), lpad(month(date_sub(NOW(), interval 1 month)), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
			UNION ALL
		select CAST(concat(YEAR(NOW()), lpad(month(NOW()), 2, '0')) as UNSIGNED INTEGER) AS year_month_int
	) time_period
),
-- 查询所需字段的基础表 查询近3月(包含当月)
base_tab AS (
	SELECT 
		tb.actu_end_date,            -- 兑付日
		tb.actu_end_date_year,       -- 兑付日(年)
		tb.actu_end_date_month,      -- 兑付日(年月)
		tb.actu_end_date_day,        -- 兑付日(年月日)
		tb.new_size,                 -- 最新规模
		tb.bond_short_name,          -- 债券简称
		tb.bond_code                 -- 债券编码
	FROM t_bond_basic_info tb
	INNER JOIN virtual_time_period vtp
	ON vtp.year_month_int = tb.actu_end_date_month
		AND tb.del_status = 0
		AND tb.info_state = 1
		AND tb.is_list_par = 1
		AND tb.curr_status = 1
		AND tb.bond_code IS NOT NULL
		AND tb.new_size IS NOT NULL
		AND tb.actu_end_date_month=202112
),
-- 通过(兑付日与债券编码)分组，并统计每个兑付日下的债券编码的兑付额
conver_tab AS (
	SELECT 
		actu_end_date_day AS yearMonthDay,        -- 兑付日(年月日) 
		SUM(new_size) AS cashingAmt               -- 兑付额
	FROM base_tab 
	GROUP BY actu_end_date_day
	ORDER BY actu_end_date_day
)
select * from conver_tab
;

############################  兑付日历 END        ############################################################################################################################################



