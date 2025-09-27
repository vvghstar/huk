SELECT 
	a.indu_uni_code_sw2 as parentId,       -- 申万一级编码
	a.indu_uni_name_sw2 as parentName,     -- 申万一级行业类别
	a.indu_uni_code_sw as induUniCode,     -- 申万二级编码
	a.indu_uni_name_sw as induUniName      -- 申万二级行业类别
FROM 
(SELECT
	
	tbic.indu_uni_code_sw2,    -- 申万一级编码
	tbic.indu_uni_name_sw2,    -- 申万一级行业类别
	tbic.indu_uni_code_sw,     -- 申万二级编码
	tbic.indu_uni_name_sw      -- 申万二级行业类别
	
FROM
t_bond_industry_classification_sw tbic
WHERE tbic.indu_uni_code_sw IS NOT NULL AND  tbic.indu_uni_name_sw IS NOT NULL 
GROUP BY tbic.indu_uni_code_sw,tbic.indu_uni_name_sw ) a 

UNION ALL
SELECT 
	-1 as parentId,
	'' as parentName,
	b.indu_uni_code_sw2 as induUniCode,
	b.indu_uni_name_sw2 as induUniName
FROM 
(
SELECT
	
	tbic.indu_uni_code_sw2,    -- 申万一级编码
	tbic.indu_uni_name_sw2,    -- 申万一级行业类别
	tbic.indu_uni_code_sw,     -- 申万二级编码
	tbic.indu_uni_name_sw      -- 申万二级行业类别
	
FROM
t_bond_industry_classification_sw tbic
WHERE tbic.indu_uni_code_sw2 IS NOT NULL AND  tbic.indu_uni_name_sw2 IS NOT NULL 
GROUP BY tbic.indu_uni_code_sw2,tbic.indu_uni_name_sw2  ) b




WHERE a.indu_uni_code_sw2=240000


SELECT
	DISTINCT
	tbic.indu_uni_name_sw2,    -- 申万一级行业类别
	tbic.indu_uni_code_sw2    -- 申万一级编码
	
FROM
t_bond_industry_classification_sw tbic