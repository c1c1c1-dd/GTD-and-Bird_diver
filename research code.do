
*去中心化
foreach v of varlist GTD UGTD RGTD GBA MTA 人口密度 经济发展水平 对外开放水平 教育支出水平 移动电话普及率 政府干预程度 PM25年均浓度微克立方 {
    sum `v'
    gen c_`v' = `v' - r(mean)
}


*基准回归
gen c2_GTD=c_GTD*c_GTD

reg bird_diver c.c_GTD
estimates store model1

reg bird_diver c.c_GTD c.c2_GTD
estimates store model2

xtset city year
xtreg bird_diver c.c_GTD  i.year,fe
estimates store model3

xtset city year
xtreg bird_diver c.c_GTD c.c2_GTD i.year,fe
estimates store model4

xtset city year
xtreg bird_diver c.c_GTD c.c2_GTD GDP增速 对外开放水平 教育支出水平 移动电话普及率 政府干预程度 i.year,fe
estimates store model5

xtset city year
xtreg bird_diver c.c_GTD c.c2_GTD 人口密度 GDP增速 对外开放水平 教育支出水平 移动电话普及率 政府干预程度 PM25年均浓度微克立方 i.year,fe
estimates store model6


esttab model1 model2 model3 model4 model5 model6 using "基准回归.rtf", ///
replace ///
b(%9.4f) se(%9.4f) ///
star(* 0.1 ** 0.05 *** 0.01) ///
r2 ar2 ///
title("基准回归结果") ///
mtitle("模型(1)" "模型(2)" "模型(3)" "模型(4)" "模型(5)" "模型(6)")


*异质性分析
//区域
xtset city year
xtreg bird_diver1 c.c_GTD c.c2_GTD 人口密度 GDP增速 对外开放水平 教育支出水平 移动电话普及率 政府干预程度 PM25年均浓度微克立方 i.year if 区域==1,fe 

xtset city year
xtreg bird_diver1 c.c_GTD c.c2_GTD 人口密度 GDP增速 对外开放水平 教育支出水平 移动电话普及率 政府干预程度 PM25年均浓度微克立方 i.year if 区域==1 | 区域==2 ,fe 


//产业结构
xtset city year
xtreg bird_diver1 c.c_GTD c.c2_GTD 人口密度 GDP增速 对外开放水平 教育支出水平 移动电话普及率 政府干预程度 PM25年均浓度微克立方 i.year if high_industry_year==1,fe

xtset city year
xtreg bird_diver1 c.c_GTD c.c2_GTD 人口密度 GDP增速 对外开放水平 教育支出水平 移动电话普及率 政府干预程度 PM25年均浓度微克立方 i.year if high_industry_year==0,fe

//人口密度-城市规模
xtset city year
xtreg bird_diver1 c.c_GTD c.c2_GTD 人口密度 GDP增速 对外开放水平 教育支出水平 移动电话普及率 政府干预程度 PM25年均浓度微克立方 i.year if high_人口密度==1,fe

xtset city year
xtreg bird_diver1 c.c_GTD c.c2_GTD 人口密度 GDP增速 对外开放水平 教育支出水平 移动电话普及率 政府干预程度 PM25年均浓度微克立方 i.year if high_人口密度==0,fe



*技术异质性
xtset city year
xtreg bird_diver1 c.c_UGTD##c.c_UGTD  人口密度 GDP增速 对外开放水平 教育支出水平 移动电话普及率 政府干预程度 PM25年均浓度微克立方 i.year,fe

xtset city year
xtreg bird_diver1 c.c_RGTD##c.c_RGTD  人口密度 GDP增速 对外开放水平 教育支出水平 移动电话普及率 政府干预程度 PM25年均浓度微克立方 i.year,fe



*技术市场活跃度
xtset city year
xtreg bird_diver c.c_GTD##c.c_GTD c.c_TMA c.c_TMA#c.c_TMA c.c_TMA#c.c_GTD#c.c_GTD 人口密度 GDP增速 对外开放水平 教育支出水平 移动电话普及率 政府干预程度 PM25年均浓度微克立方 i.year,fe


*政府注意力
xtset city year
xtreg bird_diver c.c_GTD##c.c_GTD c.GBA c.GBA#c.c_GBA c.GBA#c.c_GTD#c.c_GTD 人口密度 GDP增速 对外开放水平 教育支出水平 移动电话普及率 政府干预程度 PM25年均浓度微克立方 i.year,fe

