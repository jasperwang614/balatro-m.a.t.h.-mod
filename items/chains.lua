-- 传承链 · Extinction Chains（设计文档 §3.1）
-- 约率 22/7 → 密率 · √2 → 无理数时代 · 决斗前夜 → 群论（在 events.lua 挂接）

-- 密率入池门槛：约率被超越解锁前，密率不进商店（数学小丑包过滤共用 banned_keys）
local game_update_shop_ref = Game.update_shop
function Game:update_shop(dt)
    if G.GAME then
        if G.GAME.unprv_zuratio_unlocked then
            G.GAME.banned_keys["j_unprv_zuratio"] = nil
        else
            G.GAME.banned_keys["j_unprv_zuratio"] = true
        end
    end
    game_update_shop_ref(self, dt)
end

-- 显示用数值格式：小数裁掉多余的 0，大数转科学计数法
local function unprv_chains_fmt(v)
    -- Amulet 大数（Big）：直接用它自己的显示（number_format 会按当前记数法格式化）
    if type(v) ~= 'number' then
        local ok, s = pcall(tostring, v)
        if ok and s then
            if #s > 16 then
                s = s:sub(1, 15) .. '…'
            end
            return s
        end
        return '?'
    end
    if v >= 1e6 then
        return string.format('%.2e', v)
    elseif v >= 100 then
        local s = string.format('%.1f', v)
        return (s:gsub('%.0$', ''))
    end
    local s = string.format('%.3f', v)
    s = s:gsub('0+$', '')
    s = s:gsub('%.$', '')
    return s
end

-- 是否装了 Amulet 大数（运行时检测：Amulet 关闭大数或没装时 to_big / Big 不存在）
local function unprv_has_big()
    return type(to_big) == 'function' and Big ~= nil
end

-- 把值转成 Big（已经是 Big 的原样返回）
local function unprv_to_big(v)
    if Big.is(v) then
        return v
    end
    return to_big(v)
end

-- 群论：牌组里的数字牌（2~10，A 不算）每 per 张叠 1 次 X 倍率（base^次数）
-- per 被熵增乘成小数（如 4 × 0.1 = 0.4）时照样按比例叠层：UNPRV.stacks = floor(count / per + eps)
local function unprv_group_stacks(per)
    local count = 0
    for _, c in ipairs(G.playing_cards or {}) do
        local id = c:get_id()
        if id and id >= 2 and id <= 10 then
            count = count + 1
        end
    end
    return UNPRV.stacks(count, per or 5)
end

-- 无理数时代：牌组里的奇数牌（沿用本 mod 口径：get_id() 为奇数 = 3/5/7/9/J/K，A/Q 算偶数）
local function unprv_irrational_odds()
    local count = 0
    for _, c in ipairs(G.playing_cards or {}) do
        local id = c:get_id()
        if id and id % 2 == 1 then
            count = count + 1
        end
    end
    return count
end

-- 无理数时代：逐张取 1.41 次幂 → 指数 = 1.41^奇数牌数
-- 装了 Amulet 大数时指数也走 Big（奇数牌很多时 1.41^n 超出双精度也能表示）；
-- 没有大数时退回双精度，超出范围按 inf 处理（下面 pow 会保底封顶）。
local function unprv_irrational_exp(base)
    base = base or 1.41
    local odds = unprv_irrational_odds()
    if odds <= 0 then
        return 1, 0
    end
    if unprv_has_big() then
        return unprv_to_big(base):pow(odds), odds
    end
    if odds > 1500 then
        return 1 / 0, odds
    end
    return base ^ odds, odds
end

-- 无理数时代：v^exp。
-- 有 Amulet 大数：整个幂运算走 Big，真·不封顶（10^(10^5) 起步，Big 能存能显示能存档）；
-- 没有大数：普通 double 溢出成 inf 会把结算弄崩，仍按 1e150 封顶兜底。
local function unprv_irrational_pow(v, exp)
    if unprv_has_big() then
        local bv = unprv_to_big(v)
        local be = unprv_to_big(exp)
        if bv:lte(to_big(1)) or be:lte(to_big(1)) then
            return bv
        end
        return bv:pow(be)
    end
    local CAP = 1e150
    if v <= 1 or exp <= 1 then
        return v
    end
    local lg = exp * math.log(v) / math.log(10)
    if lg ~= lg then
        return v
    end
    if lg >= 150 then
        return CAP
    end
    return v ^ exp
