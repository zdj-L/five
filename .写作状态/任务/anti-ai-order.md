# anti-ai-order

status: DONE

story: 权相他只想告老
volume: 1
chapter: 1
slug: si-le-yi-hui-de-you-xiang

inputs:
  - 正文/vol-1-ch-1-si-le-yi-hui-de-you-xiang.draft.md（第 2 版重写稿）
  - 提示词/vol-1-ch-1-prompt.md
  - .claude/knowledge/anti-ai.md

outputs:
  - 正文/vol-1-ch-1-si-le-yi-hui-de-you-xiang.anti-ai.md（含验收报告节）
  - 正文/vol-1-ch-1-si-le-yi-hui-de-you-xiang.md（定稿，不含报告节）

spec:
  对第 2 版重写稿做去 AI 味，重点检查（本章为现代猝死 + 古代血泊双时空，易犯）：
  1. 现代段落的职场描写是否套语化（"成年人的崩溃""这一刻他终于明白"）
  2. 两段时空切换处是否有旁白式总结（"他这才明白自己穿越了"）
  3. 生理描写是否堆砌（心跳如鼓/血液倒流/冷汗浸透）
  4. 打斗是否写成招式套路
  5. 是否出现"不是A，而是B"的排比句式

  约束：
  - 只改语言质感，不改情节、不删场景、不动这五处：现代猝死段、'令'牌信息差、秦九"相爷从前不问这个"、"这诏是现写的"、章末"墨还没干"
  - 句式要求（作者已明确）：每段 2-5 句，单句段不超过 8 处且不相邻；不许改回碎片流
  - 字数保持 2600-3000

  输出两个文件：.anti-ai.md（正文 + 末尾验收违反报告节：逐条 条号/要求/正文表现/违反与否/建议 + 结论 PASS/FAIL），以及同名的 .md 定稿（只含正文，不含报告节）。
  完成后把 order 覆盖为 status: DONE。不要动 .写作状态/status.md。
