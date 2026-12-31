-- 悖论（PARADOX）稀有度：权重 0，商店与卡包都不会刷出，
-- 只能通过幻灵牌「反例」（c_unprv_counterexample）生成。
-- 反例会先销毁你场上全部非永恒小丑，所以每张悖论卡都必须单卡自成体系。
--
-- 7 张正式卡（2026-12-31 家豪定稿，卡名全部套真实数学反例/悖论）：
--   古德斯坦定理 · 威尔逊定理 · 魔群 · 魏尔斯特拉斯函数 · 维塔利集 · 伽利略悖论 · 贝特朗悖论
-- 美术：unprv_paradox 图集（7 列 × 2 行）：row0 底层＝深靛紫大理石＋奶油铭牌，row1 浮层＝手绘插画主体；
-- 列序 0 goodstein / 1 wilson / 2 monster / 3 weierstrass / 4 vitali / 5 galileo / 6 bertrand。

-- ---------- 通用工具（兼容 Amulet 大数） ----------
local function unprv_pdx_has_big()
    return type(to_big) == 'function' and Big ~= nil and type(Big.is) == 'function'
end

local function unprv_pdx_to_big(v)
    if Big.is(v) then
        return v
    end
    return to_big(v)
end

-- 显示用数值格式：小数裁掉多余的 0，大数转科学计数法
local function unprv_pdx_fmt(v)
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

-- 牌组里的数字牌（2~10，A 不算；沿用群论口径）
-- 性能：牌组可能有几百上千张（维塔利集复制），魔群每手结算都要问一次；
-- 按“牌组长度 + 首尾牌对象”做缓存，牌组一变（加牌/删牌/重排）才重扫 G.playing_cards。
local unprv_pdx_numcards_cache = { len = -1, first = nil, last = nil, n = 0 }
local function unprv_pdx_numcards()
    local cards = G.playing_cards or {}
    local len = #cards
    local first, last = cards[1], cards[len]
    local cache = unprv_pdx_numcards_cache
    if cache.len == len and cache.first == first and cache.last == last then
        return cache.n
    end
    local n = 0
    for _, c in ipairs(cards) do
        local id = c:get_id()
        if id and id >= 2 and id <= 10 then
            n = n + 1
        end
    end
    cache.len, cache.first, cache.last, cache.n = len, first, last, n
    return n
end

local function unprv_pdx_has_joker(key)
    for _, j in ipairs(G.jokers and G.jokers.cards or {}) do
        local k = j.config and j.config.center and j.config.center.key
        if k == key then
            return true
        end
    end
    return false
end

-- base^n：有 Amulet 大数时走 Big（不封顶）；没有大数时按 1e150 封顶兜底
local function unprv_pdx_base_pow(base, n)
    base = base or 2
    if n <= 0 or base <= 1 then
        return 1
    end
    if unprv_pdx_has_big() then
        return unprv_pdx_to_big(base):pow(n)
    end
    if n * math.log10(base) >= 150 then
        return 1e150
    end
    return base ^ n
end

-- m^m（古德斯坦）：有 Big 走 Big；没有大数时按 1e150 封顶兜底
local function unprv_pdx_pow_self(m)
    if unprv_pdx_has_big() then
        local bm = unprv_pdx_to_big(m)
        if not bm:gt(to_big(1)) then
            return bm
        end
        return bm:pow(bm)
    end
    local mm = UNPRV.num(m)
    if mm <= 1 then
        return mm
    end
    local lg = mm * math.log10(mm)
    if lg ~= lg then
        return mm
    end
    if lg >= 150 then
        return 1e150
    end
    return mm ^ mm
end

-- ---------- 贝特朗悖论：本局所有概率判定必成功 ----------
-- 做法分三层：
--  1) 在场时把 G.GAME.probabilities.normal 顶到 1000：原版所有 "< normal/N" 的判定必过
--     （幸运牌、血石、8 球、业务卡、停车位、太空小丑、幻灵牌版本判定……）；
--  2) 全局 pseudorandom 包装：只拦截会造成负面结果的种子（玻璃碎裂、格罗斯米歇尔/卡文迪许自毁、
--     无理数时代/约率被毁），一律返回 1（= 不触发）；
--  3) 本 mod 自己硬编码的概率判定（e 的触发率、伯努利二弟、冯诺依曼猜想/概率、蒙提霍尔换门）
--     在各自 calculate 里显式加 `UNPRV.bertrand_active()`。
function UNPRV.bertrand_active()
    if not (G and G.jokers and G.jokers.cards) then
        return false
    end
    for _, j in ipairs(G.jokers.cards) do
        local k = j.config and j.config.center and j.config.center.key
        if k == 'j_unprv_bertrand' then
            return true
        end
    end
    return false
