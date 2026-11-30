# prompt-craft-order

status: DONE

story: 权相他只想告老
volume: 1
chapter: 1
slug: si-le-yi-hui-de-you-xiang

inputs:
  - 章纲/vol-1-ch-1.md（本章章纲，已由作者确认，不得改动章纲内容）
  - 设定/writing-style.md（文风四字段）
  - 设定/genre-setting.md
  - 设定/world-setting.md
  - 设定/角色设定/（zhao-mo / qin-jiu / xiao-lingyue / zong-ren-ling 等本章涉及角色）
  - 设定/foreshadowing.md
  - 设定/文风档案/（按场景类型取用）
  - .claude/knowledge/anti-ai.md
  - .claude/knowledge/prompt-setting-style.md
  - .claude/knowledge/scene-craft/（index + prose/universal + pov/universal + 本章场景类型）
  - .claude/knowledge/genre-example.md
  - .claude/memory/（prompt-memory 若存在）

outputs:
  - 提示词/vol-1-ch-1-prompt.md

spec:
  按 prompt-crafter 的六元素骨架与两轮（自检 + 审计）流程组装本章提示词。要点：

  1. 本章是全书第一章，前情上下文固定"无前置章节"，需给出开场状态（现代社畜加班猝死 → 睁眼在驿道血泊）。
  2. 字数 2500 字（区间 2000-3000）。
  3. 五个场景原材料按章纲场景卡注入，权重：场景二（本能夺刃）为高，场景五（城门拦路）为高，场景一/三为中，场景四为中。
  4. 叙事目标：核心悬念=这具身体是谁的、谁要杀他、宫里为什么比他还早知道；读者情绪=荒诞紧绷；爽点设计=身体本能反杀（但立刻被肩伤与无知拉回）。
  5. 硬性约束必须完整注入：女帝不出场；"令"字黑铁牌不让主角看清、不解释来历；不让主角猜对凶手；记忆碎片要缺要错；秦九起疑只到"愣了一下+一句短话"；无真实朝代地名；全章喜剧不超过三处且只在心里；现代话只在心里，说出口必须是古话。
  6. 输出·质感要求必须含"不完美"约束（半截话、生活化细节、段落精度分层）。
  7. 反 AI 规则与文风偏好全部注入输出·写作规范；不得出现 meta 泄漏；不得整段复制章纲。
  8. 通过两轮审计后把 order 覆盖为 status: DONE。不要动 .写作状态/status.md。
