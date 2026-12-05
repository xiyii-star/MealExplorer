# MealExplorer 需求分析与页面规划

## 1. 项目目标

MealExplorer 是一款基于 HarmonyOS ArkTS 的随机食谱探索应用。用户可以按分类浏览菜谱、查看菜谱详情（食材、做法步骤）、获取随机菜谱推荐，并通过图表查看各分类的菜谱数量分布。数据全部来自 TheMealDB 公开接口。

## 2. 目标用户

- 想快速决定"今天吃什么"的普通用户
- 对烹饪感兴趣、想尝试新菜谱的用户
- 通过分类统计了解菜谱分布的学习型用户

## 3. 核心需求

| 编号 | 需求 | 优先级 |
|---|---|---|
| R1 | 按分类浏览菜谱列表 | 高 |
| R2 | 查看菜谱详情（图片、食材、做法） | 高 |
| R3 | 随机推荐一个菜谱 | 高 |
| R4 | 网络加载/失败/空数据状态提示 | 高（硬性） |
| R5 | 各分类菜谱数量可视化图表 | 中（加分项） |

## 4. 页面规划

### 4.1 首页（Home）
- 顶部：应用标题 + 随机菜谱卡片（点击进入详情）
- 中部：分类横向滚动条（List 横向）
- 底部：按当前分类筛选的菜谱网格（Grid，每行 2 列）
- 交互：点击"换一个"刷新随机菜谱；点击分类切换列表；点击菜谱卡片进入详情
- 容器组件：Column / Row / List / Grid / Scroll

### 4.2 详情页（Detail）
- 路由传参：idMeal
- 内容：菜品大图、名称、分类、地区、食材清单、做法步骤
- 布局：Scroll 纵向滚动，图片在上，食材 Grid（每行 2 列），步骤文字在下方

### 4.3 统计页（Stats）
- 基于各分类菜谱数量绘制柱状图
- 数据来自 TheMealDB categories.php 接口
- 图表随接口数据动态刷新
- 从首页底部导航进入

## 5. 数据接口（TheMealDB，免费无 Key）

| 接口 | 用途 |
|---|---|
| https://www.themealdb.com/api/json/v1/1/random.php | 随机菜谱 |
| https://www.themealdb.com/api/json/v1/1/categories.php | 全部分类（含图片、描述） |
| https://www.themealdb.com/api/json/v1/1/filter.php?c={category} | 按分类查菜谱列表 |
| https://www.themealdb.com/api/json/v1/1/lookup.php?i={idMeal} | 菜谱详情 |

## 6. 技术要点与评分映射

| 评分维度 | 本项目落地方式 |
|---|---|
| 容器组件 | Row / Column / List / Grid / Scroll 覆盖首页、详情页、统计页布局 |
| 自定义组件 | MealCard（菜谱卡片）、CategoryChip（分类标签）、LoadingState（加载/空/错误三态） |
| 状态管理 | 状态管理 V2：@ComponentV2 + @Local 管理页面与组件状态 |
| Navigation | 首页 -> 详情页（传 idMeal）、首页 -> 统计页，返回栈管理 |
| 网络交互 | TheMealDB 四个接口 + 加载/失败/空三态容错 |
| 数据可视化 | 分类菜谱数量柱状图，随接口数据更新 |
| Git | 按阶段分次提交，commit 信息清晰 |

## 7. 实施顺序

1. 阶段 2：静态页面布局（首页 + 详情页 + 统计页，假数据）
2. 阶段 3：自定义组件与状态管理
3. 阶段 4：Navigation 路由与传参
4. 阶段 5：接入 TheMealDB 真实接口
5. 阶段 6：数据可视化图表
6. 阶段 7：整体打磨与调试
