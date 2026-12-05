# MealExplorer 随机食谱

基于 HarmonyOS ArkTS 的随机食谱探索应用，数据来自 TheMealDB 公开接口。

## 阶段计划

- [x] 阶段 0：工程骨架（本提交）
- [ ] 阶段 1：需求与页面规划
- [ ] 阶段 2：静态页面布局
- [ ] 阶段 3：自定义组件与状态管理
- [ ] 阶段 4：Navigation 路由
- [ ] 阶段 5：网络交互
- [ ] 阶段 6：数据可视化
- [ ] 阶段 7：整体打磨
- [ ] 阶段 8：Git 记录整理与开源
- [ ] 阶段 9：课程报告

## 打开方式

使用 DevEco Studio 打开本目录，等待工程同步完成后，打开
`entry/src/main/ets/pages/Index.ets`，通过 Previewer 查看首页。

## 技术要点

- ArkUI 声明式开发（Stage 模型）
- 状态管理 V2（`@ComponentV2` / `@Local`）
- `http` 网络请求（TheMealDB）
- Navigation 多页面路由
