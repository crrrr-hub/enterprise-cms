/*
 Navicat MySQL Data Transfer

 Source Server         : 127.0.0.1
 Source Server Type    : MySQL
 Source Server Version : 80406
 Source Host           : 127.0.0.1:3306
 Source Schema         : yunqi

 Target Server Type    : MySQL
 Target Server Version : 80406
 File Encoding         : 65001

 Date: 22/10/2026 16:23:28
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for article_cate
-- ----------------------------
DROP TABLE IF EXISTS `article_cate`;
CREATE TABLE `article_cate`  (
  `id` int(0) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `status` tinyint(1) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 47 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of article_cate
-- ----------------------------
INSERT INTO `article_cate` VALUES (1, '公司动态111', 1);
INSERT INTO `article_cate` VALUES (2, '合作交流', 0);
INSERT INTO `article_cate` VALUES (3, '产品发布11', 1);
INSERT INTO `article_cate` VALUES (4, '行业观察', 1);
INSERT INTO `article_cate` VALUES (6, '全栈开发', 1);
INSERT INTO `article_cate` VALUES (28, '公司动态', 1);
INSERT INTO `article_cate` VALUES (29, '产品发布', 0);
INSERT INTO `article_cate` VALUES (30, '技术分享', 1);
INSERT INTO `article_cate` VALUES (31, '前端开发', 0);
INSERT INTO `article_cate` VALUES (32, '后端开发', 1);
INSERT INTO `article_cate` VALUES (33, '数据库技术', 0);
INSERT INTO `article_cate` VALUES (34, '人工智能', 1);
INSERT INTO `article_cate` VALUES (35, '云计算', 0);
INSERT INTO `article_cate` VALUES (36, '大数据', 1);
INSERT INTO `article_cate` VALUES (37, '网络安全', 0);
INSERT INTO `article_cate` VALUES (38, '运维实践', 1);
INSERT INTO `article_cate` VALUES (39, '架构设计', 0);
INSERT INTO `article_cate` VALUES (40, '测试技术', 1);
INSERT INTO `article_cate` VALUES (41, '用户体验', 0);
INSERT INTO `article_cate` VALUES (42, '产品设计', 1);
INSERT INTO `article_cate` VALUES (43, '创业观察', 0);
INSERT INTO `article_cate` VALUES (44, '行业洞察', 1);
INSERT INTO `article_cate` VALUES (45, '投资理财', 0);
INSERT INTO `article_cate` VALUES (46, '编程语言', 1);
INSERT INTO `article_cate` VALUES (47, '开源项目', 0);

-- ----------------------------
-- Table structure for articles
-- ----------------------------
DROP TABLE IF EXISTS `articles`;
CREATE TABLE `articles`  (
  `id` int(0) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `cid` int(0) NULL DEFAULT NULL,
  `author` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `description` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `cover` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `is_best` tinyint(1) NULL DEFAULT NULL,
  `sort` int(0) NULL DEFAULT NULL,
  `status` tinyint(1) NULL DEFAULT NULL,
  `add_time` bigint(0) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 96 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of articles
-- ----------------------------
INSERT INTO `articles` VALUES (2, '1', 2, '1', '1', '1', 'string', 1, 0, 1, 1781972200);
INSERT INTO `articles` VALUES (3, '云启科技与多所高校共建人工智能联合实验室', 2, '人事部', '深化产学研合作，共同培养 AI 领域高素质人才，推动技术成果转化。', NULL, '<p>云启科技宣布与多所知名高校签署战略合作协议，共建人工智能联合实验室。</p><p>双方将在人才培养、技术攻关、成果转化等方面展开深度合作，共同打造产学研用一体化创新生态。</p>', 0, 10, 1, 1781971200);
INSERT INTO `articles` VALUES (4, '荣获「年度最佳企业服务商」称号', 1, '市场部', '凭借卓越的产品与服务，云启科技荣获行业年度最佳企业服务商称号。', NULL, '<p>在年度行业峰会上，云启科技凭借卓越的产品能力和优质的服务口碑，荣获「年度最佳企业服务商」称号。</p><p>这一荣誉是对公司多年来深耕企业服务领域的充分肯定。</p>', 1, 10, 1, 1781971200);
INSERT INTO `articles` VALUES (5, '云启科技亮相 2026 中国数智化大会', 1, '市场部', '携最新云计算与 AI 解决方案亮相展会，吸引众多企业代表驻足交流。', NULL, '<p>2026 中国数智化大会盛大开幕，云启科技携最新云计算与人工智能解决方案精彩亮相。</p><p>展会现场，公司展出了云原生、大数据、AI 应用等一系列创新产品，吸引了大量企业代表驻足参观与洽谈。</p>', 0, 10, 1, 1781971200);
INSERT INTO `articles` VALUES (7, '云启科技完成新一轮战略融资', 1, '人事部', '云启科技公司动态最新动态：云启科技完成新一轮战略融资。', NULL, '<p>近日，云启科技围绕「云启科技完成新一轮战略融资」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 1, 10, 0, 1767196800);
INSERT INTO `articles` VALUES (8, '云启科技华东区域总部正式启用', 1, '创新部', '云启科技公司动态最新动态：云启科技华东区域总部正式启用。', NULL, '<p>近日，云启科技围绕「云启科技华东区域总部正式启用」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1767604114);
INSERT INTO `articles` VALUES (9, '云启科技入选年度优秀企业服务商榜单', 1, '产品部', '云启科技公司动态最新动态：云启科技入选年度优秀企业服务商榜单。11', '', '<p>近日，云启科技围绕「云启科技入选年度优秀企业服务商榜单」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1768011428);
INSERT INTO `articles` VALUES (10, '云启科技召开 2026 半年度经营会议', 1, '市场部', '云启科技公司动态最新动态：云启科技召开 2026 半年度经营会议。', NULL, '<p>近日，云启科技围绕「云启科技召开 2026 半年度经营会议」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1768418742);
INSERT INTO `articles` VALUES (11, '云启科技发布全新企业愿景与使命', 1, '人事部', '云启科技公司动态最新动态：云启科技发布全新企业愿景与使命。', NULL, '<p>近日，云启科技围绕「云启科技发布全新企业愿景与使命」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1768826057);
INSERT INTO `articles` VALUES (12, '云启科技荣获「最佳雇主品牌」奖项', 1, '编辑部', '云启科技公司动态最新动态：云启科技荣获「最佳雇主品牌」奖项。', NULL, '<p>近日，云启科技围绕「云启科技荣获「最佳雇主品牌」奖项」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1769233371);
INSERT INTO `articles` VALUES (13, '云启科技深圳分公司乔迁新址', 1, '市场部', '云启科技公司动态最新动态：云启科技深圳分公司乔迁新址。', NULL, '<p>近日，云启科技围绕「云启科技深圳分公司乔迁新址」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1769640685);
INSERT INTO `articles` VALUES (14, '云启科技启动「雏鹰计划」人才培养项目', 1, '技术部', '云启科技公司动态最新动态：云启科技启动「雏鹰计划」人才培养项目。', '', '<p>近日，云启科技围绕「云启科技启动「雏鹰计划」人才培养项目」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。111</p>', 0, 10, 1, 1770048000);
INSERT INTO `articles` VALUES (16, '云启科技举办十周年庆典活动', 1, '编辑部', '云启科技公司动态最新动态：云启科技举办十周年庆典活动。', NULL, '<p>近日，云启科技围绕「云启科技举办十周年庆典活动」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 1, 10, 1, 1770862628);
INSERT INTO `articles` VALUES (17, '云启科技荣获国家高新技术企业认定', 1, '产品部', '云启科技公司动态最新动态：云启科技荣获国家高新技术企业认定。', NULL, '<p>近日，云启科技围绕「云启科技荣获国家高新技术企业认定」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1771269942);
INSERT INTO `articles` VALUES (18, '云启科技年度公益行动圆满收官', 1, '市场部', '云启科技公司动态最新动态：云启科技年度公益行动圆满收官。', NULL, '<p>近日，云启科技围绕「云启科技年度公益行动圆满收官」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1771677257);
INSERT INTO `articles` VALUES (19, '云启科技发布云服务器 CVM 5.0', 3, '市场部', '云启科技产品发布最新动态：云启科技发布云服务器 CVM 5.0。', NULL, '<p>近日，云启科技围绕「云启科技发布云服务器 CVM 5.0」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 0, 1772084571);
INSERT INTO `articles` VALUES (20, '云启科技推出企业级容器服务 KCE', 3, '创新部', '云启科技产品发布最新动态：云启科技推出企业级容器服务 KCE。', NULL, '<p>近日，云启科技围绕「云启科技推出企业级容器服务 KCE」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1772491885);
INSERT INTO `articles` VALUES (21, '云启科技发布新一代对象存储 COS', 3, '产品部', '云启科技产品发布最新动态：云启科技发布新一代对象存储 COS。', NULL, '<p>近日，云启科技围绕「云启科技发布新一代对象存储 COS」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1772899200);
INSERT INTO `articles` VALUES (22, '云启科技上线智能客服机器人 2.0', 3, '战略部', '云启科技产品发布最新动态：云启科技上线智能客服机器人 2.0。', NULL, '<p>近日，云启科技围绕「云启科技上线智能客服机器人 2.0」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1773306514);
INSERT INTO `articles` VALUES (23, '云启科技发布低代码开发平台', 3, '人事部', '云启科技产品发布最新动态：云启科技发布低代码开发平台。', NULL, '<p>近日，云启科技围绕「云启科技发布低代码开发平台」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1773713828);
INSERT INTO `articles` VALUES (24, '云启科技推出数据中台解决方案', 3, '市场部', '云启科技产品发布最新动态：云启科技推出数据中台解决方案。', NULL, '<p>近日，云启科技围绕「云启科技推出数据中台解决方案」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 2, 1774121142);
INSERT INTO `articles` VALUES (25, '云启科技发布多云管理平台', 3, '编辑部', '云启科技产品发布最新动态：云启科技发布多云管理平台。', NULL, '<p>近日，云启科技围绕「云启科技发布多云管理平台」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 1, 10, 1, 1774528457);
INSERT INTO `articles` VALUES (26, '云启科技上线日志分析服务 CLS', 3, '技术部', '云启科技产品发布最新动态：云启科技上线日志分析服务 CLS。', NULL, '<p>近日，云启科技围绕「云启科技上线日志分析服务 CLS」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1774935771);
INSERT INTO `articles` VALUES (27, '云启科技发布 AI 语音识别引擎', 3, '产品部', '云启科技产品发布最新动态：云启科技发布 AI 语音识别引擎。', NULL, '<p>近日，云启科技围绕「云启科技发布 AI 语音识别引擎」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1775343085);
INSERT INTO `articles` VALUES (28, '云启科技推出智能风控系统', 3, '编辑部', '云启科技产品发布最新动态：云启科技推出智能风控系统。', NULL, '<p>近日，云启科技围绕「云启科技推出智能风控系统」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1775750400);
INSERT INTO `articles` VALUES (29, '云启科技发布视频点播加速服务', 3, '战略部', '云启科技产品发布最新动态：云启科技发布视频点播加速服务。', NULL, '<p>近日，云启科技围绕「云启科技发布视频点播加速服务」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1776157714);
INSERT INTO `articles` VALUES (30, '云启科技上线消息队列服务 MQ', 3, '人事部', '云启科技产品发布最新动态：云启科技上线消息队列服务 MQ。', NULL, '<p>近日，云启科技围绕「云启科技上线消息队列服务 MQ」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1776565028);
INSERT INTO `articles` VALUES (31, '云启科技发布区块链存证平台', 3, '编辑部', '云启科技产品发布最新动态：云启科技发布区块链存证平台。', NULL, '<p>近日，云启科技围绕「云启科技发布区块链存证平台」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 0, 1776972342);
INSERT INTO `articles` VALUES (32, '云启科技与大型银行达成战略合作11', 2, '人事部', '云启科技合作交流最新动态：云启科技与大型银行达成战略合作。', '', '<p>近日，云启科技围绕「云启科技与大型银行达成战略合作」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1777379657);
INSERT INTO `articles` VALUES (33, '云启科技与高校共建大数据联合实验室', 2, '技术部', '云启科技合作交流最新动态：云启科技与高校共建大数据联合实验室。', NULL, '<p>近日，云启科技围绕「云启科技与高校共建大数据联合实验室」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1777786971);
INSERT INTO `articles` VALUES (34, '云启科技成为行业标准制定单位', 2, '产品部', '云启科技合作交流最新动态：云启科技成为行业标准制定单位。', NULL, '<p>近日，云启科技围绕「云启科技成为行业标准制定单位」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 1, 10, 1, 1778194285);
INSERT INTO `articles` VALUES (35, '云启科技与产业园区签署合作协议', 2, '创新部', '云启科技合作交流最新动态：云启科技与产业园区签署合作协议。', NULL, '<p>近日，云启科技围绕「云启科技与产业园区签署合作协议」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1778601600);
INSERT INTO `articles` VALUES (36, '云启科技加入人工智能产业联盟11122', 2, '技术部12', '云启科技合作交流最新动态：云启科技加入人工智能产业联盟。1', '', '<p>近日，云启科技围绕「云启科技加入人工智能产业联盟」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1779008914);
INSERT INTO `articles` VALUES (37, '云启科技与海外合作伙伴签署备忘录', 2, '技术部', '云启科技合作交流最新动态：云启科技与海外合作伙伴签署备忘录。', NULL, '<p>近日，云启科技围绕「云启科技与海外合作伙伴签署备忘录」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1779416228);
INSERT INTO `articles` VALUES (38, '云启科技举办开发者生态大会', 2, '战略部', '云启科技合作交流最新动态：云启科技举办开发者生态大会。', NULL, '<p>近日，云启科技围绕「云启科技举办开发者生态大会」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1779823542);
INSERT INTO `articles` VALUES (39, '云启科技与央企达成云服务合作', 2, '技术部', '云启科技合作交流最新动态：云启科技与央企达成云服务合作。', NULL, '<p>近日，云启科技围绕「云启科技与央企达成云服务合作」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1780230857);
INSERT INTO `articles` VALUES (40, '云启科技走进高校开展技术讲座', 2, '人事部', '云启科技合作交流最新动态：云启科技走进高校开展技术讲座。', NULL, '<p>近日，云启科技围绕「云启科技走进高校开展技术讲座」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1780638171);
INSERT INTO `articles` VALUES (41, '云启科技与初创企业孵化器达成合作', 2, '产品部', '云启科技合作交流最新动态：云启科技与初创企业孵化器达成合作。', NULL, '<p>近日，云启科技围绕「云启科技与初创企业孵化器达成合作」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 2, 1781045485);
INSERT INTO `articles` VALUES (42, '云启科技参与制定云计算行业白皮书', 2, '技术部', '云启科技合作交流最新动态：云启科技参与制定云计算行业白皮书。', NULL, '<p>近日，云启科技围绕「云启科技参与制定云计算行业白皮书」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1781452800);
INSERT INTO `articles` VALUES (43, '云启科技与合作伙伴共建生态体系', 2, '编辑部', '云启科技合作交流最新动态：云启科技与合作伙伴共建生态体系。', NULL, '<p>近日，云启科技围绕「云启科技与合作伙伴共建生态体系」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 1, 10, 0, 1781860114);
INSERT INTO `articles` VALUES (44, '2026 年云计算行业趋势展望', 4, '技术部', '云启科技行业观察最新动态：2026 年云计算行业趋势展望。', NULL, '<p>近日，云启科技围绕「2026 年云计算行业趋势展望」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1782267428);
INSERT INTO `articles` VALUES (45, 'AI 大模型落地企业的五大挑战', 4, '技术部', '云启科技行业观察最新动态：AI 大模型落地企业的五大挑战。', NULL, '<p>近日，云启科技围绕「AI 大模型落地企业的五大挑战」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1782674742);
INSERT INTO `articles` VALUES (46, '企业数字化转型的误区与对策', 4, '创新部', '云启科技行业观察最新动态：企业数字化转型的误区与对策。', NULL, '<p>近日，云启科技围绕「企业数字化转型的误区与对策」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1783082057);
INSERT INTO `articles` VALUES (47, '多云与混合云架构的实践思考', 4, '编辑部', '云启科技行业观察最新动态：多云与混合云架构的实践思考。', NULL, '<p>近日，云启科技围绕「多云与混合云架构的实践思考」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1783489371);
INSERT INTO `articles` VALUES (48, '数据安全法实施后的合规要点', 4, '战略部', '云启科技行业观察最新动态：数据安全法实施后的合规要点。', NULL, '<p>近日，云启科技围绕「数据安全法实施后的合规要点」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1783896685);
INSERT INTO `articles` VALUES (49, '边缘计算在智能制造中的应用', 4, '产品部', '云启科技行业观察最新动态：边缘计算在智能制造中的应用。', NULL, '<p>近日，云启科技围绕「边缘计算在智能制造中的应用」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1784304000);
INSERT INTO `articles` VALUES (50, '从 DevOps 到平台工程演进', 4, '战略部', '云启科技行业观察最新动态：从 DevOps 到平台工程演进。', NULL, '<p>近日，云启科技围绕「从 DevOps 到平台工程演进」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1784711314);
INSERT INTO `articles` VALUES (51, '企业上云的 ROI 如何评估', 4, '战略部', '云启科技行业观察最新动态：企业上云的 ROI 如何评估。', NULL, '<p>近日，云启科技围绕「企业上云的 ROI 如何评估」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1785118628);
INSERT INTO `articles` VALUES (52, '大模型时代的数据治理之道', 4, '产品部', '云启科技行业观察最新动态：大模型时代的数据治理之道。', NULL, '<p>近日，云启科技围绕「大模型时代的数据治理之道」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 1, 10, 1, 1785525942);
INSERT INTO `articles` VALUES (53, '云计算成本优化实战指南', 4, '战略部', '云启科技行业观察最新动态：云计算成本优化实战指南。', NULL, '<p>近日，云启科技围绕「云计算成本优化实战指南」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1785933257);
INSERT INTO `articles` VALUES (54, '金融行业数字化转型观察', 4, '产品部', '云启科技行业观察最新动态：金融行业数字化转型观察。', NULL, '<p>近日，云启科技围绕「金融行业数字化转型观察」展开了相关工作，引发行业关注。</p><p>作为国内领先的云计算与人工智能服务商，云启科技始终坚持客户为先，持续加大在核心产品研发与技术攻坚上的投入。</p><p>未来，云启科技将继续深耕企业数字化转型场景，为更多客户提供安全、稳定、高效的数字化基础设施与解决方案。</p>', 0, 10, 1, 1786340571);
INSERT INTO `articles` VALUES (55, '制造业智能化升级路径', 4, '市场部', '云启科技行业观察最新动态：制造业智能化升级路径。', '', '制造业智能化升级没有\"一招鲜\"的方案，但存在一条清晰的进阶路径：从夯实精益基础起步，经历数字化、网络化阶段，最终走向智能化。当前中国已有全球超过45%的\"灯塔工厂\"，标杆经验可提炼为\"五级修炼\"进阶模型与\"一图四清单\"实操工具两条主线。\r\n\r\n---\r\n\r\n### 一、核心进阶路线：\"五级修炼\"模型\r\n\r\n制造企业可从\"精益工厂\"起步，层层递进，最终实现智能化。\r\n\r\n| 阶段 | 核心目标 | 关键特征与行动要点 |\r\n| :--- | :--- | :--- |\r\n| **第一阶段：精益工厂** | 消除浪费，夯实管理基础 | 推行精益生产，降低库存过高这一普遍问题；落实防呆防错、及时生产、快速换型等基础方法。 |\r\n| **第二阶段：互联工厂** | 打通数据，实现设备互联 | 完成设备数据采集、车间联网；解决生产管理的\"黑箱\"问题，让管理者能实时了解设备运行状态。 |\r\n| **第三阶段：透明工厂** | 数据可视，实现透明化管理 | 通过可视化手段呈现设备、生产、质量、能耗等状态，支持多工厂、多类型生产基地的运营管理。 |\r\n| **第四阶段：数字化工厂** | 系统集成，实现数字洞察 | 部署制造执行系统（MES），开展工厂仿真应用，从设备布局到物流均可模拟优化。 |\r\n| **第五阶段：智能工厂** | 广泛运用AI，实现智能决策 | 引入人工智能，构建数字孪生工厂；实现智能排产、及时配送和基于数据的自主决策。 |\r\n\r\n**要避免的误区**：不要盲目追求\"黑灯工厂\"或采购大量设备却停留在单机应用阶段。对大多数企业而言，未来制造更多面向小批量、多品种，智能化的核心是**柔性**，而非简单自动化。\r\n\r\n### 二、两大实操抓手\r\n\r\n**1. 聚焦关键场景，从\"单点突破\"到\"全链协同\"**\r\n\r\n企业无需追求全链条同步智能化，而应**从自身最痛的环节切入**。例如，三一重工北京桩机工厂没有盲目建设样板间，而是聚焦\"大型重载工件柔性装配\"这一关键瓶颈，利用AI视觉和焊接机器人解决问题，实现从\"点\"到\"线\"再到\"面\"的推进。\r\n\r\n工信部已明确提出\"**一图四清单**\"工具，即行业数字化转型场景图谱及数据要素、知识模型、工具软件、人才技能四张清单，帮助企业精准定位转型切入点。目前已覆盖钢铁、新能源汽车、家电等14个重点行业，企业可参考使用。\r\n\r\n**2. 用好政策梯度，对标国家智能工厂体系**\r\n![](/static/uploads/article/20260823/1787480823387811049.png)\r\n\r\n国家已构建**\"基础级—先进级—卓越级—领航级\"**的智能工厂梯度培育体系：\r\n- **基础级**：实现数字化，关键工序自动化、数据采集实时化。\r\n- **先进级**：实现数字化网络化，研发设计数字化、多环节管理贯通化。\r\n- **卓越级**：实现网络化基础上的智能化探索，生产过程智能管控优化。\r\n- **领航级**：实现智能化变革，工厂运营孪生化、生产过程动态优化。\r\n\r\n企业可对标自身所处阶段，明确下一步提升目标，并积极争取地方相关政策支持。\r\n\r\n### 三、真实案例启示\r\n\r\n- **博世长沙（灯塔工厂）**：按\"数据基础→数据驱动→预测监控→智能决策\"四阶段推进。例如，通过加装振动传感器和机器学习模型，实现了数控刀具开裂风险的提前预测，有效避免了非计划停机和批量质量事故。\r\n- **三一专汽（传统企业转型）**：投入5亿元历时3年完成14条产线升级，月产能从几百台跃升至4000台，一线人员从3000人减至不足千人。关键经验：**解决人的顾虑**——机器人替代重体力劳动，工人转型做监控和辅助，收入反而提升，消除了\"抢饭碗\"的抵触情绪。\r\n\r\n### 四、总结：你的企业从哪起步？\r\n\r\n1.  **先诊断，后行动**：对照\"五级修炼\"模型和国家智能工厂梯度，评估企业当前所处阶段。\r\n2.  **找准一个切入点**：不要贪大求全，从最影响效率、成本或质量的环节开始，例如库存过高就先行精益改善，设备\"黑箱\"就优先做设备联网。\r\n3.  **善用公共工具**：查阅工信部发布的行业\"一图四清单\"，了解本行业的转型路线图和所需资源，避免走弯路。', 0, 10, 1, 1786747885);
INSERT INTO `articles` VALUES (94, 'aaaa', 0, 'aaa', 'aaa', 'string', 'string', 1, 0, 1, 0);
INSERT INTO `articles` VALUES (95, '21412', 124, '4', '4', '4', '24', 1, 4214, 1, 1787580893);

-- ----------------------------
-- Table structure for focus
-- ----------------------------
DROP TABLE IF EXISTS `focus`;
CREATE TABLE `focus`  (
  `id` int(0) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `subtitle` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `button_text` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `button_link` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `status` tinyint(1) NULL DEFAULT NULL,
  `sort` tinyint(1) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of focus
-- ----------------------------
INSERT INTO `focus` VALUES (1, '鸿芯科技 · 驱动数智未来', '为企业提供云计算、大数据与人工智能一体化解决方案', '了解服务', '/product', '/static/images/banner-1.svg', 1, 1);
INSERT INTO `focus` VALUES (2, '让数据创造价值22', '一站式大数据分析平台，助力企业科学决策', '查看更多', '/articles', '/static/images/banner-2.svg', 1, 1);
INSERT INTO `focus` VALUES (3, '安全可靠的云服务', '7×24 小时运维保障，守护您的每一份数据', '联系我们', '/contact', '/static/images/banner-3.svg', 1, 1);

-- ----------------------------
-- Table structure for manager
-- ----------------------------
DROP TABLE IF EXISTS `manager`;
CREATE TABLE `manager`  (
  `id` int(0) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '登录用户名',
  `password` char(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '密码(SHA256加密)',
  `real_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '' COMMENT '真实姓名',
  `role` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'admin' COMMENT '角色：admin-超级管理员 editor-编辑',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '' COMMENT '邮箱',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '' COMMENT '头像地址',
  `status` tinyint(0) NOT NULL DEFAULT 1 COMMENT '状态：1-正常 0-禁用',
  `last_login_time` datetime(0) NULL DEFAULT NULL COMMENT '最后登录时间',
  `last_login_ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '' COMMENT '最后登录IP',
  `created_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_username`(`username`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '后台管理员表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of manager
-- ----------------------------
INSERT INTO `manager` VALUES (1, 'admin', '0192023a7bbd73250516f069df18b500', '超级管理员', 'admin', 'admin@yunqi.com', '', 1, '2026-08-19 21:13:09', '127.0.0.1', '2026-08-19 12:18:18');
INSERT INTO `manager` VALUES (2, 'editor', '0192023a7bbd73250516f069df18b500', '小编', 'editor', 'editor@yunqi.com', '', 1, '2026-08-19 20:55:27', '127.0.0.1', '2026-08-19 12:26:14');

-- ----------------------------
-- Table structure for messages
-- ----------------------------
DROP TABLE IF EXISTS `messages`;
CREATE TABLE `messages`  (
  `id` int(0) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `company` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `phone` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `subject` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `add_time` bigint(0) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of messages
-- ----------------------------
INSERT INTO `messages` VALUES (1, '124', '124', '12414@qq.com', '124214124', '商务合作', '1244124124', 13123124);
INSERT INTO `messages` VALUES (2, 'qr2135', '235235', '5235@qqq.com', '235', '商务合作', '235235', 124124124);
INSERT INTO `messages` VALUES (3, '11111', '222222222', '333@214124', '44444444444', '技术支持', '55555555', NULL);
INSERT INTO `messages` VALUES (4, '11111', '2222222', '3', '333333333', '技术支持', '4444444444', NULL);
INSERT INTO `messages` VALUES (5, '11111', '2222222', '3', '333333333', '技术支持', '4444444444', NULL);

-- ----------------------------
-- Table structure for nav
-- ----------------------------
DROP TABLE IF EXISTS `nav`;
CREATE TABLE `nav`  (
  `id` int(0) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `href` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `status` tinyint(1) NULL DEFAULT NULL,
  `sort` int(0) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 30 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of nav
-- ----------------------------
INSERT INTO `nav` VALUES (1, '首页', '/', 'index', 1, 100);
INSERT INTO `nav` VALUES (2, '关于我们', '/about', 'about', 1, 90);
INSERT INTO `nav` VALUES (3, '产品服务', '/product', 'product', 1, 80);
INSERT INTO `nav` VALUES (4, '新闻动态', '/articles', 'articles', 1, 70);
INSERT INTO `nav` VALUES (5, '联系我们', '/contact', 'contact', 1, 60);
INSERT INTO `nav` VALUES (22, '服务', '/service', 'service', 0, 10);
INSERT INTO `nav` VALUES (24, '帮助中心', 'help', 'help', 1, 40);

-- ----------------------------
-- Table structure for product
-- ----------------------------
DROP TABLE IF EXISTS `product`;
CREATE TABLE `product`  (
  `id` int(0) NOT NULL AUTO_INCREMENT,
  `icon` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `desc` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `tags` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `status` tinyint(1) NULL DEFAULT NULL,
  `is_best` tinyint(1) NULL DEFAULT NULL,
  `sort` int(0) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of product
-- ----------------------------
INSERT INTO `product` VALUES (1, '☁️', '云计算服务', '弹性计算、云存储、云网络等基础设施即服务，帮助企业快速上云。', '[\"IaaS\", \"弹性伸缩\", \"高可用\"]', 1, 1, NULL);
INSERT INTO `product` VALUES (2, '📊', '大数据分析', '数据采集、清洗、建模到可视化的一站式大数据平台。', '[\"数据仓库\", \"BI 报表\", \"实时计算\"]', 1, 0, NULL);
INSERT INTO `product` VALUES (3, '🤖', '人工智能', '机器学习、自然语言处理、计算机视觉等 AI 能力落地应用。', '[\"机器学习\", \"NLP\", \"CV\"]', 1, 0, NULL);
INSERT INTO `product` VALUES (4, '🔄', '数字化转型', '业务流程再造与信息化建设，助力传统企业数字化升级。', '[\"流程优化\", \"中台建设\", \"咨询\"]', 1, 0, NULL);
INSERT INTO `product` VALUES (5, '🔐', '网络安全', '渗透测试、安全审计、等保合规，构建纵深防御体系。', '[\"渗透测试\", \"等保\", \"SOC\"]', 1, 0, NULL);
INSERT INTO `product` VALUES (6, '🌐', '物联网平台', '设备接入、数据采集与远程管控，让万物互联互通。', '[\"IoT\", \"边缘计算\", \"设备管理\"]', 1, 0, NULL);

SET FOREIGN_KEY_CHECKS = 1;