end

local unprv_pdx_pr_ref = pseudorandom
-- 负面结果种子：贝特朗在场时永远判定为“不触发”
local unprv_pdx_harmful_seed = {
    glass = true,          -- 玻璃牌碎裂（原版 & SMODS）
    gros_michel = true,    -- 格罗斯米歇尔自毁
    cavendish = true,      -- 卡文迪许自毁
    unprv_sqrt2 = true,    -- √2 1/8 概率被扔进海里
    unprv_yuelv = true,    -- 约率 1/6 概率被祖冲之超越
}
function pseudorandom(seed, min, max)
    if min == nil and max == nil and type(seed) == 'string' and unprv_pdx_harmful_seed[seed] and UNPRV.bertrand_active() then
        return 1
    end
    return unprv_pdx_pr_ref(seed, min, max)
end

-- ---------- 维塔利集 · 可激活能力（每局 1 次） ----------
-- 原版小丑牌悬停只有“出售”按钮（Use 按钮只给消耗牌）。这里包一层
-- G.UIDEF.use_and_sell_buttons，给场上的维塔利集多挂一行“激活”按钮：
--   func = 'unprv_vitali_can_activate' 每帧决定按钮是否可按（未使用且不在出牌结算中 → 亮红可按）；
--   button = 'unprv_vitali_activate'   点击后执行：把当前整副牌各复制 1 张放进抽牌堆，每张照常 +gain 倍率。
local unprv_use_and_sell_ref = G.UIDEF.use_and_sell_buttons
function G.UIDEF.use_and_sell_buttons(card)
    local ret = unprv_use_and_sell_ref(card)
    if card and card.area == G.jokers and card.config and card.config.center
        and card.config.center.key == 'j_unprv_vitali' and ret and ret.nodes and ret.nodes[1] then
        table.insert(ret.nodes[1].nodes, {
            n = G.UIT.R, config = { align = "cl" }, nodes = {
                { n = G.UIT.C, config = { align = "cr" }, nodes = {
                    { n = G.UIT.C, config = {
                        ref_table = card, align = "cr", maxw = 1.25, padding = 0.1, r = 0.08,
                        minw = 1.25, minh = 0, hover = true, shadow = true,
                        colour = G.C.UI.BACKGROUND_INACTIVE, one_press = true,
                        button = 'unprv_vitali_activate', func = 'unprv_vitali_can_activate',
                    }, nodes = {
                        { n = G.UIT.B, config = { w = 0.1, h = 0.6 } },
                        { n = G.UIT.T, config = {
                            text = localize('unprv_vitali_activate'),
                            colour = G.C.UI.TEXT_LIGHT, scale = 0.5, shadow = true,
                        } },
                    } },
                } },
            },
        })
    end
    return ret
end

G.FUNCS.unprv_vitali_can_activate = function(e)
    local card = e.config.ref_table
    local extra = card and card.ability and card.ability.extra
    local ok = extra and extra.used == false
        and card.area == G.jokers and not card.debuff
        and G.STATE ~= (G.STATES and G.STATES.HAND_PLAYED)
        and not G.booster_pack
    if ok then
        e.config.colour = G.C.RED
        e.config.button = 'unprv_vitali_activate'
    else
        e.config.colour = G.C.UI.BACKGROUND_INACTIVE
        e.config.button = nil
    end
end

-- 激活后复制出的牌放到哪：false = 抽牌堆 G.deck（默认，牌多也不卡）；
-- true = 直接塞进手牌 G.hand（会突破手牌上限，牌多时非常卡，仅调试/想要“立刻到手里”时改 true）。
local UNPRV_VITALI_ACTIVE_TO_HAND = false