end

-- 比较 a > b，兼容 Big / 普通数字
local function unprv_gt(a, b)
    if unprv_has_big() then
        return unprv_to_big(a):gt(unprv_to_big(b))
    end
    return a > b
end

return {
    items = {
        SMODS.Joker({
            key = 'twoseven',  -- 约率 22/7
            config = {
                extra = { x_mult = 1.5, death_chance = 1 / 6, counted_round = 0 },
            },
            rarity = 1,          -- Common
            cost = 4,
            atlas = 'unprv_jokers',
            pos = { x = 0, y = 1 },
            soul_pos = { x = 3, y = 6 },
            blueprint_compat = true,
            eternal_compat = true,
            perishable_compat = true,
            order = 40,
            loc_vars = function(self, info_queue, center)
                local e = center.ability.extra
                return { vars = { UNPRV.fmt(e.x_mult), UNPRV.fmt((e.death_chance or 0) * 100) } }
            end,
            calculate = function(self, card, context)
                -- 计分含 2 和 7：X1.5
                if context.joker_main then
                    local has2, has7 = false, false
                    for _, c in ipairs(context.scoring_hand or {}) do
                        local id = c:get_id()
                        if id == 2 then
                            has2 = true
                        elseif id == 7 then
                            has7 = true
                        end
                    end
                    if has2 and has7 then
                        local e = card.ability.extra
                        return {
                            message = 'X' .. UNPRV.fmt(e.x_mult),
                            xmult = e.x_mult,
                            colour = G.C.MULT,
                        }
                    end
                end
                -- 每回合 death_chance 概率被祖冲之超越销毁 → 解锁密率
                if context.end_of_round and context.main_eval and not context.individual and not context.blueprint and not context.retrigger_joker then
                    local e = card.ability.extra
                    if e.counted_round ~= G.GAME.round then
                        e.counted_round = G.GAME.round
                        if pseudorandom('unprv_yuelv') < e.death_chance then
                            G.GAME.unprv_zuratio_unlocked = true
                            card_eval_status_text(card, 'extra', nil, nil, nil, {
                                message = '被祖冲之超越',
                                colour = G.C.FILTER,
                            })
                            card:start_dissolve(nil, true)
                        end
                    end
                end
            end,
        }),
        SMODS.Joker({
            key = 'sqrt2',  -- √2
            config = {
                extra = { x_mult = 1.414, death_chance = 1 / 8, counted_round = 0 },
            },
            rarity = 2,          -- Uncommon
            cost = 6,
            -- 占位：原版（6,1）帧
            atlas = 'unprv_jokers',
            pos = { x = 0, y = 7 },
            blueprint_compat = true,
            eternal_compat = true,
            perishable_compat = true,
            order = 41,
            loc_vars = function(self, info_queue, center)
                local e = center.ability.extra
                return { vars = { UNPRV.fmt(e.x_mult), UNPRV.fmt((e.death_chance or 0) * 100) } }
            end,
            calculate = function(self, card, context)
                -- 每张计分 2：X1.414
                if context.individual and context.cardarea == G.play then
                    if context.other_card:get_id() == 2 then
                        local e = card.ability.extra
                        return {
                            message = 'X' .. UNPRV.fmt(e.x_mult),
                            xmult = e.x_mult,
                            colour = G.C.MULT,
                        }
                    end
                end
                -- 每回合 death_chance 概率被扔进海里销毁 → 生成无理数时代
                if context.end_of_round and context.main_eval and not context.individual and not context.blueprint and not context.retrigger_joker then
                    local e = card.ability.extra
                    if e.counted_round ~= G.GAME.round then
                        e.counted_round = G.GAME.round
                        if pseudorandom('unprv_sqrt2') < e.death_chance then
                            add_joker('j_unprv_irrational', nil, true)
                            card_eval_status_text(card, 'extra', nil, nil, nil, {
                                message = '被扔进海里',
                                colour = G.C.FILTER,
                            })
                            card:start_dissolve(nil, true)
                        end
                    end
                end
            end,
        }),
        SMODS.Joker({
            key = 'irrational',  -- 无理数时代（2026-12-30 重做：奇数牌不再计分，牌组奇数牌越多，偶数计分牌逐张取 1.41 次幂）
            config = {
                extra = { base = 1.41 },
            },
            rarity = 3,          -- Rare
            cost = 8,
            -- 占位：原版（5,1）帧
            atlas = 'unprv_jokers',
            pos = { x = 0, y = 1 },
            soul_pos = { x = 7, y = 5 },
            blueprint_compat = true,
            eternal_compat = true,
            perishable_compat = true,
            order = 42,
            loc_vars = function(self, info_queue, center)
                local exp, odds = unprv_irrational_exp(center.ability.extra.base)
                return { vars = { unprv_chains_fmt(exp), odds, UNPRV.fmt(center.ability.extra.base) } }
            end,
            calculate = function(self, card, context)
                -- 奇数牌不再计分：从计分牌集合里剔除（不给基础筹码、不触发牌面效果）
                if context.modify_scoring_hand and context.other_card then
                    local id = context.other_card:get_id()
                    if id and id % 2 == 1 then
                        return { remove_from_hand = true }
                    end
                end
                -- 打出的偶数计分牌：倍率与筹码 → 逐张取 1.41 次幂（指数 = 1.41^牌组奇数牌数）
                if context.joker_main then
                    local has_even = false
                    for _, c in ipairs(context.scoring_hand or {}) do
                        local id = c:get_id()
                        if id and id % 2 == 0 then
                            has_even = true
                            break
                        end
                    end
                    if not has_even then
                        return
                    end
                    local exp, odds = unprv_irrational_exp(card.ability.extra.base)
                    if odds <= 0 then
                        return
                    end
                    local cur = G.GAME.current_round.current_hand
                    local cur_chips, cur_mult
                    if unprv_has_big() then
                        -- 大数模式：current_hand.chips / mult 可能已经是 Big，原样接住
                        cur_chips = unprv_to_big(cur.chips)
                        cur_mult = unprv_to_big(cur.mult)
                    else
                        cur_chips = UNPRV.num(cur.chips)
                        cur_mult = UNPRV.num(cur.mult)
                    end
                    local new_chips = unprv_irrational_pow(cur_chips, exp)
                    local new_mult = unprv_irrational_pow(cur_mult, exp)
                    if not unprv_gt(new_chips, cur_chips) and not unprv_gt(new_mult, cur_mult) then
                        return
                    end
                    return {
                        message = localize{ type = 'variable', key = 'unprv_irr_pow', vars = { unprv_chains_fmt(exp) } },
                        chips = new_chips - cur_chips,
                        mult = new_mult - cur_mult,
                        colour = G.C.MULT,
                    }
                end
            end,
        }),
        SMODS.Joker({
            key = 'group_theory',  -- 群论（2026-12-30 重做：牌组数字牌越多越强，每 4 张叠 1 次 1.5 倍率）
            config = {
                extra = { per = 4, base = 1.5 },
            },
            rarity = 4,          -- Legendary
            cost = 20,
            -- 占位：原版（4,1）帧
            atlas = 'unprv_jokers',
            pos = { x = 0, y = 1 },
            soul_pos = { x = 8, y = 5 },
            blueprint_compat = true,
            eternal_compat = true,
            perishable_compat = true,
            order = 43,
            loc_vars = function(self, info_queue, center)
                local e = center.ability.extra
                local n = unprv_group_stacks(e.per)
                return { vars = { UNPRV.fmt(e.per), n, unprv_chains_fmt(e.base ^ n), unprv_chains_fmt(e.base) } }
            end,
            calculate = function(self, card, context)
                -- 牌组里每 per 张数字牌（2~10）叠 1 次：X 倍率 = base^次数
                if context.joker_main then
                    local e = card.ability.extra
                    local n = unprv_group_stacks(e.per)
                    if n > 0 then
                        local x = e.base ^ n
                        return {
                            message = localize{ type = 'variable', key = 'a_xmult', vars = { unprv_chains_fmt(x) } },
                            xmult = x,
                            colour = G.C.XMULT,
                        }
                    end
                end
            end,
        }),
    },
}
