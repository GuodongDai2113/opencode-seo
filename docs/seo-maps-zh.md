# 地图智能命令

## 命令名称与用途

**命令：** `seo maps <command> <args>`

地图智能命令分析本地商家的地图平台表现，包括 Google Maps、Bing Places、Apple Maps 和 OpenStreetMap。支持地理网格排名跟踪、GBP 资料审计、评论情报和竞品半径映射。

## 使用方式

```
seo maps <url>                                     # 完整地图存在审计
seo maps grid <keyword> <location>                 # 地理网格排名扫描
seo maps reviews <business> <location>             # 跨平台评论情报
seo maps competitors <keyword> <location>          # 竞品半径映射
seo maps nap <business-name>                       # 跨平台 NAP 验证
seo maps schema <business-name>                    # 从数据生成 JSON-LD
seo maps gbp <business> <location>                 # GBP 完整度审计
```

参数：
- `<url>` / `<business>` / `<location>`：根据子命令不同，需要商家 URL、名称或位置

## 参数说明

**边界说明：** 此技能通过 API 分析商家的地图平台表现。`seo-local` 通过 HTML 抓取分析网站的本地 SEO 信号。两者不重复——建议运行 `/seo local <url>` 进行网站级检查。

## 功能说明

### 三层能力检测

在执行任何分析前，系统会检测可用能力层：

#### 第 0 层（免费）
- DataForSEO MCP 工具不可用
- 能力：Overpass API 竞品发现、Geoapify POI 搜索、Nominatim 地理编码、静态 GBP 清单、Schema 生成、跨平台 NAP 指导

#### 第 1 层（DataForSEO）
- `business_data_business_listings_search` MCP 工具可用
- 能力：第 0 层全部 + 地理网格排名跟踪、实时 GBP 资料审计、评论情报（速度、情感、分布）、GBP 帖子活动、Q&A 数据、Tripadvisor/Trustpilot 评论

#### 第 2 层（DataForSEO + Google Maps Platform）
- 第 1 层可用 + 环境中有 Google Maps API 密钥
- 能力：第 1 层全部 + Google Places 详情、实时商家状态、AI 驱动地点摘要、照片分析

### 地理网格排名跟踪（第 1 层+）

模拟从多个 GPS 坐标的 Google Maps 搜索，显示排名在整个地理区域的变化。需要 DataForSEO。

**流程：**
1. 对商家地址进行地理编码获取中心经纬度
2. 生成网格点（默认：7x7，半径 5km）
3. **显示费用估算并请求确认**
4. 对每个网格点调用 DataForSEO Maps SERP API
5. 查找目标商家在每个点的排名
6. 计算 SoLV（本地声音份额）：`(top_3_count / total_points) * 100`
7. 生成 ASCII 热力图

**费用警告（必需）：** 每次地理网格扫描前显示费用估算并请求确认。

### GBP 资料审计（第 1 层优先，第 0 层手动）

审计影响 Google Business Profile 质量和排名的 25 个字段。

**第 1 层流程：**
1. 通过 DataForSEO My Business Info API 获取商家资料
2. 将 API 响应字段映射到 25 字段清单
3. 每个字段评分：已存在且优化 = 2 分、存在 = 1 分、缺失 = 0 分
4. 应用行业特定权重乘数
5. 归一化为 0-100 评分

### 评论情报（第 1 层+）

跨平台评论分析：速度、情感、评分分布、虚假检测。

**流程：**
1. 通过 DataForSEO Reviews API 获取 Google 评论
2. 计算评论速度：过去 6 个月的月均评论数
3. 检查 18 天规则：任何 3 周间隔 = 排名风险
4. 分析评分分布：健康 = 偏斜至 5 星的钟形曲线
5. 计算商家回复率：回复数 / 总评论数
6. 获取 Tripadvisor 和 Trustpilot 评论（如可用）

**虚假评论检测信号：**
- 统一的时间分布（多次评论在同一天/同一小时）
- 评论者账号历史有限或仅一条评论
- 地理位置不一致（评论者位置 vs 商家位置）
- 纯 5 星的速度峰值
- 完全相同或近似相同的评论文本
- 突然的数量峰值而无对应的营销活动

### 竞品半径映射（第 0 层+）

在定义半径内识别和分析竞品。

**第 0 层（Overpass API）：**
1. 对商家地址进行地理编码
2. 查询 Overpass API 获取半径内具有相同 OSM 标签的商家
3. 解析结果：名称、地址、电话、网站、距中心距离

### 跨平台 NAP 验证（第 0 层+）

检查 Google、Bing、Apple 和 OSM 上的商家列表一致性。标记差异为严重（名称不匹配）、高（地址不匹配）、中（电话不匹配）。

### Schema 生成（第 0 层+）

从收集的数据生成 LocalBusiness JSON-LD 标记。确定最具体的 Schema 子类型，填充必填和推荐属性。

## 预期输出

生成 `MAPS-ANALYSIS-{domain}.md`，包含：
1. **地图健康评分：XX/100** + 维度细分表
2. **能力层检测** + 可用能力说明
3. **地理网格热力图**（第 1 层）：ASCII 网格、SoLV 百分比、平均排名
4. **GBP 资料审计**：逐字段评分 + 行业特定权重
5. **评论情报**：速度图表、评分分布、回复率、跨平台对比
6. **竞品格局**：半径内数量、前 5 名评分/评论、竞品密度
7. **跨平台存在**：Google/Bing/Apple/OSM 列表状态
8. **Schema 建议**：生成的 LocalBusiness JSON-LD
9. **前 10 个优先行动**（严重 > 高 > 中 > 低）
10. **费用报告**：DataForSEO 积分消耗（仅第 1 层）

## 使用示例

### 示例 1：地图存在审计

```
seo maps https://www.example-restaurant.com
```

输出：
- 能力层：第 0 层（免费）
- 地图健康：在地图上找到商家，但 Bing Places 无条目
- NAP：3 个平台一致
- 竞品：半径 2km 内有 12 家同类餐馆
- 建议：认领 Bing Places、添加行业特定 Schema

### 示例 2：地理网格排名（第 1 层）

```
seo maps grid "plumber" "Los Angeles"
```

输出：
- 费用：49 个网格点 x 1 关键词 = 约 $4.90
- SoLV：42.9%（49 个点中 21 个在前 3 名）
- 强区域：市中心（排名 1-2）、西区（排名 1-3）
- 弱区域：东区（排名 5-8）、南湾（排名 7+）

## 注意事项

1. **费用警告**：地理网格扫描会消耗 DataForSEO 积分，每次执行前必须显示费用估算并获得用户确认
2. **Google ToS 限制**：Google 禁止存储位置数据，仅可存储 `place_id`，经纬度最多缓存 30 天
3. **第 0 层限制**：免费层分析无法提供实时本地包排名、评论情报和完整的 GBP 审计
4. **自引用评分**：不生成自引用的 Review/AggregateRating 标记——Google 会忽略商家自有的评论标记
5. **多地点处理**：检测到多地点时会询问具体分析哪个地点，或提供批量模式（含费用估算）
