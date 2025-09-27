SELECT 
	a.area_uni_code1 as parentId,      -- 省份编码
	a.area_name1 as parentName,        -- 省份名称
	a.area_uni_code2 as areaId,        -- 市编码
	a.area_name2 as areaName           -- 市名称
FROM 
(
SELECT 
	cci.area_uni_code1,         -- 省份编码
	cci.area_name1,             -- 省份名称
	cci.area_uni_code2,         -- 市编码
	cci.area_name2              -- 市名称
FROM 
ctz_com_info cci
WHERE cci.area_uni_code2 IS NOT NULL AND  cci.area_name2 IS NOT NULL 
GROUP BY cci.area_uni_code2,cci.area_name2 ) a 




WHERE a.area_uni_code1=401202194



SELECT 
	DISTINCT
	cci.area_uni_code1,         -- 省份编码
	cci.area_name1              -- 省份名称
FROM 
ctz_com_info cci