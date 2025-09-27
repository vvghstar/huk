



-- 新增的辅助字段赋值操作
UPDATE 
	default_bond_info 
SET 
	default_date_year=CAST(YEAR(default_date) as UNSIGNED INTEGER),
	default_date_month=CAST(concat(YEAR(default_date), lpad(month(default_date), 2, '0')) as UNSIGNED INTEGER),
	default_date_day=CAST(concat(YEAR(default_date), lpad(month(default_date), 2, '0'), lpad(DAY(default_date), 2, '0')) as UNSIGNED INTEGER);

-- 新增的辅助字段加入索引
CREATE INDEX default_bond_info_ddy_index ON default_bond_info (default_date_year);
CREATE INDEX default_bond_info_ddm_index ON default_bond_info (default_date_month);
CREATE INDEX default_bond_info_ddd_index ON default_bond_info (default_date_day);

SELECT 
 default_date,
 default_date_year,
 default_date_month,
 default_date_day,
 CAST(YEAR(default_date) as UNSIGNED INTEGER),
 CAST(concat(YEAR(default_date), lpad(month(default_date), 2, '0')) as UNSIGNED INTEGER),
 CAST(concat(YEAR(default_date), lpad(month(default_date), 2, '0'), lpad(DAY(default_date), 2, '0')) as UNSIGNED INTEGER)
FROM default_bond_info


SELECT distinct default_tag_code ,default_tag_name
FROM default_tag 
where default_tag_code in ('1','4','7','10')


############################  近期违约 START       ############################################################################################################################################

-- 统计出近三个月有违约的主体信息列表 -- 查询近3月(包含当月)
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
		dbi.default_date,             -- 违约日期
		dbi.default_date_year,        -- 违约日期(年)
		dbi.default_date_month,       -- 违约日期(年月)
		dbi.default_date_day,         -- 违约日期(年月日)
		tb.iss_name,                 -- 发行人
		dbi.com_uni_code,            -- 发行人统一编码
		dbi.default_type,            -- 违约类型code
		dt.default_tag_name,         -- 违约类型
		tb.bond_short_name,          -- 债券简称
		tb.bond_code                 -- 债券编码
	FROM default_bond_info dbi
	INNER JOIN t_bond_basic_info tb
	ON dbi.com_uni_code = tb.com_uni_code
		AND dbi.deleted=0
		AND tb.del_status = 0
		AND tb.info_state = 1
		AND tb.is_list_par = 1
		AND tb.curr_status = 1
		AND tb.bond_code IS NOT NULL
	INNER JOIN virtual_time_period vtp
	ON vtp.year_month_int = tb.actu_end_date_month
	LEFT JOIN default_tag dt
	ON dt.default_tag_code = dbi.default_type
),
-- 通过(兑付日与债券编码)分组，并统计每个兑付日下的债券编码的兑付额
conver_tab AS (
	SELECT 
		iss_name AS issName,                 -- 发行人
		bond_code AS bondCode,               -- 债券编码
		bond_short_name AS bondShortName,    -- 最新违约债券简称
		default_date_day AS yearMonthDay,    -- 违约日期(年月日) 
		default_type AS defaultType,         -- 违约类型code
		default_tag_name AS defaultTypeName -- 违约类型
	FROM base_tab 
	ORDER BY default_date_day DESC
)
select * from conver_tab
;

############################  近期违约 END        ############################################################################################################################################
