-- 悖论/幻灵槽位（设计文档 §2）：
--   悖论（Tarot 槽）：熵增、蒙提霍尔、四色定理 1976
--   幻灵（Spectral 槽）：巴拿赫-塔斯基、罗素的信
-- “下一手牌 X”类一次性效果用 mod 自身的 calculate 实现
-- （SMODS 自定义计分目标：不占卡槽、不触碰 vanilla 评分函数）。

-- 熵增（2026-12-31 二次重做，家豪定）：
--   抽一个倍率：1/101 概率是 0.1，其余 100/101 概率是 1~100 的随机自然数。
--   把目标小丑 ability.extra 里所有「数值型效果字段」都乘上它——包括每 N 张计数类阈值
--   （per / count / every / need / threshold / limit / min_cards…）：
--   例：每 5 张计数一次 × 0.1 → 每 0.5 张计数一次（UNPRV.stacks / UNPRV.count_hit 兼容小数）。
--   状态/计数/引用字段不碰：balance.lua 里每张卡声明的 state + 下面这张通用黑名单。
--   ability 顶层的非 extra 字段仍只动旧白名单里的效果键（h_size 等）。
local unprv_entropy_keys = {
    mult = true, x_mult = true, xmult = true, t_mult = true, t_chips = true,
    h_mult = true, h_x_mult = true, h_size = true, d_size = true, h_plays = true,
    h_dollars = true, p_dollars = true, chips = true, xchips = true,
    per = true, per_hand = true, per_rank = true, per_ace = true,
    base = true, exp = true, rate = true, divide = true, threshold = true,
    limit = true, samples = true, shift = true, sell_increase = true,
    hand_add = true, discard_sub = true, discards = true, hands = true,
}
local unprv_entropy_state = {
    counted_round = true, round = true, rounds = true, round_hands = true,
    current = true, start_hands = true, start_discards = true,
    used = true, refused = true, milestone = true, stacks = true, acc = true,
    triggered = true, welcome_used = true, round_picked = true,
    augment = true, program = true, noticed_card = true, brother = true,
}
local function unprv_entropy_is_value(k)
    if type(k) ~= 'string' then return false end
    local s = k:lower()
    if unprv_entropy_keys[s] then return true end
    if s:find('mult') or s:find('chips') or s:find('dollar') or s:find('money') then
        return true
    end
    return false
end

-- 乘上 roll 并做小数舍入：roll=1 原样；roll=0.1 留 4 位小数（0.25×0.1=0.025）；其它留 2 位
local function unprv_entropy_mul(v, roll)
    local nv = v * roll
    if roll == 1 then return nv end
    local factor = (roll == 0.1) and 10000 or 100
    if nv >= 0 then
        return math.floor(nv * factor + 0.5) / factor
    end
    return -math.floor(-nv * factor + 0.5) / factor
end

-- extra：所有数值字段都乘（跳过 state 黑名单），返回改动的字段数
local function unprv_entropy_roll_extra(tbl, roll, state)
    local hit = 0
    if type(tbl) ~= 'table' then return 0 end
    for k, v in pairs(tbl) do
        if type(v) == 'number' and not unprv_entropy_state[k] and not (state and state[k]) then
            tbl[k] = unprv_entropy_mul(v, roll)
            hit = hit + 1
        end
    end
    return hit
end

-- ability 顶层：仍只动旧白名单里的效果键
local function unprv_entropy_roll(tbl, roll)
    local hit = 0
    if type(tbl) ~= 'table' then return 0 end
    for k, v in pairs(tbl) do
        if type(v) == 'number' and unprv_entropy_is_value(k) then
            tbl[k] = unprv_entropy_mul(v, roll)
            hit = hit + 1
        end
    end
    return hit
end

