# RM 步兵自瞄 · 开源代码索引与导读

自行整理的一份 RoboMaster 步兵/哨兵视觉自瞄开源资料索引。**本仓库不放源码**，只放导读、参数表、阅读路线和一键拉取脚本，源码按固定 commit 从上游拉取。

## 为什么不在本仓库直接放源码

| 原因 | 说明 |
| --- | --- |
| 体积 | 6 个仓库合计约 266 MB，其中 `awakening` 单独 216 MB（含 3rdparty 与模型权重） |
| 许可证 | 各仓库许可不同（MIT / GPL-3.0 / Apache-2.0 / 无声明），再分发须逐个保留版权声明 |
| 时效 | 上游仍在更新，`awakening` 2026-07、`rmcs_auto_aim_v2` 2026-08 都有新提交，快照会过期 |

需要代码时执行 `scripts/clone_all.sh`，会拉取下表记录的固定版本，保证读到的就是本文描述的那一版。

## 收录仓库

| 仓库 | 星 | 语言 | 体积 | 许可证 | 固定 commit | 定位 |
| --- | --- | --- | --- | --- | --- | --- |
| [chenjunnn/rm_vision](https://github.com/chenjunnn/rm_vision) | 254 | Python/ROS2 | 284 KB | MIT | `2ead8d0` | Docker 化的视觉框架骨架，只有 bringup + 参数基线 |
| [chenjunnn/rm_auto_aim](https://github.com/chenjunnn/rm_auto_aim) | 87 | C++ | 3.0 MB | MIT | `f244d0e` | 最小可读的检测 + PnP + 9 维 EKF，入门教材 |
| [julyfun/rm.cv.fans](https://github.com/julyfun/rm.cv.fans) | 302 | C++ | 1.1 MB | 未声明 | `6abd1bf` | 陀螺建模 lmtd + 火控 watergun + 弹孔自校正 |
| [WUST-RM/awakening](https://github.com/WUST-RM/awakening) | 122 | C++ | 216 MB | 见 LICENSE.txt | `7a0c4ba` | 2026 赛季整车级 13 维 ES-EKF，工程天花板 |
| [Alliance-Algorithm/rmcs_auto_aim_v2](https://github.com/Alliance-Algorithm/rmcs_auto_aim_v2) | 61 | C++ | 24 MB | MIT | `4f43409` | 分层清爽，100 行弹道解算 + 可打性评估 |
| [Polyacetone/autoaim_sentry_2025](https://github.com/Polyacetone/autoaim_sentry_2025) | 9 | C++/ROS2 | 22 MB | 未声明 | `8167067` | 8 个 ROS2 包解耦，解析解 + 积分精修的弹道 |

## 文档

- [docs/01-系统链路与仓库导读.md](docs/01-系统链路与仓库导读.md)：从硬件链路到代码模块，逐仓讲清文件、维度、算法。
- [docs/02-参数总表.md](docs/02-参数总表.md)：检测 / 滤波 / 弹道 / 火控四类参数的实际默认值与调整方向。
- [docs/03-阅读路线.md](docs/03-阅读路线.md)：两周精读计划，每步带验收问题。
- [docs/04-离线验收台与实测复盘.md](docs/04-离线验收台与实测复盘.md)：怎么把一个参数的好坏变成可重复的数字——两个真实病灶（σ/容差量纲、时间基偏置）、误判陷阱清单与证伪表。

## 快速开始

```bash
bash scripts/clone_all.sh          # 按固定 commit 拉取到 ./sources
bash scripts/clone_all.sh --latest # 拉最新（会与本文描述略有差异）
```

## 许可证

本仓库的导读文字采用 CC BY 4.0。引用的代码版权归各原仓库作者所有，遵循其各自许可证；本文只描述算法结构，不复制源码。
