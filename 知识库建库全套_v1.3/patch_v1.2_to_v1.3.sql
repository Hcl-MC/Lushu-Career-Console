-- 路书知识库 v1.2 → v1.3 增量补丁（可重复执行；只影响本次新增范围）
-- 生成 2026-11-16｜新增 5 册 / 4 个专业代码 / 10 份源文件
-- 事实来源：2026级人才培养方案 + 教学进程表，制定日期 2026年5月30日（文件未标注生效日期）
PRAGMA foreign_keys = OFF;
BEGIN;

DELETE FROM maj_semester_course WHERE major_id IN ('NET','AI','AII','IOT','UAV');
DELETE FROM maj_course WHERE major_id IN ('NET','AI','AII','IOT','UAV');
DELETE FROM maj_course_platform WHERE major_id IN ('NET','AI','AII','IOT','UAV');
DELETE FROM maj_certificate WHERE major_id IN ('NET','AI','AII','IOT','UAV');
DELETE FROM maj_career_orientation WHERE major_id IN ('NET','AI','AII','IOT','UAV');
DELETE FROM maj_position_ladder WHERE major_id IN ('NET','AI','AII','IOT','UAV');
DELETE FROM maj_core_ability WHERE major_id IN ('NET','AI','AII','IOT','UAV');
DELETE FROM maj_key_node WHERE major_id IN ('NET','AI','AII','IOT','UAV');
DELETE FROM maj_semester WHERE major_id IN ('NET','AI','AII','IOT','UAV');
DELETE FROM maj_overview WHERE major_id IN ('NET','AI','AII','IOT','UAV');
DELETE FROM maj_path_coverage WHERE major_id IN ('NET','AI','AII','IOT','UAV');
DELETE FROM maj_data_issue WHERE major_id IN ('NET','AI','AII','IOT','UAV');
DELETE FROM maj_major WHERE major_id IN ('NET','AI','AII','IOT','UAV');
DELETE FROM kb_section WHERE doc_id IN ('MAJOR_NET','MAJOR_AI','MAJOR_AI_INNOV','MAJOR_IOT','MAJOR_UAV');
DELETE FROM idx_entry WHERE doc_id IN ('MAJOR_NET','MAJOR_AI','MAJOR_AI_INNOV','MAJOR_IOT','MAJOR_UAV');
DELETE FROM act_major_position WHERE doc_id IN ('MAJOR_NET','MAJOR_AI','MAJOR_AI_INNOV','MAJOR_IOT','MAJOR_UAV');
DELETE FROM kb_search WHERE doc_id IN ('MAJOR_NET','MAJOR_AI','MAJOR_AI_INNOV','MAJOR_IOT','MAJOR_UAV');
DELETE FROM gov_variable WHERE doc_id IN ('MAJOR_NET','MAJOR_AI','MAJOR_AI_INNOV','MAJOR_IOT','MAJOR_UAV');
DELETE FROM gov_doc WHERE doc_id IN ('MAJOR_NET','MAJOR_AI','MAJOR_AI_INNOV','MAJOR_IOT','MAJOR_UAV');
DELETE FROM gov_gap WHERE gap_id LIKE 'GAP-V13-%';
DELETE FROM gov_source WHERE src_id LIKE 'SRC-V13-%';
DELETE FROM fact_major WHERE major_code IN ('510202','510209','510102','460609') AND doc_id IN ('MAJOR_NET','MAJOR_AI','MAJOR_AI_INNOV','MAJOR_IOT','MAJOR_UAV');
DELETE FROM fact_class_type WHERE type_id = 'CT_INNOV_AI';
DELETE FROM gov_build_log WHERE step LIKE 'v1.3%';
INSERT OR REPLACE INTO gov_doc (doc_id,doc_name,layer_code,file_name,kb_variable,doc_version,compiled_date,effective_note,char_len,section_cnt,note) VALUES ('MAJOR_NET','路书 · 计算机网络技术专业知识库','MAJOR','2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx + 2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm','KB_MAJOR_510202','清洗整合版 v1.3','2026-11-16','2026 级适用；文件未标注生效日期（制定日期 2026年5月30日）；附件文件名标注 2026年9月1日',15107,10,'源A 培养方案 + 源B 教学进程表；来源包：本次上传单件附件：培养方案 docx + 教学进程表 xlsm；制定人 杨镇豪；审核人 王珂');
INSERT OR REPLACE INTO gov_source (src_id,doc_id,src_type,src_name,src_url,published_at,stat_period,note) VALUES ('SRC-V13-NET-A','MAJOR_NET','官方','2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx',NULL,'2026年5月30日','2026 级','来源包：本次上传单件附件：培养方案 docx + 教学进程表 xlsm');
INSERT OR REPLACE INTO gov_source (src_id,doc_id,src_type,src_name,src_url,published_at,stat_period,note) VALUES ('SRC-V13-NET-B','MAJOR_NET','官方','2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm',NULL,'2026年5月30日','2026 级','来源包：本次上传单件附件：培养方案 docx + 教学进程表 xlsm');
INSERT OR REPLACE INTO maj_major (major_id,name,major_code,kb_variable,category_code,category_name,sub_category,group_name,duration,entry_req,college_name,grad_credit,grad_hours,cert_req,practice_ratio,effective_note,compiled_by,compiled_date,doc_id) VALUES ('NET','计算机网络技术','510202','KB_MAJOR_510202','51','电子与信息大类','计算机类（5102）','软件技术专业群','三年','普通高中毕业生、中等职业学校毕业生或同等学历者。','信息学院',166.0,2762.0,'原则上须在本校就读期间获得至少1个职业技能等级证书或职业资格证书',NULL,'2026 级适用；文件未标注生效日期（制定日期 2026年5月30日）；附件文件名标注 2026年9月1日','杨镇豪','2026年5月30日','MAJOR_NET');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('NET','专业名称','计算机网络技术','2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('NET','专业代码','510202','2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('NET','所属大类','电子与信息大类 (51)','2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('NET','所属专业类','计算机类（5102）','2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('NET','专业群','软件技术专业群','2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('NET','类型','三年制高职','2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('NET','学制','三年','2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('NET','入学要求','普通高中毕业生、中等职业学校毕业生或同等学历者。','2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('NET','所属学院','信息学院','2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('NET','制定人','杨镇豪','2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('NET','审核人','王珂','2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('NET','制定日期','2026年5月30日','2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('NET','毕业学分 / 学时','不低于 166 学分， 2762 学时；参加 6 个月岗位实习，且考核合格。','2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('NET','证书要求','原则上须在本校就读期间获得至少1个职业技能等级证书或职业资格证书','2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('NET','来源文件','2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx + 2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm','2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('NET','生效说明','2026 级适用；文件未标注生效日期（制定日期 2026年5月30日）；附件文件名标注 2026年9月1日','2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx');
INSERT INTO maj_career_orientation (id,major_id,position_group,job_category,cert_hint) VALUES (NULL,'NET','网络管理、网络设备配置与调试，计算机网络构建与管理，网络安全管理与应用。','信息和通信工程技术人员（2-02-10）、信息通信网络维护人员（4-04-02）、信息通信网络运行管理人员（4-04-04）','计算机网络设备调试员（三级/高级）、网络管理员、网络工程师、网络安全技术工程师、网络安全策略工程师、网络维护和故障诊断工程师、 Cisco系列认证：CCNA/CCNP/CCIE、 华为系列认证：HCIA/HCIP/HCIE、 红帽认证： RHCE和RHCSA。');
INSERT INTO maj_position_ladder (id,major_id,seq,direction,entry_position,develop_position) VALUES (NULL,'NET','1','网络管理','网络管理员、系统管理员、IT技术支持','网络运维主管、IT运维经理、IT技术负责人');
INSERT INTO maj_position_ladder (id,major_id,seq,direction,entry_position,develop_position) VALUES (NULL,'NET','2','网络工程','初级网络工程师、网络实施工程师','高级网络工程师、网络架构师、网络项目经理');
INSERT INTO maj_position_ladder (id,major_id,seq,direction,entry_position,develop_position) VALUES (NULL,'NET','3','信息安全管理','信息安全分析师、安全运维工程师','安全架构师、首席信息安全官、安全顾问');
INSERT INTO maj_position_ladder (id,major_id,seq,direction,entry_position,develop_position) VALUES (NULL,'NET','4','云计算','云运维、技术支持、实施工程师','云架构师、站点可靠性工程师、研发运维工程师、云成本优化分析师');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'NET','1.网络工程','1-1-1 深刻理解网络基本概念 1-1-2 掌握计算机网络体系结构和网络协议的基本原理 1-1-3 掌握计算机网络有关的标准化知识 1-1-4 掌握局域网组网技术，理解城域网和广域网基本技术');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'NET','1.网络工程','1-2-1 会配置主要型号的交换机和路由器，不熟悉的设备能够独立查资料配置 1-2-2 掌握ISO/OSI、TCP/IP、VLAN、各种LAN、WAN协议、各种路由协议、NAT的配置方法');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'NET','1.网络工程','1-3-1 熟悉服务器的基本知识，例如各种RAID、各种外设、SCSI卡等等 1-3-2 熟悉主流版本的Linux的安装、使用、配置 1-3-3 熟练掌握Windows server 2019、2022的安装、使用、配置排错 1-3-4 理解数据库的基本概念，会使用简单的SQL语句 1-3-5 掌握MySQL数据库的基本概念、体系结构、安装、配置、维护');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'NET','2.网络管理','2-1-1 了解识别网络对象的硬件情况 2-1-2 掌握网络的拓扑结构 2-1-3 掌握网络连接的设备和接入网络的方式 2-1-4 了解用户负载和定位方法 2-1-5 掌握网络的配置方法和协议选择 2-1-6 掌握网络服务器配置方法 2-1-7 了解网络安全控制的基本方法');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'NET','2.网络管理','2-2-1 故障检测与排除方法 2-2-2 网络日常检查及网络升级方法 2-2-3 掌握网络故障检测的基本方法和流程 2-2-4 学会发现故障迹象，定位追踪故障的根源，排除故障，记录故障的解决方法 2-2-5 能够制定网络巡检制度、巡检方法、巡检内容、计划等 2-2-6 具备对巡检结果进行分析的能力 2-2-7 能够根据网络的具体情况制定升级方案');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'NET','3.信息安全管理','3-1-1 保证信息处理和传输系统的正常运行，防止避免因系统的崩溃和损坏而对系统存储、处理和传输的消息造成破坏和损失 3-1-2 熟悉系统安全和数据安全的基础知识 3-1-3 能够制定系统安全策略');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'NET','3.信息安全管理','3-2-1 掌握网络安全的基本技术和主要的安全协议与安全系统 3-2-2 能够制定网络安全管理制度、网络安全访问策略、网络安全应急预案 3-2-3 掌握基本的网络安全设备的配置方法（防火墙、上网行为管理、防病毒等）');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'NET','3.信息安全管理','3-3-1 确保信息网上传播的安全 3-3-2 掌握信息过滤的基本方法 3-3-3 掌握在防火墙、上网行为管理等网络安全设备上配置信息过滤的基本方法');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'NET','4.云计算','4-1-1 熟练掌握Linux操作系统的日常管理与故障排查技能 4-1-2 具备主流公有云（如阿里云、华为云）计算、存储及网络资源的配置能力 4-1-3 能够运用Shell或Python脚本实现基础运维任务的自动化处理');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'NET','4.云计算','4-2-1 深入理解微服务架构，熟练掌握熟练掌握Docker容器镜像的构建与管理 4-2-2 具备Kubernetes（K8s）集群的搭建、部署及核心组件调优能力 4-2-3 能够运用CI/CD工具链实现云原生应用的自动化集成与交付');
INSERT OR REPLACE INTO maj_certificate (cert_id,major_id,seq,cert_name,issuer,cert_level,note) VALUES ('NET-CERT01','NET','1','华为认证网络工程师（HCIA）','华为技术有限公司','初级','来源：《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》表「职业技能等级证书或职业资格证书」；制定日期 2026年5月30日');
INSERT OR REPLACE INTO maj_certificate (cert_id,major_id,seq,cert_name,issuer,cert_level,note) VALUES ('NET-CERT02','NET','2','华为认证网络高级工程师（HCIP）','华为技术有限公司','中级','来源：《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》表「职业技能等级证书或职业资格证书」；制定日期 2026年5月30日');
INSERT OR REPLACE INTO maj_certificate (cert_id,major_id,seq,cert_name,issuer,cert_level,note) VALUES ('NET-CERT03','NET','3','信息通信网络运行管理员','广州华南商贸职业学院','四级','来源：《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》表「职业技能等级证书或职业资格证书」；制定日期 2026年5月30日');
INSERT OR REPLACE INTO maj_certificate (cert_id,major_id,seq,cert_name,issuer,cert_level,note) VALUES ('NET-CERT04','NET','4','网络管理员','人力资源和社会保障部、工业和信息化部','初级','来源：《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》表「职业技能等级证书或职业资格证书」；制定日期 2026年5月30日');
INSERT OR REPLACE INTO maj_certificate (cert_id,major_id,seq,cert_name,issuer,cert_level,note) VALUES ('NET-CERT05','NET','5','网络工程师','人力资源和社会保障部、工业和信息化部','中级','来源：《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》表「职业技能等级证书或职业资格证书」；制定日期 2026年5月30日');
INSERT OR REPLACE INTO maj_certificate (cert_id,major_id,seq,cert_name,issuer,cert_level,note) VALUES ('NET-CERT06','NET','6','网络系统建设与运维','华为技术有限公司','初级','来源：《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》表「职业技能等级证书或职业资格证书」；制定日期 2026年5月30日');
INSERT OR REPLACE INTO maj_certificate (cert_id,major_id,seq,cert_name,issuer,cert_level,note) VALUES ('NET-CERT07','NET','7','红帽认证工程师（RHCE）','红帽公司','中级','来源：《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》表「职业技能等级证书或职业资格证书」；制定日期 2026年5月30日');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'NET','通识课程平台','公共必修课程','思想道德与法治、毛泽东思想和中国特色社会主义理论体系概论、习近平新时代中国特色社会主义思想概论、四史（选学一门）、形势与政策（含廉洁修身）、体育（一至四）、大学生心理健康教育、中华优秀传统文化、劳动教育、军事理论、高职英语（一、二）、国家安全教育、人工智能导论、走在前列的广东实践、新时代实践育人');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'NET','通识课程平台','公共选修课程','美育、节能减排、绿色环保、金融知识、社会责任、危机干预、健康导航、艺术赏析等课程');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'NET','专业课程平台','专业群共享课程','编程基础、网络技术基础、MySQL数据库应用');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'NET','专业课程平台','专业基础必修 课程','信息技术与现代社会、Windows服务器配置与管理');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'NET','专业课程平台','专业核心课程','路由与交换技术、Windows服务器高级应用、Linux服务器配置与管理、网络运行与维护、信息安全技术、高级路由交换技术');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'NET','专业课程平台','专业延展课程','网络管理员考证、网络工程师考证');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'NET','专业课程平台','专业拓展课程','云计算技术与应用、大数据平台部署与运维、虚拟化技术、工业互联网与边缘计算网络、无线局域网技术、5G移动通信技术、网络运维开发、网络协议分析与应用');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'NET','实践课程平台','专项实践课程','入学教育与专业概论、军事实践');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'NET','实践课程平台','综合技能课程','网络搭建综合实训、路由交换综合实训、系统运维综合实训');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'NET','实践课程平台','企业实践教学 课程','专业认知、认识实习、岗位实习');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'NET','就业与育人体系平台','双创就业课程','创新创业通识课程、就业与职业规划、职场分享');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'NET','就业与育人体系平台','十大育人体系 课程','“三全育人、五育并举”十大育人体系课程');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26GC060001','NET','26GC060001','思想道德与法治','通识课程平台 / 公共必修课程',3.0,48.0,48.0,0.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',1,'NET-26GC060001','思想道德与法治','公共必修课程','2/12W',3.0,48.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',2,'NET-26GC060001','思想道德与法治','公共必修课程','2/12W',3.0,48.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26GC060002','NET','26GC060002','毛泽东思想和中国特色社会主义理论体系概论','通识课程平台 / 公共必修课程',2.0,28.0,28.0,0.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',3,'NET-26GC060002','毛泽东思想和中国特色社会主义理论体系概论','公共必修课程','2/14W',2.0,28.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'NET','考试课','3','毛泽东思想和中国特色社会主义理论体系概论','2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm / 26GC060002');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26GC060003','NET','26GC060003','习近平新时代中国特色社会主义思想概论','通识课程平台 / 公共必修课程',3.0,44.0,44.0,0.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',4,'NET-26GC060003','习近平新时代中国特色社会主义思想概论','公共必修课程','4/11W',3.0,44.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26GC060004','NET','26GC060004','形势与政策','通识课程平台 / 公共必修课程',1.0,48.0,24.0,24.0,'考查',0,0,'★1｜来源：《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',1,'NET-26GC060004','形势与政策','公共必修课程','2/4W',1.0,48.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',2,'NET-26GC060004','形势与政策','公共必修课程','2/4W',1.0,48.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',3,'NET-26GC060004','形势与政策','公共必修课程','2/4W',1.0,48.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',4,'NET-26GC060004','形势与政策','公共必修课程','2/4W',1.0,48.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',5,'NET-26GC060004','形势与政策','公共必修课程','2/4W',1.0,48.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',6,'NET-26GC060004','形势与政策','公共必修课程','2/4W',1.0,48.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26GC060005','NET','26GC060005','四史（选学1门课程）','通识课程平台 / 公共必修课程',1.0,16.0,10.0,6.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',1,'NET-26GC060005','四史（选学1门课程）','公共必修课程','2/4W',1.0,16.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',2,'NET-26GC060005','四史（选学1门课程）','公共必修课程','2/4W',1.0,16.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26GC030001','NET','26GC030001','体育与健康一','通识课程平台 / 公共必修课程',1.5,26.0,4.0,22.0,'考查',0,0,'★2｜来源：《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',1,'NET-26GC030001','体育与健康一','公共必修课程','2/13W',1.5,26.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26GC030002','NET','26GC030002','体育与健康二','通识课程平台 / 公共必修课程',2.0,32.0,4.0,28.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',2,'NET-26GC030002','体育与健康二','公共必修课程','2/16W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26GC030003','NET','26GC030003','体育与健康三','通识课程平台 / 公共必修课程',1.5,26.0,4.0,22.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',3,'NET-26GC030003','体育与健康三','公共必修课程','2/13W',1.5,26.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26GC030004','NET','26GC030004','体育与健康四','通识课程平台 / 公共必修课程',1.5,24.0,4.0,20.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',4,'NET-26GC030004','体育与健康四','公共必修课程','2/12W',1.5,24.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26GC000001','NET','26GC000001','大学生心理健康教育','通识课程平台 / 公共必修课程',2.0,32.0,12.0,20.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',1,'NET-26GC000001','大学生心理健康教育','公共必修课程','2/4W',2.0,32.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',2,'NET-26GC000001','大学生心理健康教育','公共必修课程','2/4W',2.0,32.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',3,'NET-26GC000001','大学生心理健康教育','公共必修课程','2/4W',2.0,32.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',4,'NET-26GC000001','大学生心理健康教育','公共必修课程','2/4W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26GC030005','NET','26GC030005','中华优秀传统文化','通识课程平台 / 公共必修课程',1.5,24.0,20.0,4.0,'考查',0,0,'★3｜来源：《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',2,'NET-26GC030005','中华优秀传统文化','公共必修课程','2/12W',1.5,24.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26GC030006','NET','26GC030006','劳动教育','通识课程平台 / 公共必修课程',1.0,20.0,4.0,16.0,'考查',0,0,'★4｜来源：《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',1,'NET-26GC030006','劳动教育','公共必修课程','2/2W',1.0,20.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',2,'NET-26GC030006','劳动教育','公共必修课程','2/8W',1.0,20.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26GC000002','NET','26GC000002','军事理论','通识课程平台 / 公共必修课程',2.0,36.0,16.0,20.0,'考查',0,0,'★5｜来源：《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',1,'NET-26GC000002','军事理论','公共必修课程','4/9W',2.0,36.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26GC060006','NET','26GC060006','国家安全教育','通识课程平台 / 公共必修课程',1.0,16.0,8.0,8.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',1,'NET-26GC060006','国家安全教育','公共必修课程','8/T',1.0,16.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',2,'NET-26GC060006','国家安全教育','公共必修课程','8/T',1.0,16.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26GC030007','NET','26GC030007','高职英语一','通识课程平台 / 公共必修课程',3.0,52.0,36.0,16.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',1,'NET-26GC030007','高职英语一','公共必修课程','4/13W',3.0,52.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'NET','考试课','1','高职英语一','2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm / 26GC030007');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26GC030008','NET','26GC030008','高职英语二','通识课程平台 / 公共必修课程',4.0,60.0,44.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',2,'NET-26GC030008','高职英语二','公共必修课程','4/15W',4.0,60.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26GC010001','NET','26GC010001','人工智能导论','通识课程平台 / 公共必修课程',3.0,48.0,10.0,38.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',1,'NET-26GC010001','人工智能导论','公共必修课程','4/12W',3.0,48.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26GC060007','NET','26GC060007','走在前列的广东实践','通识课程平台 / 公共必修课程',1.0,16.0,12.0,4.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',4,'NET-26GC060007','走在前列的广东实践','公共必修课程','2/8W',1.0,16.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26GC060008','NET','26GC060008','新时代实践教育','通识课程平台 / 公共必修课程',2.0,32.0,16.0,16.0,NULL,0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',4,'NET-26GC060008','新时代实践教育','公共必修课程','2/16W',2.0,32.0,NULL);
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26GE000001','NET','26GE000001','公共选修1','通识课程平台 / 公共选修课程',2.0,32.0,16.0,16.0,'考查',0,0,'美育、节能减排、绿色环保、金融知识、社会责任、危机干预、健康导航、艺术赏析等课程｜来源：《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',2,'NET-26GE000001','公共选修1','公共选修课程','2/16W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26GE000002','NET','26GE000002','公共选修2','通识课程平台 / 公共选修课程',2.0,32.0,16.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',3,'NET-26GE000002','公共选修2','公共选修课程','2/16W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26GE000003','NET','26GE000003','公共选修3','通识课程平台 / 公共选修课程',2.0,32.0,16.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',4,'NET-26GE000003','公共选修3','公共选修课程','2/16W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26GE000004','NET','26GE000004','公共选修4','通识课程平台 / 公共选修课程',2.0,32.0,16.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',5,'NET-26GE000004','公共选修4','公共选修课程','4/8W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26SM010401','NET','26SM010401','编程基础','专业课程平台 / 专业群共享课程',3.0,52.0,26.0,26.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',1,'NET-26SM010401','编程基础','专业群共享课程','4/13W',3.0,52.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'NET','考试课','1','编程基础','2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm / 26SM010401');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26SM010402','NET','26SM010402','网络技术基础','专业课程平台 / 专业群共享课程',1.5,26.0,20.0,6.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',1,'NET-26SM010402','网络技术基础','专业群共享课程','2/13W',1.5,26.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'NET','考试课','1','网络技术基础','2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm / 26SM010402');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26SM010403','NET','26SM010403','MySQL数据库应用','专业课程平台 / 专业群共享课程',4.0,64.0,32.0,32.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',2,'NET-26SM010403','MySQL数据库应用','专业群共享课程','4/16W',4.0,64.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'NET','考试课','2','MySQL数据库应用','2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm / 26SM010403');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26SM010304','NET','26SM010304','信息技术与现代社会','专业课程平台 / 专业基础必修课程',3.0,52.0,26.0,26.0,'考查',0,0,'新增社科类课程｜来源：《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',1,'NET-26SM010304','信息技术与现代社会','专业基础必修课程','4/13W',3.0,52.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26SM010305','NET','26SM010305','Windows服务器配置与管理','专业课程平台 / 专业基础必修课程',3.0,52.0,26.0,26.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',1,'NET-26SM010305','Windows服务器配置与管理','专业基础必修课程','4/13W',3.0,52.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26SI010301','NET','26SI010301','路由与交换技术','专业课程平台 / 专业核心课程',6.0,96.0,32.0,64.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',2,'NET-26SI010301','路由与交换技术','专业核心课程','6/16W',6.0,96.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'NET','考试课','2','路由与交换技术','2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm / 26SI010301');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26SI010302','NET','26SI010302','Windows服务器高级应用','专业课程平台 / 专业核心课程',6.0,96.0,32.0,64.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',2,'NET-26SI010302','Windows服务器高级应用','专业核心课程','6/16W',6.0,96.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26SI010303','NET','26SI010303','Linux服务器配置与管理','专业课程平台 / 专业核心课程',6.0,96.0,32.0,64.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',3,'NET-26SI010303','Linux服务器配置与管理','专业核心课程','6/16W',6.0,96.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'NET','考试课','3','Linux服务器配置与管理','2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm / 26SI010303');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26SI010304','NET','26SI010304','网络运行与维护','专业课程平台 / 专业核心课程',8.0,128.0,48.0,80.0,'考试',1,1,'技能大赛｜来源：《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',3,'NET-26SI010304','网络运行与维护','专业核心课程','8/16W',8.0,128.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'NET','技能竞赛','3','网络运行与维护','2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm / 26SI010304');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26SI010305','NET','26SI010305','信息安全技术','专业课程平台 / 专业核心课程',6.0,96.0,32.0,64.0,'考查',0,1,'技能大赛｜来源：《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',3,'NET-26SI010305','信息安全技术','专业核心课程','6/16W',6.0,96.0,'考查');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'NET','技能竞赛','3','信息安全技术','2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm / 26SI010305');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26SI010306','NET','26SI010306','高级路由交换技术','专业课程平台 / 专业核心课程',6.0,96.0,32.0,64.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',4,'NET-26SI010306','高级路由交换技术','专业核心课程','6/16W',6.0,96.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'NET','考试课','4','高级路由交换技术','2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm / 26SI010306');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26ST010301','NET','26ST010301','网络管理员考证','专业课程平台 / 专业延展课程',4.0,64.0,32.0,32.0,'考查',0,0,'考证｜来源：《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',3,'NET-26ST010301','网络管理员考证','专业延展课程','4/16W',4.0,64.0,'考查');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'NET','考证课','3','网络管理员考证','2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm / 26ST010301');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26ST010302','NET','26ST010302','网络工程师考证','专业课程平台 / 专业延展课程',4.0,64.0,32.0,32.0,'考试',1,0,'考证｜来源：《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',4,'NET-26ST010302','网络工程师考证','专业延展课程','4/16W',4.0,64.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'NET','考证课','4','网络工程师考证','2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm / 26ST010302');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26SE010301','NET','26SE010301','云计算技术与应用','专业课程平台 / 专业拓展课程',4.0,64.0,32.0,32.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',4,'NET-26SE010301','云计算技术与应用','专业拓展课程','4/16W',4.0,64.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26SE010302','NET','26SE010302','虚拟化技术','专业课程平台 / 专业拓展课程',2.0,32.0,16.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',4,'NET-26SE010302','虚拟化技术','专业拓展课程','2/16W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26SE010303','NET','26SE010303','无线局域网技术','专业课程平台 / 专业拓展课程',1.0,20.0,10.0,10.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',5,'NET-26SE010303','无线局域网技术','专业拓展课程','2/10W',1.0,20.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26SE010304','NET','26SE010304','网络运维开发','专业课程平台 / 专业拓展课程',2.5,40.0,10.0,30.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',5,'NET-26SE010304','网络运维开发','专业拓展课程','4/10W',2.5,40.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26PC000001','NET','26PC000001','入学教育与专业概论','实践课程平台 / 专项实践课程',0.5,8.0,8.0,0.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',1,'NET-26PC000001','入学教育与专业概论','专项实践课程','2/T',0.5,8.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',2,'NET-26PC000001','入学教育与专业概论','专项实践课程','2/T',0.5,8.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',3,'NET-26PC000001','入学教育与专业概论','专项实践课程','2/T',0.5,8.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',4,'NET-26PC000001','入学教育与专业概论','专项实践课程','2/T',0.5,8.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26PC000002','NET','26PC000002','军事实践','实践课程平台 / 专项实践课程',2.0,112.0,0.0,112.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',1,'NET-26PC000002','军事实践','专项实践课程','3W',2.0,112.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26PW010301','NET','26PW010301','网络搭建综合实训','实践课程平台 / 综合技能课程',2.0,40.0,NULL,40.0,NULL,0,0,'专周实训1｜来源：《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',2,'NET-26PW010301','网络搭建综合实训','综合技能课程','2W',2.0,40.0,NULL);
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'NET','实习节点','2','网络搭建综合实训','2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm / 26PW010301');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26PW010302','NET','26PW010302','路由交换综合实训','实践课程平台 / 综合技能课程',2.0,40.0,NULL,40.0,NULL,0,0,'专周实训2｜来源：《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',3,'NET-26PW010302','路由交换综合实训','综合技能课程','2W',2.0,40.0,NULL);
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'NET','实习节点','3','路由交换综合实训','2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm / 26PW010302');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26PW010303','NET','26PW010303','系统运维综合实训','实践课程平台 / 综合技能课程',2.0,40.0,NULL,40.0,NULL,0,0,'专周实训3｜来源：《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',4,'NET-26PW010303','系统运维综合实训','综合技能课程','2W',2.0,40.0,NULL);
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'NET','实习节点','4','系统运维综合实训','2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm / 26PW010303');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26PB000001','NET','26PB000001','专业认知','实践课程平台 / 企业实践教学',0.5,8.0,NULL,8.0,'考查',0,0,'在1门核心课程中安排课时｜来源：《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',1,'NET-26PB000001','专业认知','企业实践教学','8/T',0.5,8.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26PB000002','NET','26PB000002','认识实习','实践课程平台 / 企业实践教学',1.0,16.0,NULL,16.0,'考查',0,0,'在2门核心课程中安排课时｜来源：《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',2,'NET-26PB000002','认识实习','企业实践教学','8/T',1.0,16.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',3,'NET-26PB000002','认识实习','企业实践教学','8/T',1.0,16.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26PB000003','NET','26PB000003','岗位实习','实践课程平台 / 企业实践教学',26.0,360.0,0.0,360.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',5,'NET-26PB000003','岗位实习','企业实践教学','6W',26.0,360.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',6,'NET-26PB000003','岗位实习','企业实践教学','20W',26.0,360.0,'考查');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'NET','岗位实习','5','岗位实习','2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm / 26PB000003');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26EC000001','NET','26EC000001','创新创业通识课程','就业与育人体系平台 / 双创就业
课程',1.0,16.0,8.0,8.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',1,'NET-26EC000001','创新创业通识课程','双创就业
课程','2/4W',1.0,16.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',2,'NET-26EC000001','创新创业通识课程','双创就业
课程','2/4W',1.0,16.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26EC000002','NET','26EC000002','就业与职业规划','就业与育人体系平台 / 双创就业
课程',1.0,20.0,4.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',1,'NET-26EC000002','就业与职业规划','双创就业
课程','2/6W',1.0,20.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',4,'NET-26EC000002','就业与职业规划','双创就业
课程','2/4W',1.0,20.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26EC000003','NET','26EC000003','职场分享','就业与育人体系平台 / 双创就业
课程',0.5,8.0,NULL,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',3,'NET-26EC000003','职场分享','双创就业
课程','2/4W',0.5,8.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26ES000001','NET','26ES000001','文化育人','就业与育人体系平台 / 十大育人体系课程',1.5,24.0,16.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',1,'NET-26ES000001','文化育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',2,'NET-26ES000001','文化育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',3,'NET-26ES000001','文化育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',4,'NET-26ES000001','文化育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',5,'NET-26ES000001','文化育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26ES000002','NET','26ES000002','管理育人','就业与育人体系平台 / 十大育人体系课程',2.5,40.0,8.0,32.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',1,'NET-26ES000002','管理育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',2,'NET-26ES000002','管理育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',3,'NET-26ES000002','管理育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',4,'NET-26ES000002','管理育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',5,'NET-26ES000002','管理育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26ES000003','NET','26ES000003','服务育人','就业与育人体系平台 / 十大育人体系课程',1.0,16.0,8.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',1,'NET-26ES000003','服务育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',2,'NET-26ES000003','服务育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',3,'NET-26ES000003','服务育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',4,'NET-26ES000003','服务育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',5,'NET-26ES000003','服务育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26ES000004','NET','26ES000004','网络育人','就业与育人体系平台 / 十大育人体系课程',1.0,16.0,8.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',1,'NET-26ES000004','网络育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',2,'NET-26ES000004','网络育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',3,'NET-26ES000004','网络育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',4,'NET-26ES000004','网络育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',5,'NET-26ES000004','网络育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26ES000005','NET','26ES000005','科研育人','就业与育人体系平台 / 十大育人体系课程',1.5,24.0,8.0,16.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',1,'NET-26ES000005','科研育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',2,'NET-26ES000005','科研育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',3,'NET-26ES000005','科研育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',4,'NET-26ES000005','科研育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',5,'NET-26ES000005','科研育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26ES000006','NET','26ES000006','课程育人','就业与育人体系平台 / 十大育人体系课程',1.0,16.0,8.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',1,'NET-26ES000006','课程育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',2,'NET-26ES000006','课程育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',3,'NET-26ES000006','课程育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',4,'NET-26ES000006','课程育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',5,'NET-26ES000006','课程育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26ES000007','NET','26ES000007','心理育人','就业与育人体系平台 / 十大育人体系课程',1.0,16.0,8.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',1,'NET-26ES000007','心理育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',2,'NET-26ES000007','心理育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',3,'NET-26ES000007','心理育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',4,'NET-26ES000007','心理育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',5,'NET-26ES000007','心理育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26ES000008','NET','26ES000008','实践育人','就业与育人体系平台 / 十大育人体系课程',2.5,40.0,24.0,16.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',1,'NET-26ES000008','实践育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',2,'NET-26ES000008','实践育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',3,'NET-26ES000008','实践育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',4,'NET-26ES000008','实践育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',5,'NET-26ES000008','实践育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26ES000009','NET','26ES000009','资助育人','就业与育人体系平台 / 十大育人体系课程',1.0,16.0,8.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',1,'NET-26ES000009','资助育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',2,'NET-26ES000009','资助育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',3,'NET-26ES000009','资助育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',4,'NET-26ES000009','资助育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',5,'NET-26ES000009','资助育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('NET-26ES000010','NET','26ES000010','组织育人','就业与育人体系平台 / 十大育人体系课程',1.0,16.0,8.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',1,'NET-26ES000010','组织育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',2,'NET-26ES000010','组织育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',3,'NET-26ES000010','组织育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',4,'NET-26ES000010','组织育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'NET',5,'NET-26ES000010','组织育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT OR REPLACE INTO maj_semester (major_id,semester,weeks_regular,weeks_practice,weeks_total,note) VALUES ('NET',1,NULL,NULL,NULL,'原文 I5:N5 = ｜来源：《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》');
INSERT OR REPLACE INTO maj_semester (major_id,semester,weeks_regular,weeks_practice,weeks_total,note) VALUES ('NET',2,NULL,NULL,NULL,'原文 I5:N5 = ｜来源：《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》');
INSERT OR REPLACE INTO maj_semester (major_id,semester,weeks_regular,weeks_practice,weeks_total,note) VALUES ('NET',3,NULL,NULL,NULL,'原文 I5:N5 = ｜来源：《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》');
INSERT OR REPLACE INTO maj_semester (major_id,semester,weeks_regular,weeks_practice,weeks_total,note) VALUES ('NET',4,NULL,NULL,NULL,'原文 I5:N5 = ｜来源：《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》');
INSERT OR REPLACE INTO maj_semester (major_id,semester,weeks_regular,weeks_practice,weeks_total,note) VALUES ('NET',5,NULL,NULL,NULL,'原文 I5:N5 = ｜来源：《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》');
INSERT OR REPLACE INTO maj_semester (major_id,semester,weeks_regular,weeks_practice,weeks_total,note) VALUES ('NET',6,NULL,NULL,NULL,'原文 I5:N5 = ｜来源：《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》');
INSERT OR REPLACE INTO maj_path_coverage (major_id,path,coverage,note,path_code) VALUES ('NET','就业','充分覆盖','《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》表1/晋升表/能力表/证书表 + 《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》课程与学期安排','PATH-EMP');
INSERT OR REPLACE INTO maj_path_coverage (major_id,path,coverage,note,path_code) VALUES ('NET','专插本 / 专升本','未覆盖','未覆盖：本次两册原文未检索到专插本 / 专升本 / 专本衔接 / 自考相沟通相关表述。','PATH-UPG');
INSERT OR REPLACE INTO maj_path_coverage (major_id,path,coverage,note,path_code) VALUES ('NET','考编','未覆盖','本次两册原文未检索到公务员 / 事业单位编制 / 考编相关表述。','PATH-GOV');
INSERT INTO maj_data_issue (id,major_id,issue_no,issue,handling) VALUES (NULL,'NET','NET-I01','教学进程表中仅 D 列有课程名、无课程代码的备选课程行（专业拓展课程）未作为独立课程入库，原文保留在册 §7。','按原文保留，不推测、不补写');
INSERT INTO maj_data_issue (id,major_id,issue_no,issue,handling) VALUES (NULL,'NET','NET-I02','小计 / 合计行未作为课程入库；学分、学时、周学时原文保留在册 §8。','按原文保留，不推测、不补写');
INSERT INTO maj_data_issue (id,major_id,issue_no,issue,handling) VALUES (NULL,'NET','NET-I03','各学期周数按原文 I5:N5 的「x+yW」拆分为两个数字并求和，未对口径作定性解释。','按原文保留，不推测、不补写');
INSERT INTO maj_data_issue (id,major_id,issue_no,issue,handling) VALUES (NULL,'NET','NET-I04','文件未标注生效日期，仅标注制定日期 2026年5月30日；所有引用按制定日期口径标注。','按原文保留，不推测、不补写');
UPDATE fact_major SET major_code=COALESCE(major_code,'510202'), note=COALESCE(note,'')||'；专业代码 510202 来自《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》' WHERE major_name='计算机网络技术' AND (note IS NULL OR note NOT LIKE '%专业代码 510202 来自%');
INSERT OR REPLACE INTO act_major_position (mp_id,college_name,major_name,positions_text,has_national_standard,note,doc_id) VALUES ('NET-MP01','信息学院','计算机网络技术','网络管理、网络设备配置与调试，计算机网络构建与管理，网络安全管理与应用。；网络管理：网络管理员、系统管理员、IT技术支持→网络运维主管、IT运维经理、IT技术负责人；网络工程：初级网络工程师、网络实施工程师→高级网络工程师、网络架构师、网络项目经理；信息安全管理：信息安全分析师、安全运维工程师→安全架构师、首席信息安全官、安全顾问；云计算：云运维、技术支持、实施工程师→云架构师、站点可靠性工程师、研发运维工程师、云成本优化分析师','原文未标注','来源：《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》表1/岗位能力晋升表；制定日期 2026年5月30日；岗位职责与薪资原文未给出','MAJOR_NET');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_NET#0001','MAJOR_NET','1','专业概况','1','1、专业概况',2,NULL,NULL,'| 项目 | 内容 | 来源 |
|---|---|---|
| 专业名称 | 计算机网络技术 | 《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》二、专业名称、代码及所属专业群 |
| 专业代码 | 510202 | 《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》二 / 《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》A2 行 |
| 所属专业大类 | 电子与信息大类 (51) | 《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》表1 职业面向分析表 |
| 所属专业类 | 计算机类（5102） | 《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》表1 职业面向分析表 |
| 类型 | 三年制高职 | 《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》封面 |
| 学制 | 三年 | 《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》四、学制 |
| 入学要求 | 普通高中毕业生、中等职业学校毕业生或同等学历者。 | 《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》三、入学要求 |
| 专业群 | 软件技术专业群 | 《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》二、专业名称、代码及所属专业群 |
| 所属学院 | 信息学院 | 《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》A2 行 |
| 制定人 / 审核人 | 杨镇豪 / 王珂 | 《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》封面表 |
| 制定日期 | 2026年5月30日 | 《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》封面表 |
| 毕业学分 / 学时 | 不低于 166 学分， 2762 学时；参加 6 个月岗位实习，且考核合格。 | 《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》八、毕业学分 |
| 证书要求 | 原则上须在本校就读期间获得至少1个职业技能等级证书或职业资格证书 | 《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》八、毕业学分 |

**培养目标（原文）**

本专业为广东省级高水平专业群专业，以立德树人为根本，培养能够践行社会主义核心价值观，德智体美劳全面发展，具有扎实的科学文化基础、良好人文素养、数字素养、职业道德、创新意识及工匠精神，掌握计算机网络技术领域的专业知识和技术技能，具备职业综合素质和行动能力，面向粤港澳大湾区数字经济与数字中国建设领域，对接数字产业化、产业数字化、智能化、绿色化发展新趋势，培养掌握网络架构设计、系统运维管理、网络安全防护、云网融合技术、网络自动化运维等知识和技术技能的高素质技能人才。

**毕业要求（原文）**

根据本专业人才培养方案确定的目标和培养规格，学生须在规定修业年限内修满专业人才培养方案规定的全部课程且考核合格，“三全育人，五育并举”十大育人体系第二课堂达到规定学分，《国家学生体质健康标准》测试合格，符合《广州华南商贸职业学院学籍管理规定》规定的毕业条件，原则上须在本校就读期间获得至少1个职业技能等级证书或职业资格证书，准予毕业。

不低于 166 学分， 2762 学时；参加 6 个月岗位实习，且考核合格。

> 来源：《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》；文件内标注制定日期 2026年5月30日。',1676,'KB_MAJOR_510202_S1');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_NET#0001','MAJOR_NET','1、专业概况','| 项目 | 内容 | 来源 |
|---|---|---|
| 专业名称 | 计算机网络技术 | 《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》二、专业名称、代码及所属专业群 |
| 专业代码 | 510202 | 《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》二 / 《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》A2 行 |
| 所属专业大类 | 电子与信息大类 (51) | 《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》表1 职业面向分析表 |
| 所属专业类 | 计算机类（5102） | 《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》表1 职业面向分析表 |
| 类型 | 三年制高职 | 《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》封面 |
| 学制 | 三年 | 《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》四、学制 |
| 入学要求 | 普通高中毕业生、中等职业学校毕业生或同等学历者。 | 《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》三、入学要求 |
| 专业群 | 软件技术专业群 | 《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》二、专业名称、代码及所属专业群 |
| 所属学院 | 信息学院 | 《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》A2 行 |
| 制定人 / 审核人 | 杨镇豪 / 王珂 | 《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》封面表 |
| 制定日期 | 2026年5月30日 | 《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》封面表 |
| 毕业学分 / 学时 | 不低于 166 学分， 2762 学时；参加 6 个月岗位实习，且考核合格。 | 《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》八、毕业学分 |
| 证书要求 | 原则上须在本校就读期间获得至少1个职业技能等级证书或职业资格证书 | 《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》八、毕业学分 |

**培养目标（原文）**

本专业为广东省级高水平专业群专业，以立德树人为根本，培养能够践行社会主义核心价值观，德智体美劳全面发展，具有扎实的科学文化基础、良好人文素养、数字素养、职业道德、创新意识及工匠精神，掌握计算机网络技术领域的专业知识和技术技能，具备职业综合素质和行动能力，面向粤港澳大湾区数字经济与数字中国建设领域，对接数字产业化、产业数字化、智能化、绿色化发展新趋势，培养掌握网络架构设计、系统运维管理、网络安全防护、云网融合技术、网络自动化运维等知识和技术技能的高素质技能人才。

**毕业要求（原文）**

根据本专业人才培养方案确定的目标和培养规格，学生须在规定修业年限内修满专业人才培养方案规定的全部课程且考核合格，“三全育人，五育并举”十大育人体系第二课堂达到规定学分，《国家学生体质健康标准》测试合格，符合《广州华南商贸职业学院学籍管理规定》规定的毕业条件，原则上须在本校就读期间获得至少1个职业技能等级证书或职业资格证书，准予毕业。

不低于 166 学分， 2762 学时；参加 6 个月岗位实习，且考核合格。

> 来源：《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_NET#0002','MAJOR_NET','2','职业面向与专业群定位','2','2、职业面向与专业群定位',2,NULL,NULL,'**表1 职业面向分析表（原文）**

| 所属专业大类（代码） | 所属专业类（代码） | 对应行业（代码） | 主要职业 类别（代码） | 主要岗位群或技术领域 | 可取得的职业资格证书（技能等级证书） |
|---|---|---|---|---|---|
| 电子与信息大类 (51) | 计算机类（5102） | 互联网和相关服务（64）； 软件和信息技术服务业（65） | 信息和通信工程技术人员（2-02-10）、信息通信网络维护人员（4-04-02）、信息通信网络运行管理人员（4-04-04） | 网络管理、网络设备配置与调试，计算机网络构建与管理，网络安全管理与应用。 | 计算机网络设备调试员（三级/高级）、网络管理员、网络工程师、网络安全技术工程师、网络安全策略工程师、网络维护和故障诊断工程师、 Cisco系列认证：CCNA/CCNP/CCIE、 华为系列认证：HCIA/HCIP/HCIE、 红帽认证： RHCE和RHCSA。 |

**专业群对应岗位及组群逻辑（原文）**

| 专业群 | 对应岗位群 | 专业名称 | 对应岗位 | 专业群组群逻辑 |
|---|---|---|---|---|
| 软件技术 | 系统运维、软件开发、数据分析、交互设计 | 计算机网络技术 | 网络售前工程师、网络实施工程师、网络安全工程师 | 以软件技术为核心，打通“网络基础设施 → 系统平台运维 → 应用软件研发 → 数据价值化 → 数字内容呈现”的专业群全产业链、专业链、人才链，服务新一代信息技术产业集群。 |

> 来源：《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》；文件内标注制定日期 2026年5月30日。',790,'KB_MAJOR_510202_S2');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_NET#0002','MAJOR_NET','2、职业面向与专业群定位','**表1 职业面向分析表（原文）**

| 所属专业大类（代码） | 所属专业类（代码） | 对应行业（代码） | 主要职业 类别（代码） | 主要岗位群或技术领域 | 可取得的职业资格证书（技能等级证书） |
|---|---|---|---|---|---|
| 电子与信息大类 (51) | 计算机类（5102） | 互联网和相关服务（64）； 软件和信息技术服务业（65） | 信息和通信工程技术人员（2-02-10）、信息通信网络维护人员（4-04-02）、信息通信网络运行管理人员（4-04-04） | 网络管理、网络设备配置与调试，计算机网络构建与管理，网络安全管理与应用。 | 计算机网络设备调试员（三级/高级）、网络管理员、网络工程师、网络安全技术工程师、网络安全策略工程师、网络维护和故障诊断工程师、 Cisco系列认证：CCNA/CCNP/CCIE、 华为系列认证：HCIA/HCIP/HCIE、 红帽认证： RHCE和RHCSA。 |

**专业群对应岗位及组群逻辑（原文）**

| 专业群 | 对应岗位群 | 专业名称 | 对应岗位 | 专业群组群逻辑 |
|---|---|---|---|---|
| 软件技术 | 系统运维、软件开发、数据分析、交互设计 | 计算机网络技术 | 网络售前工程师、网络实施工程师、网络安全工程师 | 以软件技术为核心，打通“网络基础设施 → 系统平台运维 → 应用软件研发 → 数据价值化 → 数字内容呈现”的专业群全产业链、专业链、人才链，服务新一代信息技术产业集群。 |

> 来源：《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_NET#0003','MAJOR_NET','3','岗位能力晋升','3','3、岗位能力晋升',2,NULL,NULL,'**岗位能力晋升分析表（原文）**

| 序号 | 岗位名称 | 岗位类别 | 岗位类别 |
|---|---|---|---|
| 序号 | 岗位名称 | 初始岗位 | 发展岗位 |
| 1 | 网络管理 | 网络管理员、系统管理员、IT技术支持 | 网络运维主管、IT运维经理、IT技术负责人 |
| 2 | 网络工程 | 初级网络工程师、网络实施工程师 | 高级网络工程师、网络架构师、网络项目经理 |
| 3 | 信息安全管理 | 信息安全分析师、安全运维工程师 | 安全架构师、首席信息安全官、安全顾问 |
| 4 | 云计算 | 云运维、技术支持、实施工程师 | 云架构师、站点可靠性工程师、研发运维工程师、云成本优化分析师 |

> 来源：《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》；文件内标注制定日期 2026年5月30日。',441,'KB_MAJOR_510202_S2');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_NET#0003','MAJOR_NET','3、岗位能力晋升','**岗位能力晋升分析表（原文）**

| 序号 | 岗位名称 | 岗位类别 | 岗位类别 |
|---|---|---|---|
| 序号 | 岗位名称 | 初始岗位 | 发展岗位 |
| 1 | 网络管理 | 网络管理员、系统管理员、IT技术支持 | 网络运维主管、IT运维经理、IT技术负责人 |
| 2 | 网络工程 | 初级网络工程师、网络实施工程师 | 高级网络工程师、网络架构师、网络项目经理 |
| 3 | 信息安全管理 | 信息安全分析师、安全运维工程师 | 安全架构师、首席信息安全官、安全顾问 |
| 4 | 云计算 | 云运维、技术支持、实施工程师 | 云架构师、站点可靠性工程师、研发运维工程师、云成本优化分析师 |

> 来源：《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_NET#0004','MAJOR_NET','4','核心岗位与职业能力','4','4、核心岗位与职业能力',2,NULL,NULL,'**专业核心岗位与职业能力分析（原文）**

| 岗位领域 | 典型工作任务 | 职业能力 | 对应课程 |
|---|---|---|---|
| 1.网络工程 | 1-1 网络系统的规划、设计 | 1-1-1 深刻理解网络基本概念 1-1-2 掌握计算机网络体系结构和网络协议的基本原理 1-1-3 掌握计算机网络有关的标准化知识 1-1-4 掌握局域网组网技术，理解城域网和广域网基本技术 | 1.网络技术基础 2.路由与交换技术 3.高级路由交换技术 |
| 1.网络工程 | 1-2  网络硬件设备的安装调试、升级 | 1-2-1 会配置主要型号的交换机和路由器，不熟悉的设备能够独立查资料配置 1-2-2 掌握ISO/OSI、TCP/IP、VLAN、各种LAN、WAN协议、各种路由协议、NAT的配置方法 | 1.网络技术基础 2.信息技术与现代社会 3.网络运行与维护 |
| 1.网络工程 | 1-3 网络操作系统安装调试 | 1-3-1 熟悉服务器的基本知识，例如各种RAID、各种外设、SCSI卡等等 1-3-2 熟悉主流版本的Linux的安装、使用、配置 1-3-3 熟练掌握Windows server 2019、2022的安装、使用、配置排错 1-3-4 理解数据库的基本概念，会使用简单的SQL语句 1-3-5 掌握MySQL数据库的基本概念、体系结构、安装、配置、维护 | 1.Windows服务器配置与管理 2.Windows服务器高级应用 3.Linux服务器配置与管理 4.MySQL数据库应用 |
| 2.网络管理 | 2-1 网络运行 | 2-1-1 了解识别网络对象的硬件情况 2-1-2 掌握网络的拓扑结构 2-1-3 掌握网络连接的设备和接入网络的方式 2-1-4 了解用户负载和定位方法 2-1-5 掌握网络的配置方法和协议选择 2-1-6 掌握网络服务器配置方法 2-1-7 了解网络安全控制的基本方法 | 1.网络技术基础； 2.路由与交换技术 3.网络运行与维护 4.无线局域网技术 |
| 2.网络管理 | 2-2 网络维护 | 2-2-1 故障检测与排除方法 2-2-2 网络日常检查及网络升级方法 2-2-3 掌握网络故障检测的基本方法和流程 2-2-4 学会发现故障迹象，定位追踪故障的根源，排除故障，记录故障的解决方法 2-2-5 能够制定网络巡检制度、巡检方法、巡检内容、计划等 2-2-6 具备对巡检结果进行分析的能力 2-2-7 能够根据网络的具体情况制定升级方案 | 1.网络技术基础 2.路由与交换技术 3.网络运行与维护 4.网络运维开发 |
| 3.信息安全管理 | 3-1 系统运行安全 | 3-1-1 保证信息处理和传输系统的正常运行，防止避免因系统的崩溃和损坏而对系统存储、处理和传输的消息造成破坏和损失 3-1-2 熟悉系统安全和数据安全的基础知识 3-1-3 能够制定系统安全策略 | 1.网络技术基础 2.路由与交换技术 3.Windows服务器配置与管理 4.Windows服务器高级应用 5.Linux服务器配置与管理 |
| 3.信息安全管理 | 3-2 网络安全 | 3-2-1 掌握网络安全的基本技术和主要的安全协议与安全系统 3-2-2 能够制定网络安全管理制度、网络安全访问策略、网络安全应急预案 3-2-3 掌握基本的网络安全设备的配置方法（防火墙、上网行为管理、防病毒等） | 1.网络技术基础 2.路由与交换技术 3.信息安全技术 |
| 3.信息安全管理 | 3-3 信息传播安全 | 3-3-1 确保信息网上传播的安全 3-3-2 掌握信息过滤的基本方法 3-3-3 掌握在防火墙、上网行为管理等网络安全设备上配置信息过滤的基本方法 | 1.网络技术基础 2.路由与交换技术 3.信息安全技术 |
| 4.云计算 | 4-1 云资源管理与日常运维 | 4-1-1 熟练掌握Linux操作系统的日常管理与故障排查技能 4-1-2 具备主流公有云（如阿里云、华为云）计算、存储及网络资源的配置能力 4-1-3 能够运用Shell或Python脚本实现基础运维任务的自动化处理 | 1.网络技术基础 2.Linux服务器配置与管理 3.编程基础 |
| 4.云计算 | 4-2 容器化部署与架构调优 | 4-2-1 深入理解微服务架构，熟练掌握熟练掌握Docker容器镜像的构建与管理 4-2-2 具备Kubernetes（K8s）集群的搭建、部署及核心组件调优能力 4-2-3 能够运用CI/CD工具链实现云原生应用的自动化集成与交付 | 1.网络技术基础 2.Linux服务器配置与管理 3.云计算技术与应用 4.虚拟化技术 |

> 来源：《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》；文件内标注制定日期 2026年5月30日。',2091,'KB_MAJOR_510202_S2');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_NET#0004','MAJOR_NET','4、核心岗位与职业能力','**专业核心岗位与职业能力分析（原文）**

| 岗位领域 | 典型工作任务 | 职业能力 | 对应课程 |
|---|---|---|---|
| 1.网络工程 | 1-1 网络系统的规划、设计 | 1-1-1 深刻理解网络基本概念 1-1-2 掌握计算机网络体系结构和网络协议的基本原理 1-1-3 掌握计算机网络有关的标准化知识 1-1-4 掌握局域网组网技术，理解城域网和广域网基本技术 | 1.网络技术基础 2.路由与交换技术 3.高级路由交换技术 |
| 1.网络工程 | 1-2  网络硬件设备的安装调试、升级 | 1-2-1 会配置主要型号的交换机和路由器，不熟悉的设备能够独立查资料配置 1-2-2 掌握ISO/OSI、TCP/IP、VLAN、各种LAN、WAN协议、各种路由协议、NAT的配置方法 | 1.网络技术基础 2.信息技术与现代社会 3.网络运行与维护 |
| 1.网络工程 | 1-3 网络操作系统安装调试 | 1-3-1 熟悉服务器的基本知识，例如各种RAID、各种外设、SCSI卡等等 1-3-2 熟悉主流版本的Linux的安装、使用、配置 1-3-3 熟练掌握Windows server 2019、2022的安装、使用、配置排错 1-3-4 理解数据库的基本概念，会使用简单的SQL语句 1-3-5 掌握MySQL数据库的基本概念、体系结构、安装、配置、维护 | 1.Windows服务器配置与管理 2.Windows服务器高级应用 3.Linux服务器配置与管理 4.MySQL数据库应用 |
| 2.网络管理 | 2-1 网络运行 | 2-1-1 了解识别网络对象的硬件情况 2-1-2 掌握网络的拓扑结构 2-1-3 掌握网络连接的设备和接入网络的方式 2-1-4 了解用户负载和定位方法 2-1-5 掌握网络的配置方法和协议选择 2-1-6 掌握网络服务器配置方法 2-1-7 了解网络安全控制的基本方法 | 1.网络技术基础； 2.路由与交换技术 3.网络运行与维护 4.无线局域网技术 |
| 2.网络管理 | 2-2 网络维护 | 2-2-1 故障检测与排除方法 2-2-2 网络日常检查及网络升级方法 2-2-3 掌握网络故障检测的基本方法和流程 2-2-4 学会发现故障迹象，定位追踪故障的根源，排除故障，记录故障的解决方法 2-2-5 能够制定网络巡检制度、巡检方法、巡检内容、计划等 2-2-6 具备对巡检结果进行分析的能力 2-2-7 能够根据网络的具体情况制定升级方案 | 1.网络技术基础 2.路由与交换技术 3.网络运行与维护 4.网络运维开发 |
| 3.信息安全管理 | 3-1 系统运行安全 | 3-1-1 保证信息处理和传输系统的正常运行，防止避免因系统的崩溃和损坏而对系统存储、处理和传输的消息造成破坏和损失 3-1-2 熟悉系统安全和数据安全的基础知识 3-1-3 能够制定系统安全策略 | 1.网络技术基础 2.路由与交换技术 3.Windows服务器配置与管理 4.Windows服务器高级应用 5.Linux服务器配置与管理 |
| 3.信息安全管理 | 3-2 网络安全 | 3-2-1 掌握网络安全的基本技术和主要的安全协议与安全系统 3-2-2 能够制定网络安全管理制度、网络安全访问策略、网络安全应急预案 3-2-3 掌握基本的网络安全设备的配置方法（防火墙、上网行为管理、防病毒等） | 1.网络技术基础 2.路由与交换技术 3.信息安全技术 |
| 3.信息安全管理 | 3-3 信息传播安全 | 3-3-1 确保信息网上传播的安全 3-3-2 掌握信息过滤的基本方法 3-3-3 掌握在防火墙、上网行为管理等网络安全设备上配置信息过滤的基本方法 | 1.网络技术基础 2.路由与交换技术 3.信息安全技术 |
| 4.云计算 | 4-1 云资源管理与日常运维 | 4-1-1 熟练掌握Linux操作系统的日常管理与故障排查技能 4-1-2 具备主流公有云（如阿里云、华为云）计算、存储及网络资源的配置能力 4-1-3 能够运用Shell或Python脚本实现基础运维任务的自动化处理 | 1.网络技术基础 2.Linux服务器配置与管理 3.编程基础 |
| 4.云计算 | 4-2 容器化部署与架构调优 | 4-2-1 深入理解微服务架构，熟练掌握熟练掌握Docker容器镜像的构建与管理 4-2-2 具备Kubernetes（K8s）集群的搭建、部署及核心组件调优能力 4-2-3 能够运用CI/CD工具链实现云原生应用的自动化集成与交付 | 1.网络技术基础 2.Linux服务器配置与管理 3.云计算技术与应用 4.虚拟化技术 |

> 来源：《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_NET#0005','MAJOR_NET','5','职业技能等级证书或职业资格证书','5','5、职业技能等级证书或职业资格证书',2,NULL,NULL,'**职业技能等级证书或职业资格证书（原文）**

| 序号 | 证书名称 | 颁证单位 | 等级 |
|---|---|---|---|
| 1 | 华为认证网络工程师（HCIA） | 华为技术有限公司 | 初级 |
| 2 | 华为认证网络高级工程师（HCIP） | 华为技术有限公司 | 中级 |
| 3 | 信息通信网络运行管理员 | 广州华南商贸职业学院 | 四级 |
| 4 | 网络管理员 | 人力资源和社会保障部、工业和信息化部 | 初级 |
| 5 | 网络工程师 | 人力资源和社会保障部、工业和信息化部 | 中级 |
| 6 | 网络系统建设与运维 | 华为技术有限公司 | 初级 |
| 7 | 红帽认证工程师（RHCE） | 红帽公司 | 中级 |

> 来源：《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》；文件内标注制定日期 2026年5月30日。',457,'KB_MAJOR_510202_S3');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_NET#0005','MAJOR_NET','5、职业技能等级证书或职业资格证书','**职业技能等级证书或职业资格证书（原文）**

| 序号 | 证书名称 | 颁证单位 | 等级 |
|---|---|---|---|
| 1 | 华为认证网络工程师（HCIA） | 华为技术有限公司 | 初级 |
| 2 | 华为认证网络高级工程师（HCIP） | 华为技术有限公司 | 中级 |
| 3 | 信息通信网络运行管理员 | 广州华南商贸职业学院 | 四级 |
| 4 | 网络管理员 | 人力资源和社会保障部、工业和信息化部 | 初级 |
| 5 | 网络工程师 | 人力资源和社会保障部、工业和信息化部 | 中级 |
| 6 | 网络系统建设与运维 | 华为技术有限公司 | 初级 |
| 7 | 红帽认证工程师（RHCE） | 红帽公司 | 中级 |

> 来源：《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_NET#0006','MAJOR_NET','6','课程体系矩阵','6','6、课程体系矩阵',2,NULL,NULL,'**课程体系矩阵（原文）**

| 专业名称 平台及课程模块 | 专业名称 平台及课程模块 | 计算机网络技术专业课程 |
|---|---|---|
| 通识课程平台 | 公共必修课程 | 思想道德与法治、毛泽东思想和中国特色社会主义理论体系概论、习近平新时代中国特色社会主义思想概论、四史（选学一门）、形势与政策（含廉洁修身）、体育（一至四）、大学生心理健康教育、中华优秀传统文化、劳动教育、军事理论、高职英语（一、二）、国家安全教育、人工智能导论、走在前列的广东实践、新时代实践育人 |
| 通识课程平台 | 公共选修课程 | 美育、节能减排、绿色环保、金融知识、社会责任、危机干预、健康导航、艺术赏析等课程 |
| 专业课程平台 | 专业群共享课程 | 编程基础、网络技术基础、MySQL数据库应用 |
| 专业课程平台 | 专业基础必修 课程 | 信息技术与现代社会、Windows服务器配置与管理 |
| 专业课程平台 | 专业核心课程 | 路由与交换技术、Windows服务器高级应用、Linux服务器配置与管理、网络运行与维护、信息安全技术、高级路由交换技术 |
| 专业课程平台 | 专业延展课程 | 网络管理员考证、网络工程师考证 |
| 专业课程平台 | 专业拓展课程 | 云计算技术与应用、大数据平台部署与运维、虚拟化技术、工业互联网与边缘计算网络、无线局域网技术、5G移动通信技术、网络运维开发、网络协议分析与应用 |
| 实践课程平台 | 专项实践课程 | 入学教育与专业概论、军事实践 |
| 实践课程平台 | 综合技能课程 | 网络搭建综合实训、路由交换综合实训、系统运维综合实训 |
| 实践课程平台 | 企业实践教学 课程 | 专业认知、认识实习、岗位实习 |
| 就业与育人体系平台 | 双创就业课程 | 创新创业通识课程、就业与职业规划、职场分享 |
| 就业与育人体系平台 | 十大育人体系 课程 | “三全育人、五育并举”十大育人体系课程 |

> 来源：《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》；文件内标注制定日期 2026年5月30日。',964,'KB_MAJOR_510202_S4');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_NET#0006','MAJOR_NET','6、课程体系矩阵','**课程体系矩阵（原文）**

| 专业名称 平台及课程模块 | 专业名称 平台及课程模块 | 计算机网络技术专业课程 |
|---|---|---|
| 通识课程平台 | 公共必修课程 | 思想道德与法治、毛泽东思想和中国特色社会主义理论体系概论、习近平新时代中国特色社会主义思想概论、四史（选学一门）、形势与政策（含廉洁修身）、体育（一至四）、大学生心理健康教育、中华优秀传统文化、劳动教育、军事理论、高职英语（一、二）、国家安全教育、人工智能导论、走在前列的广东实践、新时代实践育人 |
| 通识课程平台 | 公共选修课程 | 美育、节能减排、绿色环保、金融知识、社会责任、危机干预、健康导航、艺术赏析等课程 |
| 专业课程平台 | 专业群共享课程 | 编程基础、网络技术基础、MySQL数据库应用 |
| 专业课程平台 | 专业基础必修 课程 | 信息技术与现代社会、Windows服务器配置与管理 |
| 专业课程平台 | 专业核心课程 | 路由与交换技术、Windows服务器高级应用、Linux服务器配置与管理、网络运行与维护、信息安全技术、高级路由交换技术 |
| 专业课程平台 | 专业延展课程 | 网络管理员考证、网络工程师考证 |
| 专业课程平台 | 专业拓展课程 | 云计算技术与应用、大数据平台部署与运维、虚拟化技术、工业互联网与边缘计算网络、无线局域网技术、5G移动通信技术、网络运维开发、网络协议分析与应用 |
| 实践课程平台 | 专项实践课程 | 入学教育与专业概论、军事实践 |
| 实践课程平台 | 综合技能课程 | 网络搭建综合实训、路由交换综合实训、系统运维综合实训 |
| 实践课程平台 | 企业实践教学 课程 | 专业认知、认识实习、岗位实习 |
| 就业与育人体系平台 | 双创就业课程 | 创新创业通识课程、就业与职业规划、职场分享 |
| 就业与育人体系平台 | 十大育人体系 课程 | “三全育人、五育并举”十大育人体系课程 |

> 来源：《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_NET#0007','MAJOR_NET','7','教学进程表·课程明细','7','7、教学进程表·课程明细',2,NULL,NULL,'**教学进程表（原文）**：2026级计算机网络技术专业人才培养方案（三年制）教学进程表

| 课程代码 | 课程名称 | 平台 | 课程模块 | 学分 | 总学时 | 理论 | 实践 | 1 | 2 | 3 | 4 | 5 | 6 | 考核方式 | 类型 | 备注 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 26GC060001 | 思想道德与法治 | 通识课程平台 | 公共必修课程 | 3 | 48 | 48 | 0 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060002 | 毛泽东思想和中国特色社会主义理论体系概论 | 通识课程平台 | 公共必修课程 | 2 | 28 | 28 | 0 |  |  |  |  |  |  | 考试 | B |  |
| 26GC060003 | 习近平新时代中国特色社会主义思想概论 | 通识课程平台 | 公共必修课程 | 3 | 44 | 44 | 0 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060004 | 形势与政策 | 通识课程平台 | 公共必修课程 | 1 | 48 | 24 | 24 |  |  |  |  |  |  | 考查 | B | ★1 |
| 26GC060005 | 四史（选学1门课程） | 通识课程平台 | 公共必修课程 | 1 | 16 | 10 | 6 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030001 | 体育与健康一 | 通识课程平台 | 公共必修课程 | 1.5 | 26 | 4 | 22 |  |  |  |  |  |  | 考查 | B | ★2 |
| 26GC030002 | 体育与健康二 | 通识课程平台 | 公共必修课程 | 2 | 32 | 4 | 28 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030003 | 体育与健康三 | 通识课程平台 | 公共必修课程 | 1.5 | 26 | 4 | 22 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030004 | 体育与健康四 | 通识课程平台 | 公共必修课程 | 1.5 | 24 | 4 | 20 |  |  |  |  |  |  | 考查 | B |  |
| 26GC000001 | 大学生心理健康教育 | 通识课程平台 | 公共必修课程 | 2 | 32 | 12 | 20 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030005 | 中华优秀传统文化 | 通识课程平台 | 公共必修课程 | 1.5 | 24 | 20 | 4 |  |  |  |  |  |  | 考查 | B | ★3 |
| 26GC030006 | 劳动教育 | 通识课程平台 | 公共必修课程 | 1 | 20 | 4 | 16 |  |  |  |  |  |  | 考查 | B | ★4 |
| 26GC000002 | 军事理论 | 通识课程平台 | 公共必修课程 | 2 | 36 | 16 | 20 |  |  |  |  |  |  | 考查 | B | ★5 |
| 26GC060006 | 国家安全教育 | 通识课程平台 | 公共必修课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030007 | 高职英语一 | 通识课程平台 | 公共必修课程 | 3 | 52 | 36 | 16 |  |  |  |  |  |  | 考试 | B |  |
| 26GC030008 | 高职英语二 | 通识课程平台 | 公共必修课程 | 4 | 60 | 44 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GC010001 | 人工智能导论 | 通识课程平台 | 公共必修课程 | 3 | 48 | 10 | 38 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060007 | 走在前列的广东实践 | 通识课程平台 | 公共必修课程 | 1 | 16 | 12 | 4 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060008 | 新时代实践教育 | 通识课程平台 | 公共必修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  |  |  |  |
| 26GE000001 | 公共选修1 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B | 美育、节能减排、绿色环保、金融知识、社会责任、危机干预、健康导航、艺术赏析等课程 |
| 26GE000002 | 公共选修2 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GE000003 | 公共选修3 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GE000004 | 公共选修4 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26SM010401 | 编程基础 | 专业课程平台 | 专业群共享课程 | 3 | 52 | 26 | 26 |  |  |  |  |  |  | 考试 | B |  |
| 26SM010402 | 网络技术基础 | 专业课程平台 | 专业群共享课程 | 1.5 | 26 | 20 | 6 |  |  |  |  |  |  | 考试 | B |  |
| 26SM010403 | MySQL数据库应用 | 专业课程平台 | 专业群共享课程 | 4 | 64 | 32 | 32 |  |  |  |  |  |  | 考试 | B |  |
| 26SM010304 | 信息技术与现代社会 | 专业课程平台 | 专业基础必修课程 | 3 | 52 | 26 | 26 |  |  |  |  |  |  | 考查 | B | 新增社科类课程 |
| 26SM010305 | Windows服务器配置与管理 | 专业课程平台 | 专业基础必修课程 | 3 | 52 | 26 | 26 |  |  |  |  |  |  | 考查 | B |  |
| 26SI010301 | 路由与交换技术 | 专业课程平台 | 专业核心课程 | 6 | 96 | 32 | 64 |  |  |  |  |  |  | 考试 | B |  |
| 26SI010302 | Windows服务器高级应用 | 专业课程平台 | 专业核心课程 | 6 | 96 | 32 | 64 |  |  |  |  |  |  | 考查 | B |  |
| 26SI010303 | Linux服务器配置与管理 | 专业课程平台 | 专业核心课程 | 6 | 96 | 32 | 64 |  |  |  |  |  |  | 考试 | B |  |
| 26SI010304 | 网络运行与维护 | 专业课程平台 | 专业核心课程 | 8 | 128 | 48 | 80 |  |  |  |  |  |  | 考试 | B | 技能大赛 |
| 26SI010305 | 信息安全技术 | 专业课程平台 | 专业核心课程 | 6 | 96 | 32 | 64 |  |  |  |  |  |  | 考查 | B | 技能大赛 |
| 26SI010306 | 高级路由交换技术 | 专业课程平台 | 专业核心课程 | 6 | 96 | 32 | 64 |  |  |  |  |  |  | 考试 | B |  |
| 26ST010301 | 网络管理员考证 | 专业课程平台 | 专业延展课程 | 4 | 64 | 32 | 32 |  |  |  |  |  |  | 考查 | B | 考证 |
| 26ST010302 | 网络工程师考证 | 专业课程平台 | 专业延展课程 | 4 | 64 | 32 | 32 |  |  |  |  |  |  | 考试 | B | 考证 |
| 26SE010301 | 云计算技术与应用 | 专业课程平台 | 专业拓展课程 | 4 | 64 | 32 | 32 |  |  |  |  |  |  | 考查 | B |  |
| 26SE010302 | 虚拟化技术 | 专业课程平台 | 专业拓展课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26SE010303 | 无线局域网技术 | 专业课程平台 | 专业拓展课程 | 1 | 20 | 10 | 10 |  |  |  |  |  |  | 考查 | B |  |
| 26SE010304 | 网络运维开发 | 专业课程平台 | 专业拓展课程 | 2.5 | 40 | 10 | 30 |  |  |  |  |  |  | 考查 | B |  |
| 26PC000001 | 入学教育与专业概论 | 实践课程平台 | 专项实践课程 | 0.5 | 8 | 8 | 0 |  |  |  |  |  |  | 其他 | C |  |
| 26PC000002 | 军事实践 | 实践课程平台 | 专项实践课程 | 2 | 112 | 0 | 112 |  |  |  |  |  |  | 其他 | C |  |
| 26PW010301 | 网络搭建综合实训 | 实践课程平台 | 综合技能课程 | 2 | 40 |  | 40 |  |  |  |  |  |  |  | C | 专周实训1 |
| 26PW010302 | 路由交换综合实训 | 实践课程平台 | 综合技能课程 | 2 | 40 |  | 40 |  |  |  |  |  |  |  | C | 专周实训2 |
| 26PW010303 | 系统运维综合实训 | 实践课程平台 | 综合技能课程 | 2 | 40 |  | 40 |  |  |  |  |  |  |  | C | 专周实训3 |
| 26PB000001 | 专业认知 | 实践课程平台 | 企业实践教学 | 0.5 | 8 |  | 8 |  |  |  |  |  |  | 考查 | C | 在1门核心课程中安排课时 |
| 26PB000002 | 认识实习 | 实践课程平台 | 企业实践教学 | 1 | 16 |  | 16 |  |  |  |  |  |  | 考查 | C | 在2门核心课程中安排课时 |
| 26PB000003 | 岗位实习 | 实践课程平台 | 企业实践教学 | 26 | 360 | 0 | 360 |  |  |  |  |  |  | 考查 | C |  |
| 26EC000001 | 创新创业通识课程 | 就业与育人体系平台 | 双创就业 课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 考查 | B |  |
| 26EC000002 | 就业与职业规划 | 就业与育人体系平台 | 双创就业 课程 | 1 | 20 | 4 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26EC000003 | 职场分享 | 就业与育人体系平台 | 双创就业 课程 | 0.5 | 8 |  | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000001 | 文化育人 | 就业与育人体系平台 | 十大育人体系课程 | 1.5 | 24 | 16 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000002 | 管理育人 | 就业与育人体系平台 | 十大育人体系课程 | 2.5 | 40 | 8 | 32 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000003 | 服务育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000004 | 网络育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000005 | 科研育人 | 就业与育人体系平台 | 十大育人体系课程 | 1.5 | 24 | 8 | 16 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000006 | 课程育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000007 | 心理育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000008 | 实践育人 | 就业与育人体系平台 | 十大育人体系课程 | 2.5 | 40 | 24 | 16 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000009 | 资助育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000010 | 组织育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |

> 来源：《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》；文件内标注制定日期 2026年5月30日。',6072,'KB_MAJOR_510202_S5');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_NET#0007','MAJOR_NET','7、教学进程表·课程明细','**教学进程表（原文）**：2026级计算机网络技术专业人才培养方案（三年制）教学进程表

| 课程代码 | 课程名称 | 平台 | 课程模块 | 学分 | 总学时 | 理论 | 实践 | 1 | 2 | 3 | 4 | 5 | 6 | 考核方式 | 类型 | 备注 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 26GC060001 | 思想道德与法治 | 通识课程平台 | 公共必修课程 | 3 | 48 | 48 | 0 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060002 | 毛泽东思想和中国特色社会主义理论体系概论 | 通识课程平台 | 公共必修课程 | 2 | 28 | 28 | 0 |  |  |  |  |  |  | 考试 | B |  |
| 26GC060003 | 习近平新时代中国特色社会主义思想概论 | 通识课程平台 | 公共必修课程 | 3 | 44 | 44 | 0 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060004 | 形势与政策 | 通识课程平台 | 公共必修课程 | 1 | 48 | 24 | 24 |  |  |  |  |  |  | 考查 | B | ★1 |
| 26GC060005 | 四史（选学1门课程） | 通识课程平台 | 公共必修课程 | 1 | 16 | 10 | 6 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030001 | 体育与健康一 | 通识课程平台 | 公共必修课程 | 1.5 | 26 | 4 | 22 |  |  |  |  |  |  | 考查 | B | ★2 |
| 26GC030002 | 体育与健康二 | 通识课程平台 | 公共必修课程 | 2 | 32 | 4 | 28 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030003 | 体育与健康三 | 通识课程平台 | 公共必修课程 | 1.5 | 26 | 4 | 22 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030004 | 体育与健康四 | 通识课程平台 | 公共必修课程 | 1.5 | 24 | 4 | 20 |  |  |  |  |  |  | 考查 | B |  |
| 26GC000001 | 大学生心理健康教育 | 通识课程平台 | 公共必修课程 | 2 | 32 | 12 | 20 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030005 | 中华优秀传统文化 | 通识课程平台 | 公共必修课程 | 1.5 | 24 | 20 | 4 |  |  |  |  |  |  | 考查 | B | ★3 |
| 26GC030006 | 劳动教育 | 通识课程平台 | 公共必修课程 | 1 | 20 | 4 | 16 |  |  |  |  |  |  | 考查 | B | ★4 |
| 26GC000002 | 军事理论 | 通识课程平台 | 公共必修课程 | 2 | 36 | 16 | 20 |  |  |  |  |  |  | 考查 | B | ★5 |
| 26GC060006 | 国家安全教育 | 通识课程平台 | 公共必修课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030007 | 高职英语一 | 通识课程平台 | 公共必修课程 | 3 | 52 | 36 | 16 |  |  |  |  |  |  | 考试 | B |  |
| 26GC030008 | 高职英语二 | 通识课程平台 | 公共必修课程 | 4 | 60 | 44 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GC010001 | 人工智能导论 | 通识课程平台 | 公共必修课程 | 3 | 48 | 10 | 38 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060007 | 走在前列的广东实践 | 通识课程平台 | 公共必修课程 | 1 | 16 | 12 | 4 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060008 | 新时代实践教育 | 通识课程平台 | 公共必修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  |  |  |  |
| 26GE000001 | 公共选修1 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B | 美育、节能减排、绿色环保、金融知识、社会责任、危机干预、健康导航、艺术赏析等课程 |
| 26GE000002 | 公共选修2 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GE000003 | 公共选修3 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GE000004 | 公共选修4 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26SM010401 | 编程基础 | 专业课程平台 | 专业群共享课程 | 3 | 52 | 26 | 26 |  |  |  |  |  |  | 考试 | B |  |
| 26SM010402 | 网络技术基础 | 专业课程平台 | 专业群共享课程 | 1.5 | 26 | 20 | 6 |  |  |  |  |  |  | 考试 | B |  |
| 26SM010403 | MySQL数据库应用 | 专业课程平台 | 专业群共享课程 | 4 | 64 | 32 | 32 |  |  |  |  |  |  | 考试 | B |  |
| 26SM010304 | 信息技术与现代社会 | 专业课程平台 | 专业基础必修课程 | 3 | 52 | 26 | 26 |  |  |  |  |  |  | 考查 | B | 新增社科类课程 |
| 26SM010305 | Windows服务器配置与管理 | 专业课程平台 | 专业基础必修课程 | 3 | 52 | 26 | 26 |  |  |  |  |  |  | 考查 | B |  |
| 26SI010301 | 路由与交换技术 | 专业课程平台 | 专业核心课程 | 6 | 96 | 32 | 64 |  |  |  |  |  |  | 考试 | B |  |
| 26SI010302 | Windows服务器高级应用 | 专业课程平台 | 专业核心课程 | 6 | 96 | 32 | 64 |  |  |  |  |  |  | 考查 | B |  |
| 26SI010303 | Linux服务器配置与管理 | 专业课程平台 | 专业核心课程 | 6 | 96 | 32 | 64 |  |  |  |  |  |  | 考试 | B |  |
| 26SI010304 | 网络运行与维护 | 专业课程平台 | 专业核心课程 | 8 | 128 | 48 | 80 |  |  |  |  |  |  | 考试 | B | 技能大赛 |
| 26SI010305 | 信息安全技术 | 专业课程平台 | 专业核心课程 | 6 | 96 | 32 | 64 |  |  |  |  |  |  | 考查 | B | 技能大赛 |
| 26SI010306 | 高级路由交换技术 | 专业课程平台 | 专业核心课程 | 6 | 96 | 32 | 64 |  |  |  |  |  |  | 考试 | B |  |
| 26ST010301 | 网络管理员考证 | 专业课程平台 | 专业延展课程 | 4 | 64 | 32 | 32 |  |  |  |  |  |  | 考查 | B | 考证 |
| 26ST010302 | 网络工程师考证 | 专业课程平台 | 专业延展课程 | 4 | 64 | 32 | 32 |  |  |  |  |  |  | 考试 | B | 考证 |
| 26SE010301 | 云计算技术与应用 | 专业课程平台 | 专业拓展课程 | 4 | 64 | 32 | 32 |  |  |  |  |  |  | 考查 | B |  |
| 26SE010302 | 虚拟化技术 | 专业课程平台 | 专业拓展课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26SE010303 | 无线局域网技术 | 专业课程平台 | 专业拓展课程 | 1 | 20 | 10 | 10 |  |  |  |  |  |  | 考查 | B |  |
| 26SE010304 | 网络运维开发 | 专业课程平台 | 专业拓展课程 | 2.5 | 40 | 10 | 30 |  |  |  |  |  |  | 考查 | B |  |
| 26PC000001 | 入学教育与专业概论 | 实践课程平台 | 专项实践课程 | 0.5 | 8 | 8 | 0 |  |  |  |  |  |  | 其他 | C |  |
| 26PC000002 | 军事实践 | 实践课程平台 | 专项实践课程 | 2 | 112 | 0 | 112 |  |  |  |  |  |  | 其他 | C |  |
| 26PW010301 | 网络搭建综合实训 | 实践课程平台 | 综合技能课程 | 2 | 40 |  | 40 |  |  |  |  |  |  |  | C | 专周实训1 |
| 26PW010302 | 路由交换综合实训 | 实践课程平台 | 综合技能课程 | 2 | 40 |  | 40 |  |  |  |  |  |  |  | C | 专周实训2 |
| 26PW010303 | 系统运维综合实训 | 实践课程平台 | 综合技能课程 | 2 | 40 |  | 40 |  |  |  |  |  |  |  | C | 专周实训3 |
| 26PB000001 | 专业认知 | 实践课程平台 | 企业实践教学 | 0.5 | 8 |  | 8 |  |  |  |  |  |  | 考查 | C | 在1门核心课程中安排课时 |
| 26PB000002 | 认识实习 | 实践课程平台 | 企业实践教学 | 1 | 16 |  | 16 |  |  |  |  |  |  | 考查 | C | 在2门核心课程中安排课时 |
| 26PB000003 | 岗位实习 | 实践课程平台 | 企业实践教学 | 26 | 360 | 0 | 360 |  |  |  |  |  |  | 考查 | C |  |
| 26EC000001 | 创新创业通识课程 | 就业与育人体系平台 | 双创就业 课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 考查 | B |  |
| 26EC000002 | 就业与职业规划 | 就业与育人体系平台 | 双创就业 课程 | 1 | 20 | 4 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26EC000003 | 职场分享 | 就业与育人体系平台 | 双创就业 课程 | 0.5 | 8 |  | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000001 | 文化育人 | 就业与育人体系平台 | 十大育人体系课程 | 1.5 | 24 | 16 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000002 | 管理育人 | 就业与育人体系平台 | 十大育人体系课程 | 2.5 | 40 | 8 | 32 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000003 | 服务育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000004 | 网络育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000005 | 科研育人 | 就业与育人体系平台 | 十大育人体系课程 | 1.5 | 24 | 8 | 16 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000006 | 课程育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000007 | 心理育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000008 | 实践育人 | 就业与育人体系平台 | 十大育人体系课程 | 2.5 | 40 | 24 | 16 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000009 | 资助育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000010 | 组织育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |

> 来源：《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_NET#0008','MAJOR_NET','8','学期周数与小计','8','8、学期周数与小计',2,NULL,NULL,'**各学期周数与小计（原文，I5:N5 及小计行）**

| 项目 | 第1学期 | 第2学期 | 第3学期 | 第4学期 | 第5学期 | 第6学期 |
|---|---|---|---|---|---|---|
| 原文周数标注 |  |  |  |  |  |  |
| 小计·公共必修课程｜学分 37｜学时 628 |  |  |  |  |  |  |
| 小计·公共选修课程｜学分 8｜学时 128 |  |  |  |  |  |  |
| 小计·专业群共享课程｜学分 8.5｜学时 142 |  |  |  |  |  |  |
| 小计·专业基础必修课程｜学分 6｜学时 104 |  |  |  |  |  |  |
| 小计·专业核心课程｜学分 38｜学时 608 |  |  |  |  |  |  |
| 小计·专业延展课程｜学分 8｜学时 128 |  |  |  |  |  |  |
| 小计·专业拓展课程｜学分 9.5｜学时 156 |  |  |  |  |  |  |
| 小计·专项实践课程｜学分 2.5｜学时 120 |  |  |  |  |  |  |
| 小计·综合技能课程｜学分 6｜学时 120 |  |  |  |  |  |  |
| 小计·企业实践教学｜学分 26｜学时 360 |  |  |  |  |  |  |
| 小计·双创就业 课程｜学分 2.5｜学时 44 |  |  |  |  |  |  |
| 小计·十大育人体系课程｜学分 14｜学时 224 |  |  |  |  |  |  |

> 来源：《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》；文件内标注制定日期 2026年5月30日。',802,'KB_MAJOR_510202_S5');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_NET#0008','MAJOR_NET','8、学期周数与小计','**各学期周数与小计（原文，I5:N5 及小计行）**

| 项目 | 第1学期 | 第2学期 | 第3学期 | 第4学期 | 第5学期 | 第6学期 |
|---|---|---|---|---|---|---|
| 原文周数标注 |  |  |  |  |  |  |
| 小计·公共必修课程｜学分 37｜学时 628 |  |  |  |  |  |  |
| 小计·公共选修课程｜学分 8｜学时 128 |  |  |  |  |  |  |
| 小计·专业群共享课程｜学分 8.5｜学时 142 |  |  |  |  |  |  |
| 小计·专业基础必修课程｜学分 6｜学时 104 |  |  |  |  |  |  |
| 小计·专业核心课程｜学分 38｜学时 608 |  |  |  |  |  |  |
| 小计·专业延展课程｜学分 8｜学时 128 |  |  |  |  |  |  |
| 小计·专业拓展课程｜学分 9.5｜学时 156 |  |  |  |  |  |  |
| 小计·专项实践课程｜学分 2.5｜学时 120 |  |  |  |  |  |  |
| 小计·综合技能课程｜学分 6｜学时 120 |  |  |  |  |  |  |
| 小计·企业实践教学｜学分 26｜学时 360 |  |  |  |  |  |  |
| 小计·双创就业 课程｜学分 2.5｜学时 44 |  |  |  |  |  |  |
| 小计·十大育人体系课程｜学分 14｜学时 224 |  |  |  |  |  |  |

> 来源：《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_NET#0009','MAJOR_NET','9','就业 / 专插本 / 考编 三路径覆盖','9','9、就业 / 专插本 / 考编 三路径覆盖',2,NULL,NULL,'| 路径 | 覆盖度 | 依据（原文片段 / 检索结果） |
|---|---|---|
| 就业 | 充分覆盖 | 《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》表1 职业面向 + 岗位能力晋升表 + 核心岗位能力表 + 证书表；《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》课程与学期安排 |
| 专插本 / 专升本 | 未覆盖 | 未覆盖：本次两册原文未检索到专插本 / 专升本 / 专本衔接 / 自考相沟通相关表述。 |
| 考编 | 未覆盖 | 本次两册原文未检索到公务员 / 事业单位编制 / 考编相关表述。 |

**引用口径**：涉及日期、报名条件、名额、政策条款时，须注明《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》与制定日期 2026年5月30日；政策类回答固定结尾：以上信息来自《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》，生效日期〔2026年5月30日（制定日期，文件未标注生效日期）〕，请以官方最新通知为准。

> 来源：《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》；文件内标注制定日期 2026年5月30日。',622,'KB_MAJOR_510202_S6');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_NET#0009','MAJOR_NET','9、就业 / 专插本 / 考编 三路径覆盖','| 路径 | 覆盖度 | 依据（原文片段 / 检索结果） |
|---|---|---|
| 就业 | 充分覆盖 | 《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》表1 职业面向 + 岗位能力晋升表 + 核心岗位能力表 + 证书表；《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》课程与学期安排 |
| 专插本 / 专升本 | 未覆盖 | 未覆盖：本次两册原文未检索到专插本 / 专升本 / 专本衔接 / 自考相沟通相关表述。 |
| 考编 | 未覆盖 | 本次两册原文未检索到公务员 / 事业单位编制 / 考编相关表述。 |

**引用口径**：涉及日期、报名条件、名额、政策条款时，须注明《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》与制定日期 2026年5月30日；政策类回答固定结尾：以上信息来自《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》，生效日期〔2026年5月30日（制定日期，文件未标注生效日期）〕，请以官方最新通知为准。

> 来源：《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_NET#0010','MAJOR_NET','10','来源登记与生效口径','10','10、来源登记与生效口径',2,NULL,NULL,'| 项 | 内容 |
|---|---|
| 知识库分册 | NET_计算机网络技术.md |
| 来源包 | 本次上传单件附件：培养方案 docx + 教学进程表 xlsm |
| 源文件 A（培养方案） | 2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx |
| 源文件 B（教学进程表） | 2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm |
| 制定日期（文件内标注） | 2026年5月30日 |
| 生效日期 | 文件未标注；按制定日期口径记录 |
| 生效说明 | 2026 级适用；文件未标注生效日期（制定日期 2026年5月30日）；附件文件名标注 2026年9月1日 |
| 清洗日期 | 2026-11-16 |
| doc_id | MAJOR_NET |
| kb_variable | KB_MAJOR_510202 |

> 来源：《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》；文件内标注制定日期 2026年5月30日。',537,'KB_MAJOR_510202_S6');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_NET#0010','MAJOR_NET','10、来源登记与生效口径','| 项 | 内容 |
|---|---|
| 知识库分册 | NET_计算机网络技术.md |
| 来源包 | 本次上传单件附件：培养方案 docx + 教学进程表 xlsm |
| 源文件 A（培养方案） | 2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx |
| 源文件 B（教学进程表） | 2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm |
| 制定日期（文件内标注） | 2026年5月30日 |
| 生效日期 | 文件未标注；按制定日期口径记录 |
| 生效说明 | 2026 级适用；文件未标注生效日期（制定日期 2026年5月30日）；附件文件名标注 2026年9月1日 |
| 清洗日期 | 2026-11-16 |
| doc_id | MAJOR_NET |
| kb_variable | KB_MAJOR_510202 |

> 来源：《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO idx_entry (entry_id,system,doc_id,file_name,section,title,category,topic,scope,source_level,source,effective_from,verified_at,tags,related,kb_variable,group_code,table_hint,canvas_node,entry_version) VALUES ('major-net-2026','profession','MAJOR_NET','NET_计算机网络技术.md','（整册）','计算机网络技术（2026级）培养方案与教学进程表','专业','专业培养','本校信息学院','官方','2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx + 2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm','2026年5月30日（制定日期）','2026-11-16','["专业", "计算机网络技术", "510202", "培养方案", "教学进程表"]','["2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx", "2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm"]','KB_MAJOR_510202','B-学院','maj_major,maj_course,maj_semester_course,maj_certificate,maj_career_orientation,maj_path_coverage','FLOW-24-F','v1.3');
INSERT OR REPLACE INTO gov_variable (var_name,layer_code,var_level,doc_id,target,usage_note) VALUES ('KB_MAJOR_510202','MAJOR','专业子变量','MAJOR_NET','《NET_计算机网络技术》','计算机网络技术（信息学院，专业代码 510202）；制定日期 2026年5月30日');
INSERT OR REPLACE INTO gov_variable (var_name,layer_code,var_level,doc_id,target,usage_note) VALUES ('KB_MAJOR_510202_S1','MAJOR','专业章节子变量','MAJOR_NET','NET 册 · 专业概况','计算机网络技术 · 专业概况；来源《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》+《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》');
INSERT OR REPLACE INTO gov_variable (var_name,layer_code,var_level,doc_id,target,usage_note) VALUES ('KB_MAJOR_510202_S2','MAJOR','专业章节子变量','MAJOR_NET','NET 册 · 职业面向与岗位能力','计算机网络技术 · 职业面向与岗位能力；来源《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》+《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》');
INSERT OR REPLACE INTO gov_variable (var_name,layer_code,var_level,doc_id,target,usage_note) VALUES ('KB_MAJOR_510202_S3','MAJOR','专业章节子变量','MAJOR_NET','NET 册 · 证书','计算机网络技术 · 证书；来源《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》+《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》');
INSERT OR REPLACE INTO gov_variable (var_name,layer_code,var_level,doc_id,target,usage_note) VALUES ('KB_MAJOR_510202_S4','MAJOR','专业章节子变量','MAJOR_NET','NET 册 · 课程体系','计算机网络技术 · 课程体系；来源《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》+《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》');
INSERT OR REPLACE INTO gov_variable (var_name,layer_code,var_level,doc_id,target,usage_note) VALUES ('KB_MAJOR_510202_S5','MAJOR','专业章节子变量','MAJOR_NET','NET 册 · 学期进程','计算机网络技术 · 学期进程；来源《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》+《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》');
INSERT OR REPLACE INTO gov_variable (var_name,layer_code,var_level,doc_id,target,usage_note) VALUES ('KB_MAJOR_510202_S6','MAJOR','专业章节子变量','MAJOR_NET','NET 册 · 三路径覆盖','计算机网络技术 · 三路径覆盖；来源《2026级计算机网络技术专业人才培养方案-2026年9月1日-杨镇豪.docx》+《2026级计算机网络技术专业人才培养方案教学进程表（三年制）-2026年9月1日-杨镇豪.xlsm》');
INSERT OR REPLACE INTO gov_doc (doc_id,doc_name,layer_code,file_name,kb_variable,doc_version,compiled_date,effective_note,char_len,section_cnt,note) VALUES ('MAJOR_AI','路书 · 人工智能技术应用专业知识库','MAJOR','2026级人工智能技术应用专业人才培养方案.docx + 2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm','KB_MAJOR_510209','清洗整合版 v1.3','2026-11-16','2026 级适用；文件未标注生效日期（制定日期 2026年5月30日）',13708,10,'源A 培养方案 + 源B 教学进程表；来源包：2026级信息学院人才培养方案-人工智能.zip；制定人 洪梓昌；审核人 王珂');
INSERT OR REPLACE INTO gov_source (src_id,doc_id,src_type,src_name,src_url,published_at,stat_period,note) VALUES ('SRC-V13-AI-A','MAJOR_AI','官方','2026级人工智能技术应用专业人才培养方案.docx',NULL,'2026年5月30日','2026 级','来源包：2026级信息学院人才培养方案-人工智能.zip');
INSERT OR REPLACE INTO gov_source (src_id,doc_id,src_type,src_name,src_url,published_at,stat_period,note) VALUES ('SRC-V13-AI-B','MAJOR_AI','官方','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm',NULL,'2026年5月30日','2026 级','来源包：2026级信息学院人才培养方案-人工智能.zip');
INSERT OR REPLACE INTO maj_major (major_id,name,major_code,kb_variable,category_code,category_name,sub_category,group_name,duration,entry_req,college_name,grad_credit,grad_hours,cert_req,practice_ratio,effective_note,compiled_by,compiled_date,doc_id) VALUES ('AI','人工智能技术应用','510209','KB_MAJOR_510209','51','电子与信息大类','计算机类（5102）',NULL,'三年','普通高中毕业生、中等职业学校毕业生或同等学历者。','信息学院',166.5,2756.0,'原则上须在本校就读期间获得至少1个职业技能等级证书或职业资格证书',NULL,'2026 级适用；文件未标注生效日期（制定日期 2026年5月30日）','洪梓昌','2026年5月30日','MAJOR_AI');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('AI','专业名称','人工智能技术应用','2026级人工智能技术应用专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('AI','专业代码','510209','2026级人工智能技术应用专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('AI','所属大类','电子与信息大类（51）','2026级人工智能技术应用专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('AI','所属专业类','计算机类（5102）','2026级人工智能技术应用专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('AI','专业群','原文未标注','2026级人工智能技术应用专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('AI','类型','三年制高职','2026级人工智能技术应用专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('AI','学制','三年','2026级人工智能技术应用专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('AI','入学要求','普通高中毕业生、中等职业学校毕业生或同等学历者。','2026级人工智能技术应用专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('AI','所属学院','信息学院','2026级人工智能技术应用专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('AI','制定人','洪梓昌','2026级人工智能技术应用专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('AI','审核人','王珂','2026级人工智能技术应用专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('AI','制定日期','2026年5月30日','2026级人工智能技术应用专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('AI','毕业学分 / 学时','不低于166.5学分，2756学时；参加6个月岗位实习，且考核合格。','2026级人工智能技术应用专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('AI','证书要求','原则上须在本校就读期间获得至少1个职业技能等级证书或职业资格证书','2026级人工智能技术应用专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('AI','来源文件','2026级人工智能技术应用专业人才培养方案.docx + 2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm','2026级人工智能技术应用专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('AI','生效说明','2026 级适用；文件未标注生效日期（制定日期 2026年5月30日）','2026级人工智能技术应用专业人才培养方案.docx');
INSERT INTO maj_career_orientation (id,major_id,position_group,job_category,cert_hint) VALUES (NULL,'AI','人工智能数据处理与分析','人工智能工程技术人员(2-02-38-01）','人工智能数据 处理（科大讯飞）');
INSERT INTO maj_career_orientation (id,major_id,position_group,job_category,cert_hint) VALUES (NULL,'AI','人工智能系统运维','人工智能工程技术人员(2-02-38-01）','人工智能训练师（人社局）');
INSERT INTO maj_career_orientation (id,major_id,position_group,job_category,cert_hint) VALUES (NULL,'AI','人工智能产品开发','人工智能应用开发（4-04-05-05）','智能体开发工程师（中国工信部教育与考试中心/百度）计算机视觉应用开发（百度/科大讯飞）、计算机技术与软件专业技术资格');
INSERT INTO maj_position_ladder (id,major_id,seq,direction,entry_position,develop_position) VALUES (NULL,'AI','1','人工智能数据开发','数据标注工程师','高级数据标注专家');
INSERT INTO maj_position_ladder (id,major_id,seq,direction,entry_position,develop_position) VALUES (NULL,'AI','2','计算机视觉应用开发','计算机视觉开发工程师','计算机视觉项目经理');
INSERT INTO maj_position_ladder (id,major_id,seq,direction,entry_position,develop_position) VALUES (NULL,'AI','3','智能体应用开发','智能体开发工程师','智能体开发技术专家');
INSERT INTO maj_position_ladder (id,major_id,seq,direction,entry_position,develop_position) VALUES (NULL,'AI','4','人工智能产品运维','人工智能训练师','模型部署运维工程师');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'AI','1. 人工智能数据处理与分析','1-1-1 能够对预处理后业务数据进行审核 1-1-2 能够结合人工智能技术要求，梳理业务数据采集规范 1-1-3 能够结合人工智能技术要求，梳理业务数据处理规范');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'AI','1. 人工智能数据处理与分析','1-2-1能够对业务数据采集流程提出优化建议 1-2-2能够对业务数据处理流程提出优化建议');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'AI','1. 人工智能数据处理与分析','1-3-1 数据抽取 1-3-2 数据清洗 1-3-3 数据展示');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'AI','1. 人工智能数据处理与分析','1-4-1对数据进行深度挖掘和建模 1-4-2 分析用户特征 1-4-3 数据的展示');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'AI','2. 人工智能系统运维','2-1-1能够搭建AI框架运行环境 2-1-2能够实现AI模型的容器化部署 2-1-3能够配置分布式训练环境');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'AI','2. 人工智能系统运维','2-2-1能够设计AI系统监控指标体系 2-2-2能够实施日志分析与故障预警 2-2-3能够处理模型服务异常');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'AI','2. 人工智能系统运维','2-3-1 能够实现模型版本自动化发布 2-3-2 能够管理多版本模型并行服务 2-3-3 能够实施A/B测试策略');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'AI','3. 人工智能应用开发','3-1-1能使用TensorFlow/PyTorch实现主流模型结构 3-1-2能针对业务场景调整模型超参数 3-1-3能设计模型评估方案并优化性能');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'AI','3. 人工智能应用开发','3-2-1能将训练模型转换为生产环境可用格式 3-2-2能使用开发RESTful API接口集成AI功能 3-2-3能实现多模块服务协同');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'AI','3. 人工智能应用开发','3-3-1能使用MLOps工具链管理开发生命周期 3-3-2能编写技术文档及自动化测试脚本');
INSERT OR REPLACE INTO maj_certificate (cert_id,major_id,seq,cert_name,issuer,cert_level,note) VALUES ('AI-CERT01','AI','1','人工智能训练师','广州华南商贸职业学院','四级','来源：《2026级人工智能技术应用专业人才培养方案.docx》表「职业技能等级证书或职业资格证书」；制定日期 2026年5月30日');
INSERT OR REPLACE INTO maj_certificate (cert_id,major_id,seq,cert_name,issuer,cert_level,note) VALUES ('AI-CERT02','AI','2','计算机视觉应用开发','北京百度网络科技有限公司','中级','来源：《2026级人工智能技术应用专业人才培养方案.docx》表「职业技能等级证书或职业资格证书」；制定日期 2026年5月30日');
INSERT OR REPLACE INTO maj_certificate (cert_id,major_id,seq,cert_name,issuer,cert_level,note) VALUES ('AI-CERT03','AI','3','计算机程序设计员','广州华南商贸职业学院','四级','来源：《2026级人工智能技术应用专业人才培养方案.docx》表「职业技能等级证书或职业资格证书」；制定日期 2026年5月30日');
INSERT OR REPLACE INTO maj_certificate (cert_id,major_id,seq,cert_name,issuer,cert_level,note) VALUES ('AI-CERT04','AI','4','人工智能数据处理与分析','科大讯飞股份有限公司','中级','来源：《2026级人工智能技术应用专业人才培养方案.docx》表「职业技能等级证书或职业资格证书」；制定日期 2026年5月30日');
INSERT OR REPLACE INTO maj_certificate (cert_id,major_id,seq,cert_name,issuer,cert_level,note) VALUES ('AI-CERT05','AI','5','智能体开发工程师','中国工信部教育与考试中心','初级','来源：《2026级人工智能技术应用专业人才培养方案.docx》表「职业技能等级证书或职业资格证书」；制定日期 2026年5月30日');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'AI','通识课程平台','公共必修课程','思想道德与法治、毛泽东思想和中国特色社会主义理论体系概论、习近平新时代中国特色社会主义思想概论、四史（选学一门）、形势与政策（含廉洁修身）、体育（一至四）、大学生心理健康教育、中华优秀传统文化、劳动教育、军事理论、高职英语（一、二）、国家安全教育、人工智能导论、走在前列的广东实践、《新时代实践教育》');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'AI','通识课程平台','公共选修课程','美育、节能减排、绿色环保、金融知识、社会责任、危机干预、健康导航、艺术赏析等课程');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'AI','专业课程平台','专业群共享课程','编程基础、网络技术基础');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'AI','专业课程平台','专业基础必修 课程','AI法律法规案例分析、MySQL数据库应用、Linux操作系统应用');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'AI','专业课程平台','专业核心课程','人工智能数据服务、机器学习原理与实践、计算机视觉技术应用、智能体系统应用开发、智能机器人应用技术、人工智能系统部署与运维');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'AI','专业课程平台','专业延展课程','大模型应用开发、人工智能训练师考证');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'AI','专业课程平台','专业拓展课程','Python Web框架开发、交互界面设计、云平台构建与管理、大数据技术应用、智能产品营销与服务、产品原型设计与项目管理、智能终端程序开发、智能终端系统集成与测试');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'AI','实践课程平台','专项实践课程','入学教育与专业概论、军事实践');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'AI','实践课程平台','综合技能课程','人工智能数据服务综合实训、智能体构建与应用项目实训、人工智能系统部署与运维综合实训');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'AI','实践课程平台','企业实践教学 课程','专业认知、认识实习、岗位实习');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'AI','就业与育人体系平台','双创就业课程','创新创业通识课程、就业与职业规划、职场分享');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'AI','就业与育人体系平台','十大育人体系 课程','“三全育人、五育并举”十大育人体系课程');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26GC060001','AI','26GC060001','思想道德与法治','通识课程平台 / 公共必修课程',3.0,48.0,48.0,0.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',1,'AI-26GC060001','思想道德与法治','公共必修课程','2/12W',3.0,48.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',2,'AI-26GC060001','思想道德与法治','公共必修课程','2/12W',3.0,48.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26GC060002','AI','26GC060002','毛泽东思想和中国特色社会主义理论体系概论','通识课程平台 / 公共必修课程',2.0,28.0,28.0,0.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',3,'AI-26GC060002','毛泽东思想和中国特色社会主义理论体系概论','公共必修课程','2/14W',2.0,28.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'AI','考试课','3','毛泽东思想和中国特色社会主义理论体系概论','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm / 26GC060002');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26GC060003','AI','26GC060003','习近平新时代中国特色社会主义思想概论','通识课程平台 / 公共必修课程',3.0,44.0,44.0,0.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',4,'AI-26GC060003','习近平新时代中国特色社会主义思想概论','公共必修课程','4/11W',3.0,44.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26GC060004','AI','26GC060004','形势与政策','通识课程平台 / 公共必修课程',1.0,48.0,24.0,24.0,'考查',0,0,'★1｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',1,'AI-26GC060004','形势与政策','公共必修课程','2/4W',1.0,48.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',2,'AI-26GC060004','形势与政策','公共必修课程','2/4W',1.0,48.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',3,'AI-26GC060004','形势与政策','公共必修课程','2/4W',1.0,48.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',4,'AI-26GC060004','形势与政策','公共必修课程','2/4W',1.0,48.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',5,'AI-26GC060004','形势与政策','公共必修课程','2/4W',1.0,48.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',6,'AI-26GC060004','形势与政策','公共必修课程','2/4W',1.0,48.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26GC060005','AI','26GC060005','四史（选学1门课程）','通识课程平台 / 公共必修课程',1.0,16.0,10.0,6.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',1,'AI-26GC060005','四史（选学1门课程）','公共必修课程','2/4W',1.0,16.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',2,'AI-26GC060005','四史（选学1门课程）','公共必修课程','2/4W',1.0,16.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26GC030001','AI','26GC030001','体育与健康一','通识课程平台 / 公共必修课程',1.5,26.0,4.0,22.0,'考查',0,0,'★2｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',1,'AI-26GC030001','体育与健康一','公共必修课程','2/13W',1.5,26.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26GC030002','AI','26GC030002','体育与健康二','通识课程平台 / 公共必修课程',2.0,32.0,4.0,28.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',2,'AI-26GC030002','体育与健康二','公共必修课程','2/16W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26GC030003','AI','26GC030003','体育与健康三','通识课程平台 / 公共必修课程',1.5,26.0,4.0,22.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',3,'AI-26GC030003','体育与健康三','公共必修课程','2/13W',1.5,26.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26GC030004','AI','26GC030004','体育与健康四','通识课程平台 / 公共必修课程',1.5,24.0,4.0,20.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',4,'AI-26GC030004','体育与健康四','公共必修课程','2/12W',1.5,24.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26GC000001','AI','26GC000001','大学生心理健康教育','通识课程平台 / 公共必修课程',2.0,32.0,12.0,20.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',1,'AI-26GC000001','大学生心理健康教育','公共必修课程','2/4W',2.0,32.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',2,'AI-26GC000001','大学生心理健康教育','公共必修课程','2/4W',2.0,32.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',3,'AI-26GC000001','大学生心理健康教育','公共必修课程','2/4W',2.0,32.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',4,'AI-26GC000001','大学生心理健康教育','公共必修课程','2/4W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26GC030005','AI','26GC030005','中华优秀传统文化','通识课程平台 / 公共必修课程',1.5,24.0,20.0,4.0,'考查',0,0,'★3｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',2,'AI-26GC030005','中华优秀传统文化','公共必修课程','2/12W',1.5,24.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26GC030006','AI','26GC030006','劳动教育','通识课程平台 / 公共必修课程',1.0,20.0,4.0,16.0,'考查',0,0,'★4｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',1,'AI-26GC030006','劳动教育','公共必修课程','2/2W',1.0,20.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',2,'AI-26GC030006','劳动教育','公共必修课程','2/8W',1.0,20.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26GC000002','AI','26GC000002','军事理论','通识课程平台 / 公共必修课程',2.0,36.0,16.0,20.0,'考查',0,0,'★5｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',1,'AI-26GC000002','军事理论','公共必修课程','4/9W',2.0,36.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26GC060006','AI','26GC060006','国家安全教育','通识课程平台 / 公共必修课程',1.0,16.0,8.0,8.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',1,'AI-26GC060006','国家安全教育','公共必修课程','8/T',1.0,16.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',2,'AI-26GC060006','国家安全教育','公共必修课程','8/T',1.0,16.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26GC030007','AI','26GC030007','高职英语一','通识课程平台 / 公共必修课程',3.0,52.0,36.0,16.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',1,'AI-26GC030007','高职英语一','公共必修课程','4/13W',3.0,52.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'AI','考试课','1','高职英语一','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm / 26GC030007');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26GC030008','AI','26GC030008','高职英语二','通识课程平台 / 公共必修课程',4.0,60.0,44.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',2,'AI-26GC030008','高职英语二','公共必修课程','4/15W',4.0,60.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26GC010001','AI','26GC010001','人工智能导论','通识课程平台 / 公共必修课程',3.0,48.0,10.0,38.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',1,'AI-26GC010001','人工智能导论','公共必修课程','4/12W',3.0,48.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26GC060007','AI','26GC060007','走在前列的广东实践','通识课程平台 / 公共必修课程',1.0,16.0,12.0,4.0,NULL,0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',4,'AI-26GC060007','走在前列的广东实践','公共必修课程','2/8W',1.0,16.0,NULL);
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26GC060008','AI','26GC060008','新时代实践教育','通识课程平台 / 公共必修课程',2.0,32.0,16.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',4,'AI-26GC060008','新时代实践教育','公共必修课程','2/16W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26GE000001','AI','26GE000001','公共选修1','通识课程平台 / 公共选修课程',2.0,32.0,16.0,16.0,'考查',0,0,'美育、节能减排、绿色环保、金融知识、社会责任、危机干预、健康导航、艺术赏析等课程｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',2,'AI-26GE000001','公共选修1','公共选修课程','2/16W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26GE000002','AI','26GE000002','公共选修2','通识课程平台 / 公共选修课程',2.0,32.0,16.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',3,'AI-26GE000002','公共选修2','公共选修课程','2/16W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26GE000003','AI','26GE000003','公共选修3','通识课程平台 / 公共选修课程',2.0,32.0,16.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',4,'AI-26GE000003','公共选修3','公共选修课程','2/16W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26GE000004','AI','26GE000004','公共选修4','通识课程平台 / 公共选修课程',2.0,32.0,16.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',5,'AI-26GE000004','公共选修4','公共选修课程','4/8W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26SM010901','AI','26SM010901','编程基础','专业课程平台 / 专业群共享课程',5.0,78.0,32.0,46.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',1,'AI-26SM010901','编程基础','专业群共享课程','6/13w',5.0,78.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'AI','考试课','1','编程基础','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm / 26SM010901');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26SM010902','AI','26SM010902','网络技术基础','专业课程平台 / 专业群共享课程',2.0,32.0,16.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',2,'AI-26SM010902','网络技术基础','专业群共享课程','2/16w',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26SM010903','AI','26SM010903','AI法律法规案例分析','专业课程平台 / 专业基础必修课程',1.5,26.0,26.0,0.0,'考试',1,0,'人文社科课程｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',1,'AI-26SM010903','AI法律法规案例分析','专业基础必修课程','2/13w',1.5,26.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'AI','考试课','1','AI法律法规案例分析','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm / 26SM010903');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26SM010904','AI','26SM010904','MySQL数据库应用','专业课程平台 / 专业基础必修课程',3.0,52.0,26.0,26.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',1,'AI-26SM010904','MySQL数据库应用','专业基础必修课程','4/13w',3.0,52.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26SM010905','AI','26SM010905','Linux操作系统应用','专业课程平台 / 专业基础必修课程',4.0,64.0,16.0,48.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',2,'AI-26SM010905','Linux操作系统应用','专业基础必修课程','4/16w',4.0,64.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'AI','考试课','2','Linux操作系统应用','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm / 26SM010905');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26SI010901','AI','26SI010901','人工智能数据服务','专业课程平台 / 专业核心课程',6.0,96.0,48.0,48.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',2,'AI-26SI010901','人工智能数据服务','专业核心课程','6/16w',6.0,96.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'AI','考试课','2','人工智能数据服务','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm / 26SI010901');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26SI010902','AI','26SI010902','机器学习原理与实践','专业课程平台 / 专业核心课程',8.0,128.0,48.0,80.0,'考试',1,1,'技能竞赛｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',3,'AI-26SI010902','机器学习原理与实践','专业核心课程','8/16w',8.0,128.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'AI','技能竞赛','3','机器学习原理与实践','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm / 26SI010902');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26SI010903','AI','26SI010903','计算机视觉技术应用','专业课程平台 / 专业核心课程',6.0,96.0,64.0,32.0,'考查',0,1,'技能竞赛｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',3,'AI-26SI010903','计算机视觉技术应用','专业核心课程','6/16w',6.0,96.0,'考查');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'AI','技能竞赛','3','计算机视觉技术应用','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm / 26SI010903');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26SI010904','AI','26SI010904','智能体系统应用开发','专业课程平台 / 专业核心课程',8.0,128.0,64.0,64.0,'考试',1,1,'技能竞赛｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',3,'AI-26SI010904','智能体系统应用开发','专业核心课程','8/16w',8.0,128.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'AI','技能竞赛','3','智能体系统应用开发','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm / 26SI010904');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26SI010905','AI','26SI010905','智能机器人应用技术','专业课程平台 / 专业核心课程',6.0,96.0,64.0,32.0,'考查',0,1,'技能竞赛｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',4,'AI-26SI010905','智能机器人应用技术','专业核心课程','6/16w',6.0,96.0,'考查');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'AI','技能竞赛','4','智能机器人应用技术','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm / 26SI010905');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26SI010906','AI','26SI010906','人工智能系统部署与运维','专业课程平台 / 专业核心课程',6.0,96.0,48.0,48.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',4,'AI-26SI010906','人工智能系统部署与运维','专业核心课程','6/16w',6.0,96.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'AI','考试课','4','人工智能系统部署与运维','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm / 26SI010906');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26ST010901','AI','26ST010901','大模型应用开发','专业课程平台 / 专业延展课程',4.0,64.0,32.0,32.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',2,'AI-26ST010901','大模型应用开发','专业延展课程','4/16w',4.0,64.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26ST010902','AI','26ST010902','人工智能训练师考证','专业课程平台 / 专业延展课程',2.0,32.0,32.0,0.0,'考试',1,0,'考证｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',4,'AI-26ST010902','人工智能训练师考证','专业延展课程','2/16w',2.0,32.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'AI','考证课','4','人工智能训练师考证','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm / 26ST010902');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26SE010901','AI','26SE010901','Python Web框架开发','专业课程平台 / 专业拓展课程',2.0,32.0,16.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',3,'AI-26SE010901','Python Web框架开发','专业拓展课程','2/16w',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26SE010902','AI','26SE010902','云平台构建与管理','专业课程平台 / 专业拓展课程',2.0,32.0,16.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',4,'AI-26SE010902','云平台构建与管理','专业拓展课程','2/16w',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26SE010903','AI','26SE010903','智能产品营销与服务','专业课程平台 / 专业拓展课程',2.5,40.0,20.0,20.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',5,'AI-26SE010903','智能产品营销与服务','专业拓展课程','4/10w',2.5,40.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26SE010904','AI','26SE010904','智能终端程序开发','专业课程平台 / 专业拓展课程',2.5,40.0,20.0,20.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',5,'AI-26SE010904','智能终端程序开发','专业拓展课程','4/10w',2.5,40.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26PC000001','AI','26PC000001','入学教育与专业概论','实践课程平台 / 专项实践课程',0.5,8.0,8.0,0.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',1,'AI-26PC000001','入学教育与专业概论','专项实践课程','2/T',0.5,8.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',2,'AI-26PC000001','入学教育与专业概论','专项实践课程','2/T',0.5,8.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',3,'AI-26PC000001','入学教育与专业概论','专项实践课程','2/T',0.5,8.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',4,'AI-26PC000001','入学教育与专业概论','专项实践课程','2/T',0.5,8.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26PC000002','AI','26PC000002','军事实践','实践课程平台 / 专项实践课程',2.0,112.0,0.0,112.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',1,'AI-26PC000002','军事实践','专项实践课程','3W',2.0,112.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26PW010901','AI','26PW010901','人工智能数据服务综合实训','实践课程平台 / 综合技能课程',2.0,40.0,NULL,40.0,'考查',0,0,'专周实训1｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',2,'AI-26PW010901','人工智能数据服务综合实训','综合技能课程','2W',2.0,40.0,'考查');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'AI','实习节点','2','人工智能数据服务综合实训','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm / 26PW010901');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26PW010902','AI','26PW010902','智能体构建与应用项目实训','实践课程平台 / 综合技能课程',2.0,40.0,NULL,40.0,'考查',0,0,'专周实训2｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',3,'AI-26PW010902','智能体构建与应用项目实训','综合技能课程','2W',2.0,40.0,'考查');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'AI','实习节点','3','智能体构建与应用项目实训','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm / 26PW010902');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26PW010903','AI','26PW010903','人工智能系统部署与运维综合实训','实践课程平台 / 综合技能课程',2.0,40.0,NULL,40.0,'考查',0,0,'专周实训3｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',4,'AI-26PW010903','人工智能系统部署与运维综合实训','综合技能课程','2W',2.0,40.0,'考查');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'AI','实习节点','4','人工智能系统部署与运维综合实训','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm / 26PW010903');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26PB000001','AI','26PB000001','专业认知','实践课程平台 / 企业实践教学',0.5,8.0,NULL,8.0,'考查',0,0,'在1门核心课程中安排课时｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',1,'AI-26PB000001','专业认知','企业实践教学','8/T',0.5,8.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26PB000002','AI','26PB000002','认识实习','实践课程平台 / 企业实践教学',1.0,16.0,NULL,16.0,'考查',0,0,'在2门核心课程中安排课时｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',2,'AI-26PB000002','认识实习','企业实践教学','8/T',1.0,16.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',3,'AI-26PB000002','认识实习','企业实践教学','8/T',1.0,16.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26PB000003','AI','26PB000003','岗位实习','实践课程平台 / 企业实践教学',26.0,360.0,0.0,360.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',5,'AI-26PB000003','岗位实习','企业实践教学','6W',26.0,360.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',6,'AI-26PB000003','岗位实习','企业实践教学','20W',26.0,360.0,'考查');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'AI','岗位实习','5','岗位实习','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm / 26PB000003');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26EC000001','AI','26EC000001','创新创业通识课程','就业与育人体系平台 / 双创就业
课程',1.0,16.0,8.0,8.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',1,'AI-26EC000001','创新创业通识课程','双创就业
课程','2/4W',1.0,16.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',2,'AI-26EC000001','创新创业通识课程','双创就业
课程','2/4W',1.0,16.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26EC000002','AI','26EC000002','就业与职业规划','就业与育人体系平台 / 双创就业
课程',1.0,20.0,4.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',1,'AI-26EC000002','就业与职业规划','双创就业
课程','2/6W',1.0,20.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',4,'AI-26EC000002','就业与职业规划','双创就业
课程','2/4W',1.0,20.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26EC000003','AI','26EC000003','职场分享','就业与育人体系平台 / 双创就业
课程',0.5,8.0,NULL,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',3,'AI-26EC000003','职场分享','双创就业
课程','2/4W',0.5,8.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26ES000001','AI','26ES000001','文化育人','就业与育人体系平台 / 十大育人体系课程',1.5,24.0,16.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',1,'AI-26ES000001','文化育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',2,'AI-26ES000001','文化育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',3,'AI-26ES000001','文化育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',4,'AI-26ES000001','文化育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',5,'AI-26ES000001','文化育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26ES000002','AI','26ES000002','管理育人','就业与育人体系平台 / 十大育人体系课程',2.5,40.0,8.0,32.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',1,'AI-26ES000002','管理育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',2,'AI-26ES000002','管理育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',3,'AI-26ES000002','管理育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',4,'AI-26ES000002','管理育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',5,'AI-26ES000002','管理育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26ES000003','AI','26ES000003','服务育人','就业与育人体系平台 / 十大育人体系课程',1.0,16.0,8.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',1,'AI-26ES000003','服务育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',2,'AI-26ES000003','服务育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',3,'AI-26ES000003','服务育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',4,'AI-26ES000003','服务育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',5,'AI-26ES000003','服务育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26ES000004','AI','26ES000004','网络育人','就业与育人体系平台 / 十大育人体系课程',1.0,16.0,8.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',1,'AI-26ES000004','网络育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',2,'AI-26ES000004','网络育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',3,'AI-26ES000004','网络育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',4,'AI-26ES000004','网络育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',5,'AI-26ES000004','网络育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26ES000005','AI','26ES000005','科研育人','就业与育人体系平台 / 十大育人体系课程',1.5,24.0,8.0,16.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',1,'AI-26ES000005','科研育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',2,'AI-26ES000005','科研育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',3,'AI-26ES000005','科研育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',4,'AI-26ES000005','科研育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',5,'AI-26ES000005','科研育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26ES000006','AI','26ES000006','课程育人','就业与育人体系平台 / 十大育人体系课程',1.0,16.0,8.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',1,'AI-26ES000006','课程育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',2,'AI-26ES000006','课程育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',3,'AI-26ES000006','课程育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',4,'AI-26ES000006','课程育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',5,'AI-26ES000006','课程育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26ES000007','AI','26ES000007','心理育人','就业与育人体系平台 / 十大育人体系课程',1.0,16.0,8.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',1,'AI-26ES000007','心理育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',2,'AI-26ES000007','心理育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',3,'AI-26ES000007','心理育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',4,'AI-26ES000007','心理育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',5,'AI-26ES000007','心理育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26ES000008','AI','26ES000008','实践育人','就业与育人体系平台 / 十大育人体系课程',2.5,40.0,24.0,16.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',1,'AI-26ES000008','实践育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',2,'AI-26ES000008','实践育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',3,'AI-26ES000008','实践育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',4,'AI-26ES000008','实践育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',5,'AI-26ES000008','实践育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26ES000009','AI','26ES000009','资助育人','就业与育人体系平台 / 十大育人体系课程',1.0,16.0,8.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',1,'AI-26ES000009','资助育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',2,'AI-26ES000009','资助育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',3,'AI-26ES000009','资助育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',4,'AI-26ES000009','资助育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',5,'AI-26ES000009','资助育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AI-26ES000010','AI','26ES000010','组织育人','就业与育人体系平台 / 十大育人体系课程',1.0,16.0,8.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',1,'AI-26ES000010','组织育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',2,'AI-26ES000010','组织育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',3,'AI-26ES000010','组织育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',4,'AI-26ES000010','组织育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AI',5,'AI-26ES000010','组织育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT OR REPLACE INTO maj_semester (major_id,semester,weeks_regular,weeks_practice,weeks_total,note) VALUES ('AI',1,NULL,NULL,NULL,'原文 I5:N5 = ｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO maj_semester (major_id,semester,weeks_regular,weeks_practice,weeks_total,note) VALUES ('AI',2,NULL,NULL,NULL,'原文 I5:N5 = ｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO maj_semester (major_id,semester,weeks_regular,weeks_practice,weeks_total,note) VALUES ('AI',3,NULL,NULL,NULL,'原文 I5:N5 = ｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO maj_semester (major_id,semester,weeks_regular,weeks_practice,weeks_total,note) VALUES ('AI',4,NULL,NULL,NULL,'原文 I5:N5 = ｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO maj_semester (major_id,semester,weeks_regular,weeks_practice,weeks_total,note) VALUES ('AI',5,NULL,NULL,NULL,'原文 I5:N5 = ｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO maj_semester (major_id,semester,weeks_regular,weeks_practice,weeks_total,note) VALUES ('AI',6,NULL,NULL,NULL,'原文 I5:N5 = ｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO maj_path_coverage (major_id,path,coverage,note,path_code) VALUES ('AI','就业','充分覆盖','《2026级人工智能技术应用专业人才培养方案.docx》表1/晋升表/能力表/证书表 + 《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》课程与学期安排','PATH-EMP');
INSERT OR REPLACE INTO maj_path_coverage (major_id,path,coverage,note,path_code) VALUES ('AI','专插本 / 专升本','部分覆盖','部分覆盖：原文仅提及「力和职业能力与素质。考核标准应与本专业学生上岗条件相结合，与相对应的职业资格证书、专本衔接、专插本、自考相沟通等相对接。」；报名条件 / 考试科目 / 名额 / 日期 / 对接院校未提供。','PATH-UPG');
INSERT OR REPLACE INTO maj_path_coverage (major_id,path,coverage,note,path_code) VALUES ('AI','考编','未覆盖','本次两册原文未检索到公务员 / 事业单位编制 / 考编相关表述。','PATH-GOV');
INSERT INTO maj_data_issue (id,major_id,issue_no,issue,handling) VALUES (NULL,'AI','AI-I01','教学进程表中仅 D 列有课程名、无课程代码的备选课程行（专业拓展课程）未作为独立课程入库，原文保留在册 §7。','按原文保留，不推测、不补写');
INSERT INTO maj_data_issue (id,major_id,issue_no,issue,handling) VALUES (NULL,'AI','AI-I02','小计 / 合计行未作为课程入库；学分、学时、周学时原文保留在册 §8。','按原文保留，不推测、不补写');
INSERT INTO maj_data_issue (id,major_id,issue_no,issue,handling) VALUES (NULL,'AI','AI-I03','各学期周数按原文 I5:N5 的「x+yW」拆分为两个数字并求和，未对口径作定性解释。','按原文保留，不推测、不补写');
INSERT INTO maj_data_issue (id,major_id,issue_no,issue,handling) VALUES (NULL,'AI','AI-I04','文件未标注生效日期，仅标注制定日期 2026年5月30日；所有引用按制定日期口径标注。','按原文保留，不推测、不补写');
UPDATE fact_major SET major_code=COALESCE(major_code,'510209'), note=COALESCE(note,'')||'；专业代码 510209 来自《2026级人工智能技术应用专业人才培养方案.docx》' WHERE major_name='人工智能技术应用' AND (note IS NULL OR note NOT LIKE '%专业代码 510209 来自%');
INSERT OR REPLACE INTO act_major_position (mp_id,college_name,major_name,positions_text,has_national_standard,note,doc_id) VALUES ('AI-MP01','信息学院','人工智能技术应用','人工智能数据处理与分析；人工智能数据开发：数据标注工程师→高级数据标注专家；计算机视觉应用开发：计算机视觉开发工程师→计算机视觉项目经理；智能体应用开发：智能体开发工程师→智能体开发技术专家；人工智能产品运维：人工智能训练师→模型部署运维工程师','原文未标注','来源：《2026级人工智能技术应用专业人才培养方案.docx》表1/岗位能力晋升表；制定日期 2026年5月30日；岗位职责与薪资原文未给出','MAJOR_AI');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_AI#0001','MAJOR_AI','1','专业概况','1','1、专业概况',2,NULL,NULL,'| 项目 | 内容 | 来源 |
|---|---|---|
| 专业名称 | 人工智能技术应用 | 《2026级人工智能技术应用专业人才培养方案.docx》二、专业名称、代码及所属专业群 |
| 专业代码 | 510209 | 《2026级人工智能技术应用专业人才培养方案.docx》二 / 《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》A2 行 |
| 所属专业大类 | 电子与信息大类（51） | 《2026级人工智能技术应用专业人才培养方案.docx》表1 职业面向分析表 |
| 所属专业类 | 计算机类（5102） | 《2026级人工智能技术应用专业人才培养方案.docx》表1 职业面向分析表 |
| 类型 | 三年制高职 | 《2026级人工智能技术应用专业人才培养方案.docx》封面 |
| 学制 | 三年 | 《2026级人工智能技术应用专业人才培养方案.docx》四、学制 |
| 入学要求 | 普通高中毕业生、中等职业学校毕业生或同等学历者。 | 《2026级人工智能技术应用专业人才培养方案.docx》三、入学要求 |
| 专业群 | 原文未标注 | 《2026级人工智能技术应用专业人才培养方案.docx》二、专业名称、代码及所属专业群 |
| 所属学院 | 信息学院 | 《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》A2 行 |
| 制定人 / 审核人 | 洪梓昌 / 王珂 | 《2026级人工智能技术应用专业人才培养方案.docx》封面表 |
| 制定日期 | 2026年5月30日 | 《2026级人工智能技术应用专业人才培养方案.docx》封面表 |
| 毕业学分 / 学时 | 不低于166.5学分，2756学时；参加6个月岗位实习，且考核合格。 | 《2026级人工智能技术应用专业人才培养方案.docx》八、毕业学分 |
| 证书要求 | 原则上须在本校就读期间获得至少1个职业技能等级证书或职业资格证书 | 《2026级人工智能技术应用专业人才培养方案.docx》八、毕业学分 |

**培养目标（原文）**

本专业为人工智能技术应用专业，以立德树人为根本，培养能够践行社会主义核心价值观，德智体美劳全面发展，具有一定科学文化水平，良好的人文素养、科学素养、数字素养、职业道德、创新意识、爱岗敬业的职业精神和精益求精的工匠精神，较强的就业创业能力和可持续发展的能力，掌握本专业知识和技术技能，具备职业综合素质和行动能力，面向政府机关、企事业单位、中小型IT企业等人工智能领域，熟悉人工智能相关交叉学科知识，掌握人工智能基础理论、基本技能、工具和技术和产品应用，能够从事人工智能相关技术服务，智能体应用开发，人工智能系统部署、测试与维护等知识和技术技能的高素质复合型技术技能人才。

**毕业要求（原文）**

根据本专业人才培养方案确定的目标和培养规格，学生须在规定修业年限内修满专业人才培养方案规定的全部课程且考核合格，“三全育人·五育并举”十大育人体系第二课堂达到规定学分，《国家学生体质健康标准》测试合格，符合《广州华南商贸职业学院学籍管理规定》规定的毕业条件，原则上须在本校就读期间获得至少1个职业技能等级证书或职业资格证书，准予毕业。

不低于166.5学分，2756学时；参加6个月岗位实习，且考核合格。

> 来源：《2026级人工智能技术应用专业人才培养方案.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。',1510,'KB_MAJOR_510209_S1');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_AI#0001','MAJOR_AI','1、专业概况','| 项目 | 内容 | 来源 |
|---|---|---|
| 专业名称 | 人工智能技术应用 | 《2026级人工智能技术应用专业人才培养方案.docx》二、专业名称、代码及所属专业群 |
| 专业代码 | 510209 | 《2026级人工智能技术应用专业人才培养方案.docx》二 / 《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》A2 行 |
| 所属专业大类 | 电子与信息大类（51） | 《2026级人工智能技术应用专业人才培养方案.docx》表1 职业面向分析表 |
| 所属专业类 | 计算机类（5102） | 《2026级人工智能技术应用专业人才培养方案.docx》表1 职业面向分析表 |
| 类型 | 三年制高职 | 《2026级人工智能技术应用专业人才培养方案.docx》封面 |
| 学制 | 三年 | 《2026级人工智能技术应用专业人才培养方案.docx》四、学制 |
| 入学要求 | 普通高中毕业生、中等职业学校毕业生或同等学历者。 | 《2026级人工智能技术应用专业人才培养方案.docx》三、入学要求 |
| 专业群 | 原文未标注 | 《2026级人工智能技术应用专业人才培养方案.docx》二、专业名称、代码及所属专业群 |
| 所属学院 | 信息学院 | 《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》A2 行 |
| 制定人 / 审核人 | 洪梓昌 / 王珂 | 《2026级人工智能技术应用专业人才培养方案.docx》封面表 |
| 制定日期 | 2026年5月30日 | 《2026级人工智能技术应用专业人才培养方案.docx》封面表 |
| 毕业学分 / 学时 | 不低于166.5学分，2756学时；参加6个月岗位实习，且考核合格。 | 《2026级人工智能技术应用专业人才培养方案.docx》八、毕业学分 |
| 证书要求 | 原则上须在本校就读期间获得至少1个职业技能等级证书或职业资格证书 | 《2026级人工智能技术应用专业人才培养方案.docx》八、毕业学分 |

**培养目标（原文）**

本专业为人工智能技术应用专业，以立德树人为根本，培养能够践行社会主义核心价值观，德智体美劳全面发展，具有一定科学文化水平，良好的人文素养、科学素养、数字素养、职业道德、创新意识、爱岗敬业的职业精神和精益求精的工匠精神，较强的就业创业能力和可持续发展的能力，掌握本专业知识和技术技能，具备职业综合素质和行动能力，面向政府机关、企事业单位、中小型IT企业等人工智能领域，熟悉人工智能相关交叉学科知识，掌握人工智能基础理论、基本技能、工具和技术和产品应用，能够从事人工智能相关技术服务，智能体应用开发，人工智能系统部署、测试与维护等知识和技术技能的高素质复合型技术技能人才。

**毕业要求（原文）**

根据本专业人才培养方案确定的目标和培养规格，学生须在规定修业年限内修满专业人才培养方案规定的全部课程且考核合格，“三全育人·五育并举”十大育人体系第二课堂达到规定学分，《国家学生体质健康标准》测试合格，符合《广州华南商贸职业学院学籍管理规定》规定的毕业条件，原则上须在本校就读期间获得至少1个职业技能等级证书或职业资格证书，准予毕业。

不低于166.5学分，2756学时；参加6个月岗位实习，且考核合格。

> 来源：《2026级人工智能技术应用专业人才培养方案.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_AI#0002','MAJOR_AI','2','职业面向与专业群定位','2','2、职业面向与专业群定位',2,NULL,NULL,'**表1 职业面向分析表（原文）**

| 所属专业大类（代码） | 所属专业类（代码） | 对应行业（代码） | 主要职业 类别（代码） | 主要岗位群或技术领域 | 可取得的职业资格证书（技能等级证书） |
|---|---|---|---|---|---|
| 电子与信息大类（51） | 计算机类（5102） | 软件和信息技术服务业（65） | 人工智能工程技术人员(2-02-38-01） | 人工智能数据处理与分析 | 人工智能数据 处理（科大讯飞） |
| 电子与信息大类（51） | 计算机类（5102） | 软件和信息技术服务业（65） | 人工智能工程技术人员(2-02-38-01） | 人工智能系统运维 | 人工智能训练师（人社局） |
| 电子与信息大类（51） | 计算机类（5102） | 软件和信息技术服务业（65） | 人工智能应用开发（4-04-05-05） | 人工智能产品开发 | 智能体开发工程师（中国工信部教育与考试中心/百度）计算机视觉应用开发（百度/科大讯飞）、计算机技术与软件专业技术资格 |

> 来源：《2026级人工智能技术应用专业人才培养方案.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。',567,'KB_MAJOR_510209_S2');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_AI#0002','MAJOR_AI','2、职业面向与专业群定位','**表1 职业面向分析表（原文）**

| 所属专业大类（代码） | 所属专业类（代码） | 对应行业（代码） | 主要职业 类别（代码） | 主要岗位群或技术领域 | 可取得的职业资格证书（技能等级证书） |
|---|---|---|---|---|---|
| 电子与信息大类（51） | 计算机类（5102） | 软件和信息技术服务业（65） | 人工智能工程技术人员(2-02-38-01） | 人工智能数据处理与分析 | 人工智能数据 处理（科大讯飞） |
| 电子与信息大类（51） | 计算机类（5102） | 软件和信息技术服务业（65） | 人工智能工程技术人员(2-02-38-01） | 人工智能系统运维 | 人工智能训练师（人社局） |
| 电子与信息大类（51） | 计算机类（5102） | 软件和信息技术服务业（65） | 人工智能应用开发（4-04-05-05） | 人工智能产品开发 | 智能体开发工程师（中国工信部教育与考试中心/百度）计算机视觉应用开发（百度/科大讯飞）、计算机技术与软件专业技术资格 |

> 来源：《2026级人工智能技术应用专业人才培养方案.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_AI#0003','MAJOR_AI','3','岗位能力晋升','3','3、岗位能力晋升',2,NULL,NULL,'**岗位能力晋升分析表（原文）**

| 序号 | 岗位名称 | 岗位类别 | 岗位类别 |
|---|---|---|---|
| 序号 | 岗位名称 | 初始岗位 | 发展岗位 |
| 1 | 人工智能数据开发 | 数据标注工程师 | 高级数据标注专家 |
| 2 | 计算机视觉应用开发 | 计算机视觉开发工程师 | 计算机视觉项目经理 |
| 3 | 智能体应用开发 | 智能体开发工程师 | 智能体开发技术专家 |
| 4 | 人工智能产品运维 | 人工智能训练师 | 模型部署运维工程师 |

> 来源：《2026级人工智能技术应用专业人才培养方案.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。',346,'KB_MAJOR_510209_S2');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_AI#0003','MAJOR_AI','3、岗位能力晋升','**岗位能力晋升分析表（原文）**

| 序号 | 岗位名称 | 岗位类别 | 岗位类别 |
|---|---|---|---|
| 序号 | 岗位名称 | 初始岗位 | 发展岗位 |
| 1 | 人工智能数据开发 | 数据标注工程师 | 高级数据标注专家 |
| 2 | 计算机视觉应用开发 | 计算机视觉开发工程师 | 计算机视觉项目经理 |
| 3 | 智能体应用开发 | 智能体开发工程师 | 智能体开发技术专家 |
| 4 | 人工智能产品运维 | 人工智能训练师 | 模型部署运维工程师 |

> 来源：《2026级人工智能技术应用专业人才培养方案.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_AI#0004','MAJOR_AI','4','核心岗位与职业能力','4','4、核心岗位与职业能力',2,NULL,NULL,'**专业核心岗位与职业能力分析（原文）**

| 岗位领域 | 典型工作任务 | 职业能力 | 对应课程 |
|---|---|---|---|
| 1. 人工智能数据处理与分析 | 1-1负责收集数据 | 1-1-1 能够对预处理后业务数据进行审核 1-1-2 能够结合人工智能技术要求，梳理业务数据采集规范 1-1-3 能够结合人工智能技术要求，梳理业务数据处理规范 | 1.Python程序设计 2.人工智能数据服务 |
| 1. 人工智能数据处理与分析 | 1-2处理数据方法优化 | 1-2-1能够对业务数据采集流程提出优化建议 1-2-2能够对业务数据处理流程提出优化建议 | 1.数据库原理及应用 2.人工智能数据服务 |
| 1. 人工智能数据处理与分析 | 1-3分析数据，挖掘数据，数据展示 | 1-3-1 数据抽取 1-3-2 数据清洗 1-3-3 数据展示 | 1.人工智能数据服务 2. 机器学习原理与实践 3. 计算机视觉技术应用 |
| 1. 人工智能数据处理与分析 | 1-4负责开发和实现机器学习算法 | 1-4-1对数据进行深度挖掘和建模 1-4-2 分析用户特征 1-4-3 数据的展示 | 1.人工智能数据服务 2. 机器学习原理与实践 |
| 2. 人工智能系统运维 | 2-1系统部署与配置 | 2-1-1能够搭建AI框架运行环境 2-1-2能够实现AI模型的容器化部署 2-1-3能够配置分布式训练环境 | 1. Linux操作系统应用 2. 计算机视觉技术应用 3. 机器学习原理与实践 4. 人工智能系统部署与运维 |
| 2. 人工智能系统运维 | 2-2系统监控与维护 | 2-2-1能够设计AI系统监控指标体系 2-2-2能够实施日志分析与故障预警 2-2-3能够处理模型服务异常 | 1.人工智能系统部署与运维 2. 机器学习原理与实践 |
| 2. 人工智能系统运维 | 2-3版本迭代管理 | 2-3-1 能够实现模型版本自动化发布 2-3-2 能够管理多版本模型并行服务 2-3-3 能够实施A/B测试策略 | 1.人工智能系统部署与运维 2.云平台构建与管理 |
| 3. 人工智能应用开发 | 3-1算法模型实现与调优 | 3-1-1能使用TensorFlow/PyTorch实现主流模型结构 3-1-2能针对业务场景调整模型超参数 3-1-3能设计模型评估方案并优化性能 | 1. 机器学习原理与实践 2. 计算机视觉技术应用 3. 智能体系统应用开发 4. 智能机器人应用技术 |
| 3. 人工智能应用开发 | 3-2智能系统部署与集成 | 3-2-1能将训练模型转换为生产环境可用格式 3-2-2能使用开发RESTful API接口集成AI功能 3-2-3能实现多模块服务协同 | 1. 人工智能系统部署与运维 2. 智能体系统应用开发 3.智能终端程序开发 4. 交互界面设计 |
| 3. 人工智能应用开发 | 3-3全流程开发管理 | 3-3-1能使用MLOps工具链管理开发生命周期 3-3-2能编写技术文档及自动化测试脚本 | 1. 人工智能系统部署与运维 2. 人工智能训练师考证 3. 智能终端系统集成与测试 |

> 来源：《2026级人工智能技术应用专业人才培养方案.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。',1446,'KB_MAJOR_510209_S2');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_AI#0004','MAJOR_AI','4、核心岗位与职业能力','**专业核心岗位与职业能力分析（原文）**

| 岗位领域 | 典型工作任务 | 职业能力 | 对应课程 |
|---|---|---|---|
| 1. 人工智能数据处理与分析 | 1-1负责收集数据 | 1-1-1 能够对预处理后业务数据进行审核 1-1-2 能够结合人工智能技术要求，梳理业务数据采集规范 1-1-3 能够结合人工智能技术要求，梳理业务数据处理规范 | 1.Python程序设计 2.人工智能数据服务 |
| 1. 人工智能数据处理与分析 | 1-2处理数据方法优化 | 1-2-1能够对业务数据采集流程提出优化建议 1-2-2能够对业务数据处理流程提出优化建议 | 1.数据库原理及应用 2.人工智能数据服务 |
| 1. 人工智能数据处理与分析 | 1-3分析数据，挖掘数据，数据展示 | 1-3-1 数据抽取 1-3-2 数据清洗 1-3-3 数据展示 | 1.人工智能数据服务 2. 机器学习原理与实践 3. 计算机视觉技术应用 |
| 1. 人工智能数据处理与分析 | 1-4负责开发和实现机器学习算法 | 1-4-1对数据进行深度挖掘和建模 1-4-2 分析用户特征 1-4-3 数据的展示 | 1.人工智能数据服务 2. 机器学习原理与实践 |
| 2. 人工智能系统运维 | 2-1系统部署与配置 | 2-1-1能够搭建AI框架运行环境 2-1-2能够实现AI模型的容器化部署 2-1-3能够配置分布式训练环境 | 1. Linux操作系统应用 2. 计算机视觉技术应用 3. 机器学习原理与实践 4. 人工智能系统部署与运维 |
| 2. 人工智能系统运维 | 2-2系统监控与维护 | 2-2-1能够设计AI系统监控指标体系 2-2-2能够实施日志分析与故障预警 2-2-3能够处理模型服务异常 | 1.人工智能系统部署与运维 2. 机器学习原理与实践 |
| 2. 人工智能系统运维 | 2-3版本迭代管理 | 2-3-1 能够实现模型版本自动化发布 2-3-2 能够管理多版本模型并行服务 2-3-3 能够实施A/B测试策略 | 1.人工智能系统部署与运维 2.云平台构建与管理 |
| 3. 人工智能应用开发 | 3-1算法模型实现与调优 | 3-1-1能使用TensorFlow/PyTorch实现主流模型结构 3-1-2能针对业务场景调整模型超参数 3-1-3能设计模型评估方案并优化性能 | 1. 机器学习原理与实践 2. 计算机视觉技术应用 3. 智能体系统应用开发 4. 智能机器人应用技术 |
| 3. 人工智能应用开发 | 3-2智能系统部署与集成 | 3-2-1能将训练模型转换为生产环境可用格式 3-2-2能使用开发RESTful API接口集成AI功能 3-2-3能实现多模块服务协同 | 1. 人工智能系统部署与运维 2. 智能体系统应用开发 3.智能终端程序开发 4. 交互界面设计 |
| 3. 人工智能应用开发 | 3-3全流程开发管理 | 3-3-1能使用MLOps工具链管理开发生命周期 3-3-2能编写技术文档及自动化测试脚本 | 1. 人工智能系统部署与运维 2. 人工智能训练师考证 3. 智能终端系统集成与测试 |

> 来源：《2026级人工智能技术应用专业人才培养方案.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_AI#0005','MAJOR_AI','5','职业技能等级证书或职业资格证书','5','5、职业技能等级证书或职业资格证书',2,NULL,NULL,'**职业技能等级证书或职业资格证书（原文）**

| 序号 | 证书名称 | 颁证单位 | 等级 |
|---|---|---|---|
| 1 | 人工智能训练师 | 广州华南商贸职业学院 | 四级 |
| 2 | 计算机视觉应用开发 | 北京百度网络科技有限公司 | 中级 |
| 3 | 计算机程序设计员 | 广州华南商贸职业学院 | 四级 |
| 4 | 人工智能数据处理与分析 | 科大讯飞股份有限公司 | 中级 |
| 5 | 智能体开发工程师 | 中国工信部教育与考试中心 | 初级 |

> 来源：《2026级人工智能技术应用专业人才培养方案.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。',345,'KB_MAJOR_510209_S3');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_AI#0005','MAJOR_AI','5、职业技能等级证书或职业资格证书','**职业技能等级证书或职业资格证书（原文）**

| 序号 | 证书名称 | 颁证单位 | 等级 |
|---|---|---|---|
| 1 | 人工智能训练师 | 广州华南商贸职业学院 | 四级 |
| 2 | 计算机视觉应用开发 | 北京百度网络科技有限公司 | 中级 |
| 3 | 计算机程序设计员 | 广州华南商贸职业学院 | 四级 |
| 4 | 人工智能数据处理与分析 | 科大讯飞股份有限公司 | 中级 |
| 5 | 智能体开发工程师 | 中国工信部教育与考试中心 | 初级 |

> 来源：《2026级人工智能技术应用专业人才培养方案.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_AI#0006','MAJOR_AI','6','课程体系矩阵','6','6、课程体系矩阵',2,NULL,NULL,'**课程体系矩阵（原文）**

| 专业名称 平台及课程模块 | 专业名称 平台及课程模块 | 人工智能技术应用专业课程 |
|---|---|---|
| 通识课程平台 | 公共必修课程 | 思想道德与法治、毛泽东思想和中国特色社会主义理论体系概论、习近平新时代中国特色社会主义思想概论、四史（选学一门）、形势与政策（含廉洁修身）、体育（一至四）、大学生心理健康教育、中华优秀传统文化、劳动教育、军事理论、高职英语（一、二）、国家安全教育、人工智能导论、走在前列的广东实践、《新时代实践教育》 |
| 通识课程平台 | 公共选修课程 | 美育、节能减排、绿色环保、金融知识、社会责任、危机干预、健康导航、艺术赏析等课程 |
| 专业课程平台 | 专业群共享课程 | 编程基础、网络技术基础 |
| 专业课程平台 | 专业基础必修 课程 | AI法律法规案例分析、MySQL数据库应用、Linux操作系统应用 |
| 专业课程平台 | 专业核心课程 | 人工智能数据服务、机器学习原理与实践、计算机视觉技术应用、智能体系统应用开发、智能机器人应用技术、人工智能系统部署与运维 |
| 专业课程平台 | 专业延展课程 | 大模型应用开发、人工智能训练师考证 |
| 专业课程平台 | 专业拓展课程 | Python Web框架开发、交互界面设计、云平台构建与管理、大数据技术应用、智能产品营销与服务、产品原型设计与项目管理、智能终端程序开发、智能终端系统集成与测试 |
| 实践课程平台 | 专项实践课程 | 入学教育与专业概论、军事实践 |
| 实践课程平台 | 综合技能课程 | 人工智能数据服务综合实训、智能体构建与应用项目实训、人工智能系统部署与运维综合实训 |
| 实践课程平台 | 企业实践教学 课程 | 专业认知、认识实习、岗位实习 |
| 就业与育人体系平台 | 双创就业课程 | 创新创业通识课程、就业与职业规划、职场分享 |
| 就业与育人体系平台 | 十大育人体系 课程 | “三全育人、五育并举”十大育人体系课程 |

> 来源：《2026级人工智能技术应用专业人才培养方案.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。',964,'KB_MAJOR_510209_S4');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_AI#0006','MAJOR_AI','6、课程体系矩阵','**课程体系矩阵（原文）**

| 专业名称 平台及课程模块 | 专业名称 平台及课程模块 | 人工智能技术应用专业课程 |
|---|---|---|
| 通识课程平台 | 公共必修课程 | 思想道德与法治、毛泽东思想和中国特色社会主义理论体系概论、习近平新时代中国特色社会主义思想概论、四史（选学一门）、形势与政策（含廉洁修身）、体育（一至四）、大学生心理健康教育、中华优秀传统文化、劳动教育、军事理论、高职英语（一、二）、国家安全教育、人工智能导论、走在前列的广东实践、《新时代实践教育》 |
| 通识课程平台 | 公共选修课程 | 美育、节能减排、绿色环保、金融知识、社会责任、危机干预、健康导航、艺术赏析等课程 |
| 专业课程平台 | 专业群共享课程 | 编程基础、网络技术基础 |
| 专业课程平台 | 专业基础必修 课程 | AI法律法规案例分析、MySQL数据库应用、Linux操作系统应用 |
| 专业课程平台 | 专业核心课程 | 人工智能数据服务、机器学习原理与实践、计算机视觉技术应用、智能体系统应用开发、智能机器人应用技术、人工智能系统部署与运维 |
| 专业课程平台 | 专业延展课程 | 大模型应用开发、人工智能训练师考证 |
| 专业课程平台 | 专业拓展课程 | Python Web框架开发、交互界面设计、云平台构建与管理、大数据技术应用、智能产品营销与服务、产品原型设计与项目管理、智能终端程序开发、智能终端系统集成与测试 |
| 实践课程平台 | 专项实践课程 | 入学教育与专业概论、军事实践 |
| 实践课程平台 | 综合技能课程 | 人工智能数据服务综合实训、智能体构建与应用项目实训、人工智能系统部署与运维综合实训 |
| 实践课程平台 | 企业实践教学 课程 | 专业认知、认识实习、岗位实习 |
| 就业与育人体系平台 | 双创就业课程 | 创新创业通识课程、就业与职业规划、职场分享 |
| 就业与育人体系平台 | 十大育人体系 课程 | “三全育人、五育并举”十大育人体系课程 |

> 来源：《2026级人工智能技术应用专业人才培养方案.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_AI#0007','MAJOR_AI','7','教学进程表·课程明细','7','7、教学进程表·课程明细',2,NULL,NULL,'**教学进程表（原文）**：2026级人工智能技术应用专业人才培养方案（三年制）教学进程表

| 课程代码 | 课程名称 | 平台 | 课程模块 | 学分 | 总学时 | 理论 | 实践 | 1 | 2 | 3 | 4 | 5 | 6 | 考核方式 | 类型 | 备注 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 26GC060001 | 思想道德与法治 | 通识课程平台 | 公共必修课程 | 3 | 48 | 48 | 0 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060002 | 毛泽东思想和中国特色社会主义理论体系概论 | 通识课程平台 | 公共必修课程 | 2 | 28 | 28 | 0 |  |  |  |  |  |  | 考试 | B |  |
| 26GC060003 | 习近平新时代中国特色社会主义思想概论 | 通识课程平台 | 公共必修课程 | 3 | 44 | 44 | 0 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060004 | 形势与政策 | 通识课程平台 | 公共必修课程 | 1 | 48 | 24 | 24 |  |  |  |  |  |  | 考查 | B | ★1 |
| 26GC060005 | 四史（选学1门课程） | 通识课程平台 | 公共必修课程 | 1 | 16 | 10 | 6 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030001 | 体育与健康一 | 通识课程平台 | 公共必修课程 | 1.5 | 26 | 4 | 22 |  |  |  |  |  |  | 考查 | B | ★2 |
| 26GC030002 | 体育与健康二 | 通识课程平台 | 公共必修课程 | 2 | 32 | 4 | 28 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030003 | 体育与健康三 | 通识课程平台 | 公共必修课程 | 1.5 | 26 | 4 | 22 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030004 | 体育与健康四 | 通识课程平台 | 公共必修课程 | 1.5 | 24 | 4 | 20 |  |  |  |  |  |  | 考查 | B |  |
| 26GC000001 | 大学生心理健康教育 | 通识课程平台 | 公共必修课程 | 2 | 32 | 12 | 20 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030005 | 中华优秀传统文化 | 通识课程平台 | 公共必修课程 | 1.5 | 24 | 20 | 4 |  |  |  |  |  |  | 考查 | B | ★3 |
| 26GC030006 | 劳动教育 | 通识课程平台 | 公共必修课程 | 1 | 20 | 4 | 16 |  |  |  |  |  |  | 考查 | B | ★4 |
| 26GC000002 | 军事理论 | 通识课程平台 | 公共必修课程 | 2 | 36 | 16 | 20 |  |  |  |  |  |  | 考查 | B | ★5 |
| 26GC060006 | 国家安全教育 | 通识课程平台 | 公共必修课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030007 | 高职英语一 | 通识课程平台 | 公共必修课程 | 3 | 52 | 36 | 16 |  |  |  |  |  |  | 考试 | B |  |
| 26GC030008 | 高职英语二 | 通识课程平台 | 公共必修课程 | 4 | 60 | 44 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GC010001 | 人工智能导论 | 通识课程平台 | 公共必修课程 | 3 | 48 | 10 | 38 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060007 | 走在前列的广东实践 | 通识课程平台 | 公共必修课程 | 1 | 16 | 12 | 4 |  |  |  |  |  |  |  |  |  |
| 26GC060008 | 新时代实践教育 | 通识课程平台 | 公共必修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GE000001 | 公共选修1 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B | 美育、节能减排、绿色环保、金融知识、社会责任、危机干预、健康导航、艺术赏析等课程 |
| 26GE000002 | 公共选修2 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GE000003 | 公共选修3 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GE000004 | 公共选修4 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26SM010901 | 编程基础 | 专业课程平台 | 专业群共享课程 | 5 | 78 | 32 | 46 |  |  |  |  |  |  | 考试 | B |  |
| 26SM010902 | 网络技术基础 | 专业课程平台 | 专业群共享课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26SM010903 | AI法律法规案例分析 | 专业课程平台 | 专业基础必修课程 | 1.5 | 26 | 26 | 0 |  |  |  |  |  |  | 考试 | A | 人文社科课程 |
| 26SM010904 | MySQL数据库应用 | 专业课程平台 | 专业基础必修课程 | 3 | 52 | 26 | 26 |  |  |  |  |  |  | 考查 | B |  |
| 26SM010905 | Linux操作系统应用 | 专业课程平台 | 专业基础必修课程 | 4 | 64 | 16 | 48 |  |  |  |  |  |  | 考试 | B |  |
| 26SI010901 | 人工智能数据服务 | 专业课程平台 | 专业核心课程 | 6 | 96 | 48 | 48 |  |  |  |  |  |  | 考试 | B |  |
| 26SI010902 | 机器学习原理与实践 | 专业课程平台 | 专业核心课程 | 8 | 128 | 48 | 80 |  |  |  |  |  |  | 考试 | B | 技能竞赛 |
| 26SI010903 | 计算机视觉技术应用 | 专业课程平台 | 专业核心课程 | 6 | 96 | 64 | 32 |  |  |  |  |  |  | 考查 | B | 技能竞赛 |
| 26SI010904 | 智能体系统应用开发 | 专业课程平台 | 专业核心课程 | 8 | 128 | 64 | 64 |  |  |  |  |  |  | 考试 | B | 技能竞赛 |
| 26SI010905 | 智能机器人应用技术 | 专业课程平台 | 专业核心课程 | 6 | 96 | 64 | 32 |  |  |  |  |  |  | 考查 | B | 技能竞赛 |
| 26SI010906 | 人工智能系统部署与运维 | 专业课程平台 | 专业核心课程 | 6 | 96 | 48 | 48 |  |  |  |  |  |  | 考试 | B |  |
| 26ST010901 | 大模型应用开发 | 专业课程平台 | 专业延展课程 | 4 | 64 | 32 | 32 |  |  |  |  |  |  | 考查 | B |  |
| 26ST010902 | 人工智能训练师考证 | 专业课程平台 | 专业延展课程 | 2 | 32 | 32 | 0 |  |  |  |  |  |  | 考试 | B | 考证 |
| 26SE010901 | Python Web框架开发 | 专业课程平台 | 专业拓展课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26SE010902 | 云平台构建与管理 | 专业课程平台 | 专业拓展课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26SE010903 | 智能产品营销与服务 | 专业课程平台 | 专业拓展课程 | 2.5 | 40 | 20 | 20 |  |  |  |  |  |  | 考查 | B |  |
| 26SE010904 | 智能终端程序开发 | 专业课程平台 | 专业拓展课程 | 2.5 | 40 | 20 | 20 |  |  |  |  |  |  | 考查 | B |  |
| 26PC000001 | 入学教育与专业概论 | 实践课程平台 | 专项实践课程 | 0.5 | 8 | 8 | 0 |  |  |  |  |  |  | 其他 | C |  |
| 26PC000002 | 军事实践 | 实践课程平台 | 专项实践课程 | 2 | 112 | 0 | 112 |  |  |  |  |  |  | 其他 | C |  |
| 26PW010901 | 人工智能数据服务综合实训 | 实践课程平台 | 综合技能课程 | 2 | 40 |  | 40 |  |  |  |  |  |  | 考查 | C | 专周实训1 |
| 26PW010902 | 智能体构建与应用项目实训 | 实践课程平台 | 综合技能课程 | 2 | 40 |  | 40 |  |  |  |  |  |  | 考查 | C | 专周实训2 |
| 26PW010903 | 人工智能系统部署与运维综合实训 | 实践课程平台 | 综合技能课程 | 2 | 40 |  | 40 |  |  |  |  |  |  | 考查 | C | 专周实训3 |
| 26PB000001 | 专业认知 | 实践课程平台 | 企业实践教学 | 0.5 | 8 |  | 8 |  |  |  |  |  |  | 考查 | C | 在1门核心课程中安排课时 |
| 26PB000002 | 认识实习 | 实践课程平台 | 企业实践教学 | 1 | 16 |  | 16 |  |  |  |  |  |  | 考查 | C | 在2门核心课程中安排课时 |
| 26PB000003 | 岗位实习 | 实践课程平台 | 企业实践教学 | 26 | 360 | 0 | 360 |  |  |  |  |  |  | 考查 | C |  |
| 26EC000001 | 创新创业通识课程 | 就业与育人体系平台 | 双创就业 课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 考查 | B |  |
| 26EC000002 | 就业与职业规划 | 就业与育人体系平台 | 双创就业 课程 | 1 | 20 | 4 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26EC000003 | 职场分享 | 就业与育人体系平台 | 双创就业 课程 | 0.5 | 8 |  | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000001 | 文化育人 | 就业与育人体系平台 | 十大育人体系课程 | 1.5 | 24 | 16 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000002 | 管理育人 | 就业与育人体系平台 | 十大育人体系课程 | 2.5 | 40 | 8 | 32 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000003 | 服务育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000004 | 网络育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000005 | 科研育人 | 就业与育人体系平台 | 十大育人体系课程 | 1.5 | 24 | 8 | 16 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000006 | 课程育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000007 | 心理育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000008 | 实践育人 | 就业与育人体系平台 | 十大育人体系课程 | 2.5 | 40 | 24 | 16 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000009 | 资助育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000010 | 组织育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |

> 来源：《2026级人工智能技术应用专业人才培养方案.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。',6088,'KB_MAJOR_510209_S5');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_AI#0007','MAJOR_AI','7、教学进程表·课程明细','**教学进程表（原文）**：2026级人工智能技术应用专业人才培养方案（三年制）教学进程表

| 课程代码 | 课程名称 | 平台 | 课程模块 | 学分 | 总学时 | 理论 | 实践 | 1 | 2 | 3 | 4 | 5 | 6 | 考核方式 | 类型 | 备注 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 26GC060001 | 思想道德与法治 | 通识课程平台 | 公共必修课程 | 3 | 48 | 48 | 0 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060002 | 毛泽东思想和中国特色社会主义理论体系概论 | 通识课程平台 | 公共必修课程 | 2 | 28 | 28 | 0 |  |  |  |  |  |  | 考试 | B |  |
| 26GC060003 | 习近平新时代中国特色社会主义思想概论 | 通识课程平台 | 公共必修课程 | 3 | 44 | 44 | 0 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060004 | 形势与政策 | 通识课程平台 | 公共必修课程 | 1 | 48 | 24 | 24 |  |  |  |  |  |  | 考查 | B | ★1 |
| 26GC060005 | 四史（选学1门课程） | 通识课程平台 | 公共必修课程 | 1 | 16 | 10 | 6 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030001 | 体育与健康一 | 通识课程平台 | 公共必修课程 | 1.5 | 26 | 4 | 22 |  |  |  |  |  |  | 考查 | B | ★2 |
| 26GC030002 | 体育与健康二 | 通识课程平台 | 公共必修课程 | 2 | 32 | 4 | 28 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030003 | 体育与健康三 | 通识课程平台 | 公共必修课程 | 1.5 | 26 | 4 | 22 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030004 | 体育与健康四 | 通识课程平台 | 公共必修课程 | 1.5 | 24 | 4 | 20 |  |  |  |  |  |  | 考查 | B |  |
| 26GC000001 | 大学生心理健康教育 | 通识课程平台 | 公共必修课程 | 2 | 32 | 12 | 20 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030005 | 中华优秀传统文化 | 通识课程平台 | 公共必修课程 | 1.5 | 24 | 20 | 4 |  |  |  |  |  |  | 考查 | B | ★3 |
| 26GC030006 | 劳动教育 | 通识课程平台 | 公共必修课程 | 1 | 20 | 4 | 16 |  |  |  |  |  |  | 考查 | B | ★4 |
| 26GC000002 | 军事理论 | 通识课程平台 | 公共必修课程 | 2 | 36 | 16 | 20 |  |  |  |  |  |  | 考查 | B | ★5 |
| 26GC060006 | 国家安全教育 | 通识课程平台 | 公共必修课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030007 | 高职英语一 | 通识课程平台 | 公共必修课程 | 3 | 52 | 36 | 16 |  |  |  |  |  |  | 考试 | B |  |
| 26GC030008 | 高职英语二 | 通识课程平台 | 公共必修课程 | 4 | 60 | 44 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GC010001 | 人工智能导论 | 通识课程平台 | 公共必修课程 | 3 | 48 | 10 | 38 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060007 | 走在前列的广东实践 | 通识课程平台 | 公共必修课程 | 1 | 16 | 12 | 4 |  |  |  |  |  |  |  |  |  |
| 26GC060008 | 新时代实践教育 | 通识课程平台 | 公共必修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GE000001 | 公共选修1 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B | 美育、节能减排、绿色环保、金融知识、社会责任、危机干预、健康导航、艺术赏析等课程 |
| 26GE000002 | 公共选修2 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GE000003 | 公共选修3 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GE000004 | 公共选修4 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26SM010901 | 编程基础 | 专业课程平台 | 专业群共享课程 | 5 | 78 | 32 | 46 |  |  |  |  |  |  | 考试 | B |  |
| 26SM010902 | 网络技术基础 | 专业课程平台 | 专业群共享课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26SM010903 | AI法律法规案例分析 | 专业课程平台 | 专业基础必修课程 | 1.5 | 26 | 26 | 0 |  |  |  |  |  |  | 考试 | A | 人文社科课程 |
| 26SM010904 | MySQL数据库应用 | 专业课程平台 | 专业基础必修课程 | 3 | 52 | 26 | 26 |  |  |  |  |  |  | 考查 | B |  |
| 26SM010905 | Linux操作系统应用 | 专业课程平台 | 专业基础必修课程 | 4 | 64 | 16 | 48 |  |  |  |  |  |  | 考试 | B |  |
| 26SI010901 | 人工智能数据服务 | 专业课程平台 | 专业核心课程 | 6 | 96 | 48 | 48 |  |  |  |  |  |  | 考试 | B |  |
| 26SI010902 | 机器学习原理与实践 | 专业课程平台 | 专业核心课程 | 8 | 128 | 48 | 80 |  |  |  |  |  |  | 考试 | B | 技能竞赛 |
| 26SI010903 | 计算机视觉技术应用 | 专业课程平台 | 专业核心课程 | 6 | 96 | 64 | 32 |  |  |  |  |  |  | 考查 | B | 技能竞赛 |
| 26SI010904 | 智能体系统应用开发 | 专业课程平台 | 专业核心课程 | 8 | 128 | 64 | 64 |  |  |  |  |  |  | 考试 | B | 技能竞赛 |
| 26SI010905 | 智能机器人应用技术 | 专业课程平台 | 专业核心课程 | 6 | 96 | 64 | 32 |  |  |  |  |  |  | 考查 | B | 技能竞赛 |
| 26SI010906 | 人工智能系统部署与运维 | 专业课程平台 | 专业核心课程 | 6 | 96 | 48 | 48 |  |  |  |  |  |  | 考试 | B |  |
| 26ST010901 | 大模型应用开发 | 专业课程平台 | 专业延展课程 | 4 | 64 | 32 | 32 |  |  |  |  |  |  | 考查 | B |  |
| 26ST010902 | 人工智能训练师考证 | 专业课程平台 | 专业延展课程 | 2 | 32 | 32 | 0 |  |  |  |  |  |  | 考试 | B | 考证 |
| 26SE010901 | Python Web框架开发 | 专业课程平台 | 专业拓展课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26SE010902 | 云平台构建与管理 | 专业课程平台 | 专业拓展课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26SE010903 | 智能产品营销与服务 | 专业课程平台 | 专业拓展课程 | 2.5 | 40 | 20 | 20 |  |  |  |  |  |  | 考查 | B |  |
| 26SE010904 | 智能终端程序开发 | 专业课程平台 | 专业拓展课程 | 2.5 | 40 | 20 | 20 |  |  |  |  |  |  | 考查 | B |  |
| 26PC000001 | 入学教育与专业概论 | 实践课程平台 | 专项实践课程 | 0.5 | 8 | 8 | 0 |  |  |  |  |  |  | 其他 | C |  |
| 26PC000002 | 军事实践 | 实践课程平台 | 专项实践课程 | 2 | 112 | 0 | 112 |  |  |  |  |  |  | 其他 | C |  |
| 26PW010901 | 人工智能数据服务综合实训 | 实践课程平台 | 综合技能课程 | 2 | 40 |  | 40 |  |  |  |  |  |  | 考查 | C | 专周实训1 |
| 26PW010902 | 智能体构建与应用项目实训 | 实践课程平台 | 综合技能课程 | 2 | 40 |  | 40 |  |  |  |  |  |  | 考查 | C | 专周实训2 |
| 26PW010903 | 人工智能系统部署与运维综合实训 | 实践课程平台 | 综合技能课程 | 2 | 40 |  | 40 |  |  |  |  |  |  | 考查 | C | 专周实训3 |
| 26PB000001 | 专业认知 | 实践课程平台 | 企业实践教学 | 0.5 | 8 |  | 8 |  |  |  |  |  |  | 考查 | C | 在1门核心课程中安排课时 |
| 26PB000002 | 认识实习 | 实践课程平台 | 企业实践教学 | 1 | 16 |  | 16 |  |  |  |  |  |  | 考查 | C | 在2门核心课程中安排课时 |
| 26PB000003 | 岗位实习 | 实践课程平台 | 企业实践教学 | 26 | 360 | 0 | 360 |  |  |  |  |  |  | 考查 | C |  |
| 26EC000001 | 创新创业通识课程 | 就业与育人体系平台 | 双创就业 课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 考查 | B |  |
| 26EC000002 | 就业与职业规划 | 就业与育人体系平台 | 双创就业 课程 | 1 | 20 | 4 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26EC000003 | 职场分享 | 就业与育人体系平台 | 双创就业 课程 | 0.5 | 8 |  | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000001 | 文化育人 | 就业与育人体系平台 | 十大育人体系课程 | 1.5 | 24 | 16 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000002 | 管理育人 | 就业与育人体系平台 | 十大育人体系课程 | 2.5 | 40 | 8 | 32 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000003 | 服务育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000004 | 网络育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000005 | 科研育人 | 就业与育人体系平台 | 十大育人体系课程 | 1.5 | 24 | 8 | 16 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000006 | 课程育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000007 | 心理育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000008 | 实践育人 | 就业与育人体系平台 | 十大育人体系课程 | 2.5 | 40 | 24 | 16 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000009 | 资助育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000010 | 组织育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |

> 来源：《2026级人工智能技术应用专业人才培养方案.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_AI#0008','MAJOR_AI','8','学期周数与小计','8','8、学期周数与小计',2,NULL,NULL,'**各学期周数与小计（原文，I5:N5 及小计行）**

| 项目 | 第1学期 | 第2学期 | 第3学期 | 第4学期 | 第5学期 | 第6学期 |
|---|---|---|---|---|---|---|
| 原文周数标注 |  |  |  |  |  |  |
| 小计·公共必修课程｜学分 37｜学时 628 |  |  |  |  |  |  |
| 小计·公共选修课程｜学分 8｜学时 128 |  |  |  |  |  |  |
| 小计·专业群共享课程｜学分 7｜学时 110 |  |  |  |  |  |  |
| 小计·专业基础必修课程｜学分 8.5｜学时 142 |  |  |  |  |  |  |
| 小计·专业核心课程｜学分 40｜学时 640 |  |  |  |  |  |  |
| 小计·专业延展课程｜学分 6｜学时 96 |  |  |  |  |  |  |
| 小计·专业拓展课程｜学分 9｜学时 144 |  |  |  |  |  |  |
| 小计·专项实践课程｜学分 2.5｜学时 120 |  |  |  |  |  |  |
| 小计·综合技能课程｜学分 6｜学时 120 |  |  |  |  |  |  |
| 小计·企业实践教学｜学分 26｜学时 360 |  |  |  |  |  |  |
| 小计·双创就业 课程｜学分 2.5｜学时 44 |  |  |  |  |  |  |
| 小计·十大育人体系课程｜学分 14｜学时 224 |  |  |  |  |  |  |

> 来源：《2026级人工智能技术应用专业人才培养方案.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。',773,'KB_MAJOR_510209_S5');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_AI#0008','MAJOR_AI','8、学期周数与小计','**各学期周数与小计（原文，I5:N5 及小计行）**

| 项目 | 第1学期 | 第2学期 | 第3学期 | 第4学期 | 第5学期 | 第6学期 |
|---|---|---|---|---|---|---|
| 原文周数标注 |  |  |  |  |  |  |
| 小计·公共必修课程｜学分 37｜学时 628 |  |  |  |  |  |  |
| 小计·公共选修课程｜学分 8｜学时 128 |  |  |  |  |  |  |
| 小计·专业群共享课程｜学分 7｜学时 110 |  |  |  |  |  |  |
| 小计·专业基础必修课程｜学分 8.5｜学时 142 |  |  |  |  |  |  |
| 小计·专业核心课程｜学分 40｜学时 640 |  |  |  |  |  |  |
| 小计·专业延展课程｜学分 6｜学时 96 |  |  |  |  |  |  |
| 小计·专业拓展课程｜学分 9｜学时 144 |  |  |  |  |  |  |
| 小计·专项实践课程｜学分 2.5｜学时 120 |  |  |  |  |  |  |
| 小计·综合技能课程｜学分 6｜学时 120 |  |  |  |  |  |  |
| 小计·企业实践教学｜学分 26｜学时 360 |  |  |  |  |  |  |
| 小计·双创就业 课程｜学分 2.5｜学时 44 |  |  |  |  |  |  |
| 小计·十大育人体系课程｜学分 14｜学时 224 |  |  |  |  |  |  |

> 来源：《2026级人工智能技术应用专业人才培养方案.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_AI#0009','MAJOR_AI','9','就业 / 专插本 / 考编 三路径覆盖','9','9、就业 / 专插本 / 考编 三路径覆盖',2,NULL,NULL,'| 路径 | 覆盖度 | 依据（原文片段 / 检索结果） |
|---|---|---|
| 就业 | 充分覆盖 | 《2026级人工智能技术应用专业人才培养方案.docx》表1 职业面向 + 岗位能力晋升表 + 核心岗位能力表 + 证书表；《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》课程与学期安排 |
| 专插本 / 专升本 | 部分覆盖 | 部分覆盖：原文仅提及「力和职业能力与素质。考核标准应与本专业学生上岗条件相结合，与相对应的职业资格证书、专本衔接、专插本、自考相沟通等相对接。」；报名条件 / 考试科目 / 名额 / 日期 / 对接院校未提供。 |
| 考编 | 未覆盖 | 本次两册原文未检索到公务员 / 事业单位编制 / 考编相关表述。 |

**引用口径**：涉及日期、报名条件、名额、政策条款时，须注明《2026级人工智能技术应用专业人才培养方案.docx》与制定日期 2026年5月30日；政策类回答固定结尾：以上信息来自《2026级人工智能技术应用专业人才培养方案.docx》，生效日期〔2026年5月30日（制定日期，文件未标注生效日期）〕，请以官方最新通知为准。

> 来源：《2026级人工智能技术应用专业人才培养方案.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。',607,'KB_MAJOR_510209_S6');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_AI#0009','MAJOR_AI','9、就业 / 专插本 / 考编 三路径覆盖','| 路径 | 覆盖度 | 依据（原文片段 / 检索结果） |
|---|---|---|
| 就业 | 充分覆盖 | 《2026级人工智能技术应用专业人才培养方案.docx》表1 职业面向 + 岗位能力晋升表 + 核心岗位能力表 + 证书表；《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》课程与学期安排 |
| 专插本 / 专升本 | 部分覆盖 | 部分覆盖：原文仅提及「力和职业能力与素质。考核标准应与本专业学生上岗条件相结合，与相对应的职业资格证书、专本衔接、专插本、自考相沟通等相对接。」；报名条件 / 考试科目 / 名额 / 日期 / 对接院校未提供。 |
| 考编 | 未覆盖 | 本次两册原文未检索到公务员 / 事业单位编制 / 考编相关表述。 |

**引用口径**：涉及日期、报名条件、名额、政策条款时，须注明《2026级人工智能技术应用专业人才培养方案.docx》与制定日期 2026年5月30日；政策类回答固定结尾：以上信息来自《2026级人工智能技术应用专业人才培养方案.docx》，生效日期〔2026年5月30日（制定日期，文件未标注生效日期）〕，请以官方最新通知为准。

> 来源：《2026级人工智能技术应用专业人才培养方案.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_AI#0010','MAJOR_AI','10','来源登记与生效口径','10','10、来源登记与生效口径',2,NULL,NULL,'| 项 | 内容 |
|---|---|
| 知识库分册 | AI_人工智能技术应用.md |
| 来源包 | 2026级信息学院人才培养方案-人工智能.zip |
| 源文件 A（培养方案） | 2026级人工智能技术应用专业人才培养方案.docx |
| 源文件 B（教学进程表） | 2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm |
| 制定日期（文件内标注） | 2026年5月30日 |
| 生效日期 | 文件未标注；按制定日期口径记录 |
| 生效说明 | 2026 级适用；文件未标注生效日期（制定日期 2026年5月30日） |
| 清洗日期 | 2026-11-16 |
| doc_id | MAJOR_AI |
| kb_variable | KB_MAJOR_510209 |

> 来源：《2026级人工智能技术应用专业人才培养方案.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。',459,'KB_MAJOR_510209_S6');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_AI#0010','MAJOR_AI','10、来源登记与生效口径','| 项 | 内容 |
|---|---|
| 知识库分册 | AI_人工智能技术应用.md |
| 来源包 | 2026级信息学院人才培养方案-人工智能.zip |
| 源文件 A（培养方案） | 2026级人工智能技术应用专业人才培养方案.docx |
| 源文件 B（教学进程表） | 2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm |
| 制定日期（文件内标注） | 2026年5月30日 |
| 生效日期 | 文件未标注；按制定日期口径记录 |
| 生效说明 | 2026 级适用；文件未标注生效日期（制定日期 2026年5月30日） |
| 清洗日期 | 2026-11-16 |
| doc_id | MAJOR_AI |
| kb_variable | KB_MAJOR_510209 |

> 来源：《2026级人工智能技术应用专业人才培养方案.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO idx_entry (entry_id,system,doc_id,file_name,section,title,category,topic,scope,source_level,source,effective_from,verified_at,tags,related,kb_variable,group_code,table_hint,canvas_node,entry_version) VALUES ('major-ai-2026','profession','MAJOR_AI','AI_人工智能技术应用.md','（整册）','人工智能技术应用（2026级）培养方案与教学进程表','专业','专业培养','本校信息学院','官方','2026级人工智能技术应用专业人才培养方案.docx + 2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm','2026年5月30日（制定日期）','2026-11-16','["专业", "人工智能技术应用", "510209", "培养方案", "教学进程表"]','["2026级人工智能技术应用专业人才培养方案.docx", "2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm"]','KB_MAJOR_510209','B-学院','maj_major,maj_course,maj_semester_course,maj_certificate,maj_career_orientation,maj_path_coverage','FLOW-24-F','v1.3');
INSERT OR REPLACE INTO gov_variable (var_name,layer_code,var_level,doc_id,target,usage_note) VALUES ('KB_MAJOR_510209','MAJOR','专业子变量','MAJOR_AI','《AI_人工智能技术应用》','人工智能技术应用（信息学院，专业代码 510209）；制定日期 2026年5月30日');
INSERT OR REPLACE INTO gov_variable (var_name,layer_code,var_level,doc_id,target,usage_note) VALUES ('KB_MAJOR_510209_S1','MAJOR','专业章节子变量','MAJOR_AI','AI 册 · 专业概况','人工智能技术应用 · 专业概况；来源《2026级人工智能技术应用专业人才培养方案.docx》+《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO gov_variable (var_name,layer_code,var_level,doc_id,target,usage_note) VALUES ('KB_MAJOR_510209_S2','MAJOR','专业章节子变量','MAJOR_AI','AI 册 · 职业面向与岗位能力','人工智能技术应用 · 职业面向与岗位能力；来源《2026级人工智能技术应用专业人才培养方案.docx》+《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO gov_variable (var_name,layer_code,var_level,doc_id,target,usage_note) VALUES ('KB_MAJOR_510209_S3','MAJOR','专业章节子变量','MAJOR_AI','AI 册 · 证书','人工智能技术应用 · 证书；来源《2026级人工智能技术应用专业人才培养方案.docx》+《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO gov_variable (var_name,layer_code,var_level,doc_id,target,usage_note) VALUES ('KB_MAJOR_510209_S4','MAJOR','专业章节子变量','MAJOR_AI','AI 册 · 课程体系','人工智能技术应用 · 课程体系；来源《2026级人工智能技术应用专业人才培养方案.docx》+《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO gov_variable (var_name,layer_code,var_level,doc_id,target,usage_note) VALUES ('KB_MAJOR_510209_S5','MAJOR','专业章节子变量','MAJOR_AI','AI 册 · 学期进程','人工智能技术应用 · 学期进程；来源《2026级人工智能技术应用专业人才培养方案.docx》+《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO gov_variable (var_name,layer_code,var_level,doc_id,target,usage_note) VALUES ('KB_MAJOR_510209_S6','MAJOR','专业章节子变量','MAJOR_AI','AI 册 · 三路径覆盖','人工智能技术应用 · 三路径覆盖；来源《2026级人工智能技术应用专业人才培养方案.docx》+《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO gov_doc (doc_id,doc_name,layer_code,file_name,kb_variable,doc_version,compiled_date,effective_note,char_len,section_cnt,note) VALUES ('MAJOR_AI_INNOV','路书 · 人工智能技术应用（创新班）专业知识库','MAJOR','2026级人工智能技术应用专业人才培养方案（创新班）.docx + 2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm','KB_MAJOR_510209','清洗整合版 v1.3','2026-11-16','2026 级适用；文件未标注生效日期（制定日期 2026年5月30日）',14001,10,'源A 培养方案 + 源B 教学进程表；来源包：2026级信息学院人才培养方案-人工智能.zip；制定人 王明龙；审核人 王珂');
INSERT OR REPLACE INTO gov_source (src_id,doc_id,src_type,src_name,src_url,published_at,stat_period,note) VALUES ('SRC-V13-AII-A','MAJOR_AI_INNOV','官方','2026级人工智能技术应用专业人才培养方案（创新班）.docx',NULL,'2026年5月30日','2026 级','来源包：2026级信息学院人才培养方案-人工智能.zip');
INSERT OR REPLACE INTO gov_source (src_id,doc_id,src_type,src_name,src_url,published_at,stat_period,note) VALUES ('SRC-V13-AII-B','MAJOR_AI_INNOV','官方','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm',NULL,'2026年5月30日','2026 级','来源包：2026级信息学院人才培养方案-人工智能.zip');
INSERT OR REPLACE INTO maj_major (major_id,name,major_code,kb_variable,category_code,category_name,sub_category,group_name,duration,entry_req,college_name,grad_credit,grad_hours,cert_req,practice_ratio,effective_note,compiled_by,compiled_date,doc_id) VALUES ('AII','人工智能技术应用（创新班）','510209','KB_MAJOR_510209','51','电子与信息大类','计算机类（5102）',NULL,'三年','普通高中毕业生、中等职业学校毕业生或同等学历者。','信息学院',168.5,2788.0,'原则上须在本校就读期间获得至少1个职业技能等级证书或职业资格证书',NULL,'2026 级适用；文件未标注生效日期（制定日期 2026年5月30日）','王明龙','2026年5月30日','MAJOR_AI_INNOV');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('AII','专业名称','人工智能技术应用','2026级人工智能技术应用专业人才培养方案（创新班）.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('AII','专业代码','510209','2026级人工智能技术应用专业人才培养方案（创新班）.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('AII','所属大类','电子与信息大类（51）','2026级人工智能技术应用专业人才培养方案（创新班）.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('AII','所属专业类','计算机类（5102）','2026级人工智能技术应用专业人才培养方案（创新班）.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('AII','专业群','原文未标注','2026级人工智能技术应用专业人才培养方案（创新班）.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('AII','类型','创新班','2026级人工智能技术应用专业人才培养方案（创新班）.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('AII','学制','三年','2026级人工智能技术应用专业人才培养方案（创新班）.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('AII','入学要求','普通高中毕业生、中等职业学校毕业生或同等学历者。','2026级人工智能技术应用专业人才培养方案（创新班）.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('AII','所属学院','信息学院','2026级人工智能技术应用专业人才培养方案（创新班）.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('AII','制定人','王明龙','2026级人工智能技术应用专业人才培养方案（创新班）.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('AII','审核人','王珂','2026级人工智能技术应用专业人才培养方案（创新班）.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('AII','制定日期','2026年5月30日','2026级人工智能技术应用专业人才培养方案（创新班）.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('AII','毕业学分 / 学时','不低于168.5学分，2788学时；参加6个月岗位实习，且考核合格。','2026级人工智能技术应用专业人才培养方案（创新班）.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('AII','证书要求','原则上须在本校就读期间获得至少1个职业技能等级证书或职业资格证书','2026级人工智能技术应用专业人才培养方案（创新班）.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('AII','来源文件','2026级人工智能技术应用专业人才培养方案（创新班）.docx + 2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm','2026级人工智能技术应用专业人才培养方案（创新班）.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('AII','生效说明','2026 级适用；文件未标注生效日期（制定日期 2026年5月30日）','2026级人工智能技术应用专业人才培养方案（创新班）.docx');
INSERT INTO maj_career_orientation (id,major_id,position_group,job_category,cert_hint) VALUES (NULL,'AII','人工智能数据处理与分析','人工智能工程技术人员(2-02-38-01）','人工智能数据 处理（科大讯飞）');
INSERT INTO maj_career_orientation (id,major_id,position_group,job_category,cert_hint) VALUES (NULL,'AII','人工智能系统运维','人工智能工程技术人员(2-02-38-01）','人工智能训练师（人社局）');
INSERT INTO maj_career_orientation (id,major_id,position_group,job_category,cert_hint) VALUES (NULL,'AII','人工智能产品开发','人工智能应用开发（4-04-05-05）','智能体开发工程师（中国工信部教育与考试中心/百度）计算机视觉应用开发（百度/科大讯飞）、计算机技术与软件专业技术资格');
INSERT INTO maj_position_ladder (id,major_id,seq,direction,entry_position,develop_position) VALUES (NULL,'AII','1','人工智能数据开发','数据标注工程师','高级数据标注专家');
INSERT INTO maj_position_ladder (id,major_id,seq,direction,entry_position,develop_position) VALUES (NULL,'AII','2','计算机视觉应用开发','计算机视觉开发工程师','计算机视觉项目经理');
INSERT INTO maj_position_ladder (id,major_id,seq,direction,entry_position,develop_position) VALUES (NULL,'AII','3','智能体应用开发','智能体开发工程师','智能体开发技术专家');
INSERT INTO maj_position_ladder (id,major_id,seq,direction,entry_position,develop_position) VALUES (NULL,'AII','4','智能机器人应用','机器人调试工程师','机器人系统集成工程师');
INSERT INTO maj_position_ladder (id,major_id,seq,direction,entry_position,develop_position) VALUES (NULL,'AII','5','人工智能产品运维','人工智能训练师','模型部署运维工程师');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'AII','1. 人工智能数据处理与分析','1-1-1 能够对预处理后业务数据进行审核 1-1-2 能够结合人工智能技术要求，梳理业务数据采集规范 1-1-3 能够结合人工智能技术要求，梳理业务数据处理规范');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'AII','1. 人工智能数据处理与分析','1-2-1能够对业务数据采集流程提出优化建议 1-2-2能够对业务数据处理流程提出优化建议');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'AII','1. 人工智能数据处理与分析','1-3-1 数据抽取 1-3-2 数据清洗 1-3-3 数据展示');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'AII','1. 人工智能数据处理与分析','1-4-1对数据进行深度挖掘和建模 1-4-2 分析用户特征 1-4-3 数据的展示');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'AII','2. 人工智能系统运维','2-1-1能够搭建AI框架运行环境 2-1-2能够实现AI模型的容器化部署 2-1-3能够配置分布式训练环境');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'AII','2. 人工智能系统运维','2-2-1能够设计AI系统监控指标体系 2-2-2能够实施日志分析与故障预警 2-2-3能够处理模型服务异常');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'AII','2. 人工智能系统运维','2-3-1 能够实现模型版本自动化发布 2-3-2 能够管理多版本模型并行服务 2-3-3 能够实施A/B测试策略');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'AII','3. 人工智能应用开发','3-1-1能使用TensorFlow/PyTorch实现主流模型结构 3-1-2能针对业务场景调整模型超参数 3-1-3能设计模型评估方案并优化性能');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'AII','3. 人工智能应用开发','3-2-1能将训练模型转换为生产环境可用格式 3-2-2能使用开发RESTful API接口集成AI功能 3-2-3能实现多模块服务协同');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'AII','3. 人工智能应用开发','3-3-1能使用MLOps工具链管理开发生命周期 3-3-2能编写技术文档及自动化测试脚本');
INSERT OR REPLACE INTO maj_certificate (cert_id,major_id,seq,cert_name,issuer,cert_level,note) VALUES ('AII-CERT01','AII','1','人工智能训练师','广州华南商贸职业学院','四级','来源：《2026级人工智能技术应用专业人才培养方案（创新班）.docx》表「职业技能等级证书或职业资格证书」；制定日期 2026年5月30日');
INSERT OR REPLACE INTO maj_certificate (cert_id,major_id,seq,cert_name,issuer,cert_level,note) VALUES ('AII-CERT02','AII','2','计算机视觉应用开发','北京百度网络科技有限公司','中级','来源：《2026级人工智能技术应用专业人才培养方案（创新班）.docx》表「职业技能等级证书或职业资格证书」；制定日期 2026年5月30日');
INSERT OR REPLACE INTO maj_certificate (cert_id,major_id,seq,cert_name,issuer,cert_level,note) VALUES ('AII-CERT03','AII','3','计算机程序设计员','广州华南商贸职业学院','四级','来源：《2026级人工智能技术应用专业人才培养方案（创新班）.docx》表「职业技能等级证书或职业资格证书」；制定日期 2026年5月30日');
INSERT OR REPLACE INTO maj_certificate (cert_id,major_id,seq,cert_name,issuer,cert_level,note) VALUES ('AII-CERT04','AII','4','人工智能数据处理与分析','科大讯飞股份有限公司','中级','来源：《2026级人工智能技术应用专业人才培养方案（创新班）.docx》表「职业技能等级证书或职业资格证书」；制定日期 2026年5月30日');
INSERT OR REPLACE INTO maj_certificate (cert_id,major_id,seq,cert_name,issuer,cert_level,note) VALUES ('AII-CERT05','AII','5','智能体开发工程师','中国工信部教育与考试中心','初级','来源：《2026级人工智能技术应用专业人才培养方案（创新班）.docx》表「职业技能等级证书或职业资格证书」；制定日期 2026年5月30日');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'AII','通识课程平台','公共必修课程','思想道德与法治、毛泽东思想和中国特色社会主义理论体系概论、习近平新时代中国特色社会主义思想概论、四史（选学一门）、形势与政策（含廉洁修身）、体育（一至四）、大学生心理健康教育、中华优秀传统文化、劳动教育、军事理论、高职英语（一、二）、国家安全教育、人工智能导论、走在前列的广东实践、');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'AII','通识课程平台','公共选修课程','美育、节能减排、绿色环保、金融知识、社会责任、危机干预、健康导航、艺术赏析等课程');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'AII','专业课程平台','专业群共享课程','编程基础、网络技术基础');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'AII','专业课程平台','专业基础必修 课程','AI法律法规案例分析、Linux操作系统应用、智能控制系统开发(python)');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'AII','专业课程平台','专业核心课程','工业数据采集与可视化、机器学习原理与实践、机器视觉系统应用、智能体系统应用开发、智能机器人应用技术、人工智能系统部署与运维');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'AII','专业课程平台','专业延展课程','MySQL数据库应用、人工智能训练师考证');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'AII','专业课程平台','专业拓展课程','Python Web框架开发、交互界面设计、云平台构建与管理、大数据技术应用、智能产品营销与服务、产品原型设计与项目管理、智能终端程序开发、智能终端系统集成与测试');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'AII','实践课程平台','专项实践课程','入学教育与专业概论、军事实践');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'AII','实践课程平台','综合技能课程','人工智能数据服务综合实训、机器视觉系统应用项目实训、人工智能综合项目实训');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'AII','实践课程平台','企业实践教学 课程','专业认知、认识实习、岗位实习');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'AII','就业与育人体系平台','双创就业课程','创新创业通识课程、就业与职业规划、职场分享');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'AII','就业与育人体系平台','十大育人体系 课程','“三全育人、五育并举”十大育人体系课程');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26GC060001','AII','26GC060001','思想道德与法治','通识课程平台 / 公共必修课程',3.0,48.0,48.0,0.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',1,'AII-26GC060001','思想道德与法治','公共必修课程','2/12W',3.0,48.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',2,'AII-26GC060001','思想道德与法治','公共必修课程','2/12W',3.0,48.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26GC060002','AII','26GC060002','毛泽东思想和中国特色社会主义理论体系概论','通识课程平台 / 公共必修课程',2.0,28.0,28.0,0.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',3,'AII-26GC060002','毛泽东思想和中国特色社会主义理论体系概论','公共必修课程','2/14W',2.0,28.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'AII','考试课','3','毛泽东思想和中国特色社会主义理论体系概论','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm / 26GC060002');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26GC060003','AII','26GC060003','习近平新时代中国特色社会主义思想概论','通识课程平台 / 公共必修课程',3.0,44.0,44.0,0.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',4,'AII-26GC060003','习近平新时代中国特色社会主义思想概论','公共必修课程','4/11W',3.0,44.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26GC060004','AII','26GC060004','形势与政策','通识课程平台 / 公共必修课程',1.0,48.0,24.0,24.0,'考查',0,0,'★1｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',1,'AII-26GC060004','形势与政策','公共必修课程','2/4W',1.0,48.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',2,'AII-26GC060004','形势与政策','公共必修课程','2/4W',1.0,48.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',3,'AII-26GC060004','形势与政策','公共必修课程','2/4W',1.0,48.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',4,'AII-26GC060004','形势与政策','公共必修课程','2/4W',1.0,48.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',5,'AII-26GC060004','形势与政策','公共必修课程','2/4W',1.0,48.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',6,'AII-26GC060004','形势与政策','公共必修课程','2/4W',1.0,48.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26GC060005','AII','26GC060005','四史（选学1门课程）','通识课程平台 / 公共必修课程',1.0,16.0,10.0,6.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',1,'AII-26GC060005','四史（选学1门课程）','公共必修课程','2/4W',1.0,16.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',2,'AII-26GC060005','四史（选学1门课程）','公共必修课程','2/4W',1.0,16.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26GC030001','AII','26GC030001','体育与健康一','通识课程平台 / 公共必修课程',1.5,26.0,4.0,22.0,'考查',0,0,'★2｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',1,'AII-26GC030001','体育与健康一','公共必修课程','2/13W',1.5,26.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26GC030002','AII','26GC030002','体育与健康二','通识课程平台 / 公共必修课程',2.0,32.0,4.0,28.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',2,'AII-26GC030002','体育与健康二','公共必修课程','2/16W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26GC030003','AII','26GC030003','体育与健康三','通识课程平台 / 公共必修课程',1.5,26.0,4.0,22.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',3,'AII-26GC030003','体育与健康三','公共必修课程','2/13W',1.5,26.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26GC030004','AII','26GC030004','体育与健康四','通识课程平台 / 公共必修课程',1.5,24.0,4.0,20.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',4,'AII-26GC030004','体育与健康四','公共必修课程','2/12W',1.5,24.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26GC000001','AII','26GC000001','大学生心理健康教育','通识课程平台 / 公共必修课程',2.0,32.0,12.0,20.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',1,'AII-26GC000001','大学生心理健康教育','公共必修课程','2/4W',2.0,32.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',2,'AII-26GC000001','大学生心理健康教育','公共必修课程','2/4W',2.0,32.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',3,'AII-26GC000001','大学生心理健康教育','公共必修课程','2/4W',2.0,32.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',4,'AII-26GC000001','大学生心理健康教育','公共必修课程','2/4W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26GC030005','AII','26GC030005','中华优秀传统文化','通识课程平台 / 公共必修课程',1.5,24.0,20.0,4.0,'考查',0,0,'★3｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',2,'AII-26GC030005','中华优秀传统文化','公共必修课程','2/12W',1.5,24.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26GC030006','AII','26GC030006','劳动教育','通识课程平台 / 公共必修课程',1.0,20.0,4.0,16.0,'考查',0,0,'★4｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',1,'AII-26GC030006','劳动教育','公共必修课程','2/2W',1.0,20.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',2,'AII-26GC030006','劳动教育','公共必修课程','2/8W',1.0,20.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26GC000002','AII','26GC000002','军事理论','通识课程平台 / 公共必修课程',2.0,36.0,16.0,20.0,'考查',0,0,'★5｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',1,'AII-26GC000002','军事理论','公共必修课程','4/9W',2.0,36.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26GC060006','AII','26GC060006','国家安全教育','通识课程平台 / 公共必修课程',1.0,16.0,8.0,8.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',1,'AII-26GC060006','国家安全教育','公共必修课程','8/T',1.0,16.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',2,'AII-26GC060006','国家安全教育','公共必修课程','8/T',1.0,16.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26GC030007','AII','26GC030007','高职英语一','通识课程平台 / 公共必修课程',3.0,52.0,36.0,16.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',1,'AII-26GC030007','高职英语一','公共必修课程','4/13W',3.0,52.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'AII','考试课','1','高职英语一','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm / 26GC030007');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26GC030008','AII','26GC030008','高职英语二','通识课程平台 / 公共必修课程',4.0,60.0,44.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',2,'AII-26GC030008','高职英语二','公共必修课程','4/15W',4.0,60.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26GC010001','AII','26GC010001','人工智能导论','通识课程平台 / 公共必修课程',3.0,48.0,10.0,38.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',1,'AII-26GC010001','人工智能导论','公共必修课程','4/12W',3.0,48.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26GC060007','AII','26GC060007','走在前列的广东实践','通识课程平台 / 公共必修课程',1.0,16.0,12.0,4.0,NULL,0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',4,'AII-26GC060007','走在前列的广东实践','公共必修课程','2/8W',1.0,16.0,NULL);
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26GC060008','AII','26GC060008','新时代实践教育','通识课程平台 / 公共必修课程',2.0,32.0,16.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',4,'AII-26GC060008','新时代实践教育','公共必修课程','2/16W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26GE000001','AII','26GE000001','公共选修1','通识课程平台 / 公共选修课程',2.0,32.0,16.0,16.0,'考查',0,0,'美育、节能减排、绿色环保、金融知识、社会责任、危机干预、健康导航、艺术赏析等课程｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',2,'AII-26GE000001','公共选修1','公共选修课程','2/16W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26GE000002','AII','26GE000002','公共选修2','通识课程平台 / 公共选修课程',2.0,32.0,16.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',3,'AII-26GE000002','公共选修2','公共选修课程','2/16W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26GE000003','AII','26GE000003','公共选修3','通识课程平台 / 公共选修课程',2.0,32.0,16.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',4,'AII-26GE000003','公共选修3','公共选修课程','2/16W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26GE000004','AII','26GE000004','公共选修4','通识课程平台 / 公共选修课程',2.0,32.0,16.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',5,'AII-26GE000004','公共选修4','公共选修课程','4/8W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26SM010901','AII','26SM010901','编程基础','专业课程平台 / 专业群共享课程',5.0,78.0,32.0,46.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',1,'AII-26SM010901','编程基础','专业群共享课程','6/13w',5.0,78.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'AII','考试课','1','编程基础','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm / 26SM010901');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26SM010902','AII','26SM010902','网络技术基础','专业课程平台 / 专业群共享课程',2.0,32.0,16.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',2,'AII-26SM010902','网络技术基础','专业群共享课程','2/16w',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26SM010903','AII','26SM010903','AI法律法规案例分析','专业课程平台 / 专业基础必修课程',1.5,26.0,26.0,0.0,'考试',1,0,'人文社科类课程｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',1,'AII-26SM010903','AI法律法规案例分析','专业基础必修课程','2/13w',1.5,26.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'AII','考试课','1','AI法律法规案例分析','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm / 26SM010903');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26SM011404','AII','26SM011404','Linux操作系统应用','专业课程平台 / 专业基础必修课程',3.0,52.0,26.0,26.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',1,'AII-26SM011404','Linux操作系统应用','专业基础必修课程','4/13w',3.0,52.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26SM011405','AII','26SM011405','智能控制系统开发（python）','专业课程平台 / 专业基础必修课程',4.0,64.0,32.0,32.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',2,'AII-26SM011405','智能控制系统开发（python）','专业基础必修课程','4/16w',4.0,64.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'AII','考试课','2','智能控制系统开发（python）','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm / 26SM011405');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26SI011401','AII','26SI011401','工业数据采集与可视化','专业课程平台 / 专业核心课程',6.0,96.0,48.0,48.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',2,'AII-26SI011401','工业数据采集与可视化','专业核心课程','6/16w',6.0,96.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'AII','考试课','2','工业数据采集与可视化','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm / 26SI011401');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26SI011402','AII','26SI011402','机器学习原理与实践','专业课程平台 / 专业核心课程',6.0,96.0,48.0,48.0,'考试',1,1,'技能竞赛｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',3,'AII-26SI011402','机器学习原理与实践','专业核心课程','6/16w',6.0,96.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'AII','技能竞赛','3','机器学习原理与实践','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm / 26SI011402');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26SI011403','AII','26SI011403','机器视觉系统应用','专业课程平台 / 专业核心课程',8.0,128.0,64.0,64.0,'考查',0,1,'技能竞赛｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',3,'AII-26SI011403','机器视觉系统应用','专业核心课程','8/16w',8.0,128.0,'考查');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'AII','技能竞赛','3','机器视觉系统应用','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm / 26SI011403');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26SI010904','AII','26SI010904','智能体系统应用开发','专业课程平台 / 专业核心课程',8.0,128.0,64.0,64.0,'考试',1,1,'技能竞赛｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',3,'AII-26SI010904','智能体系统应用开发','专业核心课程','8/16w',8.0,128.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'AII','技能竞赛','3','智能体系统应用开发','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm / 26SI010904');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26SI011405','AII','26SI011405','智能机器人应用技术','专业课程平台 / 专业核心课程',8.0,128.0,64.0,64.0,'考查',0,1,'技能竞赛｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',4,'AII-26SI011405','智能机器人应用技术','专业核心课程','8/16w',8.0,128.0,'考查');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'AII','技能竞赛','4','智能机器人应用技术','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm / 26SI011405');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26SI010906','AII','26SI010906','人工智能系统部署与运维','专业课程平台 / 专业核心课程',6.0,96.0,48.0,48.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',4,'AII-26SI010906','人工智能系统部署与运维','专业核心课程','6/16w',6.0,96.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'AII','考试课','4','人工智能系统部署与运维','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm / 26SI010906');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26ST011401','AII','26ST011401','MySQL数据库应用','专业课程平台 / 专业延展课程',4.0,64.0,32.0,32.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',2,'AII-26ST011401','MySQL数据库应用','专业延展课程','4/16w',4.0,64.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26ST010902','AII','26ST010902','人工智能训练师考证','专业课程平台 / 专业延展课程',2.0,32.0,32.0,0.0,'考试',1,0,'考证｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',4,'AII-26ST010902','人工智能训练师考证','专业延展课程','2/16w',2.0,32.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'AII','考证课','4','人工智能训练师考证','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm / 26ST010902');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26SE010901','AII','26SE010901','Python Web框架开发','专业课程平台 / 专业拓展课程',2.0,32.0,16.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',3,'AII-26SE010901','Python Web框架开发','专业拓展课程','2/16w',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26SE010902','AII','26SE010902','云平台构建与管理','专业课程平台 / 专业拓展课程',2.0,32.0,16.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',4,'AII-26SE010902','云平台构建与管理','专业拓展课程','2/16w',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26SE010903','AII','26SE010903','智能产品营销与服务','专业课程平台 / 专业拓展课程',2.5,40.0,20.0,20.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',5,'AII-26SE010903','智能产品营销与服务','专业拓展课程','4/10w',2.5,40.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26SE010904','AII','26SE010904','智能终端程序开发','专业课程平台 / 专业拓展课程',2.5,40.0,20.0,20.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',5,'AII-26SE010904','智能终端程序开发','专业拓展课程','4/10w',2.5,40.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26PC000001','AII','26PC000001','入学教育与专业概论','实践课程平台 / 专项实践课程',0.5,8.0,8.0,0.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',1,'AII-26PC000001','入学教育与专业概论','专项实践课程','2/T',0.5,8.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',2,'AII-26PC000001','入学教育与专业概论','专项实践课程','2/T',0.5,8.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',3,'AII-26PC000001','入学教育与专业概论','专项实践课程','2/T',0.5,8.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',4,'AII-26PC000001','入学教育与专业概论','专项实践课程','2/T',0.5,8.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26PC000002','AII','26PC000002','军事实践','实践课程平台 / 专项实践课程',2.0,112.0,0.0,112.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',1,'AII-26PC000002','军事实践','专项实践课程','3W',2.0,112.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26PW011401','AII','26PW011401','人工智能数据服务综合实训','实践课程平台 / 综合技能课程',2.0,40.0,NULL,40.0,'考查',0,0,'专周实训1｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',2,'AII-26PW011401','人工智能数据服务综合实训','综合技能课程','2W',2.0,40.0,'考查');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'AII','实习节点','2','人工智能数据服务综合实训','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm / 26PW011401');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26PW011402','AII','26PW011402','机器视觉系统应用项目实训','实践课程平台 / 综合技能课程',2.0,40.0,NULL,40.0,'考查',0,0,'专周实训2｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',3,'AII-26PW011402','机器视觉系统应用项目实训','综合技能课程','2W',2.0,40.0,'考查');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'AII','实习节点','3','机器视觉系统应用项目实训','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm / 26PW011402');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26PW011403','AII','26PW011403','人工智能综合项目实训','实践课程平台 / 综合技能课程',2.0,40.0,NULL,40.0,'考查',0,0,'专周实训3｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',4,'AII-26PW011403','人工智能综合项目实训','综合技能课程','2W',2.0,40.0,'考查');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'AII','实习节点','4','人工智能综合项目实训','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm / 26PW011403');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26PB000001','AII','26PB000001','专业认知','实践课程平台 / 企业实践教学',0.5,8.0,NULL,8.0,'考查',0,0,'在1门核心课程中安排课时｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',1,'AII-26PB000001','专业认知','企业实践教学','8/T',0.5,8.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26PB000002','AII','26PB000002','认识实习','实践课程平台 / 企业实践教学',1.0,16.0,NULL,16.0,'考查',0,0,'在2门核心课程中安排课时｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',2,'AII-26PB000002','认识实习','企业实践教学','8/T',1.0,16.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',3,'AII-26PB000002','认识实习','企业实践教学','8/T',1.0,16.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26PB000003','AII','26PB000003','岗位实习','实践课程平台 / 企业实践教学',26.0,360.0,0.0,360.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',5,'AII-26PB000003','岗位实习','企业实践教学','6W',26.0,360.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',6,'AII-26PB000003','岗位实习','企业实践教学','20W',26.0,360.0,'考查');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'AII','岗位实习','5','岗位实习','2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm / 26PB000003');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26EC000001','AII','26EC000001','创新创业通识课程','就业与育人体系平台 / 双创就业
课程',1.0,16.0,8.0,8.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',1,'AII-26EC000001','创新创业通识课程','双创就业
课程','2/4W',1.0,16.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',2,'AII-26EC000001','创新创业通识课程','双创就业
课程','2/4W',1.0,16.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26EC000002','AII','26EC000002','就业与职业规划','就业与育人体系平台 / 双创就业
课程',1.0,20.0,4.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',1,'AII-26EC000002','就业与职业规划','双创就业
课程','2/6W',1.0,20.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',4,'AII-26EC000002','就业与职业规划','双创就业
课程','2/4W',1.0,20.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26EC000003','AII','26EC000003','职场分享','就业与育人体系平台 / 双创就业
课程',0.5,8.0,NULL,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',3,'AII-26EC000003','职场分享','双创就业
课程','2/4W',0.5,8.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26ES000001','AII','26ES000001','文化育人','就业与育人体系平台 / 十大育人体系课程',1.5,24.0,16.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',1,'AII-26ES000001','文化育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',2,'AII-26ES000001','文化育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',3,'AII-26ES000001','文化育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',4,'AII-26ES000001','文化育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',5,'AII-26ES000001','文化育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26ES000002','AII','26ES000002','管理育人','就业与育人体系平台 / 十大育人体系课程',2.5,40.0,8.0,32.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',1,'AII-26ES000002','管理育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',2,'AII-26ES000002','管理育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',3,'AII-26ES000002','管理育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',4,'AII-26ES000002','管理育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',5,'AII-26ES000002','管理育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26ES000003','AII','26ES000003','服务育人','就业与育人体系平台 / 十大育人体系课程',1.0,16.0,8.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',1,'AII-26ES000003','服务育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',2,'AII-26ES000003','服务育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',3,'AII-26ES000003','服务育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',4,'AII-26ES000003','服务育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',5,'AII-26ES000003','服务育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26ES000004','AII','26ES000004','网络育人','就业与育人体系平台 / 十大育人体系课程',1.0,16.0,8.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',1,'AII-26ES000004','网络育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',2,'AII-26ES000004','网络育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',3,'AII-26ES000004','网络育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',4,'AII-26ES000004','网络育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',5,'AII-26ES000004','网络育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26ES000005','AII','26ES000005','科研育人','就业与育人体系平台 / 十大育人体系课程',1.5,24.0,8.0,16.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',1,'AII-26ES000005','科研育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',2,'AII-26ES000005','科研育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',3,'AII-26ES000005','科研育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',4,'AII-26ES000005','科研育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',5,'AII-26ES000005','科研育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26ES000006','AII','26ES000006','课程育人','就业与育人体系平台 / 十大育人体系课程',1.0,16.0,8.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',1,'AII-26ES000006','课程育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',2,'AII-26ES000006','课程育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',3,'AII-26ES000006','课程育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',4,'AII-26ES000006','课程育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',5,'AII-26ES000006','课程育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26ES000007','AII','26ES000007','心理育人','就业与育人体系平台 / 十大育人体系课程',1.0,16.0,8.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',1,'AII-26ES000007','心理育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',2,'AII-26ES000007','心理育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',3,'AII-26ES000007','心理育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',4,'AII-26ES000007','心理育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',5,'AII-26ES000007','心理育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26ES000008','AII','26ES000008','实践育人','就业与育人体系平台 / 十大育人体系课程',2.5,40.0,24.0,16.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',1,'AII-26ES000008','实践育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',2,'AII-26ES000008','实践育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',3,'AII-26ES000008','实践育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',4,'AII-26ES000008','实践育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',5,'AII-26ES000008','实践育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26ES000009','AII','26ES000009','资助育人','就业与育人体系平台 / 十大育人体系课程',1.0,16.0,8.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',1,'AII-26ES000009','资助育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',2,'AII-26ES000009','资助育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',3,'AII-26ES000009','资助育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',4,'AII-26ES000009','资助育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',5,'AII-26ES000009','资助育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('AII-26ES000010','AII','26ES000010','组织育人','就业与育人体系平台 / 十大育人体系课程',1.0,16.0,8.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',1,'AII-26ES000010','组织育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',2,'AII-26ES000010','组织育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',3,'AII-26ES000010','组织育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',4,'AII-26ES000010','组织育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'AII',5,'AII-26ES000010','组织育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT OR REPLACE INTO maj_semester (major_id,semester,weeks_regular,weeks_practice,weeks_total,note) VALUES ('AII',1,NULL,NULL,NULL,'原文 I5:N5 = ｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》');
INSERT OR REPLACE INTO maj_semester (major_id,semester,weeks_regular,weeks_practice,weeks_total,note) VALUES ('AII',2,NULL,NULL,NULL,'原文 I5:N5 = ｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》');
INSERT OR REPLACE INTO maj_semester (major_id,semester,weeks_regular,weeks_practice,weeks_total,note) VALUES ('AII',3,NULL,NULL,NULL,'原文 I5:N5 = ｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》');
INSERT OR REPLACE INTO maj_semester (major_id,semester,weeks_regular,weeks_practice,weeks_total,note) VALUES ('AII',4,NULL,NULL,NULL,'原文 I5:N5 = ｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》');
INSERT OR REPLACE INTO maj_semester (major_id,semester,weeks_regular,weeks_practice,weeks_total,note) VALUES ('AII',5,NULL,NULL,NULL,'原文 I5:N5 = ｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》');
INSERT OR REPLACE INTO maj_semester (major_id,semester,weeks_regular,weeks_practice,weeks_total,note) VALUES ('AII',6,NULL,NULL,NULL,'原文 I5:N5 = ｜来源：《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》');
INSERT OR REPLACE INTO maj_path_coverage (major_id,path,coverage,note,path_code) VALUES ('AII','就业','充分覆盖','《2026级人工智能技术应用专业人才培养方案（创新班）.docx》表1/晋升表/能力表/证书表 + 《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》课程与学期安排','PATH-EMP');
INSERT OR REPLACE INTO maj_path_coverage (major_id,path,coverage,note,path_code) VALUES ('AII','专插本 / 专升本','部分覆盖','部分覆盖：原文仅提及「力和职业能力与素质。考核标准应与本专业学生上岗条件相结合，与相对应的职业资格证书、专本衔接、专插本、自考相沟通等相对接。」；报名条件 / 考试科目 / 名额 / 日期 / 对接院校未提供。','PATH-UPG');
INSERT OR REPLACE INTO maj_path_coverage (major_id,path,coverage,note,path_code) VALUES ('AII','考编','未覆盖','本次两册原文未检索到公务员 / 事业单位编制 / 考编相关表述。','PATH-GOV');
INSERT INTO maj_data_issue (id,major_id,issue_no,issue,handling) VALUES (NULL,'AII','AII-I01','教学进程表中仅 D 列有课程名、无课程代码的备选课程行（专业拓展课程）未作为独立课程入库，原文保留在册 §7。','按原文保留，不推测、不补写');
INSERT INTO maj_data_issue (id,major_id,issue_no,issue,handling) VALUES (NULL,'AII','AII-I02','小计 / 合计行未作为课程入库；学分、学时、周学时原文保留在册 §8。','按原文保留，不推测、不补写');
INSERT INTO maj_data_issue (id,major_id,issue_no,issue,handling) VALUES (NULL,'AII','AII-I03','各学期周数按原文 I5:N5 的「x+yW」拆分为两个数字并求和，未对口径作定性解释。','按原文保留，不推测、不补写');
INSERT INTO maj_data_issue (id,major_id,issue_no,issue,handling) VALUES (NULL,'AII','AII-I04','文件未标注生效日期，仅标注制定日期 2026年5月30日；所有引用按制定日期口径标注。','按原文保留，不推测、不补写');
INSERT INTO maj_data_issue (id,major_id,issue_no,issue,handling) VALUES (NULL,'AII','AII-I05','创新班与普通版同为专业代码 510209，共用变量 KB_MAJOR_510209，以 major_id=AII 区分班型。','按原文保留，不推测、不补写');
INSERT OR REPLACE INTO act_major_position (mp_id,college_name,major_name,positions_text,has_national_standard,note,doc_id) VALUES ('AII-MP01','信息学院','人工智能技术应用（创新班）','人工智能数据处理与分析；人工智能数据开发：数据标注工程师→高级数据标注专家；计算机视觉应用开发：计算机视觉开发工程师→计算机视觉项目经理；智能体应用开发：智能体开发工程师→智能体开发技术专家；智能机器人应用：机器人调试工程师→机器人系统集成工程师；人工智能产品运维：人工智能训练师→模型部署运维工程师','原文未标注','来源：《2026级人工智能技术应用专业人才培养方案（创新班）.docx》表1/岗位能力晋升表；制定日期 2026年5月30日；岗位职责与薪资原文未给出','MAJOR_AI_INNOV');
INSERT OR REPLACE INTO fact_class_type (type_id,type_name,majors,note,doc_id) VALUES ('CT_INNOV_AI','创新班','人工智能技术应用（510209）','来源：《2026级人工智能技术应用专业人才培养方案（创新班）.docx》封面「类型：创新班」；制定日期 2026年5月30日','MAJOR_AI_INNOV');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_AI_INNOV#0001','MAJOR_AI_INNOV','1','专业概况','1','1、专业概况',2,NULL,NULL,'| 项目 | 内容 | 来源 |
|---|---|---|
| 专业名称 | 人工智能技术应用 | 《2026级人工智能技术应用专业人才培养方案（创新班）.docx》二、专业名称、代码及所属专业群 |
| 专业代码 | 510209 | 《2026级人工智能技术应用专业人才培养方案（创新班）.docx》二 / 《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》A2 行 |
| 所属专业大类 | 电子与信息大类（51） | 《2026级人工智能技术应用专业人才培养方案（创新班）.docx》表1 职业面向分析表 |
| 所属专业类 | 计算机类（5102） | 《2026级人工智能技术应用专业人才培养方案（创新班）.docx》表1 职业面向分析表 |
| 类型 | 创新班 | 《2026级人工智能技术应用专业人才培养方案（创新班）.docx》封面 |
| 学制 | 三年 | 《2026级人工智能技术应用专业人才培养方案（创新班）.docx》四、学制 |
| 入学要求 | 普通高中毕业生、中等职业学校毕业生或同等学历者。 | 《2026级人工智能技术应用专业人才培养方案（创新班）.docx》三、入学要求 |
| 专业群 | 原文未标注 | 《2026级人工智能技术应用专业人才培养方案（创新班）.docx》二、专业名称、代码及所属专业群 |
| 所属学院 | 信息学院 | 《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》A2 行 |
| 制定人 / 审核人 | 王明龙 / 王珂 | 《2026级人工智能技术应用专业人才培养方案（创新班）.docx》封面表 |
| 制定日期 | 2026年5月30日 | 《2026级人工智能技术应用专业人才培养方案（创新班）.docx》封面表 |
| 毕业学分 / 学时 | 不低于168.5学分，2788学时；参加6个月岗位实习，且考核合格。 | 《2026级人工智能技术应用专业人才培养方案（创新班）.docx》八、毕业学分 |
| 证书要求 | 原则上须在本校就读期间获得至少1个职业技能等级证书或职业资格证书 | 《2026级人工智能技术应用专业人才培养方案（创新班）.docx》八、毕业学分 |

**培养目标（原文）**

本专业创新班以立德树人为根本，培养能够践行社会主义核心价值观，德智体美劳全面发展，具备较高科学文化水平、良好的人文与数字素养、职业道德、创新意识和精益求精的工匠精神，掌握人工智能基础理论、Python高级编程、机器学习、计算机视觉、智能体开发、智能机器人控制、AI系统部署等知识和技术技能，较强的就业创业能力和可持续发展的能力，掌握本专业知识和技术技能，具备职业综合素质和行动能力，面向政府机关、企事业单位、中小型IT企业等人工智能领域，熟悉人工智能相关交叉学科知识，掌握人工智能基础理论、基本技能、工具和技术和产品应用，能够从事人工智能相关技术服务，智能体应用开发，人工智能系统部署、测试与维护等知识和技术技能的高素质复合型技术技能人才。

**毕业要求（原文）**

根据本专业人才培养方案确定的目标和培养规格，学生须在规定修业年限内修满专业人才培养方案规定的全部课程且考核合格，“三全育人·五育并举”十大育人体系第二课堂达到规定学分，《国家学生体质健康标准》测试合格，符合《广州华南商贸职业学院学籍管理规定》规定的毕业条件，原则上须在本校就读期间获得至少1个职业技能等级证书或职业资格证书，准予毕业。

不低于168.5学分，2788学时；参加6个月岗位实习，且考核合格。

> 来源：《2026级人工智能技术应用专业人才培养方案（创新班）.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》；文件内标注制定日期 2026年5月30日。',1618,'KB_MAJOR_510209_S1');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_AI_INNOV#0001','MAJOR_AI_INNOV','1、专业概况','| 项目 | 内容 | 来源 |
|---|---|---|
| 专业名称 | 人工智能技术应用 | 《2026级人工智能技术应用专业人才培养方案（创新班）.docx》二、专业名称、代码及所属专业群 |
| 专业代码 | 510209 | 《2026级人工智能技术应用专业人才培养方案（创新班）.docx》二 / 《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》A2 行 |
| 所属专业大类 | 电子与信息大类（51） | 《2026级人工智能技术应用专业人才培养方案（创新班）.docx》表1 职业面向分析表 |
| 所属专业类 | 计算机类（5102） | 《2026级人工智能技术应用专业人才培养方案（创新班）.docx》表1 职业面向分析表 |
| 类型 | 创新班 | 《2026级人工智能技术应用专业人才培养方案（创新班）.docx》封面 |
| 学制 | 三年 | 《2026级人工智能技术应用专业人才培养方案（创新班）.docx》四、学制 |
| 入学要求 | 普通高中毕业生、中等职业学校毕业生或同等学历者。 | 《2026级人工智能技术应用专业人才培养方案（创新班）.docx》三、入学要求 |
| 专业群 | 原文未标注 | 《2026级人工智能技术应用专业人才培养方案（创新班）.docx》二、专业名称、代码及所属专业群 |
| 所属学院 | 信息学院 | 《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》A2 行 |
| 制定人 / 审核人 | 王明龙 / 王珂 | 《2026级人工智能技术应用专业人才培养方案（创新班）.docx》封面表 |
| 制定日期 | 2026年5月30日 | 《2026级人工智能技术应用专业人才培养方案（创新班）.docx》封面表 |
| 毕业学分 / 学时 | 不低于168.5学分，2788学时；参加6个月岗位实习，且考核合格。 | 《2026级人工智能技术应用专业人才培养方案（创新班）.docx》八、毕业学分 |
| 证书要求 | 原则上须在本校就读期间获得至少1个职业技能等级证书或职业资格证书 | 《2026级人工智能技术应用专业人才培养方案（创新班）.docx》八、毕业学分 |

**培养目标（原文）**

本专业创新班以立德树人为根本，培养能够践行社会主义核心价值观，德智体美劳全面发展，具备较高科学文化水平、良好的人文与数字素养、职业道德、创新意识和精益求精的工匠精神，掌握人工智能基础理论、Python高级编程、机器学习、计算机视觉、智能体开发、智能机器人控制、AI系统部署等知识和技术技能，较强的就业创业能力和可持续发展的能力，掌握本专业知识和技术技能，具备职业综合素质和行动能力，面向政府机关、企事业单位、中小型IT企业等人工智能领域，熟悉人工智能相关交叉学科知识，掌握人工智能基础理论、基本技能、工具和技术和产品应用，能够从事人工智能相关技术服务，智能体应用开发，人工智能系统部署、测试与维护等知识和技术技能的高素质复合型技术技能人才。

**毕业要求（原文）**

根据本专业人才培养方案确定的目标和培养规格，学生须在规定修业年限内修满专业人才培养方案规定的全部课程且考核合格，“三全育人·五育并举”十大育人体系第二课堂达到规定学分，《国家学生体质健康标准》测试合格，符合《广州华南商贸职业学院学籍管理规定》规定的毕业条件，原则上须在本校就读期间获得至少1个职业技能等级证书或职业资格证书，准予毕业。

不低于168.5学分，2788学时；参加6个月岗位实习，且考核合格。

> 来源：《2026级人工智能技术应用专业人才培养方案（创新班）.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_AI_INNOV#0002','MAJOR_AI_INNOV','2','职业面向与专业群定位','2','2、职业面向与专业群定位',2,NULL,NULL,'**表1 职业面向分析表（原文）**

| 所属专业大类（代码） | 所属专业类（代码） | 对应行业（代码） | 主要职业 类别（代码） | 主要岗位群或技术领域 | 可取得的职业资格证书（技能等级证书） |
|---|---|---|---|---|---|
| 电子与信息大类（51） | 计算机类（5102） | 软件和信息技术服务业（65） | 人工智能工程技术人员(2-02-38-01） | 人工智能数据处理与分析 | 人工智能数据 处理（科大讯飞） |
| 电子与信息大类（51） | 计算机类（5102） | 软件和信息技术服务业（65） | 人工智能工程技术人员(2-02-38-01） | 人工智能系统运维 | 人工智能训练师（人社局） |
| 电子与信息大类（51） | 计算机类（5102） | 软件和信息技术服务业（65） | 人工智能应用开发（4-04-05-05） | 人工智能产品开发 | 智能体开发工程师（中国工信部教育与考试中心/百度）计算机视觉应用开发（百度/科大讯飞）、计算机技术与软件专业技术资格 |

> 来源：《2026级人工智能技术应用专业人才培养方案（创新班）.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》；文件内标注制定日期 2026年5月30日。',575,'KB_MAJOR_510209_S2');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_AI_INNOV#0002','MAJOR_AI_INNOV','2、职业面向与专业群定位','**表1 职业面向分析表（原文）**

| 所属专业大类（代码） | 所属专业类（代码） | 对应行业（代码） | 主要职业 类别（代码） | 主要岗位群或技术领域 | 可取得的职业资格证书（技能等级证书） |
|---|---|---|---|---|---|
| 电子与信息大类（51） | 计算机类（5102） | 软件和信息技术服务业（65） | 人工智能工程技术人员(2-02-38-01） | 人工智能数据处理与分析 | 人工智能数据 处理（科大讯飞） |
| 电子与信息大类（51） | 计算机类（5102） | 软件和信息技术服务业（65） | 人工智能工程技术人员(2-02-38-01） | 人工智能系统运维 | 人工智能训练师（人社局） |
| 电子与信息大类（51） | 计算机类（5102） | 软件和信息技术服务业（65） | 人工智能应用开发（4-04-05-05） | 人工智能产品开发 | 智能体开发工程师（中国工信部教育与考试中心/百度）计算机视觉应用开发（百度/科大讯飞）、计算机技术与软件专业技术资格 |

> 来源：《2026级人工智能技术应用专业人才培养方案（创新班）.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_AI_INNOV#0003','MAJOR_AI_INNOV','3','岗位能力晋升','3','3、岗位能力晋升',2,NULL,NULL,'**岗位能力晋升分析表（原文）**

| 序号 | 岗位名称 | 岗位类别 | 岗位类别 |
|---|---|---|---|
| 序号 | 岗位名称 | 初始岗位 | 发展岗位 |
| 1 | 人工智能数据开发 | 数据标注工程师 | 高级数据标注专家 |
| 2 | 计算机视觉应用开发 | 计算机视觉开发工程师 | 计算机视觉项目经理 |
| 3 | 智能体应用开发 | 智能体开发工程师 | 智能体开发技术专家 |
| 4 | 智能机器人应用 | 机器人调试工程师 | 机器人系统集成工程师 |
| 5 | 人工智能产品运维 | 人工智能训练师 | 模型部署运维工程师 |

> 来源：《2026级人工智能技术应用专业人才培养方案（创新班）.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》；文件内标注制定日期 2026年5月30日。',394,'KB_MAJOR_510209_S2');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_AI_INNOV#0003','MAJOR_AI_INNOV','3、岗位能力晋升','**岗位能力晋升分析表（原文）**

| 序号 | 岗位名称 | 岗位类别 | 岗位类别 |
|---|---|---|---|
| 序号 | 岗位名称 | 初始岗位 | 发展岗位 |
| 1 | 人工智能数据开发 | 数据标注工程师 | 高级数据标注专家 |
| 2 | 计算机视觉应用开发 | 计算机视觉开发工程师 | 计算机视觉项目经理 |
| 3 | 智能体应用开发 | 智能体开发工程师 | 智能体开发技术专家 |
| 4 | 智能机器人应用 | 机器人调试工程师 | 机器人系统集成工程师 |
| 5 | 人工智能产品运维 | 人工智能训练师 | 模型部署运维工程师 |

> 来源：《2026级人工智能技术应用专业人才培养方案（创新班）.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_AI_INNOV#0004','MAJOR_AI_INNOV','4','核心岗位与职业能力','4','4、核心岗位与职业能力',2,NULL,NULL,'**专业核心岗位与职业能力分析（原文）**

| 岗位领域 | 典型工作任务 | 职业能力 | 对应课程 |
|---|---|---|---|
| 1. 人工智能数据处理与分析 | 1-1负责收集数据 | 1-1-1 能够对预处理后业务数据进行审核 1-1-2 能够结合人工智能技术要求，梳理业务数据采集规范 1-1-3 能够结合人工智能技术要求，梳理业务数据处理规范 | 1.Python程序设计 2.工业数据采集与可视化 |
| 1. 人工智能数据处理与分析 | 1-2处理数据方法优化 | 1-2-1能够对业务数据采集流程提出优化建议 1-2-2能够对业务数据处理流程提出优化建议 | 1.MySQL数据库应用 2.工业数据采集与可视化 |
| 1. 人工智能数据处理与分析 | 1-3分析数据，挖掘数据，数据展示 | 1-3-1 数据抽取 1-3-2 数据清洗 1-3-3 数据展示 | 1.工业数据采集与可视化 2.机器学习原理与实践 3.机器视觉系统应用 |
| 1. 人工智能数据处理与分析 | 1-4负责开发和实现机器学习算法 | 1-4-1对数据进行深度挖掘和建模 1-4-2 分析用户特征 1-4-3 数据的展示 | 1.工业数据采集与可视化 2.机器学习原理与实践 |
| 2. 人工智能系统运维 | 2-1系统部署与配置 | 2-1-1能够搭建AI框架运行环境 2-1-2能够实现AI模型的容器化部署 2-1-3能够配置分布式训练环境 | 1. Linux操作系统应用 2.机器视觉系统应用 3.机器学习原理与实践 4.人工智能系统部署与运维 |
| 2. 人工智能系统运维 | 2-2系统监控与维护 | 2-2-1能够设计AI系统监控指标体系 2-2-2能够实施日志分析与故障预警 2-2-3能够处理模型服务异常 | 1.人工智能系统部署与运维 2.机器学习原理与实践 |
| 2. 人工智能系统运维 | 2-3版本迭代管理 | 2-3-1 能够实现模型版本自动化发布 2-3-2 能够管理多版本模型并行服务 2-3-3 能够实施A/B测试策略 | 1.人工智能系统部署与运维 2.云平台构建与管理 |
| 3. 人工智能应用开发 | 3-1算法模型实现与调优 | 3-1-1能使用TensorFlow/PyTorch实现主流模型结构 3-1-2能针对业务场景调整模型超参数 3-1-3能设计模型评估方案并优化性能 | 1.机器学习原理与实践 2.机器视觉系统应用 3.智能体系统应用开发 4.智能机器人应用技术 |
| 3. 人工智能应用开发 | 3-2智能系统部署与集成 | 3-2-1能将训练模型转换为生产环境可用格式 3-2-2能使用开发RESTful API接口集成AI功能 3-2-3能实现多模块服务协同 | 1.人工智能系统部署与运维 2.智能体系统应用开发 3.智能终端程序开发 4.交互界面设计 |
| 3. 人工智能应用开发 | 3-3全流程开发管理 | 3-3-1能使用MLOps工具链管理开发生命周期 3-3-2能编写技术文档及自动化测试脚本 | 1.人工智能系统部署与运维 2.人工智能训练师考证 3.智能终端系统集成与测试 |

> 来源：《2026级人工智能技术应用专业人才培养方案（创新班）.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》；文件内标注制定日期 2026年5月30日。',1444,'KB_MAJOR_510209_S2');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_AI_INNOV#0004','MAJOR_AI_INNOV','4、核心岗位与职业能力','**专业核心岗位与职业能力分析（原文）**

| 岗位领域 | 典型工作任务 | 职业能力 | 对应课程 |
|---|---|---|---|
| 1. 人工智能数据处理与分析 | 1-1负责收集数据 | 1-1-1 能够对预处理后业务数据进行审核 1-1-2 能够结合人工智能技术要求，梳理业务数据采集规范 1-1-3 能够结合人工智能技术要求，梳理业务数据处理规范 | 1.Python程序设计 2.工业数据采集与可视化 |
| 1. 人工智能数据处理与分析 | 1-2处理数据方法优化 | 1-2-1能够对业务数据采集流程提出优化建议 1-2-2能够对业务数据处理流程提出优化建议 | 1.MySQL数据库应用 2.工业数据采集与可视化 |
| 1. 人工智能数据处理与分析 | 1-3分析数据，挖掘数据，数据展示 | 1-3-1 数据抽取 1-3-2 数据清洗 1-3-3 数据展示 | 1.工业数据采集与可视化 2.机器学习原理与实践 3.机器视觉系统应用 |
| 1. 人工智能数据处理与分析 | 1-4负责开发和实现机器学习算法 | 1-4-1对数据进行深度挖掘和建模 1-4-2 分析用户特征 1-4-3 数据的展示 | 1.工业数据采集与可视化 2.机器学习原理与实践 |
| 2. 人工智能系统运维 | 2-1系统部署与配置 | 2-1-1能够搭建AI框架运行环境 2-1-2能够实现AI模型的容器化部署 2-1-3能够配置分布式训练环境 | 1. Linux操作系统应用 2.机器视觉系统应用 3.机器学习原理与实践 4.人工智能系统部署与运维 |
| 2. 人工智能系统运维 | 2-2系统监控与维护 | 2-2-1能够设计AI系统监控指标体系 2-2-2能够实施日志分析与故障预警 2-2-3能够处理模型服务异常 | 1.人工智能系统部署与运维 2.机器学习原理与实践 |
| 2. 人工智能系统运维 | 2-3版本迭代管理 | 2-3-1 能够实现模型版本自动化发布 2-3-2 能够管理多版本模型并行服务 2-3-3 能够实施A/B测试策略 | 1.人工智能系统部署与运维 2.云平台构建与管理 |
| 3. 人工智能应用开发 | 3-1算法模型实现与调优 | 3-1-1能使用TensorFlow/PyTorch实现主流模型结构 3-1-2能针对业务场景调整模型超参数 3-1-3能设计模型评估方案并优化性能 | 1.机器学习原理与实践 2.机器视觉系统应用 3.智能体系统应用开发 4.智能机器人应用技术 |
| 3. 人工智能应用开发 | 3-2智能系统部署与集成 | 3-2-1能将训练模型转换为生产环境可用格式 3-2-2能使用开发RESTful API接口集成AI功能 3-2-3能实现多模块服务协同 | 1.人工智能系统部署与运维 2.智能体系统应用开发 3.智能终端程序开发 4.交互界面设计 |
| 3. 人工智能应用开发 | 3-3全流程开发管理 | 3-3-1能使用MLOps工具链管理开发生命周期 3-3-2能编写技术文档及自动化测试脚本 | 1.人工智能系统部署与运维 2.人工智能训练师考证 3.智能终端系统集成与测试 |

> 来源：《2026级人工智能技术应用专业人才培养方案（创新班）.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_AI_INNOV#0005','MAJOR_AI_INNOV','5','职业技能等级证书或职业资格证书','5','5、职业技能等级证书或职业资格证书',2,NULL,NULL,'**职业技能等级证书或职业资格证书（原文）**

| 序号 | 证书名称 | 颁证单位 | 等级 |
|---|---|---|---|
| 1 | 人工智能训练师 | 广州华南商贸职业学院 | 四级 |
| 2 | 计算机视觉应用开发 | 北京百度网络科技有限公司 | 中级 |
| 3 | 计算机程序设计员 | 广州华南商贸职业学院 | 四级 |
| 4 | 人工智能数据处理与分析 | 科大讯飞股份有限公司 | 中级 |
| 5 | 智能体开发工程师 | 中国工信部教育与考试中心 | 初级 |

> 来源：《2026级人工智能技术应用专业人才培养方案（创新班）.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》；文件内标注制定日期 2026年5月30日。',353,'KB_MAJOR_510209_S3');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_AI_INNOV#0005','MAJOR_AI_INNOV','5、职业技能等级证书或职业资格证书','**职业技能等级证书或职业资格证书（原文）**

| 序号 | 证书名称 | 颁证单位 | 等级 |
|---|---|---|---|
| 1 | 人工智能训练师 | 广州华南商贸职业学院 | 四级 |
| 2 | 计算机视觉应用开发 | 北京百度网络科技有限公司 | 中级 |
| 3 | 计算机程序设计员 | 广州华南商贸职业学院 | 四级 |
| 4 | 人工智能数据处理与分析 | 科大讯飞股份有限公司 | 中级 |
| 5 | 智能体开发工程师 | 中国工信部教育与考试中心 | 初级 |

> 来源：《2026级人工智能技术应用专业人才培养方案（创新班）.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_AI_INNOV#0006','MAJOR_AI_INNOV','6','课程体系矩阵','6','6、课程体系矩阵',2,NULL,NULL,'**课程体系矩阵（原文）**

| 专业名称 平台及课程模块 | 专业名称 平台及课程模块 | 人工智能技术应用 |
|---|---|---|
| 通识课程平台 | 公共必修课程 | 思想道德与法治、毛泽东思想和中国特色社会主义理论体系概论、习近平新时代中国特色社会主义思想概论、四史（选学一门）、形势与政策（含廉洁修身）、体育（一至四）、大学生心理健康教育、中华优秀传统文化、劳动教育、军事理论、高职英语（一、二）、国家安全教育、人工智能导论、走在前列的广东实践、 |
| 通识课程平台 | 公共选修课程 | 美育、节能减排、绿色环保、金融知识、社会责任、危机干预、健康导航、艺术赏析等课程 |
| 专业课程平台 | 专业群共享课程 | 编程基础、网络技术基础 |
| 专业课程平台 | 专业基础必修 课程 | AI法律法规案例分析、Linux操作系统应用、智能控制系统开发(python) |
| 专业课程平台 | 专业核心课程 | 工业数据采集与可视化、机器学习原理与实践、机器视觉系统应用、智能体系统应用开发、智能机器人应用技术、人工智能系统部署与运维 |
| 专业课程平台 | 专业延展课程 | MySQL数据库应用、人工智能训练师考证 |
| 专业课程平台 | 专业拓展课程 | Python Web框架开发、交互界面设计、云平台构建与管理、大数据技术应用、智能产品营销与服务、产品原型设计与项目管理、智能终端程序开发、智能终端系统集成与测试 |
| 实践课程平台 | 专项实践课程 | 入学教育与专业概论、军事实践 |
| 实践课程平台 | 综合技能课程 | 人工智能数据服务综合实训、机器视觉系统应用项目实训、人工智能综合项目实训 |
| 实践课程平台 | 企业实践教学 课程 | 专业认知、认识实习、岗位实习 |
| 就业与育人体系平台 | 双创就业课程 | 创新创业通识课程、就业与职业规划、职场分享 |
| 就业与育人体系平台 | 十大育人体系 课程 | “三全育人、五育并举”十大育人体系课程 |

> 来源：《2026级人工智能技术应用专业人才培养方案（创新班）.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》；文件内标注制定日期 2026年5月30日。',964,'KB_MAJOR_510209_S4');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_AI_INNOV#0006','MAJOR_AI_INNOV','6、课程体系矩阵','**课程体系矩阵（原文）**

| 专业名称 平台及课程模块 | 专业名称 平台及课程模块 | 人工智能技术应用 |
|---|---|---|
| 通识课程平台 | 公共必修课程 | 思想道德与法治、毛泽东思想和中国特色社会主义理论体系概论、习近平新时代中国特色社会主义思想概论、四史（选学一门）、形势与政策（含廉洁修身）、体育（一至四）、大学生心理健康教育、中华优秀传统文化、劳动教育、军事理论、高职英语（一、二）、国家安全教育、人工智能导论、走在前列的广东实践、 |
| 通识课程平台 | 公共选修课程 | 美育、节能减排、绿色环保、金融知识、社会责任、危机干预、健康导航、艺术赏析等课程 |
| 专业课程平台 | 专业群共享课程 | 编程基础、网络技术基础 |
| 专业课程平台 | 专业基础必修 课程 | AI法律法规案例分析、Linux操作系统应用、智能控制系统开发(python) |
| 专业课程平台 | 专业核心课程 | 工业数据采集与可视化、机器学习原理与实践、机器视觉系统应用、智能体系统应用开发、智能机器人应用技术、人工智能系统部署与运维 |
| 专业课程平台 | 专业延展课程 | MySQL数据库应用、人工智能训练师考证 |
| 专业课程平台 | 专业拓展课程 | Python Web框架开发、交互界面设计、云平台构建与管理、大数据技术应用、智能产品营销与服务、产品原型设计与项目管理、智能终端程序开发、智能终端系统集成与测试 |
| 实践课程平台 | 专项实践课程 | 入学教育与专业概论、军事实践 |
| 实践课程平台 | 综合技能课程 | 人工智能数据服务综合实训、机器视觉系统应用项目实训、人工智能综合项目实训 |
| 实践课程平台 | 企业实践教学 课程 | 专业认知、认识实习、岗位实习 |
| 就业与育人体系平台 | 双创就业课程 | 创新创业通识课程、就业与职业规划、职场分享 |
| 就业与育人体系平台 | 十大育人体系 课程 | “三全育人、五育并举”十大育人体系课程 |

> 来源：《2026级人工智能技术应用专业人才培养方案（创新班）.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_AI_INNOV#0007','MAJOR_AI_INNOV','7','教学进程表·课程明细','7','7、教学进程表·课程明细',2,NULL,NULL,'**教学进程表（原文）**：2026级人工智能技术应用专业人才培养方案（三年制）教学进程表（创新班）

| 课程代码 | 课程名称 | 平台 | 课程模块 | 学分 | 总学时 | 理论 | 实践 | 1 | 2 | 3 | 4 | 5 | 6 | 考核方式 | 类型 | 备注 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 26GC060001 | 思想道德与法治 | 通识课程平台 | 公共必修课程 | 3 | 48 | 48 | 0 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060002 | 毛泽东思想和中国特色社会主义理论体系概论 | 通识课程平台 | 公共必修课程 | 2 | 28 | 28 | 0 |  |  |  |  |  |  | 考试 | B |  |
| 26GC060003 | 习近平新时代中国特色社会主义思想概论 | 通识课程平台 | 公共必修课程 | 3 | 44 | 44 | 0 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060004 | 形势与政策 | 通识课程平台 | 公共必修课程 | 1 | 48 | 24 | 24 |  |  |  |  |  |  | 考查 | B | ★1 |
| 26GC060005 | 四史（选学1门课程） | 通识课程平台 | 公共必修课程 | 1 | 16 | 10 | 6 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030001 | 体育与健康一 | 通识课程平台 | 公共必修课程 | 1.5 | 26 | 4 | 22 |  |  |  |  |  |  | 考查 | B | ★2 |
| 26GC030002 | 体育与健康二 | 通识课程平台 | 公共必修课程 | 2 | 32 | 4 | 28 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030003 | 体育与健康三 | 通识课程平台 | 公共必修课程 | 1.5 | 26 | 4 | 22 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030004 | 体育与健康四 | 通识课程平台 | 公共必修课程 | 1.5 | 24 | 4 | 20 |  |  |  |  |  |  | 考查 | B |  |
| 26GC000001 | 大学生心理健康教育 | 通识课程平台 | 公共必修课程 | 2 | 32 | 12 | 20 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030005 | 中华优秀传统文化 | 通识课程平台 | 公共必修课程 | 1.5 | 24 | 20 | 4 |  |  |  |  |  |  | 考查 | B | ★3 |
| 26GC030006 | 劳动教育 | 通识课程平台 | 公共必修课程 | 1 | 20 | 4 | 16 |  |  |  |  |  |  | 考查 | B | ★4 |
| 26GC000002 | 军事理论 | 通识课程平台 | 公共必修课程 | 2 | 36 | 16 | 20 |  |  |  |  |  |  | 考查 | B | ★5 |
| 26GC060006 | 国家安全教育 | 通识课程平台 | 公共必修课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030007 | 高职英语一 | 通识课程平台 | 公共必修课程 | 3 | 52 | 36 | 16 |  |  |  |  |  |  | 考试 | B |  |
| 26GC030008 | 高职英语二 | 通识课程平台 | 公共必修课程 | 4 | 60 | 44 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GC010001 | 人工智能导论 | 通识课程平台 | 公共必修课程 | 3 | 48 | 10 | 38 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060007 | 走在前列的广东实践 | 通识课程平台 | 公共必修课程 | 1 | 16 | 12 | 4 |  |  |  |  |  |  |  |  |  |
| 26GC060008 | 新时代实践教育 | 通识课程平台 | 公共必修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GE000001 | 公共选修1 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B | 美育、节能减排、绿色环保、金融知识、社会责任、危机干预、健康导航、艺术赏析等课程 |
| 26GE000002 | 公共选修2 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GE000003 | 公共选修3 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GE000004 | 公共选修4 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26SM010901 | 编程基础 | 专业课程平台 | 专业群共享课程 | 5 | 78 | 32 | 46 |  |  |  |  |  |  | 考试 | B |  |
| 26SM010902 | 网络技术基础 | 专业课程平台 | 专业群共享课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26SM010903 | AI法律法规案例分析 | 专业课程平台 | 专业基础必修课程 | 1.5 | 26 | 26 | 0 |  |  |  |  |  |  | 考试 | A | 人文社科类课程 |
| 26SM011404 | Linux操作系统应用 | 专业课程平台 | 专业基础必修课程 | 3 | 52 | 26 | 26 |  |  |  |  |  |  | 考查 | B |  |
| 26SM011405 | 智能控制系统开发（python） | 专业课程平台 | 专业基础必修课程 | 4 | 64 | 32 | 32 |  |  |  |  |  |  | 考试 | B |  |
| 26SI011401 | 工业数据采集与可视化 | 专业课程平台 | 专业核心课程 | 6 | 96 | 48 | 48 |  |  |  |  |  |  | 考试 | B |  |
| 26SI011402 | 机器学习原理与实践 | 专业课程平台 | 专业核心课程 | 6 | 96 | 48 | 48 |  |  |  |  |  |  | 考试 | B | 技能竞赛 |
| 26SI011403 | 机器视觉系统应用 | 专业课程平台 | 专业核心课程 | 8 | 128 | 64 | 64 |  |  |  |  |  |  | 考查 | B | 技能竞赛 |
| 26SI010904 | 智能体系统应用开发 | 专业课程平台 | 专业核心课程 | 8 | 128 | 64 | 64 |  |  |  |  |  |  | 考试 | B | 技能竞赛 |
| 26SI011405 | 智能机器人应用技术 | 专业课程平台 | 专业核心课程 | 8 | 128 | 64 | 64 |  |  |  |  |  |  | 考查 | B | 技能竞赛 |
| 26SI010906 | 人工智能系统部署与运维 | 专业课程平台 | 专业核心课程 | 6 | 96 | 48 | 48 |  |  |  |  |  |  | 考试 | B |  |
| 26ST011401 | MySQL数据库应用 | 专业课程平台 | 专业延展课程 | 4 | 64 | 32 | 32 |  |  |  |  |  |  | 考查 | B |  |
| 26ST010902 | 人工智能训练师考证 | 专业课程平台 | 专业延展课程 | 2 | 32 | 32 | 0 |  |  |  |  |  |  | 考试 | B | 考证 |
| 26SE010901 | Python Web框架开发 | 专业课程平台 | 专业拓展课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26SE010902 | 云平台构建与管理 | 专业课程平台 | 专业拓展课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26SE010903 | 智能产品营销与服务 | 专业课程平台 | 专业拓展课程 | 2.5 | 40 | 20 | 20 |  |  |  |  |  |  | 考查 | B |  |
| 26SE010904 | 智能终端程序开发 | 专业课程平台 | 专业拓展课程 | 2.5 | 40 | 20 | 20 |  |  |  |  |  |  | 考查 | B |  |
| 26PC000001 | 入学教育与专业概论 | 实践课程平台 | 专项实践课程 | 0.5 | 8 | 8 | 0 |  |  |  |  |  |  | 其他 | C |  |
| 26PC000002 | 军事实践 | 实践课程平台 | 专项实践课程 | 2 | 112 | 0 | 112 |  |  |  |  |  |  | 其他 | C |  |
| 26PW011401 | 人工智能数据服务综合实训 | 实践课程平台 | 综合技能课程 | 2 | 40 |  | 40 |  |  |  |  |  |  | 考查 | C | 专周实训1 |
| 26PW011402 | 机器视觉系统应用项目实训 | 实践课程平台 | 综合技能课程 | 2 | 40 |  | 40 |  |  |  |  |  |  | 考查 | C | 专周实训2 |
| 26PW011403 | 人工智能综合项目实训 | 实践课程平台 | 综合技能课程 | 2 | 40 |  | 40 |  |  |  |  |  |  | 考查 | C | 专周实训3 |
| 26PB000001 | 专业认知 | 实践课程平台 | 企业实践教学 | 0.5 | 8 |  | 8 |  |  |  |  |  |  | 考查 | C | 在1门核心课程中安排课时 |
| 26PB000002 | 认识实习 | 实践课程平台 | 企业实践教学 | 1 | 16 |  | 16 |  |  |  |  |  |  | 考查 | C | 在2门核心课程中安排课时 |
| 26PB000003 | 岗位实习 | 实践课程平台 | 企业实践教学 | 26 | 360 | 0 | 360 |  |  |  |  |  |  | 考查 | C |  |
| 26EC000001 | 创新创业通识课程 | 就业与育人体系平台 | 双创就业 课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 考查 | B |  |
| 26EC000002 | 就业与职业规划 | 就业与育人体系平台 | 双创就业 课程 | 1 | 20 | 4 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26EC000003 | 职场分享 | 就业与育人体系平台 | 双创就业 课程 | 0.5 | 8 |  | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000001 | 文化育人 | 就业与育人体系平台 | 十大育人体系课程 | 1.5 | 24 | 16 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000002 | 管理育人 | 就业与育人体系平台 | 十大育人体系课程 | 2.5 | 40 | 8 | 32 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000003 | 服务育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000004 | 网络育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000005 | 科研育人 | 就业与育人体系平台 | 十大育人体系课程 | 1.5 | 24 | 8 | 16 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000006 | 课程育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000007 | 心理育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000008 | 实践育人 | 就业与育人体系平台 | 十大育人体系课程 | 2.5 | 40 | 24 | 16 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000009 | 资助育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000010 | 组织育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |

> 来源：《2026级人工智能技术应用专业人才培养方案（创新班）.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》；文件内标注制定日期 2026年5月30日。',6108,'KB_MAJOR_510209_S5');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_AI_INNOV#0007','MAJOR_AI_INNOV','7、教学进程表·课程明细','**教学进程表（原文）**：2026级人工智能技术应用专业人才培养方案（三年制）教学进程表（创新班）

| 课程代码 | 课程名称 | 平台 | 课程模块 | 学分 | 总学时 | 理论 | 实践 | 1 | 2 | 3 | 4 | 5 | 6 | 考核方式 | 类型 | 备注 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 26GC060001 | 思想道德与法治 | 通识课程平台 | 公共必修课程 | 3 | 48 | 48 | 0 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060002 | 毛泽东思想和中国特色社会主义理论体系概论 | 通识课程平台 | 公共必修课程 | 2 | 28 | 28 | 0 |  |  |  |  |  |  | 考试 | B |  |
| 26GC060003 | 习近平新时代中国特色社会主义思想概论 | 通识课程平台 | 公共必修课程 | 3 | 44 | 44 | 0 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060004 | 形势与政策 | 通识课程平台 | 公共必修课程 | 1 | 48 | 24 | 24 |  |  |  |  |  |  | 考查 | B | ★1 |
| 26GC060005 | 四史（选学1门课程） | 通识课程平台 | 公共必修课程 | 1 | 16 | 10 | 6 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030001 | 体育与健康一 | 通识课程平台 | 公共必修课程 | 1.5 | 26 | 4 | 22 |  |  |  |  |  |  | 考查 | B | ★2 |
| 26GC030002 | 体育与健康二 | 通识课程平台 | 公共必修课程 | 2 | 32 | 4 | 28 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030003 | 体育与健康三 | 通识课程平台 | 公共必修课程 | 1.5 | 26 | 4 | 22 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030004 | 体育与健康四 | 通识课程平台 | 公共必修课程 | 1.5 | 24 | 4 | 20 |  |  |  |  |  |  | 考查 | B |  |
| 26GC000001 | 大学生心理健康教育 | 通识课程平台 | 公共必修课程 | 2 | 32 | 12 | 20 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030005 | 中华优秀传统文化 | 通识课程平台 | 公共必修课程 | 1.5 | 24 | 20 | 4 |  |  |  |  |  |  | 考查 | B | ★3 |
| 26GC030006 | 劳动教育 | 通识课程平台 | 公共必修课程 | 1 | 20 | 4 | 16 |  |  |  |  |  |  | 考查 | B | ★4 |
| 26GC000002 | 军事理论 | 通识课程平台 | 公共必修课程 | 2 | 36 | 16 | 20 |  |  |  |  |  |  | 考查 | B | ★5 |
| 26GC060006 | 国家安全教育 | 通识课程平台 | 公共必修课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030007 | 高职英语一 | 通识课程平台 | 公共必修课程 | 3 | 52 | 36 | 16 |  |  |  |  |  |  | 考试 | B |  |
| 26GC030008 | 高职英语二 | 通识课程平台 | 公共必修课程 | 4 | 60 | 44 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GC010001 | 人工智能导论 | 通识课程平台 | 公共必修课程 | 3 | 48 | 10 | 38 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060007 | 走在前列的广东实践 | 通识课程平台 | 公共必修课程 | 1 | 16 | 12 | 4 |  |  |  |  |  |  |  |  |  |
| 26GC060008 | 新时代实践教育 | 通识课程平台 | 公共必修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GE000001 | 公共选修1 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B | 美育、节能减排、绿色环保、金融知识、社会责任、危机干预、健康导航、艺术赏析等课程 |
| 26GE000002 | 公共选修2 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GE000003 | 公共选修3 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GE000004 | 公共选修4 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26SM010901 | 编程基础 | 专业课程平台 | 专业群共享课程 | 5 | 78 | 32 | 46 |  |  |  |  |  |  | 考试 | B |  |
| 26SM010902 | 网络技术基础 | 专业课程平台 | 专业群共享课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26SM010903 | AI法律法规案例分析 | 专业课程平台 | 专业基础必修课程 | 1.5 | 26 | 26 | 0 |  |  |  |  |  |  | 考试 | A | 人文社科类课程 |
| 26SM011404 | Linux操作系统应用 | 专业课程平台 | 专业基础必修课程 | 3 | 52 | 26 | 26 |  |  |  |  |  |  | 考查 | B |  |
| 26SM011405 | 智能控制系统开发（python） | 专业课程平台 | 专业基础必修课程 | 4 | 64 | 32 | 32 |  |  |  |  |  |  | 考试 | B |  |
| 26SI011401 | 工业数据采集与可视化 | 专业课程平台 | 专业核心课程 | 6 | 96 | 48 | 48 |  |  |  |  |  |  | 考试 | B |  |
| 26SI011402 | 机器学习原理与实践 | 专业课程平台 | 专业核心课程 | 6 | 96 | 48 | 48 |  |  |  |  |  |  | 考试 | B | 技能竞赛 |
| 26SI011403 | 机器视觉系统应用 | 专业课程平台 | 专业核心课程 | 8 | 128 | 64 | 64 |  |  |  |  |  |  | 考查 | B | 技能竞赛 |
| 26SI010904 | 智能体系统应用开发 | 专业课程平台 | 专业核心课程 | 8 | 128 | 64 | 64 |  |  |  |  |  |  | 考试 | B | 技能竞赛 |
| 26SI011405 | 智能机器人应用技术 | 专业课程平台 | 专业核心课程 | 8 | 128 | 64 | 64 |  |  |  |  |  |  | 考查 | B | 技能竞赛 |
| 26SI010906 | 人工智能系统部署与运维 | 专业课程平台 | 专业核心课程 | 6 | 96 | 48 | 48 |  |  |  |  |  |  | 考试 | B |  |
| 26ST011401 | MySQL数据库应用 | 专业课程平台 | 专业延展课程 | 4 | 64 | 32 | 32 |  |  |  |  |  |  | 考查 | B |  |
| 26ST010902 | 人工智能训练师考证 | 专业课程平台 | 专业延展课程 | 2 | 32 | 32 | 0 |  |  |  |  |  |  | 考试 | B | 考证 |
| 26SE010901 | Python Web框架开发 | 专业课程平台 | 专业拓展课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26SE010902 | 云平台构建与管理 | 专业课程平台 | 专业拓展课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26SE010903 | 智能产品营销与服务 | 专业课程平台 | 专业拓展课程 | 2.5 | 40 | 20 | 20 |  |  |  |  |  |  | 考查 | B |  |
| 26SE010904 | 智能终端程序开发 | 专业课程平台 | 专业拓展课程 | 2.5 | 40 | 20 | 20 |  |  |  |  |  |  | 考查 | B |  |
| 26PC000001 | 入学教育与专业概论 | 实践课程平台 | 专项实践课程 | 0.5 | 8 | 8 | 0 |  |  |  |  |  |  | 其他 | C |  |
| 26PC000002 | 军事实践 | 实践课程平台 | 专项实践课程 | 2 | 112 | 0 | 112 |  |  |  |  |  |  | 其他 | C |  |
| 26PW011401 | 人工智能数据服务综合实训 | 实践课程平台 | 综合技能课程 | 2 | 40 |  | 40 |  |  |  |  |  |  | 考查 | C | 专周实训1 |
| 26PW011402 | 机器视觉系统应用项目实训 | 实践课程平台 | 综合技能课程 | 2 | 40 |  | 40 |  |  |  |  |  |  | 考查 | C | 专周实训2 |
| 26PW011403 | 人工智能综合项目实训 | 实践课程平台 | 综合技能课程 | 2 | 40 |  | 40 |  |  |  |  |  |  | 考查 | C | 专周实训3 |
| 26PB000001 | 专业认知 | 实践课程平台 | 企业实践教学 | 0.5 | 8 |  | 8 |  |  |  |  |  |  | 考查 | C | 在1门核心课程中安排课时 |
| 26PB000002 | 认识实习 | 实践课程平台 | 企业实践教学 | 1 | 16 |  | 16 |  |  |  |  |  |  | 考查 | C | 在2门核心课程中安排课时 |
| 26PB000003 | 岗位实习 | 实践课程平台 | 企业实践教学 | 26 | 360 | 0 | 360 |  |  |  |  |  |  | 考查 | C |  |
| 26EC000001 | 创新创业通识课程 | 就业与育人体系平台 | 双创就业 课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 考查 | B |  |
| 26EC000002 | 就业与职业规划 | 就业与育人体系平台 | 双创就业 课程 | 1 | 20 | 4 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26EC000003 | 职场分享 | 就业与育人体系平台 | 双创就业 课程 | 0.5 | 8 |  | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000001 | 文化育人 | 就业与育人体系平台 | 十大育人体系课程 | 1.5 | 24 | 16 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000002 | 管理育人 | 就业与育人体系平台 | 十大育人体系课程 | 2.5 | 40 | 8 | 32 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000003 | 服务育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000004 | 网络育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000005 | 科研育人 | 就业与育人体系平台 | 十大育人体系课程 | 1.5 | 24 | 8 | 16 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000006 | 课程育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000007 | 心理育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000008 | 实践育人 | 就业与育人体系平台 | 十大育人体系课程 | 2.5 | 40 | 24 | 16 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000009 | 资助育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000010 | 组织育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |

> 来源：《2026级人工智能技术应用专业人才培养方案（创新班）.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_AI_INNOV#0008','MAJOR_AI_INNOV','8','学期周数与小计','8','8、学期周数与小计',2,NULL,NULL,'**各学期周数与小计（原文，I5:N5 及小计行）**

| 项目 | 第1学期 | 第2学期 | 第3学期 | 第4学期 | 第5学期 | 第6学期 |
|---|---|---|---|---|---|---|
| 原文周数标注 |  |  |  |  |  |  |
| 小计·公共必修课程｜学分 37｜学时 628 |  |  |  |  |  |  |
| 小计·公共选修课程｜学分 8｜学时 128 |  |  |  |  |  |  |
| 小计·专业群共享课程｜学分 7｜学时 110 |  |  |  |  |  |  |
| 小计·专业基础必修课程｜学分 8.5｜学时 142 |  |  |  |  |  |  |
| 小计·专业核心课程｜学分 42｜学时 672 |  |  |  |  |  |  |
| 小计·专业延展课程｜学分 6｜学时 96 |  |  |  |  |  |  |
| 小计·专业拓展课程｜学分 9｜学时 144 |  |  |  |  |  |  |
| 小计·专项实践课程｜学分 2.5｜学时 120 |  |  |  |  |  |  |
| 小计·综合技能课程｜学分 6｜学时 120 |  |  |  |  |  |  |
| 小计·企业实践教学｜学分 26｜学时 360 |  |  |  |  |  |  |
| 小计·双创就业 课程｜学分 2.5｜学时 44 |  |  |  |  |  |  |
| 小计·十大育人体系课程｜学分 14｜学时 224 |  |  |  |  |  |  |

> 来源：《2026级人工智能技术应用专业人才培养方案（创新班）.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》；文件内标注制定日期 2026年5月30日。',781,'KB_MAJOR_510209_S5');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_AI_INNOV#0008','MAJOR_AI_INNOV','8、学期周数与小计','**各学期周数与小计（原文，I5:N5 及小计行）**

| 项目 | 第1学期 | 第2学期 | 第3学期 | 第4学期 | 第5学期 | 第6学期 |
|---|---|---|---|---|---|---|
| 原文周数标注 |  |  |  |  |  |  |
| 小计·公共必修课程｜学分 37｜学时 628 |  |  |  |  |  |  |
| 小计·公共选修课程｜学分 8｜学时 128 |  |  |  |  |  |  |
| 小计·专业群共享课程｜学分 7｜学时 110 |  |  |  |  |  |  |
| 小计·专业基础必修课程｜学分 8.5｜学时 142 |  |  |  |  |  |  |
| 小计·专业核心课程｜学分 42｜学时 672 |  |  |  |  |  |  |
| 小计·专业延展课程｜学分 6｜学时 96 |  |  |  |  |  |  |
| 小计·专业拓展课程｜学分 9｜学时 144 |  |  |  |  |  |  |
| 小计·专项实践课程｜学分 2.5｜学时 120 |  |  |  |  |  |  |
| 小计·综合技能课程｜学分 6｜学时 120 |  |  |  |  |  |  |
| 小计·企业实践教学｜学分 26｜学时 360 |  |  |  |  |  |  |
| 小计·双创就业 课程｜学分 2.5｜学时 44 |  |  |  |  |  |  |
| 小计·十大育人体系课程｜学分 14｜学时 224 |  |  |  |  |  |  |

> 来源：《2026级人工智能技术应用专业人才培养方案（创新班）.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_AI_INNOV#0009','MAJOR_AI_INNOV','9','就业 / 专插本 / 考编 三路径覆盖','9','9、就业 / 专插本 / 考编 三路径覆盖',2,NULL,NULL,'| 路径 | 覆盖度 | 依据（原文片段 / 检索结果） |
|---|---|---|
| 就业 | 充分覆盖 | 《2026级人工智能技术应用专业人才培养方案（创新班）.docx》表1 职业面向 + 岗位能力晋升表 + 核心岗位能力表 + 证书表；《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》课程与学期安排 |
| 专插本 / 专升本 | 部分覆盖 | 部分覆盖：原文仅提及「力和职业能力与素质。考核标准应与本专业学生上岗条件相结合，与相对应的职业资格证书、专本衔接、专插本、自考相沟通等相对接。」；报名条件 / 考试科目 / 名额 / 日期 / 对接院校未提供。 |
| 考编 | 未覆盖 | 本次两册原文未检索到公务员 / 事业单位编制 / 考编相关表述。 |

**引用口径**：涉及日期、报名条件、名额、政策条款时，须注明《2026级人工智能技术应用专业人才培养方案（创新班）.docx》与制定日期 2026年5月30日；政策类回答固定结尾：以上信息来自《2026级人工智能技术应用专业人才培养方案（创新班）.docx》，生效日期〔2026年5月30日（制定日期，文件未标注生效日期）〕，请以官方最新通知为准。

> 来源：《2026级人工智能技术应用专业人才培养方案（创新班）.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》；文件内标注制定日期 2026年5月30日。',633,'KB_MAJOR_510209_S6');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_AI_INNOV#0009','MAJOR_AI_INNOV','9、就业 / 专插本 / 考编 三路径覆盖','| 路径 | 覆盖度 | 依据（原文片段 / 检索结果） |
|---|---|---|
| 就业 | 充分覆盖 | 《2026级人工智能技术应用专业人才培养方案（创新班）.docx》表1 职业面向 + 岗位能力晋升表 + 核心岗位能力表 + 证书表；《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》课程与学期安排 |
| 专插本 / 专升本 | 部分覆盖 | 部分覆盖：原文仅提及「力和职业能力与素质。考核标准应与本专业学生上岗条件相结合，与相对应的职业资格证书、专本衔接、专插本、自考相沟通等相对接。」；报名条件 / 考试科目 / 名额 / 日期 / 对接院校未提供。 |
| 考编 | 未覆盖 | 本次两册原文未检索到公务员 / 事业单位编制 / 考编相关表述。 |

**引用口径**：涉及日期、报名条件、名额、政策条款时，须注明《2026级人工智能技术应用专业人才培养方案（创新班）.docx》与制定日期 2026年5月30日；政策类回答固定结尾：以上信息来自《2026级人工智能技术应用专业人才培养方案（创新班）.docx》，生效日期〔2026年5月30日（制定日期，文件未标注生效日期）〕，请以官方最新通知为准。

> 来源：《2026级人工智能技术应用专业人才培养方案（创新班）.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_AI_INNOV#0010','MAJOR_AI_INNOV','10','来源登记与生效口径','10','10、来源登记与生效口径',2,NULL,NULL,'| 项 | 内容 |
|---|---|
| 知识库分册 | AII_人工智能技术应用（创新班）.md |
| 来源包 | 2026级信息学院人才培养方案-人工智能.zip |
| 源文件 A（培养方案） | 2026级人工智能技术应用专业人才培养方案（创新班）.docx |
| 源文件 B（教学进程表） | 2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm |
| 制定日期（文件内标注） | 2026年5月30日 |
| 生效日期 | 文件未标注；按制定日期口径记录 |
| 生效说明 | 2026 级适用；文件未标注生效日期（制定日期 2026年5月30日） |
| 清洗日期 | 2026-11-16 |
| doc_id | MAJOR_AI_INNOV |
| kb_variable | KB_MAJOR_510209（与普通版共用变量，班型区分） |

> 来源：《2026级人工智能技术应用专业人才培养方案（创新班）.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》；文件内标注制定日期 2026年5月30日。',502,'KB_MAJOR_510209_S6');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_AI_INNOV#0010','MAJOR_AI_INNOV','10、来源登记与生效口径','| 项 | 内容 |
|---|---|
| 知识库分册 | AII_人工智能技术应用（创新班）.md |
| 来源包 | 2026级信息学院人才培养方案-人工智能.zip |
| 源文件 A（培养方案） | 2026级人工智能技术应用专业人才培养方案（创新班）.docx |
| 源文件 B（教学进程表） | 2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm |
| 制定日期（文件内标注） | 2026年5月30日 |
| 生效日期 | 文件未标注；按制定日期口径记录 |
| 生效说明 | 2026 级适用；文件未标注生效日期（制定日期 2026年5月30日） |
| 清洗日期 | 2026-11-16 |
| doc_id | MAJOR_AI_INNOV |
| kb_variable | KB_MAJOR_510209（与普通版共用变量，班型区分） |

> 来源：《2026级人工智能技术应用专业人才培养方案（创新班）.docx》《2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO idx_entry (entry_id,system,doc_id,file_name,section,title,category,topic,scope,source_level,source,effective_from,verified_at,tags,related,kb_variable,group_code,table_hint,canvas_node,entry_version) VALUES ('major-aii-2026','profession','MAJOR_AI_INNOV','AII_人工智能技术应用（创新班）.md','（整册）','人工智能技术应用（创新班）（2026级）培养方案与教学进程表','专业','专业培养','本校信息学院','官方','2026级人工智能技术应用专业人才培养方案（创新班）.docx + 2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm','2026年5月30日（制定日期）','2026-11-16','["专业", "人工智能技术应用（创新班）", "510209", "培养方案", "教学进程表"]','["2026级人工智能技术应用专业人才培养方案（创新班）.docx", "2026级人工智能技术应用专业人才培养方案教学进程表（三年制）创新班.xlsm"]','KB_MAJOR_510209','B-学院','maj_major,maj_course,maj_semester_course,maj_certificate,maj_career_orientation,maj_path_coverage','FLOW-24-F','v1.3');
INSERT OR REPLACE INTO gov_doc (doc_id,doc_name,layer_code,file_name,kb_variable,doc_version,compiled_date,effective_note,char_len,section_cnt,note) VALUES ('MAJOR_IOT','路书 · 物联网应用技术专业知识库','MAJOR','2026级物联网应用技术专业人才培养方案.docx + 2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm','KB_MAJOR_510102','清洗整合版 v1.3','2026-11-16','2026 级适用；文件未标注生效日期（制定日期 2026年5月30日）',13384,10,'源A 培养方案 + 源B 教学进程表；来源包：08 2026级物联网应用技术专业人才培养方案（三年制）.rar；制定人 李春旺；审核人 王珂');
INSERT OR REPLACE INTO gov_source (src_id,doc_id,src_type,src_name,src_url,published_at,stat_period,note) VALUES ('SRC-V13-IOT-A','MAJOR_IOT','官方','2026级物联网应用技术专业人才培养方案.docx',NULL,'2026年5月30日','2026 级','来源包：08 2026级物联网应用技术专业人才培养方案（三年制）.rar');
INSERT OR REPLACE INTO gov_source (src_id,doc_id,src_type,src_name,src_url,published_at,stat_period,note) VALUES ('SRC-V13-IOT-B','MAJOR_IOT','官方','2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm',NULL,'2026年5月30日','2026 级','来源包：08 2026级物联网应用技术专业人才培养方案（三年制）.rar');
INSERT OR REPLACE INTO maj_major (major_id,name,major_code,kb_variable,category_code,category_name,sub_category,group_name,duration,entry_req,college_name,grad_credit,grad_hours,cert_req,practice_ratio,effective_note,compiled_by,compiled_date,doc_id) VALUES ('IOT','物联网应用技术','510102','KB_MAJOR_510102','51','电子与信息大类 51','电子信息类5101',NULL,'三年','普通高中毕业生、中等职业学校毕业生或同等学历者。','信息学院',167.0,2766.0,'原则上须在本校就读期间获得至少1个职业技能等级证书或职业资格证书',NULL,'2026 级适用；文件未标注生效日期（制定日期 2026年5月30日）','李春旺','2026年5月30日','MAJOR_IOT');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('IOT','专业名称','物联网应用技术','2026级物联网应用技术专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('IOT','专业代码','510102','2026级物联网应用技术专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('IOT','所属大类','电子与信息大类 51','2026级物联网应用技术专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('IOT','所属专业类','电子信息类5101','2026级物联网应用技术专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('IOT','专业群','原文未标注','2026级物联网应用技术专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('IOT','类型','三年制高职','2026级物联网应用技术专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('IOT','学制','三年','2026级物联网应用技术专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('IOT','入学要求','普通高中毕业生、中等职业学校毕业生或同等学历者。','2026级物联网应用技术专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('IOT','所属学院','信息学院','2026级物联网应用技术专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('IOT','制定人','李春旺','2026级物联网应用技术专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('IOT','审核人','王珂','2026级物联网应用技术专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('IOT','制定日期','2026年5月30日','2026级物联网应用技术专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('IOT','毕业学分 / 学时','不低于167学分，2766学时；参加6个月岗位实习，且考核合格。','2026级物联网应用技术专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('IOT','证书要求','原则上须在本校就读期间获得至少1个职业技能等级证书或职业资格证书','2026级物联网应用技术专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('IOT','来源文件','2026级物联网应用技术专业人才培养方案.docx + 2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm','2026级物联网应用技术专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('IOT','生效说明','2026 级适用；文件未标注生效日期（制定日期 2026年5月30日）','2026级物联网应用技术专业人才培养方案.docx');
INSERT INTO maj_career_orientation (id,major_id,position_group,job_category,cert_hint) VALUES (NULL,'IOT','物联网系统设备安装与调试； 物联网系统运行管理与维护； 物联网系统应用软件开发； 物联网项目规划和管理； 人工智能训练师。','嵌入式系统设计工程技术人员（2-02-10-06）； 物联网安装调试员（6-25-04-09）； 信息通讯网络运行管理人员 （4-04-04）； 软件与信息技术服务人员 （4-04-05）。','选考证书有： 1.物联网系统开发应用等级证书； 2.国家应急管理部特种作业操作证（低压工）； 3.物联网技术工程师证书； 4.人工智能训练师（数据标注员）。');
INSERT INTO maj_position_ladder (id,major_id,seq,direction,entry_position,develop_position) VALUES (NULL,'IOT','1','物联网应用系统集成工程师','物联网应用系统集成技术员','物联网应用系统集成项目经 理');
INSERT INTO maj_position_ladder (id,major_id,seq,direction,entry_position,develop_position) VALUES (NULL,'IOT','2','物联网智能产品开发工程师','物联网智能产品开发技术员/人工智能训练师（数据标注员）','物联网智能产品开发项目经 理/人工智能训练师数据标注经理');
INSERT INTO maj_position_ladder (id,major_id,seq,direction,entry_position,develop_position) VALUES (NULL,'IOT','3','物联网智能产品技 术服务工程师/物 联网智能设备运维 工程师','物联网智能产品技术服务技术员/物联网智能设备运维技术员','物联网智能产品技术服务部 门经理/物联网智能设备运维经理');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'IOT','1.物联网应用系统集成开发','1-1-1 物联网简单应用系统组网通信仿真设计方法，实现硬件集成、软件集成和网络集成 1-1-2 物联网简 单应用系统工作原理和设备选型方法 1-1-3 物联网简单应用系统组网通信方案设计方法');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'IOT','2. 物联网智能产品开发','2-1-1 物联网产品电路原理仿真设计方法和PCB 设计方法 2-1-2 物联网产品软件设计方法 2-1-3 能进行智能终端产品硬件选型与调试');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'IOT','3.物联网智能产品技术服务/物联网系统与设备运维','3-1-1 物联网产品/设备安装与调试方法 3-1-2 物联网产品/设备技术服务');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'IOT','3.物联网智能产品技术服务/物联网系统与设备运维','3-2-1 系统数据备份、软件升级 3-2-2 设备管理、故障排除');
INSERT OR REPLACE INTO maj_certificate (cert_id,major_id,seq,cert_name,issuer,cert_level,note) VALUES ('IOT-CERT01','IOT','1','人工智能训练师','广州华南商贸职业学院','四级','来源：《2026级物联网应用技术专业人才培养方案.docx》表「职业技能等级证书或职业资格证书」；制定日期 2026年5月30日');
INSERT OR REPLACE INTO maj_certificate (cert_id,major_id,seq,cert_name,issuer,cert_level,note) VALUES ('IOT-CERT02','IOT','2','物联网技术工程师证书','工信部教育与考试中心','中级','来源：《2026级物联网应用技术专业人才培养方案.docx》表「职业技能等级证书或职业资格证书」；制定日期 2026年5月30日');
INSERT OR REPLACE INTO maj_certificate (cert_id,major_id,seq,cert_name,issuer,cert_level,note) VALUES ('IOT-CERT03','IOT','3','物联网系统开发应用','广东劳动学会职业能力评价中心','中级','来源：《2026级物联网应用技术专业人才培养方案.docx》表「职业技能等级证书或职业资格证书」；制定日期 2026年5月30日');
INSERT OR REPLACE INTO maj_certificate (cert_id,major_id,seq,cert_name,issuer,cert_level,note) VALUES ('IOT-CERT04','IOT','4','特种作业操作证 （低压电工）','国家应急管理部','低压电工上岗证','来源：《2026级物联网应用技术专业人才培养方案.docx》表「职业技能等级证书或职业资格证书」；制定日期 2026年5月30日');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'IOT','通识课程平台','公共必修课程','思想道德与法治、毛泽东思想和中国特色社会主义理论体系概论、习近平新时代中国特色社会主义思想概论、四史（选学一门）、形势与政策（含廉洁修身）、体育（一至四）、大学生心理健康教育、中华优秀传统文化、劳动教育、军事理论、高职英语（一、二）、国家安全教育、人工智能导论、走在前列的广东实践、新时代实践教育');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'IOT','通识课程平台','公共选修课程','美育、节能减排、绿色环保、金融知识、社会责任、危机干预、健康导航、艺术赏析等课程');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'IOT','专业课程平台','专业群共享课程','编程基础、网络技术基础');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'IOT','专业课程平台','专业基础必修 课程','电工电子技术、Linux系统管理、物联网互联应用与法律法规、物联网综合布线技术');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'IOT','专业课程平台','专业核心课程','传感网应用开发基础、传感网应用开发进阶、智能终端产品PCB设计、STM32应用开发、HarmonyOS嵌入式系统应用开发基础、HarmonyOS嵌入式系统应用开发进阶');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'IOT','专业课程平台','专业延展课程','单片机应用与传感器、物联网工程项目管理、人工智能训练师考证');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'IOT','专业课程平台','专业拓展课程','数据库技术应用、AI+Web 前端开发基础、Python语言程序设计、智能体开发与实践、IT产品营销、物联网云平台应用、物联网设备装调与维护、移动应用开发');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'IOT','实践课程平台','专项实践课程','入学教育与专业概论、军事实践');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'IOT','实践课程平台','综合技能课程','物联网应用项目实训、传感网综合应用项目实训、嵌入式综合应用项目实训');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'IOT','实践课程平台','企业实践教学 课程','专业认知、认识实习、岗位实习');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'IOT','就业与育人体系平台','双创就业课程','创新创业通识课程、就业与职业规划、职场分享');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'IOT','就业与育人体系平台','十大育人体系 课程','“三全育人、五育并举”十大育人体系课程');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26GC060001','IOT','26GC060001','思想道德与法治','通识课程平台 / 公共必修课程',3.0,48.0,48.0,0.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',1,'IOT-26GC060001','思想道德与法治','公共必修课程','2/12W',3.0,48.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',2,'IOT-26GC060001','思想道德与法治','公共必修课程','2/12W',3.0,48.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26GC060002','IOT','26GC060002','毛泽东思想和中国特色社会主义理论体系概论','通识课程平台 / 公共必修课程',2.0,28.0,28.0,0.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',3,'IOT-26GC060002','毛泽东思想和中国特色社会主义理论体系概论','公共必修课程','2/14W',2.0,28.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'IOT','考试课','3','毛泽东思想和中国特色社会主义理论体系概论','2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26GC060002');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26GC060003','IOT','26GC060003','习近平新时代中国特色社会主义思想概论','通识课程平台 / 公共必修课程',3.0,44.0,44.0,0.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',4,'IOT-26GC060003','习近平新时代中国特色社会主义思想概论','公共必修课程','4/11W',3.0,44.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26GC060004','IOT','26GC060004','形势与政策','通识课程平台 / 公共必修课程',1.0,48.0,24.0,24.0,'考查',0,0,'★1｜来源：《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',1,'IOT-26GC060004','形势与政策','公共必修课程','2/4W',1.0,48.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',2,'IOT-26GC060004','形势与政策','公共必修课程','2/4W',1.0,48.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',3,'IOT-26GC060004','形势与政策','公共必修课程','2/4W',1.0,48.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',4,'IOT-26GC060004','形势与政策','公共必修课程','2/4W',1.0,48.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',5,'IOT-26GC060004','形势与政策','公共必修课程','2/4W',1.0,48.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',6,'IOT-26GC060004','形势与政策','公共必修课程','2/4W',1.0,48.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26GC060005','IOT','26GC060005','四史（选学1门课程）','通识课程平台 / 公共必修课程',1.0,16.0,10.0,6.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',1,'IOT-26GC060005','四史（选学1门课程）','公共必修课程','2/4W',1.0,16.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',2,'IOT-26GC060005','四史（选学1门课程）','公共必修课程','2/4W',1.0,16.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26GC030001','IOT','26GC030001','体育与健康一','通识课程平台 / 公共必修课程',1.5,26.0,4.0,22.0,'考查',0,0,'★2｜来源：《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',1,'IOT-26GC030001','体育与健康一','公共必修课程','2/13W',1.5,26.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26GC030002','IOT','26GC030002','体育与健康二','通识课程平台 / 公共必修课程',2.0,32.0,4.0,28.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',2,'IOT-26GC030002','体育与健康二','公共必修课程','2/16W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26GC030003','IOT','26GC030003','体育与健康三','通识课程平台 / 公共必修课程',1.5,26.0,4.0,22.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',3,'IOT-26GC030003','体育与健康三','公共必修课程','2/13W',1.5,26.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26GC030004','IOT','26GC030004','体育与健康四','通识课程平台 / 公共必修课程',1.5,24.0,4.0,20.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',4,'IOT-26GC030004','体育与健康四','公共必修课程','2/12W',1.5,24.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26GC000001','IOT','26GC000001','大学生心理健康教育','通识课程平台 / 公共必修课程',2.0,32.0,12.0,20.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',1,'IOT-26GC000001','大学生心理健康教育','公共必修课程','2/4W',2.0,32.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',2,'IOT-26GC000001','大学生心理健康教育','公共必修课程','2/4W',2.0,32.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',3,'IOT-26GC000001','大学生心理健康教育','公共必修课程','2/4W',2.0,32.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',4,'IOT-26GC000001','大学生心理健康教育','公共必修课程','2/4W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26GC030005','IOT','26GC030005','中华优秀传统文化','通识课程平台 / 公共必修课程',1.5,24.0,20.0,4.0,'考查',0,0,'★3｜来源：《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',2,'IOT-26GC030005','中华优秀传统文化','公共必修课程','2/12W',1.5,24.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26GC030006','IOT','26GC030006','劳动教育','通识课程平台 / 公共必修课程',1.0,20.0,4.0,16.0,'考查',0,0,'★4｜来源：《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',1,'IOT-26GC030006','劳动教育','公共必修课程','2/2W',1.0,20.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',2,'IOT-26GC030006','劳动教育','公共必修课程','2/8W',1.0,20.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26GC000002','IOT','26GC000002','军事理论','通识课程平台 / 公共必修课程',2.0,36.0,16.0,20.0,'考查',0,0,'★5｜来源：《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',1,'IOT-26GC000002','军事理论','公共必修课程','4/9W',2.0,36.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26GC060006','IOT','26GC060006','国家安全教育','通识课程平台 / 公共必修课程',1.0,16.0,8.0,8.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',1,'IOT-26GC060006','国家安全教育','公共必修课程','8/T',1.0,16.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',2,'IOT-26GC060006','国家安全教育','公共必修课程','8/T',1.0,16.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26GC030007','IOT','26GC030007','高职英语一','通识课程平台 / 公共必修课程',3.0,52.0,36.0,16.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',1,'IOT-26GC030007','高职英语一','公共必修课程','4/13W',3.0,52.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'IOT','考试课','1','高职英语一','2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26GC030007');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26GC030008','IOT','26GC030008','高职英语二','通识课程平台 / 公共必修课程',4.0,60.0,44.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',2,'IOT-26GC030008','高职英语二','公共必修课程','4/15W',4.0,60.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26GC010001','IOT','26GC010001','人工智能导论','通识课程平台 / 公共必修课程',3.0,48.0,10.0,38.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',1,'IOT-26GC010001','人工智能导论','公共必修课程','4/12W',3.0,48.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26GC060007','IOT','26GC060007','走在前列的广东实践','通识课程平台 / 公共必修课程',1.0,16.0,12.0,4.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',4,'IOT-26GC060007','走在前列的广东实践','公共必修课程','2/8W',1.0,16.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26GC060008','IOT','26GC060008','新时代实践教育','通识课程平台 / 公共必修课程',2.0,32.0,16.0,16.0,NULL,0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',4,'IOT-26GC060008','新时代实践教育','公共必修课程','2/16w',2.0,32.0,NULL);
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26GE000001','IOT','26GE000001','公共选修1','通识课程平台 / 公共选修课程',2.0,32.0,16.0,16.0,'考查',0,0,'美育、节能减排、绿色环保、金融知识、社会责任、危机干预、健康导航、艺术赏析等课程｜来源：《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',2,'IOT-26GE000001','公共选修1','公共选修课程','2/16W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26GE000002','IOT','26GE000002','公共选修2','通识课程平台 / 公共选修课程',2.0,32.0,16.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',3,'IOT-26GE000002','公共选修2','公共选修课程','2/16W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26GE000003','IOT','26GE000003','公共选修3','通识课程平台 / 公共选修课程',2.0,32.0,16.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',4,'IOT-26GE000003','公共选修3','公共选修课程','2/16W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26GE000004','IOT','26GE000004','公共选修4','通识课程平台 / 公共选修课程',2.0,32.0,16.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',5,'IOT-26GE000004','公共选修4','公共选修课程','4/8W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26SM010901','IOT','26SM010901','编程基础','专业课程平台 / 专业群共享课程',5.0,78.0,32.0,46.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',1,'IOT-26SM010901','编程基础','专业群共享课程','6/13w',5.0,78.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'IOT','考试课','1','编程基础','2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26SM010901');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26SM010902','IOT','26SM010902','网络技术基础','专业课程平台 / 专业群共享课程',2.0,32.0,16.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',2,'IOT-26SM010902','网络技术基础','专业群共享课程','2/16W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26SM010601','IOT','26SM010601','电工电子技术','专业课程平台 / 专业基础必修课程',3.0,52.0,40.0,12.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',1,'IOT-26SM010601','电工电子技术','专业基础必修课程','4/13w',3.0,52.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'IOT','考试课','1','电工电子技术','2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26SM010601');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26SM010602','IOT','26SM010602','Linux系统管理','专业课程平台 / 专业基础必修课程',1.5,26.0,10.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',1,'IOT-26SM010602','Linux系统管理','专业基础必修课程','2/13w',1.5,26.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26SM010603','IOT','26SM010603','物联网互联应用与法律法规','专业课程平台 / 专业基础必修课程',1.5,26.0,16.0,10.0,'考查',0,0,'人文社科课程｜来源：《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',1,'IOT-26SM010603','物联网互联应用与法律法规','专业基础必修课程','2/13w',1.5,26.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26SM010604','IOT','26SM010604','物联网综合布线技术','专业课程平台 / 专业基础必修课程',4.0,64.0,28.0,36.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',2,'IOT-26SM010604','物联网综合布线技术','专业基础必修课程','4/16W',4.0,64.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'IOT','考试课','2','物联网综合布线技术','2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26SM010604');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26SI010601','IOT','26SI010601','传感网应用开发基础','专业课程平台 / 专业核心课程',4.0,64.0,32.0,32.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',3,'IOT-26SI010601','传感网应用开发基础','专业核心课程','8/8W',4.0,64.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26SI010602','IOT','26SI010602','传感网应用开发进阶','专业课程平台 / 专业核心课程',6.0,96.0,48.0,48.0,'考试',1,1,'技能竞赛｜来源：《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',3,'IOT-26SI010602','传感网应用开发进阶','专业核心课程','12/8W',6.0,96.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'IOT','技能竞赛','3','传感网应用开发进阶','2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26SI010602');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26SI010603','IOT','26SI010603','智能终端产品PCB设计','专业课程平台 / 专业核心课程',6.0,96.0,32.0,64.0,'考试',1,1,'技能竞赛｜来源：《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',3,'IOT-26SI010603','智能终端产品PCB设计','专业核心课程','6/16W',6.0,96.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'IOT','技能竞赛','3','智能终端产品PCB设计','2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26SI010603');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26SI010604','IOT','26SI010604','STM32应用开发','专业课程平台 / 专业核心课程',6.0,96.0,40.0,56.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',4,'IOT-26SI010604','STM32应用开发','专业核心课程','6/16W',6.0,96.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'IOT','考试课','4','STM32应用开发','2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26SI010604');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26SI010605','IOT','26SI010605','HarmonyOS嵌入式系统应用开发基础','专业课程平台 / 专业核心课程',4.0,64.0,32.0,32.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',4,'IOT-26SI010605','HarmonyOS嵌入式系统应用开发基础','专业核心课程','8/8W',4.0,64.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26SI010606','IOT','26SI010606','HarmonyOS嵌入式系统应用开发进阶','专业课程平台 / 专业核心课程',5.0,80.0,32.0,48.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',4,'IOT-26SI010606','HarmonyOS嵌入式系统应用开发进阶','专业核心课程','10/8W',5.0,80.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'IOT','考试课','4','HarmonyOS嵌入式系统应用开发进阶','2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26SI010606');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26ST010601','IOT','26ST010601','单片机应用与传感器','专业课程平台 / 专业延展课程',6.0,96.0,32.0,64.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',2,'IOT-26ST010601','单片机应用与传感器','专业延展课程','6/16W',6.0,96.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'IOT','考试课','2','单片机应用与传感器','2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26ST010601');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26ST010602','IOT','26ST010602','物联网工程项目管理','专业课程平台 / 专业延展课程',2.0,32.0,20.0,12.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',3,'IOT-26ST010602','物联网工程项目管理','专业延展课程','2/16W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26ST010603','IOT','26ST010603','人工智能训练师考证','专业课程平台 / 专业延展课程',2.0,32.0,12.0,20.0,'考试',1,0,'考证｜来源：《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',4,'IOT-26ST010603','人工智能训练师考证','专业延展课程','2/16W',2.0,32.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'IOT','考证课','4','人工智能训练师考证','2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26ST010603');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26SE010601','IOT','26SE010601','数据库技术应用','专业课程平台 / 专业拓展课程',4.0,64.0,24.0,40.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',2,'IOT-26SE010601','数据库技术应用','专业拓展课程','4/16w',4.0,64.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'IOT','考试课','2','数据库技术应用','2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26SE010601');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26SE010602','IOT','26SE010602','Python语言程序设计','专业课程平台 / 专业拓展课程',4.0,64.0,32.0,32.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',3,'IOT-26SE010602','Python语言程序设计','专业拓展课程','4/16W',4.0,64.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26SE010603','IOT','26SE010603','IT产品营销','专业课程平台 / 专业拓展课程',2.5,40.0,20.0,20.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',5,'IOT-26SE010603','IT产品营销','专业拓展课程','4/10W',2.5,40.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26SE010604','IOT','26SE010604','物联网设备装调与维护','专业课程平台 / 专业拓展课程',2.5,40.0,12.0,28.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',5,'IOT-26SE010604','物联网设备装调与维护','专业拓展课程','4/10W',2.5,40.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26PC000001','IOT','26PC000001','入学教育与专业概论','实践课程平台 / 专项实践课程',0.5,8.0,8.0,0.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',1,'IOT-26PC000001','入学教育与专业概论','专项实践课程','2/T',0.5,8.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',2,'IOT-26PC000001','入学教育与专业概论','专项实践课程','2/T',0.5,8.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',3,'IOT-26PC000001','入学教育与专业概论','专项实践课程','2/T',0.5,8.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',4,'IOT-26PC000001','入学教育与专业概论','专项实践课程','2/T',0.5,8.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26PC000002','IOT','26PC000002','军事实践','实践课程平台 / 专项实践课程',2.0,112.0,0.0,112.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',1,'IOT-26PC000002','军事实践','专项实践课程','3W',2.0,112.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26PW010601','IOT','26PW010601','物联网应用项目实训','实践课程平台 / 综合技能课程',2.0,40.0,NULL,40.0,NULL,0,0,'专周实训1｜来源：《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',2,'IOT-26PW010601','物联网应用项目实训','综合技能课程','2W',2.0,40.0,NULL);
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'IOT','实习节点','2','物联网应用项目实训','2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26PW010601');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26PW010602','IOT','26PW010602','传感网综合应用项目实训','实践课程平台 / 综合技能课程',2.0,40.0,NULL,40.0,NULL,0,0,'专周实训2｜来源：《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',3,'IOT-26PW010602','传感网综合应用项目实训','综合技能课程','2W',2.0,40.0,NULL);
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'IOT','实习节点','3','传感网综合应用项目实训','2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26PW010602');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26PW010603','IOT','26PW010603','嵌入式综合应用项目实训','实践课程平台 / 综合技能课程',2.0,40.0,NULL,40.0,NULL,0,0,'专周实训3｜来源：《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',4,'IOT-26PW010603','嵌入式综合应用项目实训','综合技能课程','2W',2.0,40.0,NULL);
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'IOT','实习节点','4','嵌入式综合应用项目实训','2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26PW010603');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26PB000001','IOT','26PB000001','专业认知','实践课程平台 / 企业实践教学',0.5,8.0,NULL,8.0,'考查',0,0,'在1门核心课程中安排课时｜来源：《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',1,'IOT-26PB000001','专业认知','企业实践教学','8/T',0.5,8.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26PB000002','IOT','26PB000002','认识实习','实践课程平台 / 企业实践教学',1.0,16.0,NULL,16.0,'考查',0,0,'在2门核心课程中安排课时｜来源：《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',2,'IOT-26PB000002','认识实习','企业实践教学','8/T',1.0,16.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',3,'IOT-26PB000002','认识实习','企业实践教学','8/T',1.0,16.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26PB000003','IOT','26PB000003','岗位实习','实践课程平台 / 企业实践教学',26.0,360.0,0.0,360.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',5,'IOT-26PB000003','岗位实习','企业实践教学','6W',26.0,360.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',6,'IOT-26PB000003','岗位实习','企业实践教学','20W',26.0,360.0,'考查');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'IOT','岗位实习','5','岗位实习','2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26PB000003');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26EC000001','IOT','26EC000001','创新创业通识课程','就业与育人体系平台 / 双创就业
课程',1.0,16.0,8.0,8.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',1,'IOT-26EC000001','创新创业通识课程','双创就业
课程','2/4W',1.0,16.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',2,'IOT-26EC000001','创新创业通识课程','双创就业
课程','2/4W',1.0,16.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26EC000002','IOT','26EC000002','就业与职业规划','就业与育人体系平台 / 双创就业
课程',1.0,20.0,4.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',1,'IOT-26EC000002','就业与职业规划','双创就业
课程','2/6W',1.0,20.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',4,'IOT-26EC000002','就业与职业规划','双创就业
课程','2/4W',1.0,20.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26EC000003','IOT','26EC000003','职场分享','就业与育人体系平台 / 双创就业
课程',0.5,8.0,NULL,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',3,'IOT-26EC000003','职场分享','双创就业
课程','2/4W',0.5,8.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26ES000001','IOT','26ES000001','文化育人','就业与育人体系平台 / 十大育人体系课程',1.5,24.0,16.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',1,'IOT-26ES000001','文化育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',2,'IOT-26ES000001','文化育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',3,'IOT-26ES000001','文化育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',4,'IOT-26ES000001','文化育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',5,'IOT-26ES000001','文化育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26ES000002','IOT','26ES000002','管理育人','就业与育人体系平台 / 十大育人体系课程',2.5,40.0,8.0,32.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',1,'IOT-26ES000002','管理育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',2,'IOT-26ES000002','管理育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',3,'IOT-26ES000002','管理育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',4,'IOT-26ES000002','管理育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',5,'IOT-26ES000002','管理育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26ES000003','IOT','26ES000003','服务育人','就业与育人体系平台 / 十大育人体系课程',1.0,16.0,8.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',1,'IOT-26ES000003','服务育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',2,'IOT-26ES000003','服务育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',3,'IOT-26ES000003','服务育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',4,'IOT-26ES000003','服务育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',5,'IOT-26ES000003','服务育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26ES000004','IOT','26ES000004','网络育人','就业与育人体系平台 / 十大育人体系课程',1.0,16.0,8.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',1,'IOT-26ES000004','网络育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',2,'IOT-26ES000004','网络育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',3,'IOT-26ES000004','网络育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',4,'IOT-26ES000004','网络育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',5,'IOT-26ES000004','网络育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26ES000005','IOT','26ES000005','科研育人','就业与育人体系平台 / 十大育人体系课程',1.5,24.0,8.0,16.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',1,'IOT-26ES000005','科研育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',2,'IOT-26ES000005','科研育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',3,'IOT-26ES000005','科研育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',4,'IOT-26ES000005','科研育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',5,'IOT-26ES000005','科研育人','十大育人体系课程','★',1.5,24.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26ES000006','IOT','26ES000006','课程育人','就业与育人体系平台 / 十大育人体系课程',1.0,16.0,8.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',1,'IOT-26ES000006','课程育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',2,'IOT-26ES000006','课程育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',3,'IOT-26ES000006','课程育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',4,'IOT-26ES000006','课程育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',5,'IOT-26ES000006','课程育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26ES000007','IOT','26ES000007','心理育人','就业与育人体系平台 / 十大育人体系课程',1.0,16.0,8.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',1,'IOT-26ES000007','心理育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',2,'IOT-26ES000007','心理育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',3,'IOT-26ES000007','心理育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',4,'IOT-26ES000007','心理育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',5,'IOT-26ES000007','心理育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26ES000008','IOT','26ES000008','实践育人','就业与育人体系平台 / 十大育人体系课程',2.5,40.0,24.0,16.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',1,'IOT-26ES000008','实践育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',2,'IOT-26ES000008','实践育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',3,'IOT-26ES000008','实践育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',4,'IOT-26ES000008','实践育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',5,'IOT-26ES000008','实践育人','十大育人体系课程','★',2.5,40.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26ES000009','IOT','26ES000009','资助育人','就业与育人体系平台 / 十大育人体系课程',1.0,16.0,8.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',1,'IOT-26ES000009','资助育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',2,'IOT-26ES000009','资助育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',3,'IOT-26ES000009','资助育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',4,'IOT-26ES000009','资助育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',5,'IOT-26ES000009','资助育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('IOT-26ES000010','IOT','26ES000010','组织育人','就业与育人体系平台 / 十大育人体系课程',1.0,16.0,8.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',1,'IOT-26ES000010','组织育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',2,'IOT-26ES000010','组织育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',3,'IOT-26ES000010','组织育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',4,'IOT-26ES000010','组织育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'IOT',5,'IOT-26ES000010','组织育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT OR REPLACE INTO maj_semester (major_id,semester,weeks_regular,weeks_practice,weeks_total,note) VALUES ('IOT',1,NULL,NULL,NULL,'原文 I5:N5 = ｜来源：《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO maj_semester (major_id,semester,weeks_regular,weeks_practice,weeks_total,note) VALUES ('IOT',2,NULL,NULL,NULL,'原文 I5:N5 = ｜来源：《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO maj_semester (major_id,semester,weeks_regular,weeks_practice,weeks_total,note) VALUES ('IOT',3,NULL,NULL,NULL,'原文 I5:N5 = ｜来源：《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO maj_semester (major_id,semester,weeks_regular,weeks_practice,weeks_total,note) VALUES ('IOT',4,NULL,NULL,NULL,'原文 I5:N5 = ｜来源：《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO maj_semester (major_id,semester,weeks_regular,weeks_practice,weeks_total,note) VALUES ('IOT',5,NULL,NULL,NULL,'原文 I5:N5 = ｜来源：《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO maj_semester (major_id,semester,weeks_regular,weeks_practice,weeks_total,note) VALUES ('IOT',6,NULL,NULL,NULL,'原文 I5:N5 = ｜来源：《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO maj_path_coverage (major_id,path,coverage,note,path_code) VALUES ('IOT','就业','充分覆盖','《2026级物联网应用技术专业人才培养方案.docx》表1/晋升表/能力表/证书表 + 《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》课程与学期安排','PATH-EMP');
INSERT OR REPLACE INTO maj_path_coverage (major_id,path,coverage,note,path_code) VALUES ('IOT','专插本 / 专升本','未覆盖','未覆盖：本次两册原文未检索到专插本 / 专升本 / 专本衔接 / 自考相沟通相关表述。','PATH-UPG');
INSERT OR REPLACE INTO maj_path_coverage (major_id,path,coverage,note,path_code) VALUES ('IOT','考编','未覆盖','本次两册原文未检索到公务员 / 事业单位编制 / 考编相关表述。','PATH-GOV');
INSERT INTO maj_data_issue (id,major_id,issue_no,issue,handling) VALUES (NULL,'IOT','IOT-I01','教学进程表中仅 D 列有课程名、无课程代码的备选课程行（专业拓展课程）未作为独立课程入库，原文保留在册 §7。','按原文保留，不推测、不补写');
INSERT INTO maj_data_issue (id,major_id,issue_no,issue,handling) VALUES (NULL,'IOT','IOT-I02','小计 / 合计行未作为课程入库；学分、学时、周学时原文保留在册 §8。','按原文保留，不推测、不补写');
INSERT INTO maj_data_issue (id,major_id,issue_no,issue,handling) VALUES (NULL,'IOT','IOT-I03','各学期周数按原文 I5:N5 的「x+yW」拆分为两个数字并求和，未对口径作定性解释。','按原文保留，不推测、不补写');
INSERT INTO maj_data_issue (id,major_id,issue_no,issue,handling) VALUES (NULL,'IOT','IOT-I04','文件未标注生效日期，仅标注制定日期 2026年5月30日；所有引用按制定日期口径标注。','按原文保留，不推测、不补写');
INSERT INTO maj_data_issue (id,major_id,issue_no,issue,handling) VALUES (NULL,'IOT','IOT-I05','表1 表头为「主要岗位类别（或技术领域）」，与其余册「主要岗位群或技术领域」不同，按原文入库。','按原文保留，不推测、不补写');
INSERT OR IGNORE INTO fact_major (major_name,college_id,major_code,is_key,is_hot,tags,tuition_note,note,doc_id,college_basis,college_confirmed) VALUES ('物联网应用技术','C01','510102',0,0,'2026级培养方案',NULL,'来源：《2026级物联网应用技术专业人才培养方案.docx》+《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》','MAJOR_IOT','《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》A2 行 所属学院=信息学院',1);
INSERT OR REPLACE INTO act_major_position (mp_id,college_name,major_name,positions_text,has_national_standard,note,doc_id) VALUES ('IOT-MP01','信息学院','物联网应用技术','物联网系统设备安装与调试； 物联网系统运行管理与维护； 物联网系统应用软件开发； 物联网项目规划和管理； 人工智能训练师。；物联网应用系统集成工程师：物联网应用系统集成技术员→物联网应用系统集成项目经 理；物联网智能产品开发工程师：物联网智能产品开发技术员/人工智能训练师（数据标注员）→物联网智能产品开发项目经 理/人工智能训练师数据标注经理；物联网智能产品技 术服务工程师/物 联网智能设备运维 工程师：物联网智能产品技术服务技术员/物联网智能设备运维技术员→物联网智能产品技术服务部 门经理/物联网智能设备运维经理','原文未标注','来源：《2026级物联网应用技术专业人才培养方案.docx》表1/岗位能力晋升表；制定日期 2026年5月30日；岗位职责与薪资原文未给出','MAJOR_IOT');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_IOT#0001','MAJOR_IOT','1','专业概况','1','1、专业概况',2,NULL,NULL,'| 项目 | 内容 | 来源 |
|---|---|---|
| 专业名称 | 物联网应用技术 | 《2026级物联网应用技术专业人才培养方案.docx》二、专业名称、代码及所属专业群 |
| 专业代码 | 510102 | 《2026级物联网应用技术专业人才培养方案.docx》二 / 《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》A2 行 |
| 所属专业大类 | 电子与信息大类 51 | 《2026级物联网应用技术专业人才培养方案.docx》表1 职业面向分析表 |
| 所属专业类 | 电子信息类5101 | 《2026级物联网应用技术专业人才培养方案.docx》表1 职业面向分析表 |
| 类型 | 三年制高职 | 《2026级物联网应用技术专业人才培养方案.docx》封面 |
| 学制 | 三年 | 《2026级物联网应用技术专业人才培养方案.docx》四、学制 |
| 入学要求 | 普通高中毕业生、中等职业学校毕业生或同等学历者。 | 《2026级物联网应用技术专业人才培养方案.docx》三、入学要求 |
| 专业群 | 原文未标注 | 《2026级物联网应用技术专业人才培养方案.docx》二、专业名称、代码及所属专业群 |
| 所属学院 | 信息学院 | 《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》A2 行 |
| 制定人 / 审核人 | 李春旺 / 王珂 | 《2026级物联网应用技术专业人才培养方案.docx》封面表 |
| 制定日期 | 2026年5月30日 | 《2026级物联网应用技术专业人才培养方案.docx》封面表 |
| 毕业学分 / 学时 | 不低于167学分，2766学时；参加6个月岗位实习，且考核合格。 | 《2026级物联网应用技术专业人才培养方案.docx》八、毕业学分 |
| 证书要求 | 原则上须在本校就读期间获得至少1个职业技能等级证书或职业资格证书 | 《2026级物联网应用技术专业人才培养方案.docx》八、毕业学分 |

**培养目标（原文）**

本专业以立德树人为根本，培养能够践行社会主义核心价值观，传承技能文明，德智体美劳全面发展，具有一定的科学文化水平，良好的人文素养、科学素养、数字素养、职业道德、创新意识，爱岗敬业的职业精神和精益求精的工匠精神，较强的就业创业能力和可持续发展的能力，掌握本专业知识和技术技能，具备职业综合素质和行动能力，面向软件和信息技术服务业，计算机、通信和其他电子设备制造业等行业的物联网安装调试员、物联网工程技术人员、计算机网络工程技术人员、计算机硬件工程技术人员、嵌入式系统设计工程技术人员等职业，能够从事物联网设备安装配置和调试、物联网系统运行管理和维护、物联网系统应用开发、物联网项目规划和管理等工作的高技能人才。

**毕业要求（原文）**

根据本专业人才培养方案确定的目标和培养规格，学生须在规定修业年限内修满专业人才培养方案规定的全部课程且考核合格，“三全育人·五育并举”十大育人体系第二课堂达到规定学分，《国家学生体质健康标准》测试合格，符合《广州华南商贸职业学院学籍管理规定》规定的毕业条件，原则上须在本校就读期间获得至少1个职业技能等级证书或职业资格证书，准予毕业。

不低于167学分，2766学时；参加6个月岗位实习，且考核合格。

> 来源：《2026级物联网应用技术专业人才培养方案.docx》《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。',1507,'KB_MAJOR_510102_S1');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_IOT#0001','MAJOR_IOT','1、专业概况','| 项目 | 内容 | 来源 |
|---|---|---|
| 专业名称 | 物联网应用技术 | 《2026级物联网应用技术专业人才培养方案.docx》二、专业名称、代码及所属专业群 |
| 专业代码 | 510102 | 《2026级物联网应用技术专业人才培养方案.docx》二 / 《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》A2 行 |
| 所属专业大类 | 电子与信息大类 51 | 《2026级物联网应用技术专业人才培养方案.docx》表1 职业面向分析表 |
| 所属专业类 | 电子信息类5101 | 《2026级物联网应用技术专业人才培养方案.docx》表1 职业面向分析表 |
| 类型 | 三年制高职 | 《2026级物联网应用技术专业人才培养方案.docx》封面 |
| 学制 | 三年 | 《2026级物联网应用技术专业人才培养方案.docx》四、学制 |
| 入学要求 | 普通高中毕业生、中等职业学校毕业生或同等学历者。 | 《2026级物联网应用技术专业人才培养方案.docx》三、入学要求 |
| 专业群 | 原文未标注 | 《2026级物联网应用技术专业人才培养方案.docx》二、专业名称、代码及所属专业群 |
| 所属学院 | 信息学院 | 《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》A2 行 |
| 制定人 / 审核人 | 李春旺 / 王珂 | 《2026级物联网应用技术专业人才培养方案.docx》封面表 |
| 制定日期 | 2026年5月30日 | 《2026级物联网应用技术专业人才培养方案.docx》封面表 |
| 毕业学分 / 学时 | 不低于167学分，2766学时；参加6个月岗位实习，且考核合格。 | 《2026级物联网应用技术专业人才培养方案.docx》八、毕业学分 |
| 证书要求 | 原则上须在本校就读期间获得至少1个职业技能等级证书或职业资格证书 | 《2026级物联网应用技术专业人才培养方案.docx》八、毕业学分 |

**培养目标（原文）**

本专业以立德树人为根本，培养能够践行社会主义核心价值观，传承技能文明，德智体美劳全面发展，具有一定的科学文化水平，良好的人文素养、科学素养、数字素养、职业道德、创新意识，爱岗敬业的职业精神和精益求精的工匠精神，较强的就业创业能力和可持续发展的能力，掌握本专业知识和技术技能，具备职业综合素质和行动能力，面向软件和信息技术服务业，计算机、通信和其他电子设备制造业等行业的物联网安装调试员、物联网工程技术人员、计算机网络工程技术人员、计算机硬件工程技术人员、嵌入式系统设计工程技术人员等职业，能够从事物联网设备安装配置和调试、物联网系统运行管理和维护、物联网系统应用开发、物联网项目规划和管理等工作的高技能人才。

**毕业要求（原文）**

根据本专业人才培养方案确定的目标和培养规格，学生须在规定修业年限内修满专业人才培养方案规定的全部课程且考核合格，“三全育人·五育并举”十大育人体系第二课堂达到规定学分，《国家学生体质健康标准》测试合格，符合《广州华南商贸职业学院学籍管理规定》规定的毕业条件，原则上须在本校就读期间获得至少1个职业技能等级证书或职业资格证书，准予毕业。

不低于167学分，2766学时；参加6个月岗位实习，且考核合格。

> 来源：《2026级物联网应用技术专业人才培养方案.docx》《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_IOT#0002','MAJOR_IOT','2','职业面向与专业群定位','2','2、职业面向与专业群定位',2,NULL,NULL,'**表1 职业面向分析表（原文）**

| 所属专业大类 （代码） | 所属专业类 （代码） | 对应行业 （代码） | 主要职业类别（代码） | 主要岗位类别 （或技术领域） | 职业资格证书或技能等级证书举例 |
|---|---|---|---|---|---|
| 电子与信息大类 51 | 电子信息类5101 | 软件和信息 技术服务业（65）； 计算机、通 信和其他电 子设备制造业（39）。 | 嵌入式系统设计工程技术人员（2-02-10-06）； 物联网安装调试员（6-25-04-09）； 信息通讯网络运行管理人员 （4-04-04）； 软件与信息技术服务人员 （4-04-05）。 | 物联网系统设备安装与调试； 物联网系统运行管理与维护； 物联网系统应用软件开发； 物联网项目规划和管理； 人工智能训练师。 | 选考证书有： 1.物联网系统开发应用等级证书； 2.国家应急管理部特种作业操作证（低压工）； 3.物联网技术工程师证书； 4.人工智能训练师（数据标注员）。 |

> 来源：《2026级物联网应用技术专业人才培养方案.docx》《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。',540,'KB_MAJOR_510102_S2');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_IOT#0002','MAJOR_IOT','2、职业面向与专业群定位','**表1 职业面向分析表（原文）**

| 所属专业大类 （代码） | 所属专业类 （代码） | 对应行业 （代码） | 主要职业类别（代码） | 主要岗位类别 （或技术领域） | 职业资格证书或技能等级证书举例 |
|---|---|---|---|---|---|
| 电子与信息大类 51 | 电子信息类5101 | 软件和信息 技术服务业（65）； 计算机、通 信和其他电 子设备制造业（39）。 | 嵌入式系统设计工程技术人员（2-02-10-06）； 物联网安装调试员（6-25-04-09）； 信息通讯网络运行管理人员 （4-04-04）； 软件与信息技术服务人员 （4-04-05）。 | 物联网系统设备安装与调试； 物联网系统运行管理与维护； 物联网系统应用软件开发； 物联网项目规划和管理； 人工智能训练师。 | 选考证书有： 1.物联网系统开发应用等级证书； 2.国家应急管理部特种作业操作证（低压工）； 3.物联网技术工程师证书； 4.人工智能训练师（数据标注员）。 |

> 来源：《2026级物联网应用技术专业人才培养方案.docx》《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_IOT#0003','MAJOR_IOT','3','岗位能力晋升','3','3、岗位能力晋升',2,NULL,NULL,'**岗位能力晋升分析表（原文）**

| 序号 | 岗位名称 | 岗位类别 | 岗位类别 |
|---|---|---|---|
| 序号 | 岗位名称 | 初始岗位 | 发展岗位 |
| 1 | 物联网应用系统集成工程师 | 物联网应用系统集成技术员 | 物联网应用系统集成项目经 理 |
| 2 | 物联网智能产品开发工程师 | 物联网智能产品开发技术员/人工智能训练师（数据标注员） | 物联网智能产品开发项目经 理/人工智能训练师数据标注经理 |
| 3 | 物联网智能产品技 术服务工程师/物 联网智能设备运维 工程师 | 物联网智能产品技术服务技术员/物联网智能设备运维技术员 | 物联网智能产品技术服务部 门经理/物联网智能设备运维经理 |

> 来源：《2026级物联网应用技术专业人才培养方案.docx》《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。',420,'KB_MAJOR_510102_S2');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_IOT#0003','MAJOR_IOT','3、岗位能力晋升','**岗位能力晋升分析表（原文）**

| 序号 | 岗位名称 | 岗位类别 | 岗位类别 |
|---|---|---|---|
| 序号 | 岗位名称 | 初始岗位 | 发展岗位 |
| 1 | 物联网应用系统集成工程师 | 物联网应用系统集成技术员 | 物联网应用系统集成项目经 理 |
| 2 | 物联网智能产品开发工程师 | 物联网智能产品开发技术员/人工智能训练师（数据标注员） | 物联网智能产品开发项目经 理/人工智能训练师数据标注经理 |
| 3 | 物联网智能产品技 术服务工程师/物 联网智能设备运维 工程师 | 物联网智能产品技术服务技术员/物联网智能设备运维技术员 | 物联网智能产品技术服务部 门经理/物联网智能设备运维经理 |

> 来源：《2026级物联网应用技术专业人才培养方案.docx》《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_IOT#0004','MAJOR_IOT','4','核心岗位与职业能力','4','4、核心岗位与职业能力',2,NULL,NULL,'**专业核心岗位与职业能力分析（原文）**

| 岗位领域 | 工作任务 | 职业能力、知识 | 对应课程 |
|---|---|---|---|
| 1.物联网应用系统集成开发 | 1-1 物联网简单应用系统规划与设计 | 1-1-1 物联网简单应用系统组网通信仿真设计方法，实现硬件集成、软件集成和网络集成 1-1-2 物联网简 单应用系统工作原理和设备选型方法 1-1-3 物联网简单应用系统组网通信方案设计方法 | 1.电工电子技术 2.物联网综合布线技术 3.网络技术基础 4.Linux 系统管理 5.数据库技术应用 6.HarmonyOS嵌入式系统应用开发基础/进阶 7.传感网综合应用项目实训 8.物联网工程项目管理 |
| 2. 物联网智能产品开发 | 2-1物联网智能产品策划与设计 | 2-1-1 物联网产品电路原理仿真设计方法和PCB 设计方法 2-1-2 物联网产品软件设计方法 2-1-3 能进行智能终端产品硬件选型与调试 | 1.电工电子技术 2.编程基础 3.Linux 系统管理 4.单片机应用与传感器 5.智能终端产品PCB设计 6.STM32应用开发 |
| 3.物联网智能产品技术服务/物联网系统与设备运维 | 3-1物联网智能产品/设备安装与调试 | 3-1-1 物联网产品/设备安装与调试方法 3-1-2 物联网产品/设备技术服务 | 1.网络技术基础 2.物联网综合布线技术 3.物联网应用项目实训 4.传感网综合应用项目实训 5.IT 产品营销 6.物联网工程项目管理 7.物联网云平台应用 8.物联网设备装调与维护 |
| 3.物联网智能产品技术服务/物联网系统与设备运维 | 3-2 物联网智能设备维护维修管理 | 3-2-1 系统数据备份、软件升级 3-2-2 设备管理、故障排除 | 1.网络技术基础 2.物联网综合布线技术 3.物联网应用项目实训 4.传感网综合应用项目实训 5.IT 产品营销 6.物联网工程项目管理 7.物联网云平台应用 8.物联网设备装调与维护 |

> 来源：《2026级物联网应用技术专业人才培养方案.docx》《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。',957,'KB_MAJOR_510102_S2');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_IOT#0004','MAJOR_IOT','4、核心岗位与职业能力','**专业核心岗位与职业能力分析（原文）**

| 岗位领域 | 工作任务 | 职业能力、知识 | 对应课程 |
|---|---|---|---|
| 1.物联网应用系统集成开发 | 1-1 物联网简单应用系统规划与设计 | 1-1-1 物联网简单应用系统组网通信仿真设计方法，实现硬件集成、软件集成和网络集成 1-1-2 物联网简 单应用系统工作原理和设备选型方法 1-1-3 物联网简单应用系统组网通信方案设计方法 | 1.电工电子技术 2.物联网综合布线技术 3.网络技术基础 4.Linux 系统管理 5.数据库技术应用 6.HarmonyOS嵌入式系统应用开发基础/进阶 7.传感网综合应用项目实训 8.物联网工程项目管理 |
| 2. 物联网智能产品开发 | 2-1物联网智能产品策划与设计 | 2-1-1 物联网产品电路原理仿真设计方法和PCB 设计方法 2-1-2 物联网产品软件设计方法 2-1-3 能进行智能终端产品硬件选型与调试 | 1.电工电子技术 2.编程基础 3.Linux 系统管理 4.单片机应用与传感器 5.智能终端产品PCB设计 6.STM32应用开发 |
| 3.物联网智能产品技术服务/物联网系统与设备运维 | 3-1物联网智能产品/设备安装与调试 | 3-1-1 物联网产品/设备安装与调试方法 3-1-2 物联网产品/设备技术服务 | 1.网络技术基础 2.物联网综合布线技术 3.物联网应用项目实训 4.传感网综合应用项目实训 5.IT 产品营销 6.物联网工程项目管理 7.物联网云平台应用 8.物联网设备装调与维护 |
| 3.物联网智能产品技术服务/物联网系统与设备运维 | 3-2 物联网智能设备维护维修管理 | 3-2-1 系统数据备份、软件升级 3-2-2 设备管理、故障排除 | 1.网络技术基础 2.物联网综合布线技术 3.物联网应用项目实训 4.传感网综合应用项目实训 5.IT 产品营销 6.物联网工程项目管理 7.物联网云平台应用 8.物联网设备装调与维护 |

> 来源：《2026级物联网应用技术专业人才培养方案.docx》《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_IOT#0005','MAJOR_IOT','5','职业技能等级证书或职业资格证书','5','5、职业技能等级证书或职业资格证书',2,NULL,NULL,'**职业技能等级证书或职业资格证书（原文）**

| 序号 | 证书名称 | 颁证单位 | 等级 |
|---|---|---|---|
| 1 | 人工智能训练师 | 广州华南商贸职业学院 | 四级 |
| 2 | 物联网技术工程师证书 | 工信部教育与考试中心 | 中级 |
| 3 | 物联网系统开发应用 | 广东劳动学会职业能力评价中心 | 中级 |
| 4 | 特种作业操作证 （低压电工） | 国家应急管理部 | 低压电工上岗证 |

> 来源：《2026级物联网应用技术专业人才培养方案.docx》《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。',315,'KB_MAJOR_510102_S3');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_IOT#0005','MAJOR_IOT','5、职业技能等级证书或职业资格证书','**职业技能等级证书或职业资格证书（原文）**

| 序号 | 证书名称 | 颁证单位 | 等级 |
|---|---|---|---|
| 1 | 人工智能训练师 | 广州华南商贸职业学院 | 四级 |
| 2 | 物联网技术工程师证书 | 工信部教育与考试中心 | 中级 |
| 3 | 物联网系统开发应用 | 广东劳动学会职业能力评价中心 | 中级 |
| 4 | 特种作业操作证 （低压电工） | 国家应急管理部 | 低压电工上岗证 |

> 来源：《2026级物联网应用技术专业人才培养方案.docx》《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_IOT#0006','MAJOR_IOT','6','课程体系矩阵','6','6、课程体系矩阵',2,NULL,NULL,'**课程体系矩阵（原文）**

| 专业名称 平台及课程模块 | 专业名称 平台及课程模块 | 物联网应用技术专业课程 |
|---|---|---|
| 通识课程平台 | 公共必修课程 | 思想道德与法治、毛泽东思想和中国特色社会主义理论体系概论、习近平新时代中国特色社会主义思想概论、四史（选学一门）、形势与政策（含廉洁修身）、体育（一至四）、大学生心理健康教育、中华优秀传统文化、劳动教育、军事理论、高职英语（一、二）、国家安全教育、人工智能导论、走在前列的广东实践、新时代实践教育 |
| 通识课程平台 | 公共选修课程 | 美育、节能减排、绿色环保、金融知识、社会责任、危机干预、健康导航、艺术赏析等课程 |
| 专业课程平台 | 专业群共享课程 | 编程基础、网络技术基础 |
| 专业课程平台 | 专业基础必修 课程 | 电工电子技术、Linux系统管理、物联网互联应用与法律法规、物联网综合布线技术 |
| 专业课程平台 | 专业核心课程 | 传感网应用开发基础、传感网应用开发进阶、智能终端产品PCB设计、STM32应用开发、HarmonyOS嵌入式系统应用开发基础、HarmonyOS嵌入式系统应用开发进阶 |
| 专业课程平台 | 专业延展课程 | 单片机应用与传感器、物联网工程项目管理、人工智能训练师考证 |
| 专业课程平台 | 专业拓展课程 | 数据库技术应用、AI+Web 前端开发基础、Python语言程序设计、智能体开发与实践、IT产品营销、物联网云平台应用、物联网设备装调与维护、移动应用开发 |
| 实践课程平台 | 专项实践课程 | 入学教育与专业概论、军事实践 |
| 实践课程平台 | 综合技能课程 | 物联网应用项目实训、传感网综合应用项目实训、嵌入式综合应用项目实训 |
| 实践课程平台 | 企业实践教学 课程 | 专业认知、认识实习、岗位实习 |
| 就业与育人体系平台 | 双创就业课程 | 创新创业通识课程、就业与职业规划、职场分享 |
| 就业与育人体系平台 | 十大育人体系 课程 | “三全育人、五育并举”十大育人体系课程 |

> 来源：《2026级物联网应用技术专业人才培养方案.docx》《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。',988,'KB_MAJOR_510102_S4');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_IOT#0006','MAJOR_IOT','6、课程体系矩阵','**课程体系矩阵（原文）**

| 专业名称 平台及课程模块 | 专业名称 平台及课程模块 | 物联网应用技术专业课程 |
|---|---|---|
| 通识课程平台 | 公共必修课程 | 思想道德与法治、毛泽东思想和中国特色社会主义理论体系概论、习近平新时代中国特色社会主义思想概论、四史（选学一门）、形势与政策（含廉洁修身）、体育（一至四）、大学生心理健康教育、中华优秀传统文化、劳动教育、军事理论、高职英语（一、二）、国家安全教育、人工智能导论、走在前列的广东实践、新时代实践教育 |
| 通识课程平台 | 公共选修课程 | 美育、节能减排、绿色环保、金融知识、社会责任、危机干预、健康导航、艺术赏析等课程 |
| 专业课程平台 | 专业群共享课程 | 编程基础、网络技术基础 |
| 专业课程平台 | 专业基础必修 课程 | 电工电子技术、Linux系统管理、物联网互联应用与法律法规、物联网综合布线技术 |
| 专业课程平台 | 专业核心课程 | 传感网应用开发基础、传感网应用开发进阶、智能终端产品PCB设计、STM32应用开发、HarmonyOS嵌入式系统应用开发基础、HarmonyOS嵌入式系统应用开发进阶 |
| 专业课程平台 | 专业延展课程 | 单片机应用与传感器、物联网工程项目管理、人工智能训练师考证 |
| 专业课程平台 | 专业拓展课程 | 数据库技术应用、AI+Web 前端开发基础、Python语言程序设计、智能体开发与实践、IT产品营销、物联网云平台应用、物联网设备装调与维护、移动应用开发 |
| 实践课程平台 | 专项实践课程 | 入学教育与专业概论、军事实践 |
| 实践课程平台 | 综合技能课程 | 物联网应用项目实训、传感网综合应用项目实训、嵌入式综合应用项目实训 |
| 实践课程平台 | 企业实践教学 课程 | 专业认知、认识实习、岗位实习 |
| 就业与育人体系平台 | 双创就业课程 | 创新创业通识课程、就业与职业规划、职场分享 |
| 就业与育人体系平台 | 十大育人体系 课程 | “三全育人、五育并举”十大育人体系课程 |

> 来源：《2026级物联网应用技术专业人才培养方案.docx》《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_IOT#0007','MAJOR_IOT','7','教学进程表·课程明细','7','7、教学进程表·课程明细',2,NULL,NULL,'**教学进程表（原文）**：2026级物联网应用技术专业人才培养方案（三年制）教学进程表

| 课程代码 | 课程名称 | 平台 | 课程模块 | 学分 | 总学时 | 理论 | 实践 | 1 | 2 | 3 | 4 | 5 | 6 | 考核方式 | 类型 | 备注 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 26GC060001 | 思想道德与法治 | 通识课程平台 | 公共必修课程 | 3 | 48 | 48 | 0 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060002 | 毛泽东思想和中国特色社会主义理论体系概论 | 通识课程平台 | 公共必修课程 | 2 | 28 | 28 | 0 |  |  |  |  |  |  | 考试 | B |  |
| 26GC060003 | 习近平新时代中国特色社会主义思想概论 | 通识课程平台 | 公共必修课程 | 3 | 44 | 44 | 0 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060004 | 形势与政策 | 通识课程平台 | 公共必修课程 | 1 | 48 | 24 | 24 |  |  |  |  |  |  | 考查 | B | ★1 |
| 26GC060005 | 四史（选学1门课程） | 通识课程平台 | 公共必修课程 | 1 | 16 | 10 | 6 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030001 | 体育与健康一 | 通识课程平台 | 公共必修课程 | 1.5 | 26 | 4 | 22 |  |  |  |  |  |  | 考查 | B | ★2 |
| 26GC030002 | 体育与健康二 | 通识课程平台 | 公共必修课程 | 2 | 32 | 4 | 28 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030003 | 体育与健康三 | 通识课程平台 | 公共必修课程 | 1.5 | 26 | 4 | 22 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030004 | 体育与健康四 | 通识课程平台 | 公共必修课程 | 1.5 | 24 | 4 | 20 |  |  |  |  |  |  | 考查 | B |  |
| 26GC000001 | 大学生心理健康教育 | 通识课程平台 | 公共必修课程 | 2 | 32 | 12 | 20 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030005 | 中华优秀传统文化 | 通识课程平台 | 公共必修课程 | 1.5 | 24 | 20 | 4 |  |  |  |  |  |  | 考查 | B | ★3 |
| 26GC030006 | 劳动教育 | 通识课程平台 | 公共必修课程 | 1 | 20 | 4 | 16 |  |  |  |  |  |  | 考查 | B | ★4 |
| 26GC000002 | 军事理论 | 通识课程平台 | 公共必修课程 | 2 | 36 | 16 | 20 |  |  |  |  |  |  | 考查 | B | ★5 |
| 26GC060006 | 国家安全教育 | 通识课程平台 | 公共必修课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030007 | 高职英语一 | 通识课程平台 | 公共必修课程 | 3 | 52 | 36 | 16 |  |  |  |  |  |  | 考试 | B |  |
| 26GC030008 | 高职英语二 | 通识课程平台 | 公共必修课程 | 4 | 60 | 44 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GC010001 | 人工智能导论 | 通识课程平台 | 公共必修课程 | 3 | 48 | 10 | 38 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060007 | 走在前列的广东实践 | 通识课程平台 | 公共必修课程 | 1 | 16 | 12 | 4 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060008 | 新时代实践教育 | 通识课程平台 | 公共必修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  |  |  |  |
| 26GE000001 | 公共选修1 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B | 美育、节能减排、绿色环保、金融知识、社会责任、危机干预、健康导航、艺术赏析等课程 |
| 26GE000002 | 公共选修2 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GE000003 | 公共选修3 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GE000004 | 公共选修4 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26SM010901 | 编程基础 | 专业课程平台 | 专业群共享课程 | 5 | 78 | 32 | 46 |  |  |  |  |  |  | 考试 | B |  |
| 26SM010902 | 网络技术基础 | 专业课程平台 | 专业群共享课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26SM010601 | 电工电子技术 | 专业课程平台 | 专业基础必修课程 | 3 | 52 | 40 | 12 |  |  |  |  |  |  | 考试 | B |  |
| 26SM010602 | Linux系统管理 | 专业课程平台 | 专业基础必修课程 | 1.5 | 26 | 10 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26SM010603 | 物联网互联应用与法律法规 | 专业课程平台 | 专业基础必修课程 | 1.5 | 26 | 16 | 10 |  |  |  |  |  |  | 考查 | B | 人文社科课程 |
| 26SM010604 | 物联网综合布线技术 | 专业课程平台 | 专业基础必修课程 | 4 | 64 | 28 | 36 |  |  |  |  |  |  | 考试 | B |  |
| 26SI010601 | 传感网应用开发基础 | 专业课程平台 | 专业核心课程 | 4 | 64 | 32 | 32 |  |  |  |  |  |  | 考查 | B |  |
| 26SI010602 | 传感网应用开发进阶 | 专业课程平台 | 专业核心课程 | 6 | 96 | 48 | 48 |  |  |  |  |  |  | 考试 | B | 技能竞赛 |
| 26SI010603 | 智能终端产品PCB设计 | 专业课程平台 | 专业核心课程 | 6 | 96 | 32 | 64 |  |  |  |  |  |  | 考试 | B | 技能竞赛 |
| 26SI010604 | STM32应用开发 | 专业课程平台 | 专业核心课程 | 6 | 96 | 40 | 56 |  |  |  |  |  |  | 考试 | B |  |
| 26SI010605 | HarmonyOS嵌入式系统应用开发基础 | 专业课程平台 | 专业核心课程 | 4 | 64 | 32 | 32 |  |  |  |  |  |  | 考查 | B |  |
| 26SI010606 | HarmonyOS嵌入式系统应用开发进阶 | 专业课程平台 | 专业核心课程 | 5 | 80 | 32 | 48 |  |  |  |  |  |  | 考试 | B |  |
| 26ST010601 | 单片机应用与传感器 | 专业课程平台 | 专业延展课程 | 6 | 96 | 32 | 64 |  |  |  |  |  |  | 考试 | B |  |
| 26ST010602 | 物联网工程项目管理 | 专业课程平台 | 专业延展课程 | 2 | 32 | 20 | 12 |  |  |  |  |  |  | 考查 | B |  |
| 26ST010603 | 人工智能训练师考证 | 专业课程平台 | 专业延展课程 | 2 | 32 | 12 | 20 |  |  |  |  |  |  | 考试 | B | 考证 |
| 26SE010601 | 数据库技术应用 | 专业课程平台 | 专业拓展课程 | 4 | 64 | 24 | 40 |  |  |  |  |  |  | 考试 | B |  |
| 26SE010602 | Python语言程序设计 | 专业课程平台 | 专业拓展课程 | 4 | 64 | 32 | 32 |  |  |  |  |  |  | 考查 | B |  |
| 26SE010603 | IT产品营销 | 专业课程平台 | 专业拓展课程 | 2.5 | 40 | 20 | 20 |  |  |  |  |  |  | 考查 | B |  |
| 26SE010604 | 物联网设备装调与维护 | 专业课程平台 | 专业拓展课程 | 2.5 | 40 | 12 | 28 |  |  |  |  |  |  | 考查 | B |  |
| 26PC000001 | 入学教育与专业概论 | 实践课程平台 | 专项实践课程 | 0.5 | 8 | 8 | 0 |  |  |  |  |  |  | 其他 | C |  |
| 26PC000002 | 军事实践 | 实践课程平台 | 专项实践课程 | 2 | 112 | 0 | 112 |  |  |  |  |  |  | 其他 | C |  |
| 26PW010601 | 物联网应用项目实训 | 实践课程平台 | 综合技能课程 | 2 | 40 |  | 40 |  |  |  |  |  |  |  | C | 专周实训1 |
| 26PW010602 | 传感网综合应用项目实训 | 实践课程平台 | 综合技能课程 | 2 | 40 |  | 40 |  |  |  |  |  |  |  | C | 专周实训2 |
| 26PW010603 | 嵌入式综合应用项目实训 | 实践课程平台 | 综合技能课程 | 2 | 40 |  | 40 |  |  |  |  |  |  |  | C | 专周实训3 |
| 26PB000001 | 专业认知 | 实践课程平台 | 企业实践教学 | 0.5 | 8 |  | 8 |  |  |  |  |  |  | 考查 | C | 在1门核心课程中安排课时 |
| 26PB000002 | 认识实习 | 实践课程平台 | 企业实践教学 | 1 | 16 |  | 16 |  |  |  |  |  |  | 考查 | C | 在2门核心课程中安排课时 |
| 26PB000003 | 岗位实习 | 实践课程平台 | 企业实践教学 | 26 | 360 | 0 | 360 |  |  |  |  |  |  | 考查 | C |  |
| 26EC000001 | 创新创业通识课程 | 就业与育人体系平台 | 双创就业 课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 考查 | B |  |
| 26EC000002 | 就业与职业规划 | 就业与育人体系平台 | 双创就业 课程 | 1 | 20 | 4 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26EC000003 | 职场分享 | 就业与育人体系平台 | 双创就业 课程 | 0.5 | 8 |  | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000001 | 文化育人 | 就业与育人体系平台 | 十大育人体系课程 | 1.5 | 24 | 16 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000002 | 管理育人 | 就业与育人体系平台 | 十大育人体系课程 | 2.5 | 40 | 8 | 32 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000003 | 服务育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000004 | 网络育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000005 | 科研育人 | 就业与育人体系平台 | 十大育人体系课程 | 1.5 | 24 | 8 | 16 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000006 | 课程育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000007 | 心理育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000008 | 实践育人 | 就业与育人体系平台 | 十大育人体系课程 | 2.5 | 40 | 24 | 16 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000009 | 资助育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000010 | 组织育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |

> 来源：《2026级物联网应用技术专业人才培养方案.docx》《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。',6272,'KB_MAJOR_510102_S5');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_IOT#0007','MAJOR_IOT','7、教学进程表·课程明细','**教学进程表（原文）**：2026级物联网应用技术专业人才培养方案（三年制）教学进程表

| 课程代码 | 课程名称 | 平台 | 课程模块 | 学分 | 总学时 | 理论 | 实践 | 1 | 2 | 3 | 4 | 5 | 6 | 考核方式 | 类型 | 备注 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 26GC060001 | 思想道德与法治 | 通识课程平台 | 公共必修课程 | 3 | 48 | 48 | 0 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060002 | 毛泽东思想和中国特色社会主义理论体系概论 | 通识课程平台 | 公共必修课程 | 2 | 28 | 28 | 0 |  |  |  |  |  |  | 考试 | B |  |
| 26GC060003 | 习近平新时代中国特色社会主义思想概论 | 通识课程平台 | 公共必修课程 | 3 | 44 | 44 | 0 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060004 | 形势与政策 | 通识课程平台 | 公共必修课程 | 1 | 48 | 24 | 24 |  |  |  |  |  |  | 考查 | B | ★1 |
| 26GC060005 | 四史（选学1门课程） | 通识课程平台 | 公共必修课程 | 1 | 16 | 10 | 6 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030001 | 体育与健康一 | 通识课程平台 | 公共必修课程 | 1.5 | 26 | 4 | 22 |  |  |  |  |  |  | 考查 | B | ★2 |
| 26GC030002 | 体育与健康二 | 通识课程平台 | 公共必修课程 | 2 | 32 | 4 | 28 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030003 | 体育与健康三 | 通识课程平台 | 公共必修课程 | 1.5 | 26 | 4 | 22 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030004 | 体育与健康四 | 通识课程平台 | 公共必修课程 | 1.5 | 24 | 4 | 20 |  |  |  |  |  |  | 考查 | B |  |
| 26GC000001 | 大学生心理健康教育 | 通识课程平台 | 公共必修课程 | 2 | 32 | 12 | 20 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030005 | 中华优秀传统文化 | 通识课程平台 | 公共必修课程 | 1.5 | 24 | 20 | 4 |  |  |  |  |  |  | 考查 | B | ★3 |
| 26GC030006 | 劳动教育 | 通识课程平台 | 公共必修课程 | 1 | 20 | 4 | 16 |  |  |  |  |  |  | 考查 | B | ★4 |
| 26GC000002 | 军事理论 | 通识课程平台 | 公共必修课程 | 2 | 36 | 16 | 20 |  |  |  |  |  |  | 考查 | B | ★5 |
| 26GC060006 | 国家安全教育 | 通识课程平台 | 公共必修课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030007 | 高职英语一 | 通识课程平台 | 公共必修课程 | 3 | 52 | 36 | 16 |  |  |  |  |  |  | 考试 | B |  |
| 26GC030008 | 高职英语二 | 通识课程平台 | 公共必修课程 | 4 | 60 | 44 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GC010001 | 人工智能导论 | 通识课程平台 | 公共必修课程 | 3 | 48 | 10 | 38 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060007 | 走在前列的广东实践 | 通识课程平台 | 公共必修课程 | 1 | 16 | 12 | 4 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060008 | 新时代实践教育 | 通识课程平台 | 公共必修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  |  |  |  |
| 26GE000001 | 公共选修1 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B | 美育、节能减排、绿色环保、金融知识、社会责任、危机干预、健康导航、艺术赏析等课程 |
| 26GE000002 | 公共选修2 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GE000003 | 公共选修3 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GE000004 | 公共选修4 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26SM010901 | 编程基础 | 专业课程平台 | 专业群共享课程 | 5 | 78 | 32 | 46 |  |  |  |  |  |  | 考试 | B |  |
| 26SM010902 | 网络技术基础 | 专业课程平台 | 专业群共享课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26SM010601 | 电工电子技术 | 专业课程平台 | 专业基础必修课程 | 3 | 52 | 40 | 12 |  |  |  |  |  |  | 考试 | B |  |
| 26SM010602 | Linux系统管理 | 专业课程平台 | 专业基础必修课程 | 1.5 | 26 | 10 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26SM010603 | 物联网互联应用与法律法规 | 专业课程平台 | 专业基础必修课程 | 1.5 | 26 | 16 | 10 |  |  |  |  |  |  | 考查 | B | 人文社科课程 |
| 26SM010604 | 物联网综合布线技术 | 专业课程平台 | 专业基础必修课程 | 4 | 64 | 28 | 36 |  |  |  |  |  |  | 考试 | B |  |
| 26SI010601 | 传感网应用开发基础 | 专业课程平台 | 专业核心课程 | 4 | 64 | 32 | 32 |  |  |  |  |  |  | 考查 | B |  |
| 26SI010602 | 传感网应用开发进阶 | 专业课程平台 | 专业核心课程 | 6 | 96 | 48 | 48 |  |  |  |  |  |  | 考试 | B | 技能竞赛 |
| 26SI010603 | 智能终端产品PCB设计 | 专业课程平台 | 专业核心课程 | 6 | 96 | 32 | 64 |  |  |  |  |  |  | 考试 | B | 技能竞赛 |
| 26SI010604 | STM32应用开发 | 专业课程平台 | 专业核心课程 | 6 | 96 | 40 | 56 |  |  |  |  |  |  | 考试 | B |  |
| 26SI010605 | HarmonyOS嵌入式系统应用开发基础 | 专业课程平台 | 专业核心课程 | 4 | 64 | 32 | 32 |  |  |  |  |  |  | 考查 | B |  |
| 26SI010606 | HarmonyOS嵌入式系统应用开发进阶 | 专业课程平台 | 专业核心课程 | 5 | 80 | 32 | 48 |  |  |  |  |  |  | 考试 | B |  |
| 26ST010601 | 单片机应用与传感器 | 专业课程平台 | 专业延展课程 | 6 | 96 | 32 | 64 |  |  |  |  |  |  | 考试 | B |  |
| 26ST010602 | 物联网工程项目管理 | 专业课程平台 | 专业延展课程 | 2 | 32 | 20 | 12 |  |  |  |  |  |  | 考查 | B |  |
| 26ST010603 | 人工智能训练师考证 | 专业课程平台 | 专业延展课程 | 2 | 32 | 12 | 20 |  |  |  |  |  |  | 考试 | B | 考证 |
| 26SE010601 | 数据库技术应用 | 专业课程平台 | 专业拓展课程 | 4 | 64 | 24 | 40 |  |  |  |  |  |  | 考试 | B |  |
| 26SE010602 | Python语言程序设计 | 专业课程平台 | 专业拓展课程 | 4 | 64 | 32 | 32 |  |  |  |  |  |  | 考查 | B |  |
| 26SE010603 | IT产品营销 | 专业课程平台 | 专业拓展课程 | 2.5 | 40 | 20 | 20 |  |  |  |  |  |  | 考查 | B |  |
| 26SE010604 | 物联网设备装调与维护 | 专业课程平台 | 专业拓展课程 | 2.5 | 40 | 12 | 28 |  |  |  |  |  |  | 考查 | B |  |
| 26PC000001 | 入学教育与专业概论 | 实践课程平台 | 专项实践课程 | 0.5 | 8 | 8 | 0 |  |  |  |  |  |  | 其他 | C |  |
| 26PC000002 | 军事实践 | 实践课程平台 | 专项实践课程 | 2 | 112 | 0 | 112 |  |  |  |  |  |  | 其他 | C |  |
| 26PW010601 | 物联网应用项目实训 | 实践课程平台 | 综合技能课程 | 2 | 40 |  | 40 |  |  |  |  |  |  |  | C | 专周实训1 |
| 26PW010602 | 传感网综合应用项目实训 | 实践课程平台 | 综合技能课程 | 2 | 40 |  | 40 |  |  |  |  |  |  |  | C | 专周实训2 |
| 26PW010603 | 嵌入式综合应用项目实训 | 实践课程平台 | 综合技能课程 | 2 | 40 |  | 40 |  |  |  |  |  |  |  | C | 专周实训3 |
| 26PB000001 | 专业认知 | 实践课程平台 | 企业实践教学 | 0.5 | 8 |  | 8 |  |  |  |  |  |  | 考查 | C | 在1门核心课程中安排课时 |
| 26PB000002 | 认识实习 | 实践课程平台 | 企业实践教学 | 1 | 16 |  | 16 |  |  |  |  |  |  | 考查 | C | 在2门核心课程中安排课时 |
| 26PB000003 | 岗位实习 | 实践课程平台 | 企业实践教学 | 26 | 360 | 0 | 360 |  |  |  |  |  |  | 考查 | C |  |
| 26EC000001 | 创新创业通识课程 | 就业与育人体系平台 | 双创就业 课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 考查 | B |  |
| 26EC000002 | 就业与职业规划 | 就业与育人体系平台 | 双创就业 课程 | 1 | 20 | 4 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26EC000003 | 职场分享 | 就业与育人体系平台 | 双创就业 课程 | 0.5 | 8 |  | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000001 | 文化育人 | 就业与育人体系平台 | 十大育人体系课程 | 1.5 | 24 | 16 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000002 | 管理育人 | 就业与育人体系平台 | 十大育人体系课程 | 2.5 | 40 | 8 | 32 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000003 | 服务育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000004 | 网络育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000005 | 科研育人 | 就业与育人体系平台 | 十大育人体系课程 | 1.5 | 24 | 8 | 16 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000006 | 课程育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000007 | 心理育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000008 | 实践育人 | 就业与育人体系平台 | 十大育人体系课程 | 2.5 | 40 | 24 | 16 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000009 | 资助育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000010 | 组织育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |

> 来源：《2026级物联网应用技术专业人才培养方案.docx》《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_IOT#0008','MAJOR_IOT','8','学期周数与小计','8','8、学期周数与小计',2,NULL,NULL,'**各学期周数与小计（原文，I5:N5 及小计行）**

| 项目 | 第1学期 | 第2学期 | 第3学期 | 第4学期 | 第5学期 | 第6学期 |
|---|---|---|---|---|---|---|
| 原文周数标注 |  |  |  |  |  |  |
| 小计·公共必修课程｜学分 37｜学时 628 |  |  |  |  |  |  |
| 小计·公共选修课程｜学分 8｜学时 128 |  |  |  |  |  |  |
| 小计·专业群共享课程｜学分 7｜学时 110 |  |  |  |  |  |  |
| 小计·专业基础必修课程｜学分 10｜学时 168 |  |  |  |  |  |  |
| 小计·专业核心课程｜学分 31｜学时 496 |  |  |  |  |  |  |
| 小计·专业延展课程｜学分 10｜学时 160 |  |  |  |  |  |  |
| 小计·专业拓展课程｜学分 13｜学时 208 |  |  |  |  |  |  |
| 小计·专项实践课程｜学分 2.5｜学时 120 |  |  |  |  |  |  |
| 小计·综合技能课程｜学分 6｜学时 120 |  |  |  |  |  |  |
| 小计·企业实践教学｜学分 26｜学时 360 |  |  |  |  |  |  |
| 小计·双创就业 课程｜学分 2.5｜学时 44 |  |  |  |  |  |  |
| 小计·十大育人体系课程｜学分 14｜学时 224 |  |  |  |  |  |  |

> 来源：《2026级物联网应用技术专业人才培养方案.docx》《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。',773,'KB_MAJOR_510102_S5');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_IOT#0008','MAJOR_IOT','8、学期周数与小计','**各学期周数与小计（原文，I5:N5 及小计行）**

| 项目 | 第1学期 | 第2学期 | 第3学期 | 第4学期 | 第5学期 | 第6学期 |
|---|---|---|---|---|---|---|
| 原文周数标注 |  |  |  |  |  |  |
| 小计·公共必修课程｜学分 37｜学时 628 |  |  |  |  |  |  |
| 小计·公共选修课程｜学分 8｜学时 128 |  |  |  |  |  |  |
| 小计·专业群共享课程｜学分 7｜学时 110 |  |  |  |  |  |  |
| 小计·专业基础必修课程｜学分 10｜学时 168 |  |  |  |  |  |  |
| 小计·专业核心课程｜学分 31｜学时 496 |  |  |  |  |  |  |
| 小计·专业延展课程｜学分 10｜学时 160 |  |  |  |  |  |  |
| 小计·专业拓展课程｜学分 13｜学时 208 |  |  |  |  |  |  |
| 小计·专项实践课程｜学分 2.5｜学时 120 |  |  |  |  |  |  |
| 小计·综合技能课程｜学分 6｜学时 120 |  |  |  |  |  |  |
| 小计·企业实践教学｜学分 26｜学时 360 |  |  |  |  |  |  |
| 小计·双创就业 课程｜学分 2.5｜学时 44 |  |  |  |  |  |  |
| 小计·十大育人体系课程｜学分 14｜学时 224 |  |  |  |  |  |  |

> 来源：《2026级物联网应用技术专业人才培养方案.docx》《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_IOT#0009','MAJOR_IOT','9','就业 / 专插本 / 考编 三路径覆盖','9','9、就业 / 专插本 / 考编 三路径覆盖',2,NULL,NULL,'| 路径 | 覆盖度 | 依据（原文片段 / 检索结果） |
|---|---|---|
| 就业 | 充分覆盖 | 《2026级物联网应用技术专业人才培养方案.docx》表1 职业面向 + 岗位能力晋升表 + 核心岗位能力表 + 证书表；《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》课程与学期安排 |
| 专插本 / 专升本 | 未覆盖 | 未覆盖：本次两册原文未检索到专插本 / 专升本 / 专本衔接 / 自考相沟通相关表述。 |
| 考编 | 未覆盖 | 本次两册原文未检索到公务员 / 事业单位编制 / 考编相关表述。 |

**引用口径**：涉及日期、报名条件、名额、政策条款时，须注明《2026级物联网应用技术专业人才培养方案.docx》与制定日期 2026年5月30日；政策类回答固定结尾：以上信息来自《2026级物联网应用技术专业人才培养方案.docx》，生效日期〔2026年5月30日（制定日期，文件未标注生效日期）〕，请以官方最新通知为准。

> 来源：《2026级物联网应用技术专业人才培养方案.docx》《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。',538,'KB_MAJOR_510102_S6');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_IOT#0009','MAJOR_IOT','9、就业 / 专插本 / 考编 三路径覆盖','| 路径 | 覆盖度 | 依据（原文片段 / 检索结果） |
|---|---|---|
| 就业 | 充分覆盖 | 《2026级物联网应用技术专业人才培养方案.docx》表1 职业面向 + 岗位能力晋升表 + 核心岗位能力表 + 证书表；《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》课程与学期安排 |
| 专插本 / 专升本 | 未覆盖 | 未覆盖：本次两册原文未检索到专插本 / 专升本 / 专本衔接 / 自考相沟通相关表述。 |
| 考编 | 未覆盖 | 本次两册原文未检索到公务员 / 事业单位编制 / 考编相关表述。 |

**引用口径**：涉及日期、报名条件、名额、政策条款时，须注明《2026级物联网应用技术专业人才培养方案.docx》与制定日期 2026年5月30日；政策类回答固定结尾：以上信息来自《2026级物联网应用技术专业人才培养方案.docx》，生效日期〔2026年5月30日（制定日期，文件未标注生效日期）〕，请以官方最新通知为准。

> 来源：《2026级物联网应用技术专业人才培养方案.docx》《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_IOT#0010','MAJOR_IOT','10','来源登记与生效口径','10','10、来源登记与生效口径',2,NULL,NULL,'| 项 | 内容 |
|---|---|
| 知识库分册 | IOT_物联网应用技术.md |
| 来源包 | 08 2026级物联网应用技术专业人才培养方案（三年制）.rar |
| 源文件 A（培养方案） | 2026级物联网应用技术专业人才培养方案.docx |
| 源文件 B（教学进程表） | 2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm |
| 制定日期（文件内标注） | 2026年5月30日 |
| 生效日期 | 文件未标注；按制定日期口径记录 |
| 生效说明 | 2026 级适用；文件未标注生效日期（制定日期 2026年5月30日） |
| 清洗日期 | 2026-11-16 |
| doc_id | MAJOR_IOT |
| kb_variable | KB_MAJOR_510102 |

> 来源：《2026级物联网应用技术专业人才培养方案.docx》《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。',464,'KB_MAJOR_510102_S6');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_IOT#0010','MAJOR_IOT','10、来源登记与生效口径','| 项 | 内容 |
|---|---|
| 知识库分册 | IOT_物联网应用技术.md |
| 来源包 | 08 2026级物联网应用技术专业人才培养方案（三年制）.rar |
| 源文件 A（培养方案） | 2026级物联网应用技术专业人才培养方案.docx |
| 源文件 B（教学进程表） | 2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm |
| 制定日期（文件内标注） | 2026年5月30日 |
| 生效日期 | 文件未标注；按制定日期口径记录 |
| 生效说明 | 2026 级适用；文件未标注生效日期（制定日期 2026年5月30日） |
| 清洗日期 | 2026-11-16 |
| doc_id | MAJOR_IOT |
| kb_variable | KB_MAJOR_510102 |

> 来源：《2026级物联网应用技术专业人才培养方案.docx》《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO idx_entry (entry_id,system,doc_id,file_name,section,title,category,topic,scope,source_level,source,effective_from,verified_at,tags,related,kb_variable,group_code,table_hint,canvas_node,entry_version) VALUES ('major-iot-2026','profession','MAJOR_IOT','IOT_物联网应用技术.md','（整册）','物联网应用技术（2026级）培养方案与教学进程表','专业','专业培养','本校信息学院','官方','2026级物联网应用技术专业人才培养方案.docx + 2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm','2026年5月30日（制定日期）','2026-11-16','["专业", "物联网应用技术", "510102", "培养方案", "教学进程表"]','["2026级物联网应用技术专业人才培养方案.docx", "2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm"]','KB_MAJOR_510102','B-学院','maj_major,maj_course,maj_semester_course,maj_certificate,maj_career_orientation,maj_path_coverage','FLOW-24-F','v1.3');
INSERT OR REPLACE INTO gov_variable (var_name,layer_code,var_level,doc_id,target,usage_note) VALUES ('KB_MAJOR_510102','MAJOR','专业子变量','MAJOR_IOT','《IOT_物联网应用技术》','物联网应用技术（信息学院，专业代码 510102）；制定日期 2026年5月30日');
INSERT OR REPLACE INTO gov_variable (var_name,layer_code,var_level,doc_id,target,usage_note) VALUES ('KB_MAJOR_510102_S1','MAJOR','专业章节子变量','MAJOR_IOT','IOT 册 · 专业概况','物联网应用技术 · 专业概况；来源《2026级物联网应用技术专业人才培养方案.docx》+《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO gov_variable (var_name,layer_code,var_level,doc_id,target,usage_note) VALUES ('KB_MAJOR_510102_S2','MAJOR','专业章节子变量','MAJOR_IOT','IOT 册 · 职业面向与岗位能力','物联网应用技术 · 职业面向与岗位能力；来源《2026级物联网应用技术专业人才培养方案.docx》+《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO gov_variable (var_name,layer_code,var_level,doc_id,target,usage_note) VALUES ('KB_MAJOR_510102_S3','MAJOR','专业章节子变量','MAJOR_IOT','IOT 册 · 证书','物联网应用技术 · 证书；来源《2026级物联网应用技术专业人才培养方案.docx》+《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO gov_variable (var_name,layer_code,var_level,doc_id,target,usage_note) VALUES ('KB_MAJOR_510102_S4','MAJOR','专业章节子变量','MAJOR_IOT','IOT 册 · 课程体系','物联网应用技术 · 课程体系；来源《2026级物联网应用技术专业人才培养方案.docx》+《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO gov_variable (var_name,layer_code,var_level,doc_id,target,usage_note) VALUES ('KB_MAJOR_510102_S5','MAJOR','专业章节子变量','MAJOR_IOT','IOT 册 · 学期进程','物联网应用技术 · 学期进程；来源《2026级物联网应用技术专业人才培养方案.docx》+《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO gov_variable (var_name,layer_code,var_level,doc_id,target,usage_note) VALUES ('KB_MAJOR_510102_S6','MAJOR','专业章节子变量','MAJOR_IOT','IOT 册 · 三路径覆盖','物联网应用技术 · 三路径覆盖；来源《2026级物联网应用技术专业人才培养方案.docx》+《2026级物联网应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO gov_doc (doc_id,doc_name,layer_code,file_name,kb_variable,doc_version,compiled_date,effective_note,char_len,section_cnt,note) VALUES ('MAJOR_UAV','路书 · 无人机应用技术专业知识库','MAJOR','2026级无人机应用技术专业人才培养方案.docx + 2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm','KB_MAJOR_460609','清洗整合版 v1.3','2026-11-16','2026 级适用；文件未标注生效日期（制定日期 2026年5月30日）',14004,10,'源A 培养方案 + 源B 教学进程表；来源包：13 2026级无人机应用技术专业人才培养方案（三年制）(已修改).rar；制定人 廖莉；审核人 王珂');
INSERT OR REPLACE INTO gov_source (src_id,doc_id,src_type,src_name,src_url,published_at,stat_period,note) VALUES ('SRC-V13-UAV-A','MAJOR_UAV','官方','2026级无人机应用技术专业人才培养方案.docx',NULL,'2026年5月30日','2026 级','来源包：13 2026级无人机应用技术专业人才培养方案（三年制）(已修改).rar');
INSERT OR REPLACE INTO gov_source (src_id,doc_id,src_type,src_name,src_url,published_at,stat_period,note) VALUES ('SRC-V13-UAV-B','MAJOR_UAV','官方','2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm',NULL,'2026年5月30日','2026 级','来源包：13 2026级无人机应用技术专业人才培养方案（三年制）(已修改).rar');
INSERT OR REPLACE INTO maj_major (major_id,name,major_code,kb_variable,category_code,category_name,sub_category,group_name,duration,entry_req,college_name,grad_credit,grad_hours,cert_req,practice_ratio,effective_note,compiled_by,compiled_date,doc_id) VALUES ('UAV','无人机应用技术','460609','KB_MAJOR_460609','46','装备制造大类','航空装配类（4606）',NULL,'三年','普通高中毕业生、中等职业学校毕业生或同等学历者。','信息学院',166.5,2762.0,'原则上须在本校就读期间获得至少1个职业技能等级证书或职业资格证书',NULL,'2026 级适用；文件未标注生效日期（制定日期 2026年5月30日）','廖莉','2026年5月30日','MAJOR_UAV');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('UAV','专业名称','无人机应用技术','2026级无人机应用技术专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('UAV','专业代码','460609','2026级无人机应用技术专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('UAV','所属大类','装备制造大类（46）','2026级无人机应用技术专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('UAV','所属专业类','航空装配类（4606）','2026级无人机应用技术专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('UAV','专业群','原文未标注','2026级无人机应用技术专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('UAV','类型','三年制高职','2026级无人机应用技术专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('UAV','学制','三年','2026级无人机应用技术专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('UAV','入学要求','普通高中毕业生、中等职业学校毕业生或同等学历者。','2026级无人机应用技术专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('UAV','所属学院','信息学院','2026级无人机应用技术专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('UAV','制定人','廖莉','2026级无人机应用技术专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('UAV','审核人','王珂','2026级无人机应用技术专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('UAV','制定日期','2026年5月30日','2026级无人机应用技术专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('UAV','毕业学分 / 学时','不低于166.5分，2762学时；参加6个月岗位实习，且考核合格。','2026级无人机应用技术专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('UAV','证书要求','原则上须在本校就读期间获得至少1个职业技能等级证书或职业资格证书','2026级无人机应用技术专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('UAV','来源文件','2026级无人机应用技术专业人才培养方案.docx + 2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm','2026级无人机应用技术专业人才培养方案.docx');
INSERT INTO maj_overview (major_id,item,value,src_ref) VALUES ('UAV','生效说明','2026 级适用；文件未标注生效日期（制定日期 2026年5月30日）','2026级无人机应用技术专业人才培养方案.docx');
INSERT INTO maj_career_orientation (id,major_id,position_group,job_category,cert_hint) VALUES (NULL,'UAV','无人机装配调试、飞行操控、航拍、售前售后技术服务、行业应用、检测维护','无人机驾驶员（4-02-04-06）、 无人机装调检修工 (6-23-03-15）','民用无人机操控员执照（CAAC）、无人机驾驶员、无人机装调检修工（人社技能证书）');
INSERT INTO maj_position_ladder (id,major_id,seq,direction,entry_position,develop_position) VALUES (NULL,'UAV','1','无人机飞行操控','无人机飞手、航拍操作员','资深专项飞手、飞行教官、编队飞行项目经理、航拍项目负责人');
INSERT INTO maj_position_ladder (id,major_id,seq,direction,entry_position,develop_position) VALUES (NULL,'UAV','2','无人机装调检修','无人机组装技术员、无人机检修技术员','高级检修/装配组长、装调工程师、设备维护主管、质量检测工程师');
INSERT INTO maj_position_ladder (id,major_id,seq,direction,entry_position,develop_position) VALUES (NULL,'UAV','3','无人机航拍','航拍操作飞手、航拍素材采集技术员、航拍设备运维助理','航拍项目负责人、航拍视觉策划师、航拍后期剪辑主管、航拍业务运营主管、航拍工作室自主创业经营者');
INSERT INTO maj_position_ladder (id,major_id,seq,direction,entry_position,develop_position) VALUES (NULL,'UAV','4','无人机行业巡检','电力/光伏/管道/安防巡检飞手','巡检专项技术飞手、巡检项目负责人、智能巡检方案工程师、巡检技术培训讲师');
INSERT INTO maj_position_ladder (id,major_id,seq,direction,entry_position,develop_position) VALUES (NULL,'UAV','5','无人机技术服务','无人机售前 / 售后技术员','无人机技术支持经理、行业应用方案设计师');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'UAV','1. 无人机飞行操控','1-1-1熟知低空飞行法律法规、空域申报流程、飞行安全规范 1-1-2熟练在模拟器、户外场地完成无人机起飞、悬停、平移、转向、精准降落 1-1-3能识别大风、障碍物、电磁干扰等飞行风险，具备断电、失稳等突发故障应急处置能力 1-1-4能检查机架、电池、桨叶、遥控器等整机飞行前安全状态');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'UAV','1. 无人机飞行操控','1-2-1熟练操作地面站软件，完成打点航线、矩形 / 多边形作业区域规划、高度速度参数设置 1-2-2可设置断点续飞、避障、返航保护等安全参数 1-2-3适配测绘、巡检、航拍不同场景调整航线密度、重叠率、飞行姿态 1-2-4作业后导出、备份飞行轨迹与机载原始数据');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'UAV','1. 无人机飞行操控','1-3-1完成相机、云台、喷洒系统、可见光传感器等任务载荷安装、接线、调试校准 1-3-2操控无人机同步完成航测拍照、设备缺陷拍摄、航拍取景、农药均匀喷洒 1-3-3现场快速筛查作业影像、喷洒均匀度，简单排查载荷卡顿、成像模糊、漏喷等小故障 1-3-4配合行业标准整理作业原始素材与简易工作记录');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'UAV','2.无人机装配检修','2-1-1能识读无人机机械装配图纸、电气接线原理图，使用 CAD 查看简易零件尺寸 2-1-2按工艺规范完成机架、电机、电调、飞控、遥控器、电池、桨叶的组装与线路排布接线 2-1-3完成飞控校准、电调行程校准、电机转向校正、云台平衡调试 2-1-4组装后进行通电自检、低空试飞校验，记录装配调试台账');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'UAV','2.无人机装配检修','2-2-1使用万用表、检测仪排查短路、断路、电压异常等电路故障 2-2-2判断飞控、电调、电机、电池、云台、传感器等航电零部件损坏问题 2-2-3完成损坏元器件拆卸、更换、重新接线匹配 2-2-4维修后整机通电调试、试飞验证修复效果，排查隐性故障');
INSERT INTO maj_core_ability (id,major_id,direction,ability) VALUES (NULL,'UAV','2.无人机装配检修','2-3-1按照维保规范完成机身清洁、轴承润滑、电池养护、线路紧固等周期性保养 2-3-2检测整机动力性能、飞行稳定性、传感器精度、载荷设备工作状态 2-3-3根据作业需求加装测绘相机、巡检可见光/红外、航拍喷洒等任务载荷并完成适配调试 2-3-4出具设备维保、性能检测报告，给出损耗更换建议');
INSERT OR REPLACE INTO maj_certificate (cert_id,major_id,seq,cert_name,issuer,cert_level,note) VALUES ('UAV-CERT01','UAV','1','民用无人机操控员执照（CAAC）','中国民航局飞行标准司','视距内驾驶员、超视距驾驶员','来源：《2026级无人机应用技术专业人才培养方案.docx》表「职业技能等级证书或职业资格证书」；制定日期 2026年5月30日');
INSERT OR REPLACE INTO maj_certificate (cert_id,major_id,seq,cert_name,issuer,cert_level,note) VALUES ('UAV-CERT02','UAV','2','无人机驾驶员职业技能等级证书','人力资源和社会保障部备案的第三方评价机构','初/中级','来源：《2026级无人机应用技术专业人才培养方案.docx》表「职业技能等级证书或职业资格证书」；制定日期 2026年5月30日');
INSERT OR REPLACE INTO maj_certificate (cert_id,major_id,seq,cert_name,issuer,cert_level,note) VALUES ('UAV-CERT03','UAV','3','无人机装调检修工职业技能等级证书','人力资源和社会保障部备案的第三方评价机构','初/中级','来源：《2026级无人机应用技术专业人才培养方案.docx》表「职业技能等级证书或职业资格证书」；制定日期 2026年5月30日');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'UAV','通识课程平台','公共必修课程','思想道德与法治、毛泽东思想和中国特色社会主义理论体系概论、习近平新时代中国特色社会主义思想概论、四史（选学一门）、形势与政策（含廉洁修身）、体育（一至四）、大学生心理健康教育、中华优秀传统文化、劳动教育、军事理论、高职英语（一、二）、国家安全教育、走在前列的广东实践');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'UAV','通识课程平台','公共选修课程','美育、节能减排、绿色环保、金融知识、社会责任、危机干预、健康导航、艺术赏析等课程');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'UAV','专业课程平台','专业群共享课程','编程基础、网络技术基础');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'UAV','专业课程平台','专业基础必修 课程','低空飞行法律法规、无人机导论、电工电子技术、工程制图与CAD、空气动力学与飞行原理');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'UAV','专业课程平台','专业核心课程','无人机结构与系统、无人机飞行控制技术、无人机组装与调试、传感器与检测技术、无人机任务载荷技术、无人机检修与航电维修');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'UAV','专业课程平台','专业延展课程','CAAC无人机操作员考证、无人机装调检修工考证');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'UAV','专业课程平台','专业拓展课程','无人机巡检应用技术、航迹规划与地面站应用、无人机航拍技术、无人机航空物流技术、航拍后期处理技术、行业应用认知（巡检+航拍）、智能飞行器AI应用、无人机智能数据应用技术');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'UAV','实践课程平台','专项实践课程','入学教育与专业概论、军事实践');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'UAV','实践课程平台','综合技能课程','无人机模拟器飞行实训、无人机户外飞行技术实训、无人机组装调试与检修综合实训');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'UAV','实践课程平台','企业实践教学 课程','专业认知、认识实习、岗位实习');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'UAV','就业与育人体系平台','双创就业课程','创新创业通识课程、就业与职业规划、职场分享');
INSERT INTO maj_course_platform (id,major_id,platform,module,courses) VALUES (NULL,'UAV','就业与育人体系平台','十大育人体系 课程','“三全育人、五育并举”十大育人体系课程');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26GC060001','UAV','26GC060001','思想道德与法治','通识课程平台 / 公共必修课程',3.0,48.0,48.0,0.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',1,'UAV-26GC060001','思想道德与法治','公共必修课程','2/12W',3.0,48.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',2,'UAV-26GC060001','思想道德与法治','公共必修课程','2/12W',3.0,48.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26GC060002','UAV','26GC060002','毛泽东思想和中国特色社会主义理论体系概论','通识课程平台 / 公共必修课程',2.0,28.0,28.0,0.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',3,'UAV-26GC060002','毛泽东思想和中国特色社会主义理论体系概论','公共必修课程','2/14W',2.0,28.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'UAV','考试课','3','毛泽东思想和中国特色社会主义理论体系概论','2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26GC060002');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26GC060003','UAV','26GC060003','习近平新时代中国特色社会主义思想概论','通识课程平台 / 公共必修课程',3.0,44.0,44.0,0.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',4,'UAV-26GC060003','习近平新时代中国特色社会主义思想概论','公共必修课程','4/11W',3.0,44.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26GC060004','UAV','26GC060004','形势与政策','通识课程平台 / 公共必修课程',1.0,48.0,24.0,24.0,'考查',0,0,'★1｜来源：《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',1,'UAV-26GC060004','形势与政策','公共必修课程','2/4W',1.0,48.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',2,'UAV-26GC060004','形势与政策','公共必修课程','2/4W',1.0,48.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',3,'UAV-26GC060004','形势与政策','公共必修课程','2/4W',1.0,48.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',4,'UAV-26GC060004','形势与政策','公共必修课程','2/4W',1.0,48.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',5,'UAV-26GC060004','形势与政策','公共必修课程','2/4W',1.0,48.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',6,'UAV-26GC060004','形势与政策','公共必修课程','2/4W',1.0,48.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26GC060005','UAV','26GC060005','四史（选学1门课程）','通识课程平台 / 公共必修课程',1.0,16.0,10.0,6.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',1,'UAV-26GC060005','四史（选学1门课程）','公共必修课程','2/4W',1.0,16.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',2,'UAV-26GC060005','四史（选学1门课程）','公共必修课程','2/4W',1.0,16.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26GC030001','UAV','26GC030001','体育与健康一','通识课程平台 / 公共必修课程',1.5,26.0,4.0,22.0,'考查',0,0,'★2｜来源：《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',1,'UAV-26GC030001','体育与健康一','公共必修课程','2/13W',1.5,26.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26GC030002','UAV','26GC030002','体育与健康二','通识课程平台 / 公共必修课程',2.0,32.0,4.0,28.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',2,'UAV-26GC030002','体育与健康二','公共必修课程','2/16W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26GC030003','UAV','26GC030003','体育与健康三','通识课程平台 / 公共必修课程',1.5,26.0,4.0,22.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',3,'UAV-26GC030003','体育与健康三','公共必修课程','2/13W',1.5,26.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26GC030004','UAV','26GC030004','体育与健康四','通识课程平台 / 公共必修课程',1.5,24.0,4.0,20.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',4,'UAV-26GC030004','体育与健康四','公共必修课程','2/12W',1.5,24.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26GC000001','UAV','26GC000001','大学生心理健康教育','通识课程平台 / 公共必修课程',2.0,32.0,12.0,20.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',1,'UAV-26GC000001','大学生心理健康教育','公共必修课程','2/4W',2.0,32.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',2,'UAV-26GC000001','大学生心理健康教育','公共必修课程','2/4W',2.0,32.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',3,'UAV-26GC000001','大学生心理健康教育','公共必修课程','2/4W',2.0,32.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',4,'UAV-26GC000001','大学生心理健康教育','公共必修课程','2/4W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26GC030005','UAV','26GC030005','中华优秀传统文化','通识课程平台 / 公共必修课程',1.5,24.0,20.0,4.0,'考查',0,0,'★3｜来源：《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',2,'UAV-26GC030005','中华优秀传统文化','公共必修课程','2/12W',1.5,24.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26GC030006','UAV','26GC030006','劳动教育','通识课程平台 / 公共必修课程',1.0,20.0,4.0,16.0,'考查',0,0,'★4｜来源：《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',1,'UAV-26GC030006','劳动教育','公共必修课程','2/2W',1.0,20.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',2,'UAV-26GC030006','劳动教育','公共必修课程','2/8W',1.0,20.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26GC000002','UAV','26GC000002','军事理论','通识课程平台 / 公共必修课程',2.0,36.0,16.0,20.0,'考查',0,0,'★5｜来源：《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',1,'UAV-26GC000002','军事理论','公共必修课程','4/9W',2.0,36.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26GC060006','UAV','26GC060006','国家安全教育','通识课程平台 / 公共必修课程',1.0,16.0,8.0,8.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',1,'UAV-26GC060006','国家安全教育','公共必修课程','8/T',1.0,16.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',2,'UAV-26GC060006','国家安全教育','公共必修课程','8/T',1.0,16.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26GC030007','UAV','26GC030007','高职英语一','通识课程平台 / 公共必修课程',3.0,52.0,36.0,16.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',1,'UAV-26GC030007','高职英语一','公共必修课程','4/13W',3.0,52.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'UAV','考试课','1','高职英语一','2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26GC030007');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26GC030008','UAV','26GC030008','高职英语二','通识课程平台 / 公共必修课程',4.0,60.0,44.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',2,'UAV-26GC030008','高职英语二','公共必修课程','4/15W',4.0,60.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26GC010001','UAV','26GC010001','人工智能导论','通识课程平台 / 公共必修课程',3.0,48.0,10.0,38.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',1,'UAV-26GC010001','人工智能导论','公共必修课程','4/12W',3.0,48.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26GC060007','UAV','26GC060007','走在前列的广东实践','通识课程平台 / 公共必修课程',1.0,16.0,12.0,4.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',4,'UAV-26GC060007','走在前列的广东实践','公共必修课程','2/8W',1.0,16.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26GE000001','UAV','26GE000001','公共选修1','通识课程平台 / 公共选修课程',2.0,32.0,16.0,16.0,'考查',0,0,'美育、节能减排、绿色环保、金融知识、社会责任、危机干预、健康导航、艺术赏析等课程｜来源：《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',2,'UAV-26GE000001','公共选修1','公共选修课程','2/16W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26GE000002','UAV','26GE000002','公共选修2','通识课程平台 / 公共选修课程',2.0,32.0,16.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',3,'UAV-26GE000002','公共选修2','公共选修课程','2/16W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26GE000003','UAV','26GE000003','公共选修3','通识课程平台 / 公共选修课程',2.0,32.0,16.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',4,'UAV-26GE000003','公共选修3','公共选修课程','2/16W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26GE000004','UAV','26GE000004','公共选修4','通识课程平台 / 公共选修课程',2.0,32.0,16.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',5,'UAV-26GE000004','公共选修4','公共选修课程','4/8W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26SM010901','UAV','26SM010901','编程基础','专业课程平台 / 专业群共享课程',5.0,78.0,32.0,46.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',1,'UAV-26SM010901','编程基础','专业群共享课程','6/13W',5.0,78.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'UAV','考试课','1','编程基础','2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26SM010901');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26SM010902','UAV','26SM010902','网络技术基础','专业课程平台 / 专业群共享课程',2.0,32.0,16.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',2,'UAV-26SM010902','网络技术基础','专业群共享课程','2/16W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26SM011101','UAV','26SM011101','低空飞行法律法规','专业课程平台 / 专业基础必修课程',1.5,26.0,26.0,0.0,'考查',0,0,'人文社科课程｜来源：《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',1,'UAV-26SM011101','低空飞行法律法规','专业基础必修课程','2/13W',1.5,26.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26SM011102','UAV','26SM011102','无人机导论','专业课程平台 / 专业基础必修课程',1.5,26.0,16.0,10.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',1,'UAV-26SM011102','无人机导论','专业基础必修课程','2/13W',1.5,26.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26SM011103','UAV','26SM011103','电工电子技术','专业课程平台 / 专业基础必修课程',3.0,52.0,20.0,32.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',1,'UAV-26SM011103','电工电子技术','专业基础必修课程','4/13W',3.0,52.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'UAV','考试课','1','电工电子技术','2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26SM011103');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26SM011104','UAV','26SM011104','工程制图与CAD','专业课程平台 / 专业基础必修课程',2.0,32.0,8.0,24.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',2,'UAV-26SM011104','工程制图与CAD','专业基础必修课程','2/16W',2.0,32.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26SM011105','UAV','26SM011105','空气动力学与飞行原理','专业课程平台 / 专业基础必修课程',2.0,32.0,20.0,12.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',2,'UAV-26SM011105','空气动力学与飞行原理','专业基础必修课程','2/16W',2.0,32.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'UAV','考试课','2','空气动力学与飞行原理','2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26SM011105');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26SI011101','UAV','26SI011101','无人机结构与系统','专业课程平台 / 专业核心课程',6.0,96.0,48.0,48.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',2,'UAV-26SI011101','无人机结构与系统','专业核心课程','6/16W',6.0,96.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'UAV','考试课','2','无人机结构与系统','2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26SI011101');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26SI011102','UAV','26SI011102','无人机飞行控制技术','专业课程平台 / 专业核心课程',6.0,96.0,36.0,60.0,'考查',0,1,'技能竞赛｜来源：《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',2,'UAV-26SI011102','无人机飞行控制技术','专业核心课程','6/16W',6.0,96.0,'考查');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'UAV','技能竞赛','2','无人机飞行控制技术','2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26SI011102');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26SI011103','UAV','26SI011103','无人机组装与调试','专业课程平台 / 专业核心课程',6.0,96.0,36.0,60.0,'考试',1,1,'技能竞赛｜来源：《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',3,'UAV-26SI011103','无人机组装与调试','专业核心课程','6/16W',6.0,96.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'UAV','技能竞赛','3','无人机组装与调试','2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26SI011103');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26SI011104','UAV','26SI011104','传感器与检测技术','专业课程平台 / 专业核心课程',6.0,96.0,48.0,48.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',3,'UAV-26SI011104','传感器与检测技术','专业核心课程','6/16W',6.0,96.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'UAV','考试课','3','传感器与检测技术','2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26SI011104');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26SI011105','UAV','26SI011105','无人机任务载荷技术','专业课程平台 / 专业核心课程',6.0,96.0,48.0,48.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',4,'UAV-26SI011105','无人机任务载荷技术','专业核心课程','6/16W',6.0,96.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'UAV','考试课','4','无人机任务载荷技术','2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26SI011105');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26SI011106','UAV','26SI011106','无人机检修与航电维修','专业课程平台 / 专业核心课程',6.0,96.0,36.0,60.0,'考试',1,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',4,'UAV-26SI011106','无人机检修与航电维修','专业核心课程','6/16W',6.0,96.0,'考试');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'UAV','考试课','4','无人机检修与航电维修','2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26SI011106');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26ST011101','UAV','26ST011101','CAAC无人机操作员考证','专业课程平台 / 专业延展课程',4.0,64.0,32.0,32.0,'考查',0,0,'考证｜来源：《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',3,'UAV-26ST011101','CAAC无人机操作员考证','专业延展课程','4/16W',4.0,64.0,'考查');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'UAV','考证课','3','CAAC无人机操作员考证','2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26ST011101');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26ST011102','UAV','26ST011102','无人机装调检修工考证','专业课程平台 / 专业延展课程',4.0,64.0,32.0,32.0,'考查',0,0,'考证｜来源：《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',4,'UAV-26ST011102','无人机装调检修工考证','专业延展课程','4/16W',4.0,64.0,'考查');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'UAV','考证课','4','无人机装调检修工考证','2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26ST011102');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26SE011101','UAV','26SE011101','无人机巡检应用技术','专业课程平台 / 专业拓展课程',4.0,64.0,24.0,40.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',3,'UAV-26SE011101','无人机巡检应用技术','专业拓展课程','4/16w',4.0,64.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26SE011102','UAV','26SE011102','无人机航拍技术','专业课程平台 / 专业拓展课程',4.0,64.0,16.0,48.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',4,'UAV-26SE011102','无人机航拍技术','专业拓展课程','4/16w',4.0,64.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26SE011103','UAV','26SE011103','航拍后期处理技术','专业课程平台 / 专业拓展课程',2.5,40.0,16.0,24.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',5,'UAV-26SE011103','航拍后期处理技术','专业拓展课程','4/10w',2.5,40.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26SE011104','UAV','26SE011104','智能飞行器AI应用','专业课程平台 / 专业拓展课程',1.0,20.0,10.0,10.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',5,'UAV-26SE011104','智能飞行器AI应用','专业拓展课程','2/10w',1.0,20.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26PC000001','UAV','26PC000001','入学教育与专业概论','实践课程平台 / 专项实践课程',0.5,8.0,8.0,0.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',1,'UAV-26PC000001','入学教育与专业概论','专项实践课程','2/T',0.5,8.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',2,'UAV-26PC000001','入学教育与专业概论','专项实践课程','2/T',0.5,8.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',3,'UAV-26PC000001','入学教育与专业概论','专项实践课程','2/T',0.5,8.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',4,'UAV-26PC000001','入学教育与专业概论','专项实践课程','2/T',0.5,8.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26PC000002','UAV','26PC000002','军事实践','实践课程平台 / 专项实践课程',2.0,112.0,0.0,112.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',1,'UAV-26PC000002','军事实践','专项实践课程','3W',2.0,112.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26PW011101','UAV','26PW011101','无人机模拟器飞行实训','实践课程平台 / 综合技能课程',2.0,40.0,NULL,40.0,'其他',0,0,'专周实训1｜来源：《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',2,'UAV-26PW011101','无人机模拟器飞行实训','综合技能课程','2W',2.0,40.0,'其他');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'UAV','实习节点','2','无人机模拟器飞行实训','2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26PW011101');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26PW011102','UAV','26PW011102','无人机户外飞行技术实训','实践课程平台 / 综合技能课程',2.0,40.0,NULL,40.0,'其他',0,0,'专周实训2｜来源：《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',3,'UAV-26PW011102','无人机户外飞行技术实训','综合技能课程','2W',2.0,40.0,'其他');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'UAV','实习节点','3','无人机户外飞行技术实训','2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26PW011102');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26PW011103','UAV','26PW011103','无人机组装调试与检修综合实训','实践课程平台 / 综合技能课程',2.0,40.0,NULL,40.0,'其他',0,0,'专周实训3｜来源：《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',4,'UAV-26PW011103','无人机组装调试与检修综合实训','综合技能课程','2W',2.0,40.0,'其他');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'UAV','实习节点','4','无人机组装调试与检修综合实训','2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26PW011103');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26PB000001','UAV','26PB000001','专业认知','实践课程平台 / 企业实践教学',0.5,8.0,NULL,8.0,'考查',0,0,'在1门核心课程中安排课时｜来源：《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',1,'UAV-26PB000001','专业认知','企业实践教学','8/T',0.5,8.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26PB000002','UAV','26PB000002','认识实习','实践课程平台 / 企业实践教学',1.0,16.0,NULL,16.0,'考查',0,0,'在2门核心课程中安排课时｜来源：《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',2,'UAV-26PB000002','认识实习','企业实践教学','8/T',1.0,16.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',3,'UAV-26PB000002','认识实习','企业实践教学','8/T',1.0,16.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26PB000003','UAV','26PB000003','岗位实习','实践课程平台 / 企业实践教学',26.0,360.0,0.0,360.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',5,'UAV-26PB000003','岗位实习','企业实践教学','6W',26.0,360.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',6,'UAV-26PB000003','岗位实习','企业实践教学','20W',26.0,360.0,'考查');
INSERT INTO maj_key_node (id,major_id,node_type,semester,detail,src_ref) VALUES (NULL,'UAV','岗位实习','5','岗位实习','2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm / 26PB000003');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26EC000001','UAV','26EC000001','创新创业通识课程','就业与育人体系平台 / 双创就业
课程',1.0,16.0,8.0,8.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',1,'UAV-26EC000001','创新创业通识课程','双创就业
课程','2/4W',1.0,16.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',2,'UAV-26EC000001','创新创业通识课程','双创就业
课程','2/4W',1.0,16.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26EC000002','UAV','26EC000002','就业与职业规划','就业与育人体系平台 / 双创就业
课程',1.0,20.0,4.0,16.0,'考查',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',1,'UAV-26EC000002','就业与职业规划','双创就业
课程','2/6W',1.0,20.0,'考查');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',4,'UAV-26EC000002','就业与职业规划','双创就业
课程','2/4W',1.0,20.0,'考查');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26EC000003','UAV','26EC000003','职场分享','就业与育人体系平台 / 双创就业
课程',0.5,8.0,NULL,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',3,'UAV-26EC000003','职场分享','双创就业
课程','2/4W',0.5,8.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26ES000001','UAV','26ES000001','文化育人','就业与育人体系平台 / 双创就业
课程',1.5,24.0,16.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',1,'UAV-26ES000001','文化育人','双创就业
课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',2,'UAV-26ES000001','文化育人','双创就业
课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',3,'UAV-26ES000001','文化育人','双创就业
课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',4,'UAV-26ES000001','文化育人','双创就业
课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',5,'UAV-26ES000001','文化育人','双创就业
课程','★',1.5,24.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26ES000002','UAV','26ES000002','管理育人','就业与育人体系平台 / 双创就业
课程',2.5,40.0,8.0,32.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',1,'UAV-26ES000002','管理育人','双创就业
课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',2,'UAV-26ES000002','管理育人','双创就业
课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',3,'UAV-26ES000002','管理育人','双创就业
课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',4,'UAV-26ES000002','管理育人','双创就业
课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',5,'UAV-26ES000002','管理育人','双创就业
课程','★',2.5,40.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26ES000003','UAV','26ES000003','服务育人','就业与育人体系平台 / 双创就业
课程',1.0,16.0,8.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',1,'UAV-26ES000003','服务育人','双创就业
课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',2,'UAV-26ES000003','服务育人','双创就业
课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',3,'UAV-26ES000003','服务育人','双创就业
课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',4,'UAV-26ES000003','服务育人','双创就业
课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',5,'UAV-26ES000003','服务育人','双创就业
课程','★',1.0,16.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26ES000004','UAV','26ES000004','网络育人','就业与育人体系平台 / 双创就业
课程',1.0,16.0,8.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',1,'UAV-26ES000004','网络育人','双创就业
课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',2,'UAV-26ES000004','网络育人','双创就业
课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',3,'UAV-26ES000004','网络育人','双创就业
课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',4,'UAV-26ES000004','网络育人','双创就业
课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',5,'UAV-26ES000004','网络育人','双创就业
课程','★',1.0,16.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26ES000005','UAV','26ES000005','科研育人','就业与育人体系平台 / 双创就业
课程',1.5,24.0,8.0,16.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',1,'UAV-26ES000005','科研育人','双创就业
课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',2,'UAV-26ES000005','科研育人','双创就业
课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',3,'UAV-26ES000005','科研育人','双创就业
课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',4,'UAV-26ES000005','科研育人','双创就业
课程','★',1.5,24.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',5,'UAV-26ES000005','科研育人','双创就业
课程','★',1.5,24.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26ES000006','UAV','26ES000006','课程育人','就业与育人体系平台 / 双创就业
课程',1.0,16.0,8.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',1,'UAV-26ES000006','课程育人','双创就业
课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',2,'UAV-26ES000006','课程育人','双创就业
课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',3,'UAV-26ES000006','课程育人','双创就业
课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',4,'UAV-26ES000006','课程育人','双创就业
课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',5,'UAV-26ES000006','课程育人','双创就业
课程','★',1.0,16.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26ES000007','UAV','26ES000007','心理育人','就业与育人体系平台 / 双创就业
课程',1.0,16.0,8.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',1,'UAV-26ES000007','心理育人','双创就业
课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',2,'UAV-26ES000007','心理育人','双创就业
课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',3,'UAV-26ES000007','心理育人','双创就业
课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',4,'UAV-26ES000007','心理育人','双创就业
课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',5,'UAV-26ES000007','心理育人','双创就业
课程','★',1.0,16.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26ES000008','UAV','26ES000008','实践育人','就业与育人体系平台 / 双创就业
课程',2.5,40.0,24.0,16.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',1,'UAV-26ES000008','实践育人','双创就业
课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',2,'UAV-26ES000008','实践育人','双创就业
课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',3,'UAV-26ES000008','实践育人','双创就业
课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',4,'UAV-26ES000008','实践育人','双创就业
课程','★',2.5,40.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',5,'UAV-26ES000008','实践育人','双创就业
课程','★',2.5,40.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26ES000009','UAV','26ES000009','资助育人','就业与育人体系平台 / 双创就业
课程',1.0,16.0,8.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',1,'UAV-26ES000009','资助育人','双创就业
课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',2,'UAV-26ES000009','资助育人','双创就业
课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',3,'UAV-26ES000009','资助育人','双创就业
课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',4,'UAV-26ES000009','资助育人','双创就业
课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',5,'UAV-26ES000009','资助育人','双创就业
课程','★',1.0,16.0,'其他');
INSERT OR REPLACE INTO maj_course (course_id,major_id,course_code,course_name,module,credit,hours_total,hours_theory,hours_practice,assessment,is_exam,is_competition,note) VALUES ('UAV-26ES000010','UAV','26ES000010','组织育人','就业与育人体系平台 / 十大育人体系课程',1.0,16.0,8.0,8.0,'其他',0,0,NULL);
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',1,'UAV-26ES000010','组织育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',2,'UAV-26ES000010','组织育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',3,'UAV-26ES000010','组织育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',4,'UAV-26ES000010','组织育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT INTO maj_semester_course (id,major_id,semester,course_id,course_name,module,schedule,credit,hours,assessment) VALUES (NULL,'UAV',5,'UAV-26ES000010','组织育人','十大育人体系课程','★',1.0,16.0,'其他');
INSERT OR REPLACE INTO maj_semester (major_id,semester,weeks_regular,weeks_practice,weeks_total,note) VALUES ('UAV',1,NULL,NULL,NULL,'原文 I5:N5 = ｜来源：《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO maj_semester (major_id,semester,weeks_regular,weeks_practice,weeks_total,note) VALUES ('UAV',2,NULL,NULL,NULL,'原文 I5:N5 = ｜来源：《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO maj_semester (major_id,semester,weeks_regular,weeks_practice,weeks_total,note) VALUES ('UAV',3,NULL,NULL,NULL,'原文 I5:N5 = ｜来源：《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO maj_semester (major_id,semester,weeks_regular,weeks_practice,weeks_total,note) VALUES ('UAV',4,NULL,NULL,NULL,'原文 I5:N5 = ｜来源：《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO maj_semester (major_id,semester,weeks_regular,weeks_practice,weeks_total,note) VALUES ('UAV',5,NULL,NULL,NULL,'原文 I5:N5 = ｜来源：《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO maj_semester (major_id,semester,weeks_regular,weeks_practice,weeks_total,note) VALUES ('UAV',6,NULL,NULL,NULL,'原文 I5:N5 = ｜来源：《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO maj_path_coverage (major_id,path,coverage,note,path_code) VALUES ('UAV','就业','充分覆盖','《2026级无人机应用技术专业人才培养方案.docx》表1/晋升表/能力表/证书表 + 《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》课程与学期安排','PATH-EMP');
INSERT OR REPLACE INTO maj_path_coverage (major_id,path,coverage,note,path_code) VALUES ('UAV','专插本 / 专升本','未覆盖','未覆盖：本次两册原文未检索到专插本 / 专升本 / 专本衔接 / 自考相沟通相关表述。','PATH-UPG');
INSERT OR REPLACE INTO maj_path_coverage (major_id,path,coverage,note,path_code) VALUES ('UAV','考编','未覆盖','本次两册原文未检索到公务员 / 事业单位编制 / 考编相关表述。','PATH-GOV');
INSERT INTO maj_data_issue (id,major_id,issue_no,issue,handling) VALUES (NULL,'UAV','UAV-I01','教学进程表中仅 D 列有课程名、无课程代码的备选课程行（专业拓展课程）未作为独立课程入库，原文保留在册 §7。','按原文保留，不推测、不补写');
INSERT INTO maj_data_issue (id,major_id,issue_no,issue,handling) VALUES (NULL,'UAV','UAV-I02','小计 / 合计行未作为课程入库；学分、学时、周学时原文保留在册 §8。','按原文保留，不推测、不补写');
INSERT INTO maj_data_issue (id,major_id,issue_no,issue,handling) VALUES (NULL,'UAV','UAV-I03','各学期周数按原文 I5:N5 的「x+yW」拆分为两个数字并求和，未对口径作定性解释。','按原文保留，不推测、不补写');
INSERT INTO maj_data_issue (id,major_id,issue_no,issue,handling) VALUES (NULL,'UAV','UAV-I04','文件未标注生效日期，仅标注制定日期 2026年5月30日；所有引用按制定日期口径标注。','按原文保留，不推测、不补写');
INSERT INTO maj_data_issue (id,major_id,issue_no,issue,handling) VALUES (NULL,'UAV','UAV-I05','毕业要求原文为「不低于166.5分，2762学时」，「分」字按原文记录，未改写为「学分」。','按原文保留，不推测、不补写');
INSERT OR IGNORE INTO fact_major (major_name,college_id,major_code,is_key,is_hot,tags,tuition_note,note,doc_id,college_basis,college_confirmed) VALUES ('无人机应用技术','C01','460609',0,0,'2026级培养方案',NULL,'来源：《2026级无人机应用技术专业人才培养方案.docx》+《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》','MAJOR_UAV','《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》A2 行 所属学院=信息学院',1);
INSERT OR REPLACE INTO act_major_position (mp_id,college_name,major_name,positions_text,has_national_standard,note,doc_id) VALUES ('UAV-MP01','信息学院','无人机应用技术','无人机装配调试、飞行操控、航拍、售前售后技术服务、行业应用、检测维护；无人机飞行操控：无人机飞手、航拍操作员→资深专项飞手、飞行教官、编队飞行项目经理、航拍项目负责人；无人机装调检修：无人机组装技术员、无人机检修技术员→高级检修/装配组长、装调工程师、设备维护主管、质量检测工程师；无人机航拍：航拍操作飞手、航拍素材采集技术员、航拍设备运维助理→航拍项目负责人、航拍视觉策划师、航拍后期剪辑主管、航拍业务运营主管、航拍工作室自主创业经营者；无人机行业巡检：电力/光伏/管道/安防巡检飞手→巡检专项技术飞手、巡检项目负责人、智能巡检方案工程师、巡检技术培训讲师；无人机技术服务：无人机售前 / 售后技术员→无人机技术支持经理、行业应用方案设计师','原文未标注','来源：《2026级无人机应用技术专业人才培养方案.docx》表1/岗位能力晋升表；制定日期 2026年5月30日；岗位职责与薪资原文未给出','MAJOR_UAV');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_UAV#0001','MAJOR_UAV','1','专业概况','1','1、专业概况',2,NULL,NULL,'| 项目 | 内容 | 来源 |
|---|---|---|
| 专业名称 | 无人机应用技术 | 《2026级无人机应用技术专业人才培养方案.docx》二、专业名称、代码及所属专业群 |
| 专业代码 | 460609 | 《2026级无人机应用技术专业人才培养方案.docx》二 / 《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》A2 行 |
| 所属专业大类 | 装备制造大类（46） | 《2026级无人机应用技术专业人才培养方案.docx》表1 职业面向分析表 |
| 所属专业类 | 航空装配类（4606） | 《2026级无人机应用技术专业人才培养方案.docx》表1 职业面向分析表 |
| 类型 | 三年制高职 | 《2026级无人机应用技术专业人才培养方案.docx》封面 |
| 学制 | 三年 | 《2026级无人机应用技术专业人才培养方案.docx》四、学制 |
| 入学要求 | 普通高中毕业生、中等职业学校毕业生或同等学历者。 | 《2026级无人机应用技术专业人才培养方案.docx》三、入学要求 |
| 专业群 | 原文未标注 | 《2026级无人机应用技术专业人才培养方案.docx》二、专业名称、代码及所属专业群 |
| 所属学院 | 信息学院 | 《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》A2 行 |
| 制定人 / 审核人 | 廖莉 / 王珂 | 《2026级无人机应用技术专业人才培养方案.docx》封面表 |
| 制定日期 | 2026年5月30日 | 《2026级无人机应用技术专业人才培养方案.docx》封面表 |
| 毕业学分 / 学时 | 不低于166.5分，2762学时；参加6个月岗位实习，且考核合格。 | 《2026级无人机应用技术专业人才培养方案.docx》八、毕业学分 |
| 证书要求 | 原则上须在本校就读期间获得至少1个职业技能等级证书或职业资格证书 | 《2026级无人机应用技术专业人才培养方案.docx》八、毕业学分 |

**培养目标（原文）**

本专业以立德树人为根本，培养能够践行社会主义核心价值观，德智体美劳全面发展，具有一定科学文化水平，良好的人文素养、科学素养、数字素养、职业道德、创新意识、爱岗敬业的职业精神和精益求精的工匠精神，较强的就业创业能力和可持续发展的能力，掌握无人机应用领域专业知识和技术技能，具备职业综合素质和行动能力；立足区域智能制造、测绘地理信息、电力能源运维、现代农业、安防应急等地方支柱与新兴产业发展需求，面向无人机航空应用产业，掌握低空飞行法规、无人机构造原理、空气动力学、电工电子、机组装调、飞控操作、航迹规划、设备检修、行业载荷应用、Python智能基础等知识和技术技能，可胜任无人机飞行操控、无人机装调检修、无人机行业巡检和无人机航拍四大核心岗位，能独立完成无人机安全飞行作业、整机装配调试、航电故障维修、电力光伏管道智能巡检等典型工作任务，懂安全、精操作、会维修、能适配多行业场景作业的高素质技术技能人才。

**毕业要求（原文）**

根据本专业人才培养方案确定的目标和培养规格，学生须在规定修业年限内修满专业人才培养方案规定的全部课程且考核合格，“三全育人·五育并举”十大育人体系第二课堂达到规定学分，《国家学生体质健康标准》测试合格，符合《广州华南商贸职业学院学籍管理规定》规定的毕业条件，原则上须在本校就读期间获得至少1个职业技能等级证书或职业资格证书，准予毕业。

不低于166.5分，2762学时；参加6个月岗位实习，且考核合格。

> 来源：《2026级无人机应用技术专业人才培养方案.docx》《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。',1607,'KB_MAJOR_460609_S1');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_UAV#0001','MAJOR_UAV','1、专业概况','| 项目 | 内容 | 来源 |
|---|---|---|
| 专业名称 | 无人机应用技术 | 《2026级无人机应用技术专业人才培养方案.docx》二、专业名称、代码及所属专业群 |
| 专业代码 | 460609 | 《2026级无人机应用技术专业人才培养方案.docx》二 / 《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》A2 行 |
| 所属专业大类 | 装备制造大类（46） | 《2026级无人机应用技术专业人才培养方案.docx》表1 职业面向分析表 |
| 所属专业类 | 航空装配类（4606） | 《2026级无人机应用技术专业人才培养方案.docx》表1 职业面向分析表 |
| 类型 | 三年制高职 | 《2026级无人机应用技术专业人才培养方案.docx》封面 |
| 学制 | 三年 | 《2026级无人机应用技术专业人才培养方案.docx》四、学制 |
| 入学要求 | 普通高中毕业生、中等职业学校毕业生或同等学历者。 | 《2026级无人机应用技术专业人才培养方案.docx》三、入学要求 |
| 专业群 | 原文未标注 | 《2026级无人机应用技术专业人才培养方案.docx》二、专业名称、代码及所属专业群 |
| 所属学院 | 信息学院 | 《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》A2 行 |
| 制定人 / 审核人 | 廖莉 / 王珂 | 《2026级无人机应用技术专业人才培养方案.docx》封面表 |
| 制定日期 | 2026年5月30日 | 《2026级无人机应用技术专业人才培养方案.docx》封面表 |
| 毕业学分 / 学时 | 不低于166.5分，2762学时；参加6个月岗位实习，且考核合格。 | 《2026级无人机应用技术专业人才培养方案.docx》八、毕业学分 |
| 证书要求 | 原则上须在本校就读期间获得至少1个职业技能等级证书或职业资格证书 | 《2026级无人机应用技术专业人才培养方案.docx》八、毕业学分 |

**培养目标（原文）**

本专业以立德树人为根本，培养能够践行社会主义核心价值观，德智体美劳全面发展，具有一定科学文化水平，良好的人文素养、科学素养、数字素养、职业道德、创新意识、爱岗敬业的职业精神和精益求精的工匠精神，较强的就业创业能力和可持续发展的能力，掌握无人机应用领域专业知识和技术技能，具备职业综合素质和行动能力；立足区域智能制造、测绘地理信息、电力能源运维、现代农业、安防应急等地方支柱与新兴产业发展需求，面向无人机航空应用产业，掌握低空飞行法规、无人机构造原理、空气动力学、电工电子、机组装调、飞控操作、航迹规划、设备检修、行业载荷应用、Python智能基础等知识和技术技能，可胜任无人机飞行操控、无人机装调检修、无人机行业巡检和无人机航拍四大核心岗位，能独立完成无人机安全飞行作业、整机装配调试、航电故障维修、电力光伏管道智能巡检等典型工作任务，懂安全、精操作、会维修、能适配多行业场景作业的高素质技术技能人才。

**毕业要求（原文）**

根据本专业人才培养方案确定的目标和培养规格，学生须在规定修业年限内修满专业人才培养方案规定的全部课程且考核合格，“三全育人·五育并举”十大育人体系第二课堂达到规定学分，《国家学生体质健康标准》测试合格，符合《广州华南商贸职业学院学籍管理规定》规定的毕业条件，原则上须在本校就读期间获得至少1个职业技能等级证书或职业资格证书，准予毕业。

不低于166.5分，2762学时；参加6个月岗位实习，且考核合格。

> 来源：《2026级无人机应用技术专业人才培养方案.docx》《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_UAV#0002','MAJOR_UAV','2','职业面向与专业群定位','2','2、职业面向与专业群定位',2,NULL,NULL,'**表1 职业面向分析表（原文）**

| 所属专业大类（代码） | 所属专业类（代码） | 对应行业（代码） | 主要职业类别（代码） | 主要岗位群或技术领域 | 可取得的职业资格证书（技能等级证书） |
|---|---|---|---|---|---|
| 装备制造大类（46） | 航空装配类（4606） | 通用航空生产服务（5621） | 无人机驾驶员（4-02-04-06）、 无人机装调检修工 (6-23-03-15） | 无人机装配调试、飞行操控、航拍、售前售后技术服务、行业应用、检测维护 | 民用无人机操控员执照（CAAC）、无人机驾驶员、无人机装调检修工（人社技能证书） |

> 来源：《2026级无人机应用技术专业人才培养方案.docx》《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。',393,'KB_MAJOR_460609_S2');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_UAV#0002','MAJOR_UAV','2、职业面向与专业群定位','**表1 职业面向分析表（原文）**

| 所属专业大类（代码） | 所属专业类（代码） | 对应行业（代码） | 主要职业类别（代码） | 主要岗位群或技术领域 | 可取得的职业资格证书（技能等级证书） |
|---|---|---|---|---|---|
| 装备制造大类（46） | 航空装配类（4606） | 通用航空生产服务（5621） | 无人机驾驶员（4-02-04-06）、 无人机装调检修工 (6-23-03-15） | 无人机装配调试、飞行操控、航拍、售前售后技术服务、行业应用、检测维护 | 民用无人机操控员执照（CAAC）、无人机驾驶员、无人机装调检修工（人社技能证书） |

> 来源：《2026级无人机应用技术专业人才培养方案.docx》《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_UAV#0003','MAJOR_UAV','3','岗位能力晋升','3','3、岗位能力晋升',2,NULL,NULL,'**岗位能力晋升分析表（原文）**

| 序号 | 岗位名称 | 岗位类别 | 岗位类别 |
|---|---|---|---|
| 序号 | 岗位名称 | 初始岗位 | 发展岗位 |
| 1 | 无人机飞行操控 | 无人机飞手、航拍操作员 | 资深专项飞手、飞行教官、编队飞行项目经理、航拍项目负责人 |
| 2 | 无人机装调检修 | 无人机组装技术员、无人机检修技术员 | 高级检修/装配组长、装调工程师、设备维护主管、质量检测工程师 |
| 3 | 无人机航拍 | 航拍操作飞手、航拍素材采集技术员、航拍设备运维助理 | 航拍项目负责人、航拍视觉策划师、航拍后期剪辑主管、航拍业务运营主管、航拍工作室自主创业经营者 |
| 4 | 无人机行业巡检 | 电力/光伏/管道/安防巡检飞手 | 巡检专项技术飞手、巡检项目负责人、智能巡检方案工程师、巡检技术培训讲师 |
| 5 | 无人机技术服务 | 无人机售前 / 售后技术员 | 无人机技术支持经理、行业应用方案设计师 |

> 来源：《2026级无人机应用技术专业人才培养方案.docx》《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。',532,'KB_MAJOR_460609_S2');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_UAV#0003','MAJOR_UAV','3、岗位能力晋升','**岗位能力晋升分析表（原文）**

| 序号 | 岗位名称 | 岗位类别 | 岗位类别 |
|---|---|---|---|
| 序号 | 岗位名称 | 初始岗位 | 发展岗位 |
| 1 | 无人机飞行操控 | 无人机飞手、航拍操作员 | 资深专项飞手、飞行教官、编队飞行项目经理、航拍项目负责人 |
| 2 | 无人机装调检修 | 无人机组装技术员、无人机检修技术员 | 高级检修/装配组长、装调工程师、设备维护主管、质量检测工程师 |
| 3 | 无人机航拍 | 航拍操作飞手、航拍素材采集技术员、航拍设备运维助理 | 航拍项目负责人、航拍视觉策划师、航拍后期剪辑主管、航拍业务运营主管、航拍工作室自主创业经营者 |
| 4 | 无人机行业巡检 | 电力/光伏/管道/安防巡检飞手 | 巡检专项技术飞手、巡检项目负责人、智能巡检方案工程师、巡检技术培训讲师 |
| 5 | 无人机技术服务 | 无人机售前 / 售后技术员 | 无人机技术支持经理、行业应用方案设计师 |

> 来源：《2026级无人机应用技术专业人才培养方案.docx》《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_UAV#0004','MAJOR_UAV','4','核心岗位与职业能力','4','4、核心岗位与职业能力',2,NULL,NULL,'**专业核心岗位与职业能力分析（原文）**

| 岗位领域 | 典型工作任务 | 职业能力 | 对应课程 |
|---|---|---|---|
| 1. 无人机飞行操控 | 1-1无人机常规起降、目视手动飞行与安全管控 | 1-1-1熟知低空飞行法律法规、空域申报流程、飞行安全规范 1-1-2熟练在模拟器、户外场地完成无人机起飞、悬停、平移、转向、精准降落 1-1-3能识别大风、障碍物、电磁干扰等飞行风险，具备断电、失稳等突发故障应急处置能力 1-1-4能检查机架、电池、桨叶、遥控器等整机飞行前安全状态 | 1.低空飞行法律法规 2.无人机导论 3.空气动力学与飞行原理 4.无人机飞行控制技术 5.无人机模拟器飞行实训 无人机户外飞行技术实训 |
| 1. 无人机飞行操控 | 1-2地面站航迹规划与全自动自主航线作业 | 1-2-1熟练操作地面站软件，完成打点航线、矩形 / 多边形作业区域规划、高度速度参数设置 1-2-2可设置断点续飞、避障、返航保护等安全参数 1-2-3适配测绘、巡检、航拍不同场景调整航线密度、重叠率、飞行姿态 1-2-4作业后导出、备份飞行轨迹与机载原始数据 | 1.航迹规划与地面站应用 2.无人机飞行控制技术 3.无人机测绘操控员考证 4.无人机巡检应用技术 5.无人机航拍技术 |
| 1. 无人机飞行操控 | 1-3搭载任务载荷开展行业作业（航测/巡检/航拍/航拍） | 1-3-1完成相机、云台、喷洒系统、可见光传感器等任务载荷安装、接线、调试校准 1-3-2操控无人机同步完成航测拍照、设备缺陷拍摄、航拍取景、农药均匀喷洒 1-3-3现场快速筛查作业影像、喷洒均匀度，简单排查载荷卡顿、成像模糊、漏喷等小故障 1-3-4配合行业标准整理作业原始素材与简易工作记录 | 1.无人机任务载荷技术 2.无人机测绘操控员考证 3.无人机巡检应用技术 4.无人机航拍技术 5.传感器与检测技术 Python 与 AI 基础入门 |
| 2.无人机装配检修 | 2-1无人机组装、整机接线与出厂调试 | 2-1-1能识读无人机机械装配图纸、电气接线原理图，使用 CAD 查看简易零件尺寸 2-1-2按工艺规范完成机架、电机、电调、飞控、遥控器、电池、桨叶的组装与线路排布接线 2-1-3完成飞控校准、电调行程校准、电机转向校正、云台平衡调试 2-1-4组装后进行通电自检、低空试飞校验，记录装配调试台账 | 1.工程制图与 CAD 2.电工电子技术 3.无人机组装与调试 4.无人机导论 5.低空飞行法律法规 |
| 2.无人机装配检修 | 2-2无人机整机故障检测、航电系统维修更换 | 2-2-1使用万用表、检测仪排查短路、断路、电压异常等电路故障 2-2-2判断飞控、电调、电机、电池、云台、传感器等航电零部件损坏问题 2-2-3完成损坏元器件拆卸、更换、重新接线匹配 2-2-4维修后整机通电调试、试飞验证修复效果，排查隐性故障 | 1.电工电子技术 2.无人机检修与航电维修 3.传感器与检测技术 4.无人机组装调试与检修综合实训 无人机装调检修工考证 |
| 2.无人机装配检修 | 2-3无人机定期保养、整机性能检测与整机改装适配载荷 | 2-3-1按照维保规范完成机身清洁、轴承润滑、电池养护、线路紧固等周期性保养 2-3-2检测整机动力性能、飞行稳定性、传感器精度、载荷设备工作状态 2-3-3根据作业需求加装测绘相机、巡检可见光/红外、航拍喷洒等任务载荷并完成适配调试 2-3-4出具设备维保、性能检测报告，给出损耗更换建议 | 1.无人机任务载荷技术 2.传感器与检测技术 3.无人机检修与航电维修 4.无人机组装与调试 5.无人机装调检修工考证 |

> 来源：《2026级无人机应用技术专业人才培养方案.docx》《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。',1648,'KB_MAJOR_460609_S2');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_UAV#0004','MAJOR_UAV','4、核心岗位与职业能力','**专业核心岗位与职业能力分析（原文）**

| 岗位领域 | 典型工作任务 | 职业能力 | 对应课程 |
|---|---|---|---|
| 1. 无人机飞行操控 | 1-1无人机常规起降、目视手动飞行与安全管控 | 1-1-1熟知低空飞行法律法规、空域申报流程、飞行安全规范 1-1-2熟练在模拟器、户外场地完成无人机起飞、悬停、平移、转向、精准降落 1-1-3能识别大风、障碍物、电磁干扰等飞行风险，具备断电、失稳等突发故障应急处置能力 1-1-4能检查机架、电池、桨叶、遥控器等整机飞行前安全状态 | 1.低空飞行法律法规 2.无人机导论 3.空气动力学与飞行原理 4.无人机飞行控制技术 5.无人机模拟器飞行实训 无人机户外飞行技术实训 |
| 1. 无人机飞行操控 | 1-2地面站航迹规划与全自动自主航线作业 | 1-2-1熟练操作地面站软件，完成打点航线、矩形 / 多边形作业区域规划、高度速度参数设置 1-2-2可设置断点续飞、避障、返航保护等安全参数 1-2-3适配测绘、巡检、航拍不同场景调整航线密度、重叠率、飞行姿态 1-2-4作业后导出、备份飞行轨迹与机载原始数据 | 1.航迹规划与地面站应用 2.无人机飞行控制技术 3.无人机测绘操控员考证 4.无人机巡检应用技术 5.无人机航拍技术 |
| 1. 无人机飞行操控 | 1-3搭载任务载荷开展行业作业（航测/巡检/航拍/航拍） | 1-3-1完成相机、云台、喷洒系统、可见光传感器等任务载荷安装、接线、调试校准 1-3-2操控无人机同步完成航测拍照、设备缺陷拍摄、航拍取景、农药均匀喷洒 1-3-3现场快速筛查作业影像、喷洒均匀度，简单排查载荷卡顿、成像模糊、漏喷等小故障 1-3-4配合行业标准整理作业原始素材与简易工作记录 | 1.无人机任务载荷技术 2.无人机测绘操控员考证 3.无人机巡检应用技术 4.无人机航拍技术 5.传感器与检测技术 Python 与 AI 基础入门 |
| 2.无人机装配检修 | 2-1无人机组装、整机接线与出厂调试 | 2-1-1能识读无人机机械装配图纸、电气接线原理图，使用 CAD 查看简易零件尺寸 2-1-2按工艺规范完成机架、电机、电调、飞控、遥控器、电池、桨叶的组装与线路排布接线 2-1-3完成飞控校准、电调行程校准、电机转向校正、云台平衡调试 2-1-4组装后进行通电自检、低空试飞校验，记录装配调试台账 | 1.工程制图与 CAD 2.电工电子技术 3.无人机组装与调试 4.无人机导论 5.低空飞行法律法规 |
| 2.无人机装配检修 | 2-2无人机整机故障检测、航电系统维修更换 | 2-2-1使用万用表、检测仪排查短路、断路、电压异常等电路故障 2-2-2判断飞控、电调、电机、电池、云台、传感器等航电零部件损坏问题 2-2-3完成损坏元器件拆卸、更换、重新接线匹配 2-2-4维修后整机通电调试、试飞验证修复效果，排查隐性故障 | 1.电工电子技术 2.无人机检修与航电维修 3.传感器与检测技术 4.无人机组装调试与检修综合实训 无人机装调检修工考证 |
| 2.无人机装配检修 | 2-3无人机定期保养、整机性能检测与整机改装适配载荷 | 2-3-1按照维保规范完成机身清洁、轴承润滑、电池养护、线路紧固等周期性保养 2-3-2检测整机动力性能、飞行稳定性、传感器精度、载荷设备工作状态 2-3-3根据作业需求加装测绘相机、巡检可见光/红外、航拍喷洒等任务载荷并完成适配调试 2-3-4出具设备维保、性能检测报告，给出损耗更换建议 | 1.无人机任务载荷技术 2.传感器与检测技术 3.无人机检修与航电维修 4.无人机组装与调试 5.无人机装调检修工考证 |

> 来源：《2026级无人机应用技术专业人才培养方案.docx》《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_UAV#0005','MAJOR_UAV','5','职业技能等级证书或职业资格证书','5','5、职业技能等级证书或职业资格证书',2,NULL,NULL,'**职业技能等级证书或职业资格证书（原文）**

| 序号 | 证书名称 | 颁证单位 | 等级 |
|---|---|---|---|
| 1 | 民用无人机操控员执照（CAAC） | 中国民航局飞行标准司 | 视距内驾驶员、超视距驾驶员 |
| 2 | 无人机驾驶员职业技能等级证书 | 人力资源和社会保障部备案的第三方评价机构 | 初/中级 |
| 3 | 无人机装调检修工职业技能等级证书 | 人力资源和社会保障部备案的第三方评价机构 | 初/中级 |

> 来源：《2026级无人机应用技术专业人才培养方案.docx》《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。',323,'KB_MAJOR_460609_S3');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_UAV#0005','MAJOR_UAV','5、职业技能等级证书或职业资格证书','**职业技能等级证书或职业资格证书（原文）**

| 序号 | 证书名称 | 颁证单位 | 等级 |
|---|---|---|---|
| 1 | 民用无人机操控员执照（CAAC） | 中国民航局飞行标准司 | 视距内驾驶员、超视距驾驶员 |
| 2 | 无人机驾驶员职业技能等级证书 | 人力资源和社会保障部备案的第三方评价机构 | 初/中级 |
| 3 | 无人机装调检修工职业技能等级证书 | 人力资源和社会保障部备案的第三方评价机构 | 初/中级 |

> 来源：《2026级无人机应用技术专业人才培养方案.docx》《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_UAV#0006','MAJOR_UAV','6','课程体系矩阵','6','6、课程体系矩阵',2,NULL,NULL,'**课程体系矩阵（原文）**

| 专业名称 平台及课程模块 | 专业名称 平台及课程模块 | 无人机应用技术专业课程 |
|---|---|---|
| 通识课程平台 | 公共必修课程 | 思想道德与法治、毛泽东思想和中国特色社会主义理论体系概论、习近平新时代中国特色社会主义思想概论、四史（选学一门）、形势与政策（含廉洁修身）、体育（一至四）、大学生心理健康教育、中华优秀传统文化、劳动教育、军事理论、高职英语（一、二）、国家安全教育、走在前列的广东实践 |
| 通识课程平台 | 公共选修课程 | 美育、节能减排、绿色环保、金融知识、社会责任、危机干预、健康导航、艺术赏析等课程 |
| 专业课程平台 | 专业群共享课程 | 编程基础、网络技术基础 |
| 专业课程平台 | 专业基础必修 课程 | 低空飞行法律法规、无人机导论、电工电子技术、工程制图与CAD、空气动力学与飞行原理 |
| 专业课程平台 | 专业核心课程 | 无人机结构与系统、无人机飞行控制技术、无人机组装与调试、传感器与检测技术、无人机任务载荷技术、无人机检修与航电维修 |
| 专业课程平台 | 专业延展课程 | CAAC无人机操作员考证、无人机装调检修工考证 |
| 专业课程平台 | 专业拓展课程 | 无人机巡检应用技术、航迹规划与地面站应用、无人机航拍技术、无人机航空物流技术、航拍后期处理技术、行业应用认知（巡检+航拍）、智能飞行器AI应用、无人机智能数据应用技术 |
| 实践课程平台 | 专项实践课程 | 入学教育与专业概论、军事实践 |
| 实践课程平台 | 综合技能课程 | 无人机模拟器飞行实训、无人机户外飞行技术实训、无人机组装调试与检修综合实训 |
| 实践课程平台 | 企业实践教学 课程 | 专业认知、认识实习、岗位实习 |
| 就业与育人体系平台 | 双创就业课程 | 创新创业通识课程、就业与职业规划、职场分享 |
| 就业与育人体系平台 | 十大育人体系 课程 | “三全育人、五育并举”十大育人体系课程 |

> 来源：《2026级无人机应用技术专业人才培养方案.docx》《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。',953,'KB_MAJOR_460609_S4');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_UAV#0006','MAJOR_UAV','6、课程体系矩阵','**课程体系矩阵（原文）**

| 专业名称 平台及课程模块 | 专业名称 平台及课程模块 | 无人机应用技术专业课程 |
|---|---|---|
| 通识课程平台 | 公共必修课程 | 思想道德与法治、毛泽东思想和中国特色社会主义理论体系概论、习近平新时代中国特色社会主义思想概论、四史（选学一门）、形势与政策（含廉洁修身）、体育（一至四）、大学生心理健康教育、中华优秀传统文化、劳动教育、军事理论、高职英语（一、二）、国家安全教育、走在前列的广东实践 |
| 通识课程平台 | 公共选修课程 | 美育、节能减排、绿色环保、金融知识、社会责任、危机干预、健康导航、艺术赏析等课程 |
| 专业课程平台 | 专业群共享课程 | 编程基础、网络技术基础 |
| 专业课程平台 | 专业基础必修 课程 | 低空飞行法律法规、无人机导论、电工电子技术、工程制图与CAD、空气动力学与飞行原理 |
| 专业课程平台 | 专业核心课程 | 无人机结构与系统、无人机飞行控制技术、无人机组装与调试、传感器与检测技术、无人机任务载荷技术、无人机检修与航电维修 |
| 专业课程平台 | 专业延展课程 | CAAC无人机操作员考证、无人机装调检修工考证 |
| 专业课程平台 | 专业拓展课程 | 无人机巡检应用技术、航迹规划与地面站应用、无人机航拍技术、无人机航空物流技术、航拍后期处理技术、行业应用认知（巡检+航拍）、智能飞行器AI应用、无人机智能数据应用技术 |
| 实践课程平台 | 专项实践课程 | 入学教育与专业概论、军事实践 |
| 实践课程平台 | 综合技能课程 | 无人机模拟器飞行实训、无人机户外飞行技术实训、无人机组装调试与检修综合实训 |
| 实践课程平台 | 企业实践教学 课程 | 专业认知、认识实习、岗位实习 |
| 就业与育人体系平台 | 双创就业课程 | 创新创业通识课程、就业与职业规划、职场分享 |
| 就业与育人体系平台 | 十大育人体系 课程 | “三全育人、五育并举”十大育人体系课程 |

> 来源：《2026级无人机应用技术专业人才培养方案.docx》《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_UAV#0007','MAJOR_UAV','7','教学进程表·课程明细','7','7、教学进程表·课程明细',2,NULL,NULL,'**教学进程表（原文）**：2026级无人机应用技术专业人才培养方案（三年制）教学进程表

| 课程代码 | 课程名称 | 平台 | 课程模块 | 学分 | 总学时 | 理论 | 实践 | 1 | 2 | 3 | 4 | 5 | 6 | 考核方式 | 类型 | 备注 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 26GC060001 | 思想道德与法治 | 通识课程平台 | 公共必修课程 | 3 | 48 | 48 | 0 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060002 | 毛泽东思想和中国特色社会主义理论体系概论 | 通识课程平台 | 公共必修课程 | 2 | 28 | 28 | 0 |  |  |  |  |  |  | 考试 | B |  |
| 26GC060003 | 习近平新时代中国特色社会主义思想概论 | 通识课程平台 | 公共必修课程 | 3 | 44 | 44 | 0 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060004 | 形势与政策 | 通识课程平台 | 公共必修课程 | 1 | 48 | 24 | 24 |  |  |  |  |  |  | 考查 | B | ★1 |
| 26GC060005 | 四史（选学1门课程） | 通识课程平台 | 公共必修课程 | 1 | 16 | 10 | 6 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030001 | 体育与健康一 | 通识课程平台 | 公共必修课程 | 1.5 | 26 | 4 | 22 |  |  |  |  |  |  | 考查 | B | ★2 |
| 26GC030002 | 体育与健康二 | 通识课程平台 | 公共必修课程 | 2 | 32 | 4 | 28 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030003 | 体育与健康三 | 通识课程平台 | 公共必修课程 | 1.5 | 26 | 4 | 22 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030004 | 体育与健康四 | 通识课程平台 | 公共必修课程 | 1.5 | 24 | 4 | 20 |  |  |  |  |  |  | 考查 | B |  |
| 26GC000001 | 大学生心理健康教育 | 通识课程平台 | 公共必修课程 | 2 | 32 | 12 | 20 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030005 | 中华优秀传统文化 | 通识课程平台 | 公共必修课程 | 1.5 | 24 | 20 | 4 |  |  |  |  |  |  | 考查 | B | ★3 |
| 26GC030006 | 劳动教育 | 通识课程平台 | 公共必修课程 | 1 | 20 | 4 | 16 |  |  |  |  |  |  | 考查 | B | ★4 |
| 26GC000002 | 军事理论 | 通识课程平台 | 公共必修课程 | 2 | 36 | 16 | 20 |  |  |  |  |  |  | 考查 | B | ★5 |
| 26GC060006 | 国家安全教育 | 通识课程平台 | 公共必修课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030007 | 高职英语一 | 通识课程平台 | 公共必修课程 | 3 | 52 | 36 | 16 |  |  |  |  |  |  | 考试 | B |  |
| 26GC030008 | 高职英语二 | 通识课程平台 | 公共必修课程 | 4 | 60 | 44 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GC010001 | 人工智能导论 | 通识课程平台 | 公共必修课程 | 3 | 48 | 10 | 38 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060007 | 走在前列的广东实践 | 通识课程平台 | 公共必修课程 | 1 | 16 | 12 | 4 |  |  |  |  |  |  | 考查 | B |  |
| 26GE000001 | 公共选修1 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B | 美育、节能减排、绿色环保、金融知识、社会责任、危机干预、健康导航、艺术赏析等课程 |
| 26GE000002 | 公共选修2 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GE000003 | 公共选修3 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GE000004 | 公共选修4 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26SM010901 | 编程基础 | 专业课程平台 | 专业群共享课程 | 5 | 78 | 32 | 46 |  |  |  |  |  |  | 考试 | B |  |
| 26SM010902 | 网络技术基础 | 专业课程平台 | 专业群共享课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26SM011101 | 低空飞行法律法规 | 专业课程平台 | 专业基础必修课程 | 1.5 | 26 | 26 | 0 |  |  |  |  |  |  | 考查 | A | 人文社科课程 |
| 26SM011102 | 无人机导论 | 专业课程平台 | 专业基础必修课程 | 1.5 | 26 | 16 | 10 |  |  |  |  |  |  | 考查 | B |  |
| 26SM011103 | 电工电子技术 | 专业课程平台 | 专业基础必修课程 | 3 | 52 | 20 | 32 |  |  |  |  |  |  | 考试 | B |  |
| 26SM011104 | 工程制图与CAD | 专业课程平台 | 专业基础必修课程 | 2 | 32 | 8 | 24 |  |  |  |  |  |  | 考查 | B |  |
| 26SM011105 | 空气动力学与飞行原理 | 专业课程平台 | 专业基础必修课程 | 2 | 32 | 20 | 12 |  |  |  |  |  |  | 考试 | B |  |
| 26SI011101 | 无人机结构与系统 | 专业课程平台 | 专业核心课程 | 6 | 96 | 48 | 48 |  |  |  |  |  |  | 考试 | B |  |
| 26SI011102 | 无人机飞行控制技术 | 专业课程平台 | 专业核心课程 | 6 | 96 | 36 | 60 |  |  |  |  |  |  | 考查 | B | 技能竞赛 |
| 26SI011103 | 无人机组装与调试 | 专业课程平台 | 专业核心课程 | 6 | 96 | 36 | 60 |  |  |  |  |  |  | 考试 | B | 技能竞赛 |
| 26SI011104 | 传感器与检测技术 | 专业课程平台 | 专业核心课程 | 6 | 96 | 48 | 48 |  |  |  |  |  |  | 考试 | B |  |
| 26SI011105 | 无人机任务载荷技术 | 专业课程平台 | 专业核心课程 | 6 | 96 | 48 | 48 |  |  |  |  |  |  | 考试 | B |  |
| 26SI011106 | 无人机检修与航电维修 | 专业课程平台 | 专业核心课程 | 6 | 96 | 36 | 60 |  |  |  |  |  |  | 考试 | B |  |
| 26ST011101 | CAAC无人机操作员考证 | 专业课程平台 | 专业延展课程 | 4 | 64 | 32 | 32 |  |  |  |  |  |  | 考查 | B | 考证 |
| 26ST011102 | 无人机装调检修工考证 | 专业课程平台 | 专业延展课程 | 4 | 64 | 32 | 32 |  |  |  |  |  |  | 考查 | B | 考证 |
| 26SE011101 | 无人机巡检应用技术 | 专业课程平台 | 专业拓展课程 | 4 | 64 | 24 | 40 |  |  |  |  |  |  | 考查 | B |  |
| 26SE011102 | 无人机航拍技术 | 专业课程平台 | 专业拓展课程 | 4 | 64 | 16 | 48 |  |  |  |  |  |  | 考查 | B |  |
| 26SE011103 | 航拍后期处理技术 | 专业课程平台 | 专业拓展课程 | 2.5 | 40 | 16 | 24 |  |  |  |  |  |  | 考查 | B |  |
| 26SE011104 | 智能飞行器AI应用 | 专业课程平台 | 专业拓展课程 | 1 | 20 | 10 | 10 |  |  |  |  |  |  | 考查 | B |  |
| 26PC000001 | 入学教育与专业概论 | 实践课程平台 | 专项实践课程 | 0.5 | 8 | 8 | 0 |  |  |  |  |  |  | 其他 | C |  |
| 26PC000002 | 军事实践 | 实践课程平台 | 专项实践课程 | 2 | 112 | 0 | 112 |  |  |  |  |  |  | 其他 | C |  |
| 26PW011101 | 无人机模拟器飞行实训 | 实践课程平台 | 综合技能课程 | 2 | 40 |  | 40 |  |  |  |  |  |  | 其他 | C | 专周实训1 |
| 26PW011102 | 无人机户外飞行技术实训 | 实践课程平台 | 综合技能课程 | 2 | 40 |  | 40 |  |  |  |  |  |  | 其他 | C | 专周实训2 |
| 26PW011103 | 无人机组装调试与检修综合实训 | 实践课程平台 | 综合技能课程 | 2 | 40 |  | 40 |  |  |  |  |  |  | 其他 | C | 专周实训3 |
| 26PB000001 | 专业认知 | 实践课程平台 | 企业实践教学 | 0.5 | 8 |  | 8 |  |  |  |  |  |  | 考查 | C | 在1门核心课程中安排课时 |
| 26PB000002 | 认识实习 | 实践课程平台 | 企业实践教学 | 1 | 16 |  | 16 |  |  |  |  |  |  | 考查 | C | 在2门核心课程中安排课时 |
| 26PB000003 | 岗位实习 | 实践课程平台 | 企业实践教学 | 26 | 360 | 0 | 360 |  |  |  |  |  |  | 考查 | C |  |
| 26EC000001 | 创新创业通识课程 | 就业与育人体系平台 | 双创就业 课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 考查 | B |  |
| 26EC000002 | 就业与职业规划 | 就业与育人体系平台 | 双创就业 课程 | 1 | 20 | 4 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26EC000003 | 职场分享 | 就业与育人体系平台 | 双创就业 课程 | 0.5 | 8 |  | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000001 | 文化育人 | 就业与育人体系平台 | 双创就业 课程 | 1.5 | 24 | 16 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000002 | 管理育人 | 就业与育人体系平台 | 双创就业 课程 | 2.5 | 40 | 8 | 32 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000003 | 服务育人 | 就业与育人体系平台 | 双创就业 课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000004 | 网络育人 | 就业与育人体系平台 | 双创就业 课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000005 | 科研育人 | 就业与育人体系平台 | 双创就业 课程 | 1.5 | 24 | 8 | 16 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000006 | 课程育人 | 就业与育人体系平台 | 双创就业 课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000007 | 心理育人 | 就业与育人体系平台 | 双创就业 课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000008 | 实践育人 | 就业与育人体系平台 | 双创就业 课程 | 2.5 | 40 | 24 | 16 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000009 | 资助育人 | 就业与育人体系平台 | 双创就业 课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000010 | 组织育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |

> 来源：《2026级无人机应用技术专业人才培养方案.docx》《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。',6152,'KB_MAJOR_460609_S5');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_UAV#0007','MAJOR_UAV','7、教学进程表·课程明细','**教学进程表（原文）**：2026级无人机应用技术专业人才培养方案（三年制）教学进程表

| 课程代码 | 课程名称 | 平台 | 课程模块 | 学分 | 总学时 | 理论 | 实践 | 1 | 2 | 3 | 4 | 5 | 6 | 考核方式 | 类型 | 备注 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 26GC060001 | 思想道德与法治 | 通识课程平台 | 公共必修课程 | 3 | 48 | 48 | 0 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060002 | 毛泽东思想和中国特色社会主义理论体系概论 | 通识课程平台 | 公共必修课程 | 2 | 28 | 28 | 0 |  |  |  |  |  |  | 考试 | B |  |
| 26GC060003 | 习近平新时代中国特色社会主义思想概论 | 通识课程平台 | 公共必修课程 | 3 | 44 | 44 | 0 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060004 | 形势与政策 | 通识课程平台 | 公共必修课程 | 1 | 48 | 24 | 24 |  |  |  |  |  |  | 考查 | B | ★1 |
| 26GC060005 | 四史（选学1门课程） | 通识课程平台 | 公共必修课程 | 1 | 16 | 10 | 6 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030001 | 体育与健康一 | 通识课程平台 | 公共必修课程 | 1.5 | 26 | 4 | 22 |  |  |  |  |  |  | 考查 | B | ★2 |
| 26GC030002 | 体育与健康二 | 通识课程平台 | 公共必修课程 | 2 | 32 | 4 | 28 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030003 | 体育与健康三 | 通识课程平台 | 公共必修课程 | 1.5 | 26 | 4 | 22 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030004 | 体育与健康四 | 通识课程平台 | 公共必修课程 | 1.5 | 24 | 4 | 20 |  |  |  |  |  |  | 考查 | B |  |
| 26GC000001 | 大学生心理健康教育 | 通识课程平台 | 公共必修课程 | 2 | 32 | 12 | 20 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030005 | 中华优秀传统文化 | 通识课程平台 | 公共必修课程 | 1.5 | 24 | 20 | 4 |  |  |  |  |  |  | 考查 | B | ★3 |
| 26GC030006 | 劳动教育 | 通识课程平台 | 公共必修课程 | 1 | 20 | 4 | 16 |  |  |  |  |  |  | 考查 | B | ★4 |
| 26GC000002 | 军事理论 | 通识课程平台 | 公共必修课程 | 2 | 36 | 16 | 20 |  |  |  |  |  |  | 考查 | B | ★5 |
| 26GC060006 | 国家安全教育 | 通识课程平台 | 公共必修课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 考查 | B |  |
| 26GC030007 | 高职英语一 | 通识课程平台 | 公共必修课程 | 3 | 52 | 36 | 16 |  |  |  |  |  |  | 考试 | B |  |
| 26GC030008 | 高职英语二 | 通识课程平台 | 公共必修课程 | 4 | 60 | 44 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GC010001 | 人工智能导论 | 通识课程平台 | 公共必修课程 | 3 | 48 | 10 | 38 |  |  |  |  |  |  | 考查 | B |  |
| 26GC060007 | 走在前列的广东实践 | 通识课程平台 | 公共必修课程 | 1 | 16 | 12 | 4 |  |  |  |  |  |  | 考查 | B |  |
| 26GE000001 | 公共选修1 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B | 美育、节能减排、绿色环保、金融知识、社会责任、危机干预、健康导航、艺术赏析等课程 |
| 26GE000002 | 公共选修2 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GE000003 | 公共选修3 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26GE000004 | 公共选修4 | 通识课程平台 | 公共选修课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26SM010901 | 编程基础 | 专业课程平台 | 专业群共享课程 | 5 | 78 | 32 | 46 |  |  |  |  |  |  | 考试 | B |  |
| 26SM010902 | 网络技术基础 | 专业课程平台 | 专业群共享课程 | 2 | 32 | 16 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26SM011101 | 低空飞行法律法规 | 专业课程平台 | 专业基础必修课程 | 1.5 | 26 | 26 | 0 |  |  |  |  |  |  | 考查 | A | 人文社科课程 |
| 26SM011102 | 无人机导论 | 专业课程平台 | 专业基础必修课程 | 1.5 | 26 | 16 | 10 |  |  |  |  |  |  | 考查 | B |  |
| 26SM011103 | 电工电子技术 | 专业课程平台 | 专业基础必修课程 | 3 | 52 | 20 | 32 |  |  |  |  |  |  | 考试 | B |  |
| 26SM011104 | 工程制图与CAD | 专业课程平台 | 专业基础必修课程 | 2 | 32 | 8 | 24 |  |  |  |  |  |  | 考查 | B |  |
| 26SM011105 | 空气动力学与飞行原理 | 专业课程平台 | 专业基础必修课程 | 2 | 32 | 20 | 12 |  |  |  |  |  |  | 考试 | B |  |
| 26SI011101 | 无人机结构与系统 | 专业课程平台 | 专业核心课程 | 6 | 96 | 48 | 48 |  |  |  |  |  |  | 考试 | B |  |
| 26SI011102 | 无人机飞行控制技术 | 专业课程平台 | 专业核心课程 | 6 | 96 | 36 | 60 |  |  |  |  |  |  | 考查 | B | 技能竞赛 |
| 26SI011103 | 无人机组装与调试 | 专业课程平台 | 专业核心课程 | 6 | 96 | 36 | 60 |  |  |  |  |  |  | 考试 | B | 技能竞赛 |
| 26SI011104 | 传感器与检测技术 | 专业课程平台 | 专业核心课程 | 6 | 96 | 48 | 48 |  |  |  |  |  |  | 考试 | B |  |
| 26SI011105 | 无人机任务载荷技术 | 专业课程平台 | 专业核心课程 | 6 | 96 | 48 | 48 |  |  |  |  |  |  | 考试 | B |  |
| 26SI011106 | 无人机检修与航电维修 | 专业课程平台 | 专业核心课程 | 6 | 96 | 36 | 60 |  |  |  |  |  |  | 考试 | B |  |
| 26ST011101 | CAAC无人机操作员考证 | 专业课程平台 | 专业延展课程 | 4 | 64 | 32 | 32 |  |  |  |  |  |  | 考查 | B | 考证 |
| 26ST011102 | 无人机装调检修工考证 | 专业课程平台 | 专业延展课程 | 4 | 64 | 32 | 32 |  |  |  |  |  |  | 考查 | B | 考证 |
| 26SE011101 | 无人机巡检应用技术 | 专业课程平台 | 专业拓展课程 | 4 | 64 | 24 | 40 |  |  |  |  |  |  | 考查 | B |  |
| 26SE011102 | 无人机航拍技术 | 专业课程平台 | 专业拓展课程 | 4 | 64 | 16 | 48 |  |  |  |  |  |  | 考查 | B |  |
| 26SE011103 | 航拍后期处理技术 | 专业课程平台 | 专业拓展课程 | 2.5 | 40 | 16 | 24 |  |  |  |  |  |  | 考查 | B |  |
| 26SE011104 | 智能飞行器AI应用 | 专业课程平台 | 专业拓展课程 | 1 | 20 | 10 | 10 |  |  |  |  |  |  | 考查 | B |  |
| 26PC000001 | 入学教育与专业概论 | 实践课程平台 | 专项实践课程 | 0.5 | 8 | 8 | 0 |  |  |  |  |  |  | 其他 | C |  |
| 26PC000002 | 军事实践 | 实践课程平台 | 专项实践课程 | 2 | 112 | 0 | 112 |  |  |  |  |  |  | 其他 | C |  |
| 26PW011101 | 无人机模拟器飞行实训 | 实践课程平台 | 综合技能课程 | 2 | 40 |  | 40 |  |  |  |  |  |  | 其他 | C | 专周实训1 |
| 26PW011102 | 无人机户外飞行技术实训 | 实践课程平台 | 综合技能课程 | 2 | 40 |  | 40 |  |  |  |  |  |  | 其他 | C | 专周实训2 |
| 26PW011103 | 无人机组装调试与检修综合实训 | 实践课程平台 | 综合技能课程 | 2 | 40 |  | 40 |  |  |  |  |  |  | 其他 | C | 专周实训3 |
| 26PB000001 | 专业认知 | 实践课程平台 | 企业实践教学 | 0.5 | 8 |  | 8 |  |  |  |  |  |  | 考查 | C | 在1门核心课程中安排课时 |
| 26PB000002 | 认识实习 | 实践课程平台 | 企业实践教学 | 1 | 16 |  | 16 |  |  |  |  |  |  | 考查 | C | 在2门核心课程中安排课时 |
| 26PB000003 | 岗位实习 | 实践课程平台 | 企业实践教学 | 26 | 360 | 0 | 360 |  |  |  |  |  |  | 考查 | C |  |
| 26EC000001 | 创新创业通识课程 | 就业与育人体系平台 | 双创就业 课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 考查 | B |  |
| 26EC000002 | 就业与职业规划 | 就业与育人体系平台 | 双创就业 课程 | 1 | 20 | 4 | 16 |  |  |  |  |  |  | 考查 | B |  |
| 26EC000003 | 职场分享 | 就业与育人体系平台 | 双创就业 课程 | 0.5 | 8 |  | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000001 | 文化育人 | 就业与育人体系平台 | 双创就业 课程 | 1.5 | 24 | 16 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000002 | 管理育人 | 就业与育人体系平台 | 双创就业 课程 | 2.5 | 40 | 8 | 32 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000003 | 服务育人 | 就业与育人体系平台 | 双创就业 课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000004 | 网络育人 | 就业与育人体系平台 | 双创就业 课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000005 | 科研育人 | 就业与育人体系平台 | 双创就业 课程 | 1.5 | 24 | 8 | 16 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000006 | 课程育人 | 就业与育人体系平台 | 双创就业 课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000007 | 心理育人 | 就业与育人体系平台 | 双创就业 课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000008 | 实践育人 | 就业与育人体系平台 | 双创就业 课程 | 2.5 | 40 | 24 | 16 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000009 | 资助育人 | 就业与育人体系平台 | 双创就业 课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |
| 26ES000010 | 组织育人 | 就业与育人体系平台 | 十大育人体系课程 | 1 | 16 | 8 | 8 |  |  |  |  |  |  | 其他 | C |  |

> 来源：《2026级无人机应用技术专业人才培养方案.docx》《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_UAV#0008','MAJOR_UAV','8','学期周数与小计','8','8、学期周数与小计',2,NULL,NULL,'**各学期周数与小计（原文，I5:N5 及小计行）**

| 项目 | 第1学期 | 第2学期 | 第3学期 | 第4学期 | 第5学期 | 第6学期 |
|---|---|---|---|---|---|---|
| 原文周数标注 |  |  |  |  |  |  |
| 小计·公共必修课程｜学分 35｜学时 596 |  |  |  |  |  |  |
| 小计·公共选修课程｜学分 8｜学时 128 |  |  |  |  |  |  |
| 小计·专业群共享课程｜学分 7｜学时 110 |  |  |  |  |  |  |
| 小计·专业基础必修课程｜学分 10｜学时 168 |  |  |  |  |  |  |
| 小计·专业核心课程｜学分 36｜学时 576 |  |  |  |  |  |  |
| 小计·专业延展课程｜学分 8｜学时 128 |  |  |  |  |  |  |
| 小计·专业拓展课程｜学分 11.5｜学时 188 |  |  |  |  |  |  |
| 小计·专项实践课程｜学分 2.5｜学时 120 |  |  |  |  |  |  |
| 小计·综合技能课程｜学分 6｜学时 120 |  |  |  |  |  |  |
| 小计·企业实践教学｜学分 26｜学时 360 |  |  |  |  |  |  |
| 小计·双创就业 课程｜学分 2.5｜学时 44 |  |  |  |  |  |  |
| 小计·十大育人体系课程｜学分 14｜学时 224 |  |  |  |  |  |  |

> 来源：《2026级无人机应用技术专业人才培养方案.docx》《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。',774,'KB_MAJOR_460609_S5');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_UAV#0008','MAJOR_UAV','8、学期周数与小计','**各学期周数与小计（原文，I5:N5 及小计行）**

| 项目 | 第1学期 | 第2学期 | 第3学期 | 第4学期 | 第5学期 | 第6学期 |
|---|---|---|---|---|---|---|
| 原文周数标注 |  |  |  |  |  |  |
| 小计·公共必修课程｜学分 35｜学时 596 |  |  |  |  |  |  |
| 小计·公共选修课程｜学分 8｜学时 128 |  |  |  |  |  |  |
| 小计·专业群共享课程｜学分 7｜学时 110 |  |  |  |  |  |  |
| 小计·专业基础必修课程｜学分 10｜学时 168 |  |  |  |  |  |  |
| 小计·专业核心课程｜学分 36｜学时 576 |  |  |  |  |  |  |
| 小计·专业延展课程｜学分 8｜学时 128 |  |  |  |  |  |  |
| 小计·专业拓展课程｜学分 11.5｜学时 188 |  |  |  |  |  |  |
| 小计·专项实践课程｜学分 2.5｜学时 120 |  |  |  |  |  |  |
| 小计·综合技能课程｜学分 6｜学时 120 |  |  |  |  |  |  |
| 小计·企业实践教学｜学分 26｜学时 360 |  |  |  |  |  |  |
| 小计·双创就业 课程｜学分 2.5｜学时 44 |  |  |  |  |  |  |
| 小计·十大育人体系课程｜学分 14｜学时 224 |  |  |  |  |  |  |

> 来源：《2026级无人机应用技术专业人才培养方案.docx》《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_UAV#0009','MAJOR_UAV','9','就业 / 专插本 / 考编 三路径覆盖','9','9、就业 / 专插本 / 考编 三路径覆盖',2,NULL,NULL,'| 路径 | 覆盖度 | 依据（原文片段 / 检索结果） |
|---|---|---|
| 就业 | 充分覆盖 | 《2026级无人机应用技术专业人才培养方案.docx》表1 职业面向 + 岗位能力晋升表 + 核心岗位能力表 + 证书表；《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》课程与学期安排 |
| 专插本 / 专升本 | 未覆盖 | 未覆盖：本次两册原文未检索到专插本 / 专升本 / 专本衔接 / 自考相沟通相关表述。 |
| 考编 | 未覆盖 | 本次两册原文未检索到公务员 / 事业单位编制 / 考编相关表述。 |

**引用口径**：涉及日期、报名条件、名额、政策条款时，须注明《2026级无人机应用技术专业人才培养方案.docx》与制定日期 2026年5月30日；政策类回答固定结尾：以上信息来自《2026级无人机应用技术专业人才培养方案.docx》，生效日期〔2026年5月30日（制定日期，文件未标注生效日期）〕，请以官方最新通知为准。

> 来源：《2026级无人机应用技术专业人才培养方案.docx》《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。',538,'KB_MAJOR_460609_S6');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_UAV#0009','MAJOR_UAV','9、就业 / 专插本 / 考编 三路径覆盖','| 路径 | 覆盖度 | 依据（原文片段 / 检索结果） |
|---|---|---|
| 就业 | 充分覆盖 | 《2026级无人机应用技术专业人才培养方案.docx》表1 职业面向 + 岗位能力晋升表 + 核心岗位能力表 + 证书表；《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》课程与学期安排 |
| 专插本 / 专升本 | 未覆盖 | 未覆盖：本次两册原文未检索到专插本 / 专升本 / 专本衔接 / 自考相沟通相关表述。 |
| 考编 | 未覆盖 | 本次两册原文未检索到公务员 / 事业单位编制 / 考编相关表述。 |

**引用口径**：涉及日期、报名条件、名额、政策条款时，须注明《2026级无人机应用技术专业人才培养方案.docx》与制定日期 2026年5月30日；政策类回答固定结尾：以上信息来自《2026级无人机应用技术专业人才培养方案.docx》，生效日期〔2026年5月30日（制定日期，文件未标注生效日期）〕，请以官方最新通知为准。

> 来源：《2026级无人机应用技术专业人才培养方案.docx》《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO kb_section (sec_id,doc_id,chapter_no,chapter_title,sec_no,title,level,line_start,line_end,body,char_len,sec_var) VALUES ('MAJOR_UAV#0010','MAJOR_UAV','10','来源登记与生效口径','10','10、来源登记与生效口径',2,NULL,NULL,'| 项 | 内容 |
|---|---|
| 知识库分册 | UAV_无人机应用技术.md |
| 来源包 | 13 2026级无人机应用技术专业人才培养方案（三年制）(已修改).rar |
| 源文件 A（培养方案） | 2026级无人机应用技术专业人才培养方案.docx |
| 源文件 B（教学进程表） | 2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm |
| 制定日期（文件内标注） | 2026年5月30日 |
| 生效日期 | 文件未标注；按制定日期口径记录 |
| 生效说明 | 2026 级适用；文件未标注生效日期（制定日期 2026年5月30日） |
| 清洗日期 | 2026-11-16 |
| doc_id | MAJOR_UAV |
| kb_variable | KB_MAJOR_460609 |

> 来源：《2026级无人机应用技术专业人才培养方案.docx》《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。',469,'KB_MAJOR_460609_S6');
INSERT INTO kb_search (sec_id,doc_id,title,seg) VALUES ('MAJOR_UAV#0010','MAJOR_UAV','10、来源登记与生效口径','| 项 | 内容 |
|---|---|
| 知识库分册 | UAV_无人机应用技术.md |
| 来源包 | 13 2026级无人机应用技术专业人才培养方案（三年制）(已修改).rar |
| 源文件 A（培养方案） | 2026级无人机应用技术专业人才培养方案.docx |
| 源文件 B（教学进程表） | 2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm |
| 制定日期（文件内标注） | 2026年5月30日 |
| 生效日期 | 文件未标注；按制定日期口径记录 |
| 生效说明 | 2026 级适用；文件未标注生效日期（制定日期 2026年5月30日） |
| 清洗日期 | 2026-11-16 |
| doc_id | MAJOR_UAV |
| kb_variable | KB_MAJOR_460609 |

> 来源：《2026级无人机应用技术专业人才培养方案.docx》《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》；文件内标注制定日期 2026年5月30日。');
INSERT OR REPLACE INTO idx_entry (entry_id,system,doc_id,file_name,section,title,category,topic,scope,source_level,source,effective_from,verified_at,tags,related,kb_variable,group_code,table_hint,canvas_node,entry_version) VALUES ('major-uav-2026','profession','MAJOR_UAV','UAV_无人机应用技术.md','（整册）','无人机应用技术（2026级）培养方案与教学进程表','专业','专业培养','本校信息学院','官方','2026级无人机应用技术专业人才培养方案.docx + 2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm','2026年5月30日（制定日期）','2026-11-16','["专业", "无人机应用技术", "460609", "培养方案", "教学进程表"]','["2026级无人机应用技术专业人才培养方案.docx", "2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm"]','KB_MAJOR_460609','B-学院','maj_major,maj_course,maj_semester_course,maj_certificate,maj_career_orientation,maj_path_coverage','FLOW-24-F','v1.3');
INSERT OR REPLACE INTO gov_variable (var_name,layer_code,var_level,doc_id,target,usage_note) VALUES ('KB_MAJOR_460609','MAJOR','专业子变量','MAJOR_UAV','《UAV_无人机应用技术》','无人机应用技术（信息学院，专业代码 460609）；制定日期 2026年5月30日');
INSERT OR REPLACE INTO gov_variable (var_name,layer_code,var_level,doc_id,target,usage_note) VALUES ('KB_MAJOR_460609_S1','MAJOR','专业章节子变量','MAJOR_UAV','UAV 册 · 专业概况','无人机应用技术 · 专业概况；来源《2026级无人机应用技术专业人才培养方案.docx》+《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO gov_variable (var_name,layer_code,var_level,doc_id,target,usage_note) VALUES ('KB_MAJOR_460609_S2','MAJOR','专业章节子变量','MAJOR_UAV','UAV 册 · 职业面向与岗位能力','无人机应用技术 · 职业面向与岗位能力；来源《2026级无人机应用技术专业人才培养方案.docx》+《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO gov_variable (var_name,layer_code,var_level,doc_id,target,usage_note) VALUES ('KB_MAJOR_460609_S3','MAJOR','专业章节子变量','MAJOR_UAV','UAV 册 · 证书','无人机应用技术 · 证书；来源《2026级无人机应用技术专业人才培养方案.docx》+《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO gov_variable (var_name,layer_code,var_level,doc_id,target,usage_note) VALUES ('KB_MAJOR_460609_S4','MAJOR','专业章节子变量','MAJOR_UAV','UAV 册 · 课程体系','无人机应用技术 · 课程体系；来源《2026级无人机应用技术专业人才培养方案.docx》+《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO gov_variable (var_name,layer_code,var_level,doc_id,target,usage_note) VALUES ('KB_MAJOR_460609_S5','MAJOR','专业章节子变量','MAJOR_UAV','UAV 册 · 学期进程','无人机应用技术 · 学期进程；来源《2026级无人机应用技术专业人才培养方案.docx》+《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
INSERT OR REPLACE INTO gov_variable (var_name,layer_code,var_level,doc_id,target,usage_note) VALUES ('KB_MAJOR_460609_S6','MAJOR','专业章节子变量','MAJOR_UAV','UAV 册 · 三路径覆盖','无人机应用技术 · 三路径覆盖；来源《2026级无人机应用技术专业人才培养方案.docx》+《2026级无人机应用技术专业人才培养方案教学进程表（三年制）.xlsm》');
UPDATE gov_variable SET usage_note='七个专业/班型册联合检索（SE/CS/VR/NET/AI/AII/IOT/UAV）' WHERE var_name='KB_MAJOR';
UPDATE gov_group SET kb_variable='KB_MAJOR_510201 / KB_MAJOR_510203 / KB_MAJOR_510208 / KB_MAJOR_460609 / KB_MAJOR_510102 / KB_MAJOR_510202 / KB_MAJOR_510209', files='CS/SE/VR 三册 + NET/AI/AII/IOT/UAV 五册（v1.3）+ 职业规划_知识库_v1.1.md', note='v1.3 增补 4 个专业代码 / 5 册；创新班共用 KB_MAJOR_510209' WHERE group_code='B-学院';
UPDATE gov_group SET kb_variable='KB_MAJOR_510201 / KB_MAJOR_510203 / KB_MAJOR_510208 / KB_MAJOR_460609 / KB_MAJOR_510102 / KB_MAJOR_510202 / KB_MAJOR_510209', files='CS/SE/VR 三册 + NET/AI/AII/IOT/UAV 五册（v1.3）', note='赛事时间表仍未采集（maj_event 为空），见 GAP-V13-04' WHERE group_code='E-赛事证书';
UPDATE gov_layer SET description='八个专业/班型册（SE/CS/VR/NET/AI/AII/IOT/UAV）的培养方案与分学期教学进程：专业概况、职业面向、证书、课程体系、学期进程、三路径覆盖' WHERE layer_code='MAJOR';
INSERT OR REPLACE INTO gov_gap (gap_id,gap_code,scope,gap_title,status,answer_rule,advise) VALUES ('GAP-V13-01','G16','全库','新增 4 专业的岗位职责与薪资分位数','本库未覆盖','答「现有资料未覆盖」；不得用 act_position 旧岗位或通用常识补位','向招生就业处确认');
INSERT OR REPLACE INTO gov_gap (gap_id,gap_code,scope,gap_title,status,answer_rule,advise) VALUES ('GAP-V13-02','G17','NET / IOT / UAV','专插本报名条件、科目、名额、日期、对接院校','本库未覆盖','答「现有资料未覆盖」；AI/AII 仅可引用「专本衔接、专插本、自考相沟通相对接」原文','向学校教务处确认');
INSERT OR REPLACE INTO gov_gap (gap_id,gap_code,scope,gap_title,status,answer_rule,advise) VALUES ('GAP-V13-03','G18','全库','考编（公务员 / 事业单位）岗位专业限制与考试科目','本库未覆盖','答「现有资料未覆盖」','向学校就业指导中心确认');
INSERT OR REPLACE INTO gov_gap (gap_id,gap_code,scope,gap_title,status,answer_rule,advise) VALUES ('GAP-V13-04','G19','全库','赛事与证书报名时间表（maj_event）','本库未覆盖','答「现有资料未覆盖」，不给月份与报名归口','向对应学院确认');
INSERT OR REPLACE INTO gov_gap (gap_id,gap_code,scope,gap_title,status,answer_rule,advise) VALUES ('GAP-V13-05','G20','全库','5 册源文件均未标注生效日期','待核实','引用时按「制定日期 2026年5月30日」口径标注，并说明文件未标注生效日期','向信息学院确认');
INSERT INTO gov_build_log (log_id,step,detail,ts) VALUES (NULL,'v1.3 增量入库','新增 5 册（NET,AI,AII,IOT,UAV），源文件 10 份，来自 5 个上传包','2026-11-16 11:20:00');
INSERT INTO gov_build_log (log_id,step,detail,ts) VALUES (NULL,'v1.3 变量注册','新增 4 个专业子变量 + 24 个章节子变量；创新班共用 KB_MAJOR_510209','2026-11-16 11:20:00');
INSERT INTO gov_build_log (log_id,step,detail,ts) VALUES (NULL,'v1.3 保留官网口径','fact_major 中计算机网络技术 / 人工智能技术应用为 v1.2 ACTION 官网行，仅补专业代码与出处，不覆盖 tags 与收费备注','2026-11-16 11:20:00');
INSERT INTO gov_build_log (log_id,step,detail,ts) VALUES (NULL,'v1.3 校验','来源标注、生效日期、固定结尾、禁用词、幂等补丁均已校验','2026-11-16 11:20:00');
INSERT INTO kb_search(kb_search) VALUES('optimize');

COMMIT;
