-- ============================================================================
-- 单卡数值配置（2026-12-31 家豪定）
--   五档：1 收敛 / 2 稳健 / 3 默认 / 4 狂放 / 5 失控（第 3 档 = 默认值，不写）
--   每张卡自己一张表：字段名 = card.ability.extra 里的字段，数值 = 乘在默认值上的系数。
--   · 加法/倍率字段（mult / chips / x_mult / gain / dollars …）：削弱档 <1、加强档 >1
--   · 计数目标字段（per / count / threshold / every / need / limit / min_cards …）：
--     数值越大越弱，所以削弱档写 >1、加强档写 <1（表里已按这个口径写）
--   · state = { 字段 = true }：运行期状态字段（熵增不碰、档位也不缩放）
--   系数是在 calculate / loc_vars 期间通过 extra 代理即时套用的：
--   读字段时乘系数、写字段时除回去，所以存进 extra 的永远是“默认基准值”，
--   熵增改的也是同一份基准值，两者互不覆盖。
-- ============================================================================
UNPRV_TIER_NAMES = { '收敛', '稳健', '默认', '狂放', '失控' }

UNPRV_BALANCE = {
    -- ---------- 对手戏 ----------
    j_unprv_newton = {
        [1] = { gain = 0.65 }, [2] = { gain = 0.85 },
        [4] = { gain = 1.25 }, [5] = { gain = 1.6 },
    },
    j_unprv_leibniz = {
        [1] = { gain = 0.65 }, [2] = { gain = 0.85 },
        [4] = { gain = 1.2 }, [5] = { gain = 1.5 },
    },
    j_unprv_bernoulli = {
        [1] = { jacob_mult = 0.6, daniel_x = 0.85, johann_chips = 0.6 },
        [2] = { jacob_mult = 0.8, daniel_x = 0.93, johann_chips = 0.8 },
        [4] = { jacob_mult = 1.25, daniel_x = 1.08, johann_chips = 1.25 },
        [5] = { jacob_mult = 1.6, daniel_x = 1.2, johann_chips = 1.6 },
    },
    -- ---------- 补遗 ----------
    j_unprv_g2inbox = {
        [1] = { chips_per_chicken = 0.6, rabbit_floor = 0.75 },
        [2] = { chips_per_chicken = 0.8, rabbit_floor = 0.9 },
        [4] = { chips_per_chicken = 1.25, rabbit_floor = 1.15 },
        [5] = { chips_per_chicken = 1.6, rabbit_floor = 1.35 },
    },
    j_unprv_chen = {
        [1] = { combo_mult = 0.8, proving_mult = 0.5, goldbach_combo_mult = 0.8 },
        [2] = { combo_mult = 0.9, proving_mult = 0.75, goldbach_combo_mult = 0.9 },
        [4] = { combo_mult = 1.12, proving_mult = 1.5, goldbach_combo_mult = 1.1 },
        [5] = { combo_mult = 1.25, proving_mult = 2.0, goldbach_combo_mult = 1.25 },
    },
    j_unprv_gauss = {
        [1] = { chips = 0.6, x_mult = 0.9 }, [2] = { chips = 0.8, x_mult = 0.95 },
        [4] = { chips = 1.25, x_mult = 1.08 }, [5] = { chips = 1.6, x_mult = 1.18 },
    },
    -- ---------- Attention ----------
    j_unprv_attention = {
        [1] = { mult_base = 0.5 }, [2] = { mult_base = 0.75 },
        [4] = { mult_base = 1.5 }, [5] = { mult_base = 2.0 },
    },
    -- ---------- 传承链 ----------
    j_unprv_twoseven = {
        [1] = { x_mult = 0.85, death_chance = 1.5 }, [2] = { x_mult = 0.93, death_chance = 1.2 },
        [4] = { x_mult = 1.1, death_chance = 0.8 }, [5] = { x_mult = 1.22, death_chance = 0.5 },
    },
    j_unprv_sqrt2 = {
        [1] = { x_mult = 0.85, death_chance = 1.5 }, [2] = { x_mult = 0.93, death_chance = 1.2 },
        [4] = { x_mult = 1.1, death_chance = 0.8 }, [5] = { x_mult = 1.22, death_chance = 0.5 },
    },
    j_unprv_irrational = {
        [1] = { base = 0.975 }, [2] = { base = 0.99 },
        [4] = { base = 1.015 }, [5] = { base = 1.03 },
    },
    j_unprv_group_theory = {
        [1] = { per = 1.5, base = 0.975 }, [2] = { per = 1.25, base = 0.99 },
        [4] = { per = 0.8, base = 1.015 }, [5] = { per = 0.65, base = 1.03 },
    },
    -- ---------- 猜想 ----------
    j_unprv_hailstone = {
        [1] = { step_mult = 0.7, x_mult_egg = 0.85 }, [2] = { step_mult = 0.85, x_mult_egg = 0.93 },
        [4] = { step_mult = 1.2, x_mult_egg = 1.1 }, [5] = { step_mult = 1.45, x_mult_egg = 1.22 },
    },
    j_unprv_goldbach = {
        [1] = { x_mult = 0.85, x_mult_chen = 0.85 }, [2] = { x_mult = 0.93, x_mult_chen = 0.93 },
        [4] = { x_mult = 1.1, x_mult_chen = 1.1 }, [5] = { x_mult = 1.22, x_mult_chen = 1.22 },
    },
    j_unprv_catalan = {
        [1] = { x_mult = 0.8 }, [2] = { x_mult = 0.9 },
        [4] = { x_mult = 1.15 }, [5] = { x_mult = 1.3 },
    },
    -- ---------- 熵 ----------
    j_unprv_shannon = {
        [1] = { per_rank = 1.5 }, [2] = { per_rank = 1.25 },
        [4] = { per_rank = 0.8 }, [5] = { per_rank = 0.65 },
    },
    j_unprv_binary = {
        [1] = { shift = 0.85, odd_mult = 0.6 }, [2] = { shift = 0.93, odd_mult = 0.8 },
        [4] = { shift = 1.1, odd_mult = 1.3 }, [5] = { shift = 1.22, odd_mult = 1.6 },
    },
    j_unprv_heatdeath = {
        [1] = { min_mult = 0.6, max_mult = 0.6, decay = 1.3 },
        [2] = { min_mult = 0.8, max_mult = 0.8, decay = 1.15 },
        [4] = { min_mult = 1.25, max_mult = 1.25, decay = 0.85 },
        [5] = { min_mult = 1.6, max_mult = 1.6, decay = 0.7 },
        state = { round_hands = true, current = true },
    },
    j_unprv_maxwell = {
        [1] = { count = 1.4, x_mult = 0.85 }, [2] = { count = 1.2, x_mult = 0.93 },
        [4] = { count = 0.8, x_mult = 1.1 }, [5] = { count = 0.6, x_mult = 1.22 },
    },
    -- ---------- 大事件 ----------
    j_unprv_zuratio = {
        [1] = { x_mult = 0.85, welcome_x_mult = 0.85 }, [2] = { x_mult = 0.93, welcome_x_mult = 0.93 },
        [4] = { x_mult = 1.1, welcome_x_mult = 1.1 }, [5] = { x_mult = 1.22, welcome_x_mult = 1.22 },
    },
    j_unprv_euler_identity = {
        [1] = { pi_mult = 0.85, epi_mult = 0.85, ulti_mult = 0.85 },
        [2] = { pi_mult = 0.93, epi_mult = 0.93, ulti_mult = 0.93 },
        [4] = { pi_mult = 1.1, epi_mult = 1.1, ulti_mult = 1.1 },
        [5] = { pi_mult = 1.22, epi_mult = 1.22, ulti_mult = 1.22 },
    },
    j_unprv_margin = {
        [1] = { per = 0.75, exp = 0.9, rate = 0.85 }, [2] = { per = 0.88, exp = 0.95, rate = 0.93 },
        [4] = { per = 1.25, exp = 1.06, rate = 1.1 }, [5] = { per = 1.5, exp = 1.12, rate = 1.2 },
    },
    j_unprv_wiles = {
        [1] = { x_mult = 0.85 }, [2] = { x_mult = 0.93 },
        [4] = { x_mult = 1.1 }, [5] = { x_mult = 1.22 },
    },
    j_unprv_galois = {
        [1] = { x_mult = 0.8 }, [2] = { x_mult = 0.9 },
        [4] = { x_mult = 1.15 }, [5] = { x_mult = 1.3 },
    },
    j_unprv_zhang = {
        [1] = { dormant_rounds = 1.4, joker_count = 0.6, consumable_count = 0.6 },
        [2] = { dormant_rounds = 1.2, joker_count = 0.8, consumable_count = 0.8 },
        [4] = { dormant_rounds = 0.8, joker_count = 1.25, consumable_count = 1.25 },
        [5] = { dormant_rounds = 0.6, joker_count = 1.6, consumable_count = 1.6 },
        state = { rounds = true, counted_round = true, triggered = true },
    },
    j_unprv_perelman = {
        [1] = { mult_per_dollar = 0.6, threshold = 1.4, x_mult = 0.8 },
        [2] = { mult_per_dollar = 0.8, threshold = 1.2, x_mult = 0.9 },
        [4] = { mult_per_dollar = 1.25, threshold = 0.8, x_mult = 1.15 },
        [5] = { mult_per_dollar = 1.6, threshold = 0.6, x_mult = 1.35 },
        state = { refused = true, counted_round = true },
    },
    j_unprv_calabiyau = {
        [1] = { chips = 0.5, mult = 0.5, x_mult = 0.85, dollars = 0.5 },
        [2] = { chips = 0.75, mult = 0.75, x_mult = 0.93, dollars = 0.75 },
        [4] = { chips = 1.25, mult = 1.25, x_mult = 1.1, dollars = 1.25 },
        [5] = { chips = 1.6, mult = 1.6, x_mult = 1.22, dollars = 1.6 },
        state = { counted_round = true },
    },
    -- ---------- Kun ----------
    j_unprv_kun = {
        [1] = { x_mult = 0.92 }, [2] = { x_mult = 0.96 },
        [4] = { x_mult = 1.05 }, [5] = { x_mult = 1.09 },
        state = { stacks = true },
    },
    -- ---------- 洛芙莱斯 ----------
    j_unprv_lovelace = {
        [1] = { mult = 0.65, base = 0.995 }, [2] = { mult = 0.85, base = 0.998 },
        [4] = { mult = 1.2, base = 1.002 }, [5] = { mult = 1.5, base = 1.004 },
    },
    -- ---------- 数学家 ----------
    j_unprv_pythagoras = {
        [1] = { exp = 0.8 }, [2] = { exp = 0.9 },
        [4] = { exp = 1.1 }, [5] = { exp = 1.2 },
    },
    j_unprv_riemann = {
        [1] = { mult_per_card = 0.65 }, [2] = { mult_per_card = 0.85 },
        [4] = { mult_per_card = 1.2 }, [5] = { mult_per_card = 1.45 },
    },
    j_unprv_poincare = {
        [1] = { mult = 0.6, x_mult = 0.85, count = 1.4 }, [2] = { mult = 0.8, x_mult = 0.93, count = 1.2 },
        [4] = { mult = 1.25, x_mult = 1.1, count = 0.8 }, [5] = { mult = 1.6, x_mult = 1.22, count = 0.6 },
    },
    j_unprv_godel = {
        [1] = { per_hand = 0.65, threshold = 1.4, x_mult = 0.85 }, [2] = { per_hand = 0.85, threshold = 1.2, x_mult = 0.93 },
        [4] = { per_hand = 1.2, threshold = 0.8, x_mult = 1.1 }, [5] = { per_hand = 1.45, threshold = 0.6, x_mult = 1.22 },
        state = { counted_round = true, milestone = true },
    },
    j_unprv_fields = {
        [1] = { mult = 0.6, chips = 0.6, dollars_per_math = 0.5 },
        [2] = { mult = 0.8, chips = 0.8, dollars_per_math = 0.75 },
        [4] = { mult = 1.25, chips = 1.25, dollars_per_math = 1.5 },
        [5] = { mult = 1.6, chips = 1.6, dollars_per_math = 2.0 },
    },
    -- ---------- 梗 ----------
    j_unprv_euler = {
        [1] = { e = 0.98, chips_chance = 0.88 }, [2] = { e = 0.99, chips_chance = 0.94 },
        [4] = { e = 1.012, chips_chance = 1.06 }, [5] = { e = 1.025, chips_chance = 1.12 },
    },
    j_unprv_seventythree = {
        [1] = { x_mult = 0.8 }, [2] = { x_mult = 0.9 },
        [4] = { x_mult = 1.15 }, [5] = { x_mult = 1.3 },
    },
    j_unprv_nines = {
        [1] = { chips = 0.5 }, [2] = { chips = 0.75 },
        [4] = { chips = 1.3 }, [5] = { chips = 1.7 },
    },
    j_unprv_oneten = {
        [1] = { per_ace = 0.6, need = 1.5 }, [2] = { per_ace = 0.8, need = 1.25 },
        [4] = { per_ace = 1.25, need = 0.8 }, [5] = { per_ace = 1.6, need = 0.6 },
    },
    j_unprv_symmetry = {
        [1] = { x_mult = 0.85, need = 1.4 }, [2] = { x_mult = 0.93, need = 1.2 },
        [4] = { x_mult = 1.1, need = 0.8 }, [5] = { x_mult = 1.22, need = 0.6 },
    },
    j_unprv_oddeven = {
        [1] = { sell_increase = 0.5, need_odds = 1.5 }, [2] = { sell_increase = 0.75, need_odds = 1.2 },
        [4] = { sell_increase = 1.25, need_odds = 0.8 }, [5] = { sell_increase = 1.6, need_odds = 0.6 },
    },
    j_unprv_montecarlo = {
        [1] = { samples = 0.7, min_mult = 0.8, max_mult = 0.7 },
        [2] = { samples = 0.85, min_mult = 0.9, max_mult = 0.85 },
        [4] = { samples = 1.2, min_mult = 1.15, max_mult = 1.15 },
        [5] = { samples = 1.5, min_mult = 1.3, max_mult = 1.3 },
    },
    j_unprv_pareto = {
        [1] = { x_mult = 0.8 }, [2] = { x_mult = 0.9 },
        [4] = { x_mult = 1.15 }, [5] = { x_mult = 1.3 },
    },
    j_unprv_centrallimit = {
        [1] = { mult = 0.6 }, [2] = { mult = 0.8 },
        [4] = { mult = 1.25 }, [5] = { mult = 1.6 },
    },
    j_unprv_notice = {
        [1] = { x_mult = 0.85 }, [2] = { x_mult = 0.93 },
        [4] = { x_mult = 1.1 }, [5] = { x_mult = 1.22 },
    },
    j_unprv_q84 = {
        [1] = { x_mult = 0.8 }, [2] = { x_mult = 0.9 },
        [4] = { x_mult = 1.15 }, [5] = { x_mult = 1.3 },
    },
    -- ---------- 名数 ----------
    j_unprv_seven77 = {
        [1] = { x_mult = 0.85, money = 0.5, need = 1.4 }, [2] = { x_mult = 0.93, money = 0.75, need = 1.2 },
        [4] = { x_mult = 1.1, money = 1.25, need = 0.8 }, [5] = { x_mult = 1.22, money = 1.6, need = 0.6 },
    },
    j_unprv_phi = {
        [1] = { x_mult = 0.85 }, [2] = { x_mult = 0.93 },
        [4] = { x_mult = 1.1 }, [5] = { x_mult = 1.22 },
    },
    j_unprv_point24 = {
        [1] = { x_mult = 0.8, min_cards = 1.3 }, [2] = { x_mult = 0.9, min_cards = 1.15 },
        [4] = { x_mult = 1.15, min_cards = 0.85 }, [5] = { x_mult = 1.3, min_cards = 0.7 },
    },
    j_unprv_ramanujan = {
        [1] = { x_mult = 0.8 }, [2] = { x_mult = 0.9 },
        [4] = { x_mult = 1.15 }, [5] = { x_mult = 1.3 },
    },
    j_unprv_wheat = {
        [1] = { double = 0.85, limit = 1.3, money = 0.6 }, [2] = { double = 0.93, limit = 1.15, money = 0.8 },
        [4] = { double = 1.08, limit = 0.85, money = 1.25 }, [5] = { double = 1.15, limit = 0.7, money = 1.6 },
    },
    j_unprv_kaprekar = {
        [1] = { divide = 1.35, egg_mult = 0.85, count = 1.4 }, [2] = { divide = 1.15, egg_mult = 0.93, count = 1.2 },
        [4] = { divide = 0.85, egg_mult = 1.1, count = 0.8 }, [5] = { divide = 0.7, egg_mult = 1.22, count = 0.6 },
    },
    -- ---------- 悖论 ----------
    j_unprv_monster = {
        [1] = { base = 0.975, per = 1.5 }, [2] = { base = 0.99, per = 1.25 },
        [4] = { base = 1.015, per = 0.8 }, [5] = { base = 1.03, per = 0.65 },
    },
    j_unprv_weierstrass = {
        [1] = { base = 0.93, base_e = 0.93, bonus = 0.85 }, [2] = { base = 0.96, base_e = 0.96, bonus = 0.93 },
        [4] = { base = 1.05, base_e = 1.05, bonus = 1.12 }, [5] = { base = 1.1, base_e = 1.1, bonus = 1.25 },
    },
    j_unprv_vitali = {
        [1] = { gain = 0.65 }, [2] = { gain = 0.85 },
        [4] = { gain = 1.2 }, [5] = { gain = 1.5 },
    },
    j_unprv_galileo = {
        [1] = { slots = 0.6 }, [2] = { slots = 0.8 },
        [4] = { slots = 1.3 }, [5] = { slots = 1.6 },
    },
    j_unprv_bertrand = {
        [1] = { normal = 0.5 }, [2] = { normal = 0.75 },
        [4] = { normal = 1.5 }, [5] = { normal = 2.0 },
    },
    -- ---------- 质数 ----------
    j_unprv_green_tao = {
        [1] = { x_mult = 0.85 }, [2] = { x_mult = 0.93 },
        [4] = { x_mult = 1.1 }, [5] = { x_mult = 1.22 },
    },
    -- ---------- 变量 / 未证 ----------
    j_unprv_variable = {
        [1] = { chance = 0.5 }, [2] = { chance = 0.75 },
        [4] = { chance = 1.5 }, [5] = { chance = 2.5 },
    },
    -- ---------- 零 ----------
    j_unprv_zero = {
        [1] = { chips_per_zero = 0.6 }, [2] = { chips_per_zero = 0.8 },
        [4] = { chips_per_zero = 1.25 }, [5] = { chips_per_zero = 1.6 },
        state = { count = true },
    },
    -- ---------- 优惠券 / 消耗牌 ----------
    v_unprv_disquisitiones = {
        [1] = { mult = 0.75, every = 1.35 }, [2] = { mult = 0.9, every = 1.15 },
        [4] = { mult = 1.15, every = 0.85 }, [5] = { mult = 1.3, every = 0.7 },
    },
    c_unprv_russell = {
        [1] = { x_mult = 0.85 }, [2] = { x_mult = 0.93 },
        [4] = { x_mult = 1.1 }, [5] = { x_mult = 1.22 },
    },
}

