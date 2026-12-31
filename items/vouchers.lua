-- 优惠券（设计文档 §3.7；2026-12-31 家豪定：取消进阶链，三张各自独立 $10，互不 require；
--   不再套名著名，按数学概念命名，分别覆盖不同方向，不存在高低等级）
--   累加器（每张计分牌 +N 倍率成长）/ 积积复积积（纯数字牌整手打两遍）/ 怪圈（消耗牌用完无限复制自身）
--   （内部 key 仍为 disquisitiones / principia / geb，只为兼容旧存档，不显示给玩家）

-- ============================================================================
-- 积积复积积（原《数学原理》，2026-12-31 重做）：打出的牌全部是数字牌（2~10）时，整手牌完整结算两遍。
-- 不是“每张牌重触发一遍”（那只是牌面效果翻倍），而是像真的把这手手牌再打一次：
--   牌面计分/重触发 + 小丑 joker_main 乘区 + final_scoring_step 全都再走一遍，两遍得分相加。
-- 实现：包装全局 evaluate_play_main，第一遍跑完后带 second_pass 标记再跑一遍；
--   第一遍的得分记成 bonus，由 SMODS.calculate_round_score 在收尾阶段加回去。
--   第二遍跳过破坏牌结算（同一张玻璃/拆除牌不能被销毁两次），并还原 cards_played 统计。
-- ============================================================================
local unprv_principia_bonus = nil
local unprv_principia_second = false

local function unprv_principia_all_number()
    if not (G and G.GAME and G.GAME.used_vouchers and G.GAME.used_vouchers['v_unprv_principia']) then
        return false
    end
    local cards = G.play and G.play.cards
    if not cards or #cards == 0 then
        return false
    end
    for _, c in ipairs(cards) do
        local id = c.get_id and c:get_id()
        if not (id and id >= 2 and id <= 10) then
            return false
        end
    end
    return true
end

-- 兼容普通数字与 Amulet 大数相加
local function unprv_principia_add(a, b)
    if type(a) == 'number' and type(b) == 'number' then
        return a + b
    end
    if to_big then
        return to_big(a) + to_big(b)
    end
    return UNPRV.num(a) + UNPRV.num(b)
end

local unprv_crs_ref = SMODS.calculate_round_score
function SMODS.calculate_round_score(flames)
    local score = unprv_crs_ref(flames)
    if unprv_principia_bonus then
        score = unprv_principia_add(score, unprv_principia_bonus)
    end
    return score
end

local unprv_cdc_ref = SMODS.calculate_destroying_cards
if unprv_cdc_ref then
    function SMODS.calculate_destroying_cards(context, cards_destroyed, scoring_hand)
        if unprv_principia_second then
            return
        end
        return unprv_cdc_ref(context, cards_destroyed, scoring_hand)
    end
end

local unprv_epm_ref = evaluate_play_main
function evaluate_play_main(text, disp_text, poker_hands, scoring_hand, non_loc_disp_text, percent, percent_delta)
    local ret = { unprv_epm_ref(text, disp_text, poker_hands, scoring_hand, non_loc_disp_text, percent, percent_delta) }
    if not unprv_principia_second and unprv_principia_all_number() then
        -- 第一遍得分（按当前计分公式：默认是筹码 × 倍率）
        local first = SMODS.calculate_round_score()
        -- cards_played 统计第二遍会再 +1，备份后还原
        local saved_played = G.GAME and G.GAME.cards_played and copy_table(G.GAME.cards_played) or nil
        unprv_principia_second = true
        local ok, err = pcall(unprv_epm_ref, text, disp_text, poker_hands, scoring_hand, non_loc_disp_text, percent, percent_delta)
        unprv_principia_second = false
        if saved_played then
            G.GAME.cards_played = saved_played
        end
        if ok then
            unprv_principia_bonus = first
        else
            print('[unproven] 积积复积积 第二遍结算失败：' .. tostring(err))
        end
    end
    return unpack(ret)
end

-- 每次出牌开始前清掉上一手的 bonus
local unprv_ep_ref = G.FUNCS.evaluate_play
function G.FUNCS.evaluate_play(e)
    unprv_principia_bonus = nil
    return unprv_ep_ref(e)
end

return {
    items = {
        SMODS.Voucher({
            key = 'disquisitiones',
            -- 累加器（2026-12-31 重做·通用版）：每张计分牌（任意点数/花色）+N 倍率。
            -- N 初始 mult（默认 2），本局每累计计分 every（默认 5）张牌永久 +1，
            -- 累计数存 G.GAME.unprv_disq_cards，新开一局自动归零。
            -- mult / every 各自按单卡档位缩放（balance.lua · v_unprv_disquisitiones）。
            config = { extra = { mult = 2, every = 5 } },
            cost = 10,
            -- 卡面：unprv_vouchers 帧 (0,0) 红券·累加器（一堆向上叠的加号）
            atlas = 'unprv_vouchers',
            pos = { x = 0, y = 0 },
            loc_vars = function(self, info_queue, card)
                local total = (G and G.GAME and G.GAME.unprv_disq_cards) or 0
                local raw = G.P_CENTERS.v_unprv_disquisitiones and G.P_CENTERS.v_unprv_disquisitiones.config.extra or {}
                local e = UNPRV.scaled_extra('v_unprv_disquisitiones', raw) or raw
                local per = (e.mult or 2) + UNPRV.stacks(total, e.every or 5)
                per = math.floor(per * 100 + 0.5) / 100
                -- 距离下一次 +1 还差几张（与结算同款：按缩放后的 every 计算）
                local every = e.every or 5
                local prog = total - UNPRV.stacks(total, every) * every
                return { vars = { UNPRV.fmt(per), UNPRV.fmt(prog), UNPRV.fmt(every) } }
            end,
        }),
        SMODS.Voucher({
            key = 'principia',
            -- 积积复积积（2026-12-31 重做）：纯数字牌（2~10）整手结算两遍，实现见本文件顶部 evaluate_play_main 包装。
            cost = 10,
            -- 卡面：unprv_vouchers 帧 (1,0) 紫券·积积复积积（两张叠着的牌）
            atlas = 'unprv_vouchers',
            pos = { x = 1, y = 0 },
        }),
        SMODS.Voucher({
            key = 'geb',
            -- 怪圈（2026-12-31 重做·通用版）：每使用一张消耗牌后，生成一张相同的消耗牌副本（不限次，
            -- 直到消耗牌区没有空位或卖掉本券；实现见 items/consumables.lua 的 UNPRV.calculate · using_consumeable 分支）。
            config = { extra = 1 },
            cost = 10,
            -- 卡面：unprv_vouchers 帧 (2,0) 绿券·怪圈（衔尾蛇环）
            atlas = 'unprv_vouchers',
            pos = { x = 2, y = 0 },
        }),
    },
}
