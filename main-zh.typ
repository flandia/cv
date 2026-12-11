#import "resume.typ": resume-zh, gaps-zh as gaps, entry-inset, tex-pt
#import "@preview/fontawesome:0.6.2": fa-icon
#show: resume-zh

#align(center)[
  #set par(spacing: 6pt)
  #text(size: 24.88 * tex-pt, weight: "bold")[李裕康 #box(width: 14pt)[#place(top + left, dx: 7pt, dy: -17pt, line(length: 15pt, angle: 90deg, stroke: 0.7pt))] Harry Y. H. Li]

  #fa-icon("phone", solid: true, size: 0.8em) #link("tel:+85284030974")[+852 8403 0974] | #fa-icon("envelope", solid: true, size: 0.8em) #link("mailto:yhliaf@connect.ust.hk")[yhliaf\@connect.ust.hk] | #fa-icon("github", size: 0.8em) #link("https://github.com/flandia")[github.com/flandia] | #fa-icon("globe", solid: true, size: 0.8em) #link("https://flandia.dev")[flandia.dev]
]
// Use a fixed contact gap for the Chinese edition.
#v(gaps.contact)

= 教育背景

#block(breakable: false, inset: entry-inset)[
  == 香港科技大学 #h(1fr) #text(weight: "regular")[中国香港]
  _计算机科学工学学士 #h(1fr) 2023年9月 – 2027年5月（预计完成学业）_

  - GPA：*4.215/4.300*；专业排名：*1/170*；所有计算机科学课程均获 *A+*
  - 本科论文：Flow-Based Program Optimization；导师：#link("https://cse.hkust.edu.hk/~parreaux/author/lionel-parreaux/")[Prof. Lionel Parreaux]
  - 相关课程：线性代数与抽象代数、应用统计、离散数学、算法、编程语言原理、计算理论、编译原理、操作系统
]
#v(gaps.entry)
#block(breakable: false, inset: entry-inset)[
  == 宾夕法尼亚大学 #h(1fr) #text(weight: "regular")[美国费城]
  _工程与应用科学学院交换生 #h(1fr) 2026年1月 – 2026年5月_

  - GPA：*4.00/4.00*；相关课程：操作系统设计与实现、数据分析、Rust、Haskell、NP-Hard 问题实践
]

= 研究经历

#block(breakable: false, inset: entry-inset)[
  == 宾夕法尼亚大学 #h(1fr) #text(weight: "regular")[美国费城]
  _研究合作者 · 程序分析与编译 #h(1fr) 2026年1月 – 至今_

  导师：#link("https://obastani.github.io/")[Prof. Osbert Bastani]、#link("https://mell.ac/")[Dr. Stephen Mell]

  - 扩展 Python 智能体程序并行化编译器 PopPy 的中间语言 Bezoar，加入*控制转移语句*及支持 for/while 的通用循环结构；形式化扩展后的语法、语义及向核心 Bezoar 的转换。
  - 正在为 PopPy 设计*统一效应系统*，从状态修改入手，探索对 I/O 等更多副作用的支持。

  #block(above: gaps.manuscript)[
    #set text(size: 9.2pt)
    #set par(spacing: gaps.row)
    *Ocelot: Opportunistically Exploiting Parallelism in Python Agentic Workflows*

    Stephen Mell, David Mell, *Harry Y. H. Li*, Zhihao Jia, Konstantinos Kallas, Steve Zdancewic, and Osbert Bastani

    已投稿 ASPLOS 2027（审稿中）；论文中称 PopPy 为 Ocelot
  ]
]
#v(gaps.entry)
#block(breakable: false, inset: entry-inset)[
  == 香港科技大学 #h(1fr) #text(weight: "regular")[中国香港]
  _本科研究员 · 编程语言设计与实现 #h(1fr) 2024年9月 – 2025年12月_

  导师：#link("https://cse.hkust.edu.hk/~parreaux/author/lionel-parreaux/")[Prof. Lionel Parreaux]

  - 为实验室开发的实验性语言 MLscript 实现*程序分析 pass*，无需类型检查即可解析引用、成员选择和函数应用。
  - 基于*最小模块系统*实现 ad hoc 多态，在 MLscript 中支持运算符重载和 type classes，并探索该模块系统的类型论形式化。
  - 探索以控制流分析替代模块方案；发现 *0-CFA* 足以支持所需的 ad hoc 多态用例，为本科论文研究奠定基础。
]

= 技术经历

#block(breakable: false, inset: entry-inset)[
  == UST Rankings
  _网站负责人 · 全栈开发与数据工程 · #link("https://ust-rankings.com")[ust-rankings.com] #h(1fr) 2024年1月 – 至今_

  - 构建教师与课程分析平台，整合社区评价和官方学生反馈问卷结果，辅助选课与学业规划；基于 *DuckDB-Wasm* 提供*浏览器内 SQL 查询*。
  - 开发持续采集、清洗与分析流水线，纳入课程背景信息；按评价维度标准化，结合置信度加权、时间衰减和经验贝叶斯调整，缓解反馈样本数量与时间分布不均带来的偏差。
  - 平台在为期四周的选课期间录得约 *20,000 名活跃用户*。
]
#v(gaps.entry)
#block(breakable: false, inset: entry-inset)[
  == USThing 学生团队 #h(1fr) #text(weight: "regular")[中国香港]
  _执行委员会成员、核心成员、后端负责人 · #link("https://usthing.xyz")[usthing.xyz] #h(1fr) 2024年5月 – 至今_

  - 主导恢复校园应用 USThing 的开发，并于 2024 年暑期完成重写。
  - 在 26 人团队中领导后端与应用开发，持续维护应用、重构架构，并依据监测数据优化缓存与队列；在 *2 核、4 GB 内存服务器*上，观测到的生产环境峰值流量达 *1,700+ 请求/分钟*。
  - 应用在 90 天内录得 *17,000+ 名活跃用户*，单日活跃用户峰值达 *9,000+*。
]
#v(gaps.entry)
#block(breakable: false, inset: entry-inset)[
  == 香港科技大学 #h(1fr) #text(weight: "regular")[中国香港]
  _本科生助教 #h(1fr) 2024年 – 至今（按学期聘任）_

  - 担任 2025 及 2026 年秋季 COMP 1023 主助教，讲授 Python 习题课并编写教学材料。
  - 协助编写 C++、面向对象编程与数据结构课程的教学材料，并为学生答疑。
]

= 荣誉与奖项

#block(breakable: false, inset: entry-inset)[
  *IET Prize*（2025年；每系 1 人）；*冯氏奖学金*（2026年春季）；*最佳本科生助教奖*（2024⁠–⁠25）；*潘权胜陈妙霞纪念奖学金*（2024⁠–⁠25、2025⁠–⁠26、2026⁠–⁠27；每届 2 人）；香港特别行政区政府奖学基金：*才艺发展奖学金*、*外展体验奖*（均为 2025⁠–⁠26）；*AEF 飞鹰拔才计划奖学金*（2023⁠–⁠24）
]