-- ---------- 查询与缩放工具 ----------

-- 当前档位（1..5，缺省 3）
function UNPRV.tier_of(key)
    local t = UNPRV_CFG and UNPRV_CFG.card_tier and UNPRV_CFG.card_tier[key]
    local i = math.floor(tonumber(t) or 3)
    if i < 1 then i = 1 elseif i > 5 then i = 5 end
    return i
end

-- 一张卡查哪张数值表：EDVAC 复制的是别的程序，按被复制程序的表来；
-- 假卡（generate_ui 里 create_fake_card 出来的）没有 config.center，用 fake_card 字段拿 key
function UNPRV.balance_key(card)
    local center = card and card.config and card.config.center
    local key = center and center.key or (card and card.fake_card)
    if key == 'j_unprv_edvac' then
        local p = card.ability and card.ability.extra and card.ability.extra.program
        if p then return p end
    end
    return key
end

function UNPRV.coef_for(card)
    local key = UNPRV.balance_key(card)
    local def = key and UNPRV_BALANCE[key]
    if not def then return nil end
    local idx = UNPRV.tier_of(key)
    if idx == 3 then return nil end
    return def[idx]
end

-- 数值乘法 / 除法（兼容 Amulet 的 Big 大数对象）
function UNPRV.bal_mul(v, c)
    if type(v) == 'number' and type(c) == 'number' then return v * c end
    if type(to_big) == 'function' and Big ~= nil and type(Big.is) == 'function' and Big.is(v) then
        local ok, r = pcall(function() return v * to_big(c) end)
        if ok then return r end
    end
    return v