G.FUNCS.unprv_vitali_activate = function(e)
    local card = e.config.ref_table
    local extra = card and card.ability and card.ability.extra
    if not extra or extra.used ~= false or card.area ~= G.jokers then return end
    -- 先快照当前整副牌（G.playing_cards = 抽牌堆 + 手牌 + 弃牌堆 + 打出的牌）：
    -- 边复制边 add_to_deck 会让 G.playing_cards 变长，直接遍历会无限复制下去。
    local todo = {}
    for _, c in ipairs(G.playing_cards or {}) do
        todo[#todo + 1] = c
    end
    if #todo == 0 then return end
    extra.used = true
    e.config.button = nil
    e.config.colour = G.C.UI.BACKGROUND_INACTIVE
    card:juice_up(0.3, 0.4)

    -- 分批复制：每帧最多 8 张，避免一口气建几百个 Card 对象（每个都带 Sprite）把一帧卡死；
    -- 复制出的牌进抽牌堆 G.deck，不塞手牌（几百张牌的手牌是卡顿重灾区，抽牌堆不参与手牌排布/悬停计算）。
    local idx, added = 0, 0
    -- 牌越多每帧越少复制几张，把单帧新增的 Card 对象数压在 ~10 以内（帧时间不随牌组线性爆掉）
    local chunk = math.max(2, math.min(8, math.floor(400 / math.max(1, #todo))))
    G.E_MANAGER:add_event(Event({
        trigger = 'immediate',
        blocking = false,
        func = function()
            local n = 0
            local dest = UNPRV_VITALI_ACTIVE_TO_HAND and G.hand or G.deck
            -- 本帧这一批的 emplace 暂时不各自全量重排牌堆（否则每张 O(牌组张数)，整批 O(n²)），收尾统一 align 一次
            local restore = UNPRV.suspend_area_align(dest)
            while idx < #todo and n < chunk do
                idx = idx + 1
                local src = todo[idx]
                if src then
                    -- SMODS.copy_card 封装：复制 + 分配唯一牌号 + 入册 + 牌堆上限 +1 + emplace
                    local ok, copy = pcall(UNPRV.copy_playing_card, src, dest)
                    if ok and copy then
                        added = added + 1
                    end
                end
                n = n + 1
            end
            restore()
            if idx < #todo then
                return false
            end
            if added > 0 then
                -- 激活按钮在 calculate 之外执行：gain 走 UNPRV.eff 取当前档位系数
                local gain = UNPRV.eff(card, 'gain') or extra.gain
                extra.x_mult = extra.x_mult + added * gain
                card_eval_status_text(card, 'extra', nil, nil, nil, {
                    message = localize('k_duplicated_ex'),
                    colour = G.C.MULT,
                })
            end
            return true
        end,
    }))
end

return {
    items = {
        SMODS.Joker({
            key = 'goodstein',  -- 古德斯坦定理：每手结算时当前倍率 → 倍率^倍率
            config = { extra = {} },
            rarity = 'unprv_paradox',
            cost = 20,
            atlas = 'unprv_paradox',
            pos = { x = 0, y = 0 },
            soul_pos = { x = 0, y = 1 },
            blueprint_compat = true,
            eternal_compat = true,
            perishable_compat = true,
            order = 61,
            calculate = function(self, card, context)
                if context.joker_main then
                    local cur = G.GAME.current_round and G.GAME.current_round.current_hand
                    if not cur or cur.mult == nil then
                        return
                    end
                    local m = cur.mult
                    if unprv_pdx_has_big() then
                        local bm = unprv_pdx_to_big(m)
                        local bn = unprv_pdx_pow_self(m)
                        if not bn:gt(bm) then
                            return
                        end
                        return {
                            message = 'M^M',
                            mult = bn - bm,
                            colour = G.C.MULT,
                        }
                    end
                    local mm = UNPRV.num(m)
                    local new = unprv_pdx_pow_self(mm)
                    if new > mm then
                        return {
                            message = 'M^M',
                            mult = new - mm,
                            colour = G.C.MULT,
                        }
                    end
                end
            end,
        }),
        SMODS.Joker({
            key = 'wilson',  -- 威尔逊定理：每张计分牌 X(点数!)，A 按 1! 算（无效果）
            config = { extra = {} },
            rarity = 'unprv_paradox',
            cost = 20,
            atlas = 'unprv_paradox',
            pos = { x = 1, y = 0 },
            soul_pos = { x = 1, y = 1 },
            blueprint_compat = true,
            eternal_compat = true,
            perishable_compat = true,
            order = 62,
            calculate = function(self, card, context)
                if context.individual and context.cardarea == G.play then
                    local id = context.other_card and context.other_card:get_id()
                    -- A 的 get_id 是 14（或 1），按 1! = 1 处理，无效果
                    if id and id >= 2 and id <= 13 then
                        local f = 1
                        for i = 2, id do
                            f = f * i
                        end
                        if f > 1 then
                            return {
                                message = 'X' .. id .. '!',
                                xmult = f,
                                colour = G.C.MULT,
                            }
                        end
                    end
                end
            end,
        }),
        SMODS.Joker({
            key = 'monster',  -- 魔群：牌组每 per 张数字牌（2~10）叠 1 次 X base（默认每 1 张 X2）
            config = { extra = { base = 2, per = 1 } },
            rarity = 'unprv_paradox',
            cost = 20,
            atlas = 'unprv_paradox',
            pos = { x = 2, y = 0 },
            soul_pos = { x = 2, y = 1 },
            blueprint_compat = true,
            eternal_compat = true,
            perishable_compat = true,
            order = 63,
            loc_vars = function(self, info_queue, center)
                local e = center.ability.extra
                local n = UNPRV.stacks(unprv_pdx_numcards(), e.per or 1)
                return { vars = { n, unprv_pdx_fmt(unprv_pdx_base_pow(e.base or 2, n)), UNPRV.fmt(e.per or 1), UNPRV.fmt(e.base or 2) } }
            end,
            calculate = function(self, card, context)
                if context.joker_main then
                    local e = card.ability.extra
                    local n = UNPRV.stacks(unprv_pdx_numcards(), e.per or 1)
                    if n > 0 then
                        local x = unprv_pdx_base_pow(e.base or 2, n)
                        return {
                            message = localize{ type = 'variable', key = 'a_xmult', vars = { unprv_pdx_fmt(x) } },
                            xmult = x,
                            colour = G.C.MULT,
                        }
                    end
                end
            end,
        }),
        SMODS.Joker({
            key = 'weierstrass',  -- 魏尔斯特拉斯函数：计分 3 叠 3.14^张数，全手计分牌重触发 3 次
            config = {
                extra = { base = 3.14, base_e = 23.14, rep = 3, bonus = 31.4159 },
            },
            rarity = 'unprv_paradox',
            cost = 20,
            -- 悖论图集 col 3：row0 底层（深靛紫大理石）＋ row1 浮层（绯红分形闪电脊）
            atlas = 'unprv_paradox',
            pos = { x = 3, y = 0 },
            soul_pos = { x = 3, y = 1 },
            blueprint_compat = true,
            eternal_compat = true,
            perishable_compat = true,
            order = 64,
            loc_vars = function(self, info_queue, center)
                local e = center.ability.extra
                return { vars = { UNPRV.fmt(e.base), UNPRV.fmt(e.base_e), UNPRV.fmt(e.rep), UNPRV.fmt(e.bonus) } }
            end,
            calculate = function(self, card, context)
                local e = card.ability.extra
                -- 本手所有计分牌重触发 3 次
                if context.repetition and context.cardarea == G.play and context.other_card then
                    return {
                        repetitions = e.rep,
                        card = context.other_card,
                        message = localize('k_again_ex'),
                        colour = G.C.RED,
                    }
                end
                if context.joker_main then
                    local cnt, has3, hasA = 0, false, false
                    for _, c in ipairs(context.scoring_hand or {}) do
                        local id = c:get_id()
                        if id == 3 then
                            cnt = cnt + 1
                            has3 = true
                        end
                        if id == 14 or id == 1 then
                            hasA = true
                        end
                    end
                    local has_e = unprv_pdx_has_joker('j_unprv_euler')
                    local base = has_e and e.base_e or e.base
                    local x = cnt > 0 and (base ^ cnt) or 1
                    -- e + 3 + A 全中再乘 X31.4159
                    if has_e and has3 and hasA then
                        x = x * e.bonus
                    end
                    if x > 1 then
                        return {
                            message = localize{ type = 'variable', key = 'a_xmult', vars = { unprv_pdx_fmt(x) } },
                            xmult = x,
                            colour = G.C.MULT,
                        }
                    end
                end
            end,
        }),
        SMODS.Joker({
            key = 'vitali',  -- 维塔利集：打出牌复制进牌组；每进 1 张牌本卡永久 +0.25 X 倍率（内置全息影像）；可激活（每局 1 次）复制整副牌
            config = { extra = { x_mult = 1, gain = 0.25, used = false } },
            rarity = 'unprv_paradox',
            cost = 20,
            atlas = 'unprv_paradox',
            pos = { x = 4, y = 0 },
            soul_pos = { x = 4, y = 1 },
            blueprint_compat = true,
            eternal_compat = true,
            perishable_compat = true,
            order = 65,
            loc_vars = function(self, info_queue, center)
                local e = center.ability.extra
                return { vars = {
                    UNPRV.fmt(e.gain),
                    unprv_pdx_fmt(e.x_mult),
                    localize(e.used and 'unprv_vitali_spent' or 'unprv_vitali_ready'),
                } }
            end,
            calculate = function(self, card, context)
                local e = card.ability.extra
                if context.joker_main then
                    if e.x_mult > 1 then
                        return {
                            message = localize{ type = 'variable', key = 'a_xmult', vars = { unprv_pdx_fmt(e.x_mult) } },
                            xmult = e.x_mult,
                            colour = G.C.MULT,
                        }
                    end
                end
                -- 本手打出的每张牌各复制 1 张永久加入牌组（context.after：计分完成后、牌离场前）
                if context.after and not context.blueprint and not context.retrigger_joker then
                    local played = {}
                    for _, c in ipairs((G.play and G.play.cards) or {}) do
                        played[#played + 1] = c
                    end
                    local added = 0
                    local restore = UNPRV.suspend_area_align(G.deck)
                    for _, c in ipairs(played) do
                        local ok, copy = pcall(UNPRV.copy_playing_card, c, G.deck)
                        if ok and copy then
                            added = added + 1
                        end
                    end
                    restore()
                    if added > 0 then
                        e.x_mult = e.x_mult + added * e.gain
                        card:juice_up(0.3, 0.4)
                        card_eval_status_text(card, 'extra', nil, nil, nil, {
                            message = localize('k_duplicated_ex'),
                            colour = G.C.MULT,
                        })
                    end
                end
            end,
        }),
        SMODS.Joker({
            key = 'galileo',  -- 伽利略悖论：小丑槽 +100、手牌上限 +3；每次出牌手牌随机 1 张获得多彩
            config = { h_size = 3, extra = { slots = 100 } },
            rarity = 'unprv_paradox',
            cost = 20,
            atlas = 'unprv_paradox',
            pos = { x = 5, y = 0 },
            soul_pos = { x = 5, y = 1 },
            blueprint_compat = true,
            eternal_compat = true,
            perishable_compat = true,
            order = 66,
            loc_vars = function(self, info_queue, center)
                local e = center.ability.extra
                return { vars = { UNPRV.fmt(e.slots), (center.ability and center.ability.h_size) or 3 } }
            end,
            add_to_deck = function(self, card, from_debuff)
                if from_debuff then return end
                local n = UNPRV.eff(card, 'slots') or 100
                card.unprv_slots_added = n
                if G.jokers and G.jokers.config then
                    G.jokers.config.card_limit = G.jokers.config.card_limit + n
                end
            end,
            remove_from_deck = function(self, card, from_debuff)
                if from_debuff then return end
                local n = card.unprv_slots_added or UNPRV.eff(card, 'slots') or 100
                if G.jokers and G.jokers.config then
                    G.jokers.config.card_limit = math.max(0, G.jokers.config.card_limit - n)
                end
            end,
            calculate = function(self, card, context)
                -- 每次出牌（context.before）：手牌中随机 1 张还没多彩的牌获得多彩版本
                if context.before and not context.blueprint then
                    local pool = {}
                    for _, c in ipairs((G.hand and G.hand.cards) or {}) do
                        if not (c.edition and c.edition.polychrome) then
                            pool[#pool + 1] = c
                        end
                    end
                    if #pool > 0 then
                        local seed = 'unprv_galileo_' .. (G.GAME.round or 0) .. '_' .. (G.GAME.hands_played or 0)
                        local picked = pseudorandom_element(pool, seed)
                        if picked then
                            picked:set_edition({ polychrome = true }, true)
                            picked:juice_up(0.2, 0.3)
                            return {
                                message = localize('k_upgrade_ex'),
                                colour = G.C.EDITION,
                            }
                        end
                    end
                end
            end,
        }),
        SMODS.Joker({
            key = 'bertrand',  -- 贝特朗悖论：本局所有概率判定必成功
            config = { extra = { normal = 1000 } },
            rarity = 'unprv_paradox',
            cost = 20,
            atlas = 'unprv_paradox',
            pos = { x = 6, y = 0 },
            soul_pos = { x = 6, y = 1 },
            blueprint_compat = false,
            eternal_compat = true,
            perishable_compat = true,
            order = 67,
            add_to_deck = function(self, card, from_debuff)
                if from_debuff or not G.GAME or not G.GAME.probabilities then return end
                if not G.GAME.unprv_bertrand_saved then
                    G.GAME.unprv_bertrand_saved = G.GAME.probabilities.normal or 1
                end
                local n = UNPRV.eff(card, 'normal') or 1000
                card.unprv_normal_applied = n
                G.GAME.probabilities.normal = n
            end,
            remove_from_deck = function(self, card, from_debuff)
                if from_debuff then return end
                if G.GAME and G.GAME.probabilities and G.GAME.unprv_bertrand_saved then
                    G.GAME.probabilities.normal = G.GAME.unprv_bertrand_saved
                    G.GAME.unprv_bertrand_saved = nil
                end
            end,
        }),
    },
}
