# 校园汇（心脉互联）学生端 · Flutter 客户端

2023 年 12 月 – 2024 年 4 月参与的高校心理健康平台学生端 App。团队约 9 人，我负责 Flutter 客户端的前端开发（三人前端小组之一，2024 年 3 月起为唯一在岗的 Flutter 前端）。

> 这是**第一份正式工程实践**，代码是当时的**本地工作副本（2024-01 快照）**，保留原样未美化。文档里既写了做了什么，也写了当时没做对的地方（见 [代码走查](docs/02-代码走查与改进点.md)）。

## 项目背景

学校做心理普查目前靠问卷，一次性的、主观的、覆盖不到日常。这个产品的思路是：做一个学生愿意天天用的校园 App（社交 + 校园服务），在自然使用中产生数据，后台用 AI 做心理状态评估与分级预警，最终卖给学校（B 端）。

学生端因此是「社交外壳 + 心理内核」：外壳必须像正常社交软件，内核的数据采集在后台完成。

## 我的职责

| 项 | 内容 |
| --- | --- |
| 时间 | 2023.12 – 2024.04（工程 2023.12.08 分工，2024.04 省赛冲刺收尾） |
| 团队 | 技术组约 9 人：产品、后端 2、客户端 3、总控平台 2、美工 1 |
| 我的角色 | Flutter 前端（引导页、首页主框架、广场与帖子、发帖、点赞转发、打包） |
| 协作部分 | 登录/找回密码页面由队友交付初版，我负责样式调整与短信验证码、登录接口对接联调 |
| 未参与 | 心理测评/预警模块（2024.03 起由新成员做）、后端、总控平台 |

## 技术栈

`Flutter 3.16 / Dart 3.2` · `GetX`（路由 + 中间件 + 状态） · `Dio`（拦截器 / 表单） · `SharedPreferences`（Token） · `Bruno`（搜索框等组件） · `dots_indicator` · 自绘字体图标 · Android APK 打包

## 我做的模块（可直接点开看代码）

| 模块 | 文件 | 说明 |
| --- | --- | --- |
| 应用入口与主题 | [lib/main.dart](code/lib/main.dart) · [lib/MyApp.dart](code/lib/MyApp.dart) | `GetMaterialApp`、关闭 debug 角标、自定义字体 |
| 路由与鉴权 | [lib/router/AppPages.dart](code/lib/router/AppPages.dart) · [lib/middleware/Auth.dart](code/lib/middleware/Auth.dart) | 路由表 + 全局 `AuthMiddleware`，除登录注册外统一拦截 |
| Token 存储 | [lib/utils/storage.dart](code/lib/utils/storage.dart) · [lib/api/AuthApi.dart](code/lib/api/AuthApi.dart) | 单例封装 SharedPreferences；Dio 拦截器自动带 `Bearer`，401 回登录页 |
| 引导页 | [lib/page/home/leading_page.dart](code/lib/page/home/leading_page.dart) | 3 页 PageView + 圆点指示器 + 「立即进入」 |
| 首页主框架 | [lib/page/home/home_page.dart](code/lib/page/home/home_page.dart) | 顶部四入口、可滚动 TabBar（最新/热榜/推荐/吐槽/匿名社区）、底部导航 |
| 广场与帖子卡片 | [lib/page/home/forum.dart](code/lib/page/home/forum.dart) | 帖子卡片、转发/点赞/评论操作栏 |
| 发帖页 | [lib/page/home/release_page.dart](code/lib/page/home/release_page.dart) | 草稿、发布、多行输入、图片/视频入口、发布属性 |
| 底部导航组件 | [lib/components/home/Bottom.dart](code/lib/components/home/Bottom.dart) | 五 Tab 自定义底栏，`Get.toNamed` 切换 |
| 接口封装 | [lib/api/AuthApi.dart](code/lib/api/AuthApi.dart) · [lib/config/config.dart](code/lib/config/config.dart) | 登录（学号/手机/邮箱三态）、短信发送与校验 |

## 三个可以展开讲的技术点

1. **自适应布局重构**。首版按电脑像素写死（大量固定 `SizedBox`、`heightFactor: 13`），被验收方批「像五张图硬拼」。改成以 `LayoutBuilder` / `MediaQuery` 为基准的相对布局，处理状态栏占用与 debug 角标。[详见走查 #4](docs/02-代码走查与改进点.md)
2. **鉴权链路**。路由级 `GetMiddleware` 统一拦截 + Dio 请求拦截器兜底（无 token 清 token 跳登录），登录态只存一个 token，业务页面不重复判断。
3. **组件先行、接口后接**。接口没就绪时用本地 mock 数据把列表/卡片/发帖流程跑通，接口到位后只换数据源——这是当时能在无后端情况下持续推进的原因。

## 运行

```bash
# 需要 Flutter SDK ≥ 3.16（Dart ≥ 3.2）
cd code
flutter pub get
flutter run            # 或 flutter build apk --debug
```

后端地址在 `code/lib/config/config.dart`（当时为内网 IP，现服务已下线）。**无后端时页面可打开，登录/列表接口会失败**；如需本地联调，把 `Configs.host/port` 指向自己的 mock 服务即可。

## 诚实边界

- 代码是 **2024-01 的工作副本**，**不含** 2024-03 完成的点赞动效、微信/QQ 转发实现、N 叉树评论——那部分只存在于团队 Gitee 仓库（现已匿名访问受限）。
- 本仓库**未经重新编译验证**（整理环境没有 Flutter SDK）；`test/` 只有脚手架自带的示例测试。
- 代码为团队协作产物，本仓库仅作个人求职材料，未做商业用途。
- 后端、总控平台、AI 部分不是我的产出，代码里也不包含。

## 截图

页面截图计划见 [docs/03-截图清单.md](docs/03-截图清单.md)（待补图，占位目录 `docs/screenshots/`）。
