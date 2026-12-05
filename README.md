# MealExplorer 随机食谱

基于 HarmonyOS ArkTS（Stage 模型）开发的随机食谱探索应用，数据来自 TheMealDB 公开接口。应用以中国菜为核心浏览入口，支持按菜系浏览、随机推荐、菜谱详情、食材用量展示与分类数据可视化。

仓库地址：<https://github.com/xiyii-star/MealExplorer>

## 功能特性

- 按菜系浏览菜谱：中国菜、日本菜、韩国菜、印度菜、泰国菜、越南菜、美国菜、意大利菜
- 随机菜谱推荐：一键换一批，点击卡片进入详情
- 菜谱详情：菜品图片、分类、地区、食材清单与用量、做法步骤
- 分类统计图表：各分类菜谱数量柱状图，随接口数据动态更新
- 加载状态：加载中、加载失败、空数据三态处理与重试
- 中文展示：菜系与分类名称已本地化为中文；菜品名、食材名保留 API 原文
- 图片降级：网络图片加载失败时展示菜系 emoji 占位，保持界面整洁

## 技术栈

- HarmonyOS ArkTS / ArkUI 声明式开发（Stage 模型）
- 状态管理 V2（`@ComponentV2` / `@Local`）
- `http` 网络请求（TheMealDB 免费公开接口，无需 Key）
- `Navigation` + `NavPathStack` 多页面路由与传参
- 自定义组件：`MealCard`、`CategoryChip`、`LoadingState`
- Grid / List / Scroll / Stack 等容器组件构建页面布局

## 项目结构

```
AppScope/                         应用级配置与资源
entry/src/main/ets/
  entryability/EntryAbility.ets   入口 Ability
  pages/Index.ets                 首页（随机推荐 + 菜系列表 + 菜谱网格）
  views/DetailPage.ets            菜谱详情页
  views/StatsPage.ets             分类统计图表页
  components/                     MealCard / CategoryChip / LoadingState
  services/MealService.ets        网络请求、数据模型、中文映射
docs/requirements.md             需求分析与页面规划文档
```

## 打开与运行

1. 使用 DevEco Studio 打开工程根目录，等待 hvigor 同步完成。
2. 打开 `entry/src/main/ets/pages/Index.ets`，通过 Previewer 查看首页效果。
3. 如需真机/模拟器运行，连接设备后点击 Run，首次构建会自动下载依赖。

> 图片资源来自 TheMealDB 远端 CDN。在 Previewer 或无网环境下图片可能显示为 emoji 占位，属预期降级行为。

## 开发阶段

| 阶段 | 内容 | 状态 |
|---|---|---|
| 0 | 工程骨架 | ✅ |
| 1 | 需求与页面规划 | ✅ |
| 2 | 静态页面布局 | ✅ |
| 3 | 自定义组件与状态管理 | ✅ |
| 4 | Navigation 路由 | ✅ |
| 5 | 网络交互（TheMealDB 接入） | ✅ |
| 6 | 数据可视化（分类统计） | ✅ |
| 7 | 整体打磨（中文化、图片降级） | ✅ |
| 8 | Git 提交整理与开源 | ✅ |
| 9 | 课程报告 | ✅（见作业提交材料） |

## 数据来源

[TheMealDB](https://www.themealdb.com/) 免费公开接口：

- `random.php`：随机菜谱
- `filter.php?a={area}`：按地区查菜谱列表
- `filter.php?c={category}`：按分类查菜谱列表
- `lookup.php?i={id}`：菜谱详情
- `categories.php`：全部分类信息

## License

仅用于课程学习与作业展示。
