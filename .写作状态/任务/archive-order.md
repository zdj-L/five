# archive-order

status: DONE

story: 权相他只想告老
volume: 1
chapter: 1
slug: si-le-yi-hui-de-you-xiang
title: 死了一回的右相

inputs:
  - 正文/vol-1-ch-1-si-le-yi-hui-de-you-xiang.anti-ai.md → 定稿正文来源
  - 正文/vol-1-ch-1-si-le-yi-hui-de-you-xiang.draft.md → AI 原版（diff 基线）
  - 章纲/vol-1-ch-1.md → 章纲（标记 archived + 兑现核对）
  - .写作状态/审阅/vol-1-ch-1.md → 读者评审留档
  - 设定/ 全部、设定/foreshadowing.md、设定/timeline.md
  - .claude/memory/

outputs:
  - 正文/vol-1-ch-1-si-le-yi-hui-de-you-xiang.md（定稿）
  - .写作状态/vol-1-ch-1-draft-ai.md（AI 原版快照）
  - 章纲/vol-1-ch-1.md（status → archived）
  - 设定/timeline.md（追加本章事件）
  - 设定/foreshadowing.md（登记本章埋下的伏笔）
  - 设定/角色设定/ 相关角色状态（按需）
  - .claude/memory/ 对应记忆文件
  - .写作状态/status.md

spec:
  按 updater 归档 SOP 执行本章归档。要点：

  1. 定稿：把 .anti-ai.md 内容复制为 正文/vol-1-ch-1-si-le-yi-hui-de-you-xiang.md（不带验收报告节）。
  2. AI 原版快照：把 .draft.md 内容保存为 .写作状态/vol-1-ch-1-draft-ai.md（作为 diff 基线）。
  3. 章纲兑现核对：对照 章纲/vol-1-ch-1.md 的五场景与钩子，逐条核对正文是否兑现，记录未兑现项（如有）。
  4. 时间线：追加"昭宁元年·凯旋当日午后—暮鼓"条目：驿道遇刺、原身身亡、现代赵墨附身、秦九护送回城、城门手谕召入宫。
  5. 伏笔台账登记（本章新增）：
     - F-001「令」字黑铁牌（读者见、主角未看清）→ 计划 1-11 / 1-18 / 1-25 复现
     - F-002 手谕墨迹未干（宫中比当事人更早知情）→ 1-2 兑现
     - F-003 秦九起疑"相爷从前不问这个" → 1-4 兑现
     - F-004 主角记忆碎片（铜质带齿之物硌手的触感 / 记不清的笑脸臣子）→ 后文逐步兑现
     - F-005 刺客不留话只吹短哨 → 1-11 / 1-18 灭口手法呼应
  6. 角色状态：赵墨（附身、肩伤、记忆残缺、尚不知秦九姓名）；秦九（起疑未言）；女帝本章未出场，但已通过手谕表明"她比谁都知道他何时回来"。
  7. 状态文件：更新 .写作状态/status.md（current_chapter 保持 1，last_archived 写本章，phase 保持 outline 或按流程写 draft，next_task 写"第 2 章章纲规划"）。
  8. 记忆沉淀：把读者评审中可复用的经验（开篇要"干净但要有劲"、静物清单要压、伏笔不能像塞道具、章末要让主角显一次脑子）写入 .claude/memory 对应文件（chapter-memory / writing-memory 按现有格式规范）。
  9. 完成后把本 order 覆盖为 status: DONE。
