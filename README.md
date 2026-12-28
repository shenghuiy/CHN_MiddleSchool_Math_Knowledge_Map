# 初中数学知识图谱

用 Wolfram Language 把人教版（2022 年版课标修订）八年级数学两册教材整理成可交互的知识图谱，并逐步制作互动课件。

## 目录

- `util/`：绘图函数 `MathGraph.wl`、配色和字体 `Theme.wl`、笔记本样式 `LessonStyle.nb`（由 `Theme.wl` 生成）
- `grade8_math/`：八年级内容。`知识图谱.nb` 是入口，`lessons/` 是课件，`data/` 是知识点、例题索引和资源查询缓存
- `DESIGN.md`：视觉规范，浅色 Tide Lamp，深色 Spearmint Arc

## 使用

1. 安装 Wolfram 15（在此版本上测试）和[霞鹜文楷](https://github.com/lxgw/LxgwWenKai)字体。
2. 想查看教材原页，把两册教材 PDF 放进 `grade8_math/`，文件名要含「八年级上册」「八年级下册」。教材有版权，仓库不提供。
3. 打开 `grade8_math/知识图谱.nb`，运行整个笔记本。鼠标在节点上停约半秒会弹出卡片，点例题可打开教材原页和它的 `FocusGraph`。

```wolfram
KnowledgeGraph[]                                  (* 全书 *)
KnowledgeGraph["勾股定理"]                         (* 高亮相关知识点 *)
FocusGraph["21.3-例4"]                            (* 只看先修和后续，从上往下 *)
FocusGraph["21.3-例4", "Orientation" -> Left]     (* 从左往右 *)
```

## 数据来源

知识点数据改编自 [cn-math-taxonomy](https://github.com/xiaoyang111222/cn-math-taxonomy)，采用 CC BY-NC 4.0，仅限非商业使用；`grade8_math/data/knowledge.json` 沿用该许可，不适用本仓库的 CC0。`DESIGN.md` 中的两份规范来自 [stringers.io](https://stringers.io)，也不适用 CC0。