-- 计分挂钩（2026-12-31 复活）：SMODS 会自动把挂在 mod 对象上的 calculate 当成一个
-- individual 计分目标来调用（SMODS.get_mods_scoring_targets → SMODS.eval_individual，
-- 在 calculate_context 和逐卡 score_card 里都会遍历），所以给 UNPRV（= SMODS.current_mod）
-- 挂上 calculate 即可生效，不需要另外包装 SMODS.calculate_context。
UNPRV.calculate = function(self, context)
    local v = G.GAME and G.GAME.used_vouchers
    -- 优惠券计分效果（逐张计分牌）
    if context.individual and context.cardarea == G.play and v then
        -- 累加器（原《算术研究》，2026-12-31 重做·通用版）：每张计分牌 +N 倍率（不限点数/花色）。
        -- N 初始 mult（默认 2），本局每累计计分 every（默认 5）张牌永久 +1：
        -- N = mult + 累计计分牌数 // every；mult / every 各自按单卡档位缩放（balance.lua）。
        if v['v_unprv_disquisitiones'] and context.other_card then
            local total = G.GAME.unprv_disq_cards or 0
            local raw = G.P_CENTERS.v_unprv_disquisitiones and G.P_CENTERS.v_unprv_disquisitiones.config.extra
            local e = UNPRV.scaled_extra('v_unprv_disquisitiones', raw) or raw or {}
            local per = (e.mult or 2) + UNPRV.stacks(total, e.every or 5)
            G.GAME.unprv_disq_cards = total + 1
            per = math.floor(per * 100 + 0.5) / 100
            return { message = '+' .. UNPRV.fmt(per), mult = per, colour = G.C.MULT }
        end
    end
    -- 怪圈（原「不动点」，2026-12-31 家豪定：取消每回合限次，允许无限自复制）：
    -- 每用完一张消耗牌，只要消耗牌区还有空位，就重新生成一张相同的副本。
    -- 副本可以继续用、继续生，直到玩家把券卖掉或消耗牌区没有空位（原牌用掉后空出 1 格，
    -- 所以只要该券在场，通常就能一直循环下去）。塔罗/星球/幻灵及本 mod 消耗牌全覆盖。
    if context.using_consumeable and v and v['v_unprv_geb'] then
        local used = context.consumeable
        if used and used.ability and used.ability.consumeable and G.consumeables then
            local room = #G.consumeables.cards + (G.GAME.consumeable_buffer or 0) < G.consumeables.config.card_limit
            if room then
                local copy = copy_card(used, nil)
                if copy then
                    copy:add_to_deck()
                    G.consumeables:emplace(copy)
                    local set = used.ability.set
                    local col = (G.C.SECONDARY_SET and G.C.SECONDARY_SET[set]) or G.C.RED
                    G.E_MANAGER:add_event(Event({trigger = 'immediate', func = function()
                        card_eval_status_text(copy, 'extra', nil, nil, nil, { message = localize('k_duplicated_ex'), colour = col })
                        return true
                    end}))
                end
            end
        end
    end
    -- 一次性“下一手牌”倍率：在 initial_scoring_step 触发（该上下文在基础倍率定稿后、逐卡计分前，
    -- 且带 scoring_name）。不能用 before 上下文——那之后基础倍率会被重新赋值，X 会被冲掉。
    if context.initial_scoring_step and context.scoring_name and G.GAME then
        local xmult = nil
        if G.GAME.unprv_russell then
            G.GAME.unprv_russell = nil
            -- 罗素的信：X 倍率按单卡档位缩放（默认档 = X2）
            local raw = G.P_CENTERS.c_unprv_russell and G.P_CENTERS.c_unprv_russell.config.extra
            xmult = UNPRV.scaled_field('c_unprv_russell', raw, 'x_mult', 2)
        end
        if xmult then
            -- 直接乘全局 mult。mult 可能是普通数字，也可能是 Amulet 大数系统的
            -- OmegaNum 对象（带算术元方法的 table）；只有旧格式字符串需要先转换。
            if type(mult) == 'string' then
                mult = mod_mult(UNPRV.num(mult) * xmult)
            else
                mult = mod_mult(mult * xmult)
            end
            local xs = tostring(xmult)
            if type(xmult) == 'number' then
                xs = string.format('%.2f', xmult)
                xs = xs:gsub('0+$', ''):gsub('%.$', '')
            end
            return {
                message = 'X' .. xs,
                colour = G.C.XMULT,
            }
        end
    end
    -- 回合结束清理未使用的一次性效果
    if context.end_of_round then
        if G.GAME then
            G.GAME.unprv_russell = nil
            -- 罗素的信：回合结束给小丑解禁
            if G.GAME.unprv_russell_joker then
                local j = G.GAME.unprv_russell_joker
                G.GAME.unprv_russell_joker = nil
                if j then
                    if j.debuff then
                        j:set_debuff(false)
                    end
                    j:remove_sticker('unprv_letter')
                end
            end
        end
    end
