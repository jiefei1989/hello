# -*- coding: UTF-8 -*-
#
# 本脚本演示了如何在可转债打分逻辑中
# 让 tag 标签仅影响权重，而不额外影响评级过滤条件。
#
# 该片段默认你已经根据前述逻辑得到了包含 tag、RATEBOND、ESG_WIND 等字段的
# `CB_est_selection` 数据框。

library(dplyr)

# ========== 统一的评级过滤条件 ==========
# 之前的做法为 tag=3 与 tag=1/2 设定了不同的评级、ESG 白名单，
# 会导致 tag 越高，越难通过后续筛选。现在改成全体使用同一套标准。
allowed_bond_ratings <- c("AA-", "AA", "AA+", "AAA-", "AAA", "AAA+")
allowed_esg_ratings  <- c("B", "BB", "BBB", "A", "AA", "AAA")

CB_est_selection_afterRate <- CB_est_selection %>%
  mutate(
    rating_ok = RATEBOND %in% allowed_bond_ratings,
    esg_ok    = ESG_WIND %in% allowed_esg_ratings,
    keep      = rating_ok & esg_ok
  ) %>%
  filter(keep) %>%
  select(-rating_ok, -esg_ok, -keep)

# 输出结果供后续使用
print(CB_est_selection_afterRate)
