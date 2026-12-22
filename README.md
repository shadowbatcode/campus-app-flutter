# 校园汇 · Campus App Flutter

高校心理健康服务平台「心脉互联」的学生端原型。学生从引导页进入校园广场，浏览同学发布的动态，也可以在编辑页选择发布类型和是否匿名。

**Flutter · Dart · GetX · Dio · SharedPreferences**　｜　[离线预览](#离线预览) · [页面与数据流](docs/01-架构与模块.md) · [工程复盘](docs/02-代码走查与改进点.md)

![团队设计稿，展示广场推荐、最新发布、吐槽与匿名社区的布局](docs/screenshots/06-主界面广场.png)

*团队广场设计稿。图中排序规则属于产品设计，当前代码使用本地示例帖。*

## 我负责的部分

2023.12–2024.04，我在约 9 人的技术团队中参与学生端开发。最初由 3 人协作，2024 年 3 月中旬起我独立承担 Flutter 端的后续开发。主要工作包括搭建首页框架、实现社区交互、对接账号接口及排查 Android 构建问题。登录和找回密码页面由队友交付初版，我负责样式调整与联调。

| 从用户操作看代码 | 实现与边界 |
| --- | --- |
| [翻阅引导页](code/lib/page/home/leading_page.dart) | 三页滑动引导，页码跳转，末页进入首页路由 |
| [登录](code/lib/page/login/LoginPages.dart) · [调用接口](code/lib/api/AuthApi.dart) | 区分学号、手机号、邮箱，封装登录及短信发送、校验请求 |
| [切换栏目](code/lib/page/home/home_page.dart) · [底部导航](code/lib/components/home/Bottom.dart) | 四个顶部入口、五个广场标签和五项底栏。标签共用示例内容 |
| [查看帖子](code/lib/page/home/forum.dart) | 分离作者信息、正文和操作栏。转发、点赞和评论按钮为占位 |
| [编辑动态](code/lib/page/home/release_page.dart) | 支持输入正文，选择动态或吐槽、公开或匿名。未连接发布服务 |

## 离线预览

以 2024 年 1 月工作副本为基础整理，原服务已停用。使用 Flutter 3.16 系列与 Dart 3.2 作为历史环境参考，准备 Android 模拟器后执行以下命令。

```bash
cd code
flutter pub get
flutter run -t lib/preview.dart
```

点击两次「下一页」和「立即进入」，查看广场示例帖，再从底栏进入「发布」。[预览入口](code/lib/preview.dart)只注册本地界面，无需账号。当前整理环境没有 Flutter SDK，未重新编译或实机验证。

<details>
<summary>查看三页引导设计稿</summary>

![团队引导页设计稿](docs/screenshots/01-引导页.png)

</details>

## 版本说明

- **历史工作**　后续迭代完成了点赞动效、转发和帖子组件封装，探索了多级评论的数据结构。本仓库没有保留这部分后期源码。
- **展示版整理**　新增独立预览入口，调整引导、帖子及发布页布局，替换个人照片和外部字体，修正登录跳转并移除敏感日志。具体变化见[工程复盘](docs/02-代码走查与改进点.md)。
- **团队范围**　心理测评、预警、AI 和管理端由其他成员负责。仓库仅展示学生端，未附后台服务、真实用户数据或安装包。