end

function UNPRV.bal_div(v, c)
    if type(v) == 'number' and type(c) == 'number' then
        if c ~= 0 then return v / c end
        return v
    end
    if type(to_big) == 'function' and Big ~= nil and type(Big.is) == 'function' and Big.is(v) then
        local ok, r = pcall(function() return v * to_big(1 / c) end)
        if ok then return r end
    end
    return v
end

-- ability.extra 的“按档位缩放”视图：读乘系数、写除回去
local function unprv_make_scaled_extra(raw, coef)
    return setmetatable({}, {
        __index = function(_, k)
            local v = raw[k]
            local c = coef[k]
            if c and c ~= 1 then
                if type(v) == 'number' then
                    return v * c
                end
                return UNPRV.bal_mul(v, c)
            end
            return v
        end,
        __newindex = function(_, k, v)
            local c = coef[k]
            if c and c ~= 1 and type(v) == 'number' then
                raw[k] = v / c
            else
                raw[k] = v
            end
        end,
    })
end

-- 在按档位缩放的 extra 视图下执行 fn（默认档 / 无表直接原样执行，不建代理）
local function unprv_pack(...)
    return { n = select('#', ...), ... }
end
function UNPRV.with_balance(card, fn)
    local ab = card and card.ability
    local raw = ab and ab.extra
    local coef = UNPRV.coef_for(card)
    if type(raw) ~= 'table' or not coef or next(coef) == nil then
        return fn()
    end
    ab.extra = unprv_make_scaled_extra(raw, coef)
    local res = unprv_pack(pcall(fn))
    ab.extra = raw
    if not res[1] then
        error(res[2], 0)
    end
    return unpack(res, 2, res.n)