end

-- 草稿：判定前随机抄同手其他牌的点数（保留自己的花色）
local evaluate_poker_hand_ref = evaluate_poker_hand
function evaluate_poker_hand(cards, ...)
    if G.play and G.play.cards then
        local marked
        for _, c in ipairs(G.play.cards) do
            if c.ability and c.ability.unprv_draft then
                marked = c
                break
            end
        end
        if marked then
            local others = {}
            for _, c in ipairs(G.play.cards) do
                if c ~= marked then
                    others[#others + 1] = c
                end
            end
            if #others > 0 then
                local donor = others[math.random(#others)]
                for _, base_card in pairs(G.P_CARDS) do
                    if base_card.value == donor.base.value and base_card.suit == marked.base.suit then
                        marked:set_base(base_card)
                        break
                    end
                end
            end
        end
    end
    return evaluate_poker_hand_ref(cards, ...)
end

-- 结算后：把被涂改的牌还原成原样（不污染牌组）
local evaluate_play_ref = G.FUNCS.evaluate_play
function G.FUNCS.evaluate_play(e)
    evaluate_play_ref(e)
    if G.play and G.play.cards then
        for _, c in ipairs(G.play.cards) do
            if c.ability and c.ability.unprv_draft then
                local orig = c.ability.unprv_draft_orig
                if orig then
                    for _, base_card in pairs(G.P_CARDS) do
                        if base_card.value == orig and base_card.suit == c.base.suit then
                            c:set_base(base_card)
                            break
                        end
                    end
                end
                c.ability.unprv_draft = nil
                c.ability.unprv_draft_orig = nil
                c:remove_sticker('unprv_draft')
            end
        end
    end
end

return {
    SMODS.Consumable({
        key = 'entropy',
        set = 'Tarot',
        config = { extra = {} },
        cost = 3,
        -- 卡面：unprv_tarots 帧 (0,0)（原版烫金纸面风；原 (4,5) 的像素小图不再使用）
        atlas = 'unprv_tarots',
        pos = { x = 0, y = 0 },
        can_use = function(self, card)
            return G.jokers and #G.jokers.highlighted >= 1
        end,
        use = function(self, card, area, copier)
            local target = G.jokers.highlighted and G.jokers.highlighted[1]
            if not target then
                return
            end
            -- 抽一个随机倍率（1/101 是 0.1，其余 1~100），把这张小丑的所有数值效果都乘上它
            local roll = (math.random(101) == 1) and 0.1 or math.random(1, 100)
            local hit = 0
            if target.ability then
                local key = UNPRV.balance_key and UNPRV.balance_key(target)
                local state = (key and UNPRV_BALANCE and UNPRV_BALANCE[key] and UNPRV_BALANCE[key].state) or nil
                hit = hit + unprv_entropy_roll_extra(target.ability.extra, roll, state)
                hit = hit + unprv_entropy_roll(target.ability, roll)
            end
            target:juice_up(0.5, 0.4)
            if hit > 0 then
                play_sound('card1', 1, 0.6)
                card_eval_status_text(target, 'extra', nil, nil, nil, {
                    message = localize{ type = 'variable', key = 'unprv_entropy_roll', vars = { UNPRV.fmt(roll) } },
                    colour = G.C.XMULT,
                })
            else
                card_eval_status_text(target, 'extra', nil, nil, nil, {
                    message = localize('unprv_entropy_none'),
                    colour = G.C.UI.TEXT_INACTIVE,
                })
            end
            G.jokers:unhighlight_all()
        end,
    }),
    SMODS.Consumable({
        key = 'fourcolor',
        set = 'Tarot',
        config = { extra = {} },
        cost = 3,
        -- 卡面：unprv_tarots 帧 (1,0) 四色地图
        atlas = 'unprv_tarots',
        pos = { x = 1, y = 0 },
        can_use = function(self, card)
            if not G.hand or #G.hand.cards == 0 then return false end
            local suits = {}
            for _, c in ipairs(G.hand.cards) do
                suits[c.base.suit] = true
                if suits.Hearts and suits.Spades and suits.Diamonds and suits.Clubs then
                    return true
                end
            end
            return false
        end,
        use = function(self, card, area, copier)
            local target = pseudorandom_element(G.hand.cards, 'unprv_fourcolor')
            if target then
                target:set_edition({ polychrome = true }, true)
                target:juice_up(0.3, 0.5)
                play_sound('card1', 0.9, 0.5)
            end
        end,
    }),
    SMODS.Consumable({
        key = 'monty',
        set = 'Tarot',
        config = { extra = {} },
        cost = 3,
        -- 卡面：unprv_tarots 帧 (2,0) 三扇门与山羊
        atlas = 'unprv_tarots',
        pos = { x = 2, y = 0 },
        can_use = function(self, card)
            return true
        end,
        use = function(self, card, area, copier)
            local function unprv_monty_draw()
                local c = SMODS.create_card({ set = 'Playing Card', area = G.hand })
                if c then
                    -- 新生成的牌不在 G.playing_cards 里，且牌堆上限不涨：统一走 deck_add_card 同步
                    UNPRV.deck_add_card(c, G.hand)
                    c:juice_up(0.3, 0.5)
                end
                return c
            end
            -- 50% 概率“换门”再得一张
            if unprv_monty_draw() and ((UNPRV.bertrand_active and UNPRV.bertrand_active()) or pseudorandom('unprv_monty') > 0.5) then
                unprv_monty_draw()
            end
        end,
    }),
    SMODS.Consumable({
        key = 'banach',
        set = 'Spectral',
        config = { extra = {} },
        cost = 4,
        atlas = 'unprv_jokers',
        pos = { x = 1, y = 3 },
        can_use = function(self, card)
            return G.hand and #G.hand.highlighted >= 1
        end,
        use = function(self, card, area, copier)
            local target = G.hand.highlighted[1]
            if not target then
                return
            end
            -- 巴拿赫-塔斯基：销毁 1 张手牌，加入 2 张完全复制
            -- SMODS.copy_card 封装：复制 + 唯一牌号 + 入册 + 牌堆上限 +1 + 进 G.hand
            local copies = {}
            local restore_align = UNPRV.suspend_area_align(G.hand)
            for _ = 1, 2 do
                local copy = UNPRV.copy_playing_card(target, G.hand)
                if copy then copies[#copies + 1] = copy end
            end
            restore_align()
            if SMODS.shatters(target) then
                target:shatter()
            else
                target:start_dissolve(nil, true)
            end
            for _, c in ipairs(copies) do
                c:juice_up(0.3, 0.5)
            end
            G.hand:unhighlight_all()
        end,
    }),
    SMODS.Consumable({
        key = 'russell',
        set = 'Spectral',
        config = { extra = { x_mult = 2 } },
        cost = 4,
        -- 占位：原版 Spectral Hex（小丑主题）帧
        atlas = 'unprv_jokers',
        pos = { x = 9, y = 2 },
        loc_vars = function(self, info_queue, card)
            local raw = (card and card.ability and card.ability.extra) or self.config.extra
            return { vars = { UNPRV.fmt(UNPRV.scaled_field('c_unprv_russell', raw, 'x_mult', 2)) } }
        end,
        can_use = function(self, card)
            return G.jokers and #G.jokers.highlighted >= 1
        end,
        use = function(self, card, area, copier)
            local target = G.jokers.highlighted[1]
            if not target then
                return
            end
            -- 罗素的信：指定小丑失效 1 回合（原版 debuff 逻辑），下一手牌 X2
            G.GAME.unprv_russell_joker = target
            if not target.debuff then
                target:set_debuff(true)
            end
            target:add_sticker('unprv_letter', true)
            G.GAME.unprv_russell = true
            target:juice_up(0.3, 0.5)
            card_eval_status_text(card, 'extra', nil, nil, nil, {
                message = localize('unprv_russell_pending'),
                colour = G.C.MULT,
            })
            G.jokers:unhighlight_all()
        end,
    }),
    SMODS.Consumable({
        key = 'draft',
        set = 'Tarot',
        config = { extra = {} },
        cost = 3,
        -- 卡面：unprv_tarots 帧 (3,0) 草稿与铅笔
        atlas = 'unprv_tarots',
        pos = { x = 3, y = 0 },
        can_use = function(self, card)
            return G.hand and #G.hand.highlighted >= 1
        end,
        use = function(self, card, area, copier)
            local target = G.hand.highlighted[1]
            if not target then
                return
            end
            -- 草稿标记：记下原点数，下一次被打出时随机抄同手其他牌的点数，结算后还原
            target.ability.unprv_draft = true
            target.ability.unprv_draft_orig = target.base.value
            target:add_sticker('unprv_draft', true)
            target:juice_up(0.3, 0.5)
            G.hand:unhighlight_all()
        end,
    }),
    SMODS.Consumable({
        key = 'counterexample',
        set = 'Spectral',
        config = { extra = {} },
        cost = 4,
        -- 卡面：unprv_tarots 帧 (0,1) 蓝金幻灵风：一排金菱里的一颗红色反例
        atlas = 'unprv_tarots',
        pos = { x = 0, y = 1 },
        -- 正常幻灵牌：直接进幻灵包卡池（非隐藏位）
        can_use = function(self, card)
            -- 至少要有位置放下新生成的小丑：非永恒小丑数 < 小丑上限
            local eternal = 0
            for _, j in ipairs(G.jokers.cards) do
                if SMODS.is_eternal(j) then
                    eternal = eternal + 1
                end
            end
            return eternal < G.jokers.config.card_limit
        end,
        use = function(self, card, area, copier)
            -- 反例：永久销毁你场上的所有（非永恒）小丑，生成一张随机「悖论」小丑
            local victims = {}
            for _, j in ipairs(G.jokers.cards) do
                if not SMODS.is_eternal(j) then
                    victims[#victims + 1] = j
                end
            end
            local first = nil
            G.E_MANAGER:add_event(Event({
                trigger = 'before',
                delay = 0.75,
                func = function()
                    for _, v in ipairs(victims) do
                        v:start_dissolve(nil, first)
                        first = true
                    end
                    return true
                end,
            }))
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    play_sound('timpani')
                    local new = create_card('Joker', G.jokers, nil, 'unprv_paradox', nil, nil, nil, 'c_unprv_counterexample')
                    if new then
                        new:add_to_deck()
                        G.jokers:emplace(new)
                        new:juice_up(0.3, 0.5)
                    end
                    return true
                end,
            }))
            delay(0.6)
        end,
    }),
}
