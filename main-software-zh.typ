#import "resume.typ": resume-zh, gaps-zh as gaps, entry-inset, tex-pt
#import "@preview/fontawesome:0.6.2": fa-icon
#show: resume-zh
#set document(title: "Harry Y. H. Li - 软件开发简历")

#align(center)[
  #set par(spacing: 6pt)
  #text(size: 24.88 * tex-pt, weight: "bold")[李裕康 #box(width: 14pt)[#place(top + left, dx: 7pt, dy: -17pt, line(length: 15pt, angle: 90deg, stroke: 0.7pt))] Harry Y. H. Li]

  #fa-icon("phone", solid: true, size: 0.8em) #link("tel:+85284030974")[+852 8403 0974] | #fa-icon("envelope", solid: true, size: 0.8em) #link("mailto:yhliaf@connect.ust.hk")[yhliaf\@connect.ust.hk] | #fa-icon("github", size: 0.8em) #link("https://github.com/flandia")[github.com/flandia] | #fa-icon("globe", solid: true, size: 0.8em) #link("https://flandia.dev")[flandia.dev]
]
#v(gaps.contact)

= 教育背景

#block(breakable: false, inset: entry-inset)[
  == 香港科技大学 #h(1fr) #text(weight: "regular")[中国香港]
  _计算机科学工学学士 #h(1fr) 2023年9月 – 2027年5月（预计完成学业）_

  - GPA：*4.215/4.300*；专业排名：*1/170*；所有计算机科学课程均获 *A+*
  - 相关课程：算法、编程语言原理、编译原理、操作系统、荣誉软件工程、互联网计算
]
#v(gaps.entry)
#block(breakable: false, inset: entry-inset)[
  == 宾夕法尼亚大学 #h(1fr) #text(weight: "regular")[美国费城]
  _工程与应用科学学院交换生 #h(1fr) 2026年1月 – 2026年5月_

  - GPA：*4.00/4.00*；相关课程：操作系统设计与实现、数据分析、Rust、Haskell、NP-Hard 问题实践
]

= 研究与编译器开发

#block(breakable: false, inset: entry-inset)[
  == 宾夕法尼亚大学 #h(1fr) #text(weight: "regular")[美国费城]
  _研究合作者 · 程序分析与编译 #h(1fr) 2026年1月 – 至今_

  - 面向 *Python* 智能体程序并行化编译器 PopPy，扩展其中间语言 Bezoar 以支持控制转移语句与通用 for/while 循环，并完成语法、语义及向 core Bezoar 降级转换（lowering）的形式化。
  - 正在设计统一的 effect system 以支持 mutation，并与本科论文的 flow analysis 研究相结合。
]
#v(gaps.entry)
#block(breakable: false, inset: entry-inset)[
  == 香港科技大学 #h(1fr) #text(weight: "regular")[中国香港]
  _本科研究员 · 编程语言设计与实现 #h(1fr) 2024年9月 – 2025年12月_

  - 参与实验室实验性编程语言 MLscript 的编译器开发：使用 *Scala* 实现 #box[*resolution pass*]，无需依赖 #box[type checking] 即可解析引用、成员访问（selections）与函数调用（applications）。
  - 使用 *Scala* 实现精简模块系统，支持 *ad hoc polymorphism*（operator overloading、type classes）；探索该系统的 #box[type-theoretic formalization]，并研究以 control-flow analysis 替代模块机制的方案。
]

= 软件开发与技术领导

#block(breakable: false, inset: entry-inset)[
  == UST Rankings
  _网站负责人 · 全栈开发与数据工程 · #link("https://ust-rankings.com")[ust-rankings.com] #h(1fr) 2024年1月 – 至今_

  - 整合官方学生反馈问卷、ust.space 评价与课程信息；以 *TypeScript* 编排数据流水线，基于 *DuckDB* 执行 *SQL* 清洗并完成分维度标准化、置信度加权、时间衰减与 *empirical-Bayes* 修正，将公开结果发布至 *Object Storage* 供 #box[*DuckDB-Wasm*] 在浏览器端直接查询，无需专用分析查询后端。
  - 基于 *TypeScript、React、Next.js* 设计并开发课程与教师检索、多维筛选及自定义评分权重功能以辅助选课；构建社区功能以收集平台用户的课程评价与互动反馈（reactions）。
  - 平台在为期四周的选课期间累计服务约 *20,000 名活跃用户*。
]
#v(gaps.entry)
#block(breakable: false, inset: entry-inset)[
  == USThing #h(1fr) #text(weight: "regular")[中国香港]
  _执行委员会成员、核心成员、后端负责人 · #link("https://usthing.xyz")[usthing.xyz] #h(1fr) 2024年5月 – 至今_

  - 2024 年暑期主导项目重写，恢复后端服务并将原生 Android/iOS 客户端迁移至 *TypeScript、React Native*。
  - 领导 26 人组织的后端与应用团队，维护 *TypeScript、Fastify、MongoDB* 微服务；以 *OpenAPI* 统一接口契约，用 *Docker* 部署并完善 CI/CD；优化缓存与队列，在 *2 核、4 GB* 服务器上观测生产峰值 *1,700+ 请求/分钟*。
  - 应用在 90 天内活跃用户达 *17,000+*，单日活跃用户（DAU）峰值达 *9,000+*。
]
#v(gaps.entry)
#block(breakable: false, inset: entry-inset)[
  == CSE Request System（CRS） #h(1fr) #text(weight: "regular")[香港科技大学]
  _独立专题项目 · #link("https://crs.cse.ust.hk")[crs.cse.ust.hk] #h(1fr) 2025–26学年秋季及冬季学期_

  - 面向师生设计并开发调班、请假及作业延期的线上申请流程；系统服务 *4 门课程、2,000+ 名活跃用户*。
  - 基于 *TypeScript、React/Next.js、tRPC、Zod、MongoDB* 构建全栈应用，通过跨端类型共享与运行时校验保障接口及数据一致性；使用 *Bun、Docker* 完成工程构建与容器化部署。
]
#v(gaps.entry)
#block(breakable: false, inset: entry-inset)[
  == 香港科技大学 #h(1fr) #text(weight: "regular")[中国香港]
  _本科生助教 #h(1fr) 2024年 – 至今（按学期聘任）_

  - 担任 2025 及 2026 年秋季 COMP 1023 主助教，负责讲授 *Python* 习题课并编写教学材料。
  - 协助编写 *C++、面向对象编程与数据结构*课程的教学材料，并负责日常答疑。
]

= 荣誉与奖项

#block(breakable: false, inset: entry-inset)[
  *IET Prize*（2025年；每系 1 人）；*冯氏奖学金*（2026年春季）；*最佳本科生助教奖*（2024⁠–⁠25）；*潘权胜陈妙霞纪念奖学金*（2024⁠–⁠25、2025⁠–⁠26、2026⁠–⁠27；每届 2 人）；香港特别行政区政府奖学基金：*才艺发展奖学金*、*外展体验奖*（均为 2025⁠–⁠26）；*AEF 飞鹰拔才计划奖学金*（2023⁠–⁠24）
]