end

-- 不经 card、按 key 取缩放后的表 / 值（优惠券用）
function UNPRV.scaled_extra(key, raw)
    if type(raw) ~= 'table' then return raw end
    local def = UNPRV_BALANCE[key]
    if not def then return raw end
    local idx = UNPRV.tier_of(key)
    if idx == 3 then return raw end
    local coef = def[idx]
    if not coef or next(coef) == nil then return raw end
    return unprv_make_scaled_extra(raw, coef)
end

function UNPRV.scaled_field(key, raw, field, fallback)
    local e = UNPRV.scaled_extra(key, raw)
    local v = e and e[field]
    if v == nil then return fallback end
    return v
end

-- 单字段读取：给 calculate 之外（add_to_deck / 点击处理 / 激活按钮）用
function UNPRV.eff(card, field)
    local ex = card and card.ability and card.ability.extra
    if type(ex) ~= 'table' then return nil end
    local v = ex[field]
    local coef = UNPRV.coef_for(card)
    local c = coef and coef[field]
    if c and c ~= 1 then return UNPRV.bal_mul(v, c) end
    return v
end

-- 计数辅助：每 per 张叠一次（per 被熵增乘成小数时照样成立，如 5 × 0.1 = 0.5 → 每 0.5 张一次）
function UNPRV.stacks(count, per)
    if not per or per <= 0 then return 0 end
    return math.floor((count or 0) / per + 1e-9)
end

-- 计数目标是否命中：目标为整数时保持“恰好 N 张”的原判定；
-- 被熵增乘成非整数时按“达到 ≥N 张”处理（例如 3 × 0.1 = 0.3 → 至少 1 张）
function UNPRV.count_hit(n, target)
    if type(target) ~= 'number' then return false end
    local r = math.floor(target + 0.5)
    if math.abs(target - r) < 1e-6 then
        return n == r
    end
    return n >= math.ceil(target - 1e-9)
end

-- 数值显示格式化：小数裁掉多余的 0，大数转科学计数法
function UNPRV.fmt(v)
    if type(v) == 'number' then
        if v ~= v or v == math.huge or v == -math.huge then return tostring(v) end
        if math.abs(v) >= 1e6 then return string.format('%.2e', v) end
        local s = string.format('%.3f', v)
        s = s:gsub('0+$', ''):gsub('%.$', '')
        return s
    end
    local ok, s = pcall(tostring, v)
    return ok and s or '?'
end
