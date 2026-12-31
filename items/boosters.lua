-- 数学小丑包：只出 mod 的小丑牌
-- 小包：3 选 1（p_unprv_mathpack）· 大包：5 选 2（p_unprv_mega_mathpack）

local MATH_POOL = {
    'j_unprv_hailstone', 'j_unprv_goldbach', 'j_unprv_catalan',
    'j_unprv_zuratio', 'j_unprv_euler_identity', 'j_unprv_margin',
    'j_unprv_wiles', 'j_unprv_galois', 'j_unprv_zhang',
    'j_unprv_perelman', 'j_unprv_calabiyau', 'j_unprv_shannon',
    'j_unprv_binary', 'j_unprv_heatdeath', 'j_unprv_maxwell',
    'j_unprv_notice', 'j_unprv_wlog', 'j_unprv_symmetry',
    'j_unprv_oneten', 'j_unprv_nines', 'j_unprv_montecarlo',
    'j_unprv_seventythree', 'j_unprv_oddeven',
    'j_unprv_zero', 'j_unprv_wheat', 'j_unprv_kaprekar',
    'j_unprv_phi', 'j_unprv_seven77', 'j_unprv_point24',
    'j_unprv_g2inbox', 'j_unprv_chen', 'j_unprv_gauss',
    'j_unprv_pythagoras', 'j_unprv_riemann', 'j_unprv_poincare',
    'j_unprv_godel', 'j_unprv_hilbert', 'j_unprv_fields',
    'j_unprv_ramanujan', 'j_unprv_pareto', 'j_unprv_centrallimit',
    'j_unprv_twoseven', 'j_unprv_sqrt2', 'j_unprv_irrational',
    'j_unprv_group_theory', 'j_unprv_newton', 'j_unprv_leibniz',
    'j_unprv_bernoulli',
    'j_unprv_q84',
    'j_unprv_green_tao',
}

local function unprv_pick_math_joker()
    -- 跳过被商店门槛 ban 的卡，
    -- 否则 create_card 的 forced_key 走随机池分支会因 _type=nil 崩溃；
    -- 同时跳过传奇（rarity == 4）：传奇只从原版「灵魂」等渠道出，不进数学小丑包。
    local pool = {}
    for _, key in ipairs(MATH_POOL) do
        local center = G.P_CENTERS and G.P_CENTERS[key]
        if center and center.rarity ~= 4
            and not (G.GAME and G.GAME.banned_keys and G.GAME.banned_keys[key]) then
            pool[#pool + 1] = key
        end
    end
    if #pool == 0 then
        -- 兜底：哪怕卡池被 ban 空/全传奇，也绝不回退到传奇
        for _, key in ipairs(MATH_POOL) do
            local center = G.P_CENTERS and G.P_CENTERS[key]
            if center and center.rarity ~= 4 then
                pool[#pool + 1] = key
                break
            end
        end
    end
    if #pool == 0 then
        pool = { MATH_POOL[1] }
    end
    return pool[math.random(#pool)]
end

-- 数学包收藏家：累计打开 5 个数学小丑包
local function unprv_mathpack_opened()
    if G.GAME then
        G.GAME.unprv_mathpack_opened = (G.GAME.unprv_mathpack_opened or 0) + 1
        if G.GAME.unprv_mathpack_opened >= 5 then
            UNPRV.unlock('ach_unprv_mathpack')
        end
    end
end

return {
    items = {
        SMODS.Booster({
            key = 'mathpack',
            config = { extra = 3, choose = 1 },
            weight = 1,
            cost = 4,
            -- 卡面：unprv_boosters 帧 (0,0) 翡翠绿「Unproven」包
            atlas = 'unprv_boosters',
            pos = { x = 0, y = 0 },
            create_card = function(self, card, i)
                if i == 1 then
                    unprv_mathpack_opened()
                end
                return { key = unprv_pick_math_joker(), area = G.pack_cards, skip_materialize = true }
            end,
        }),
        SMODS.Booster({
            key = 'mega_mathpack',
            config = { extra = 5, choose = 2 },
            weight = 1,
            cost = 8,
            -- 卡面：unprv_boosters 帧 (1,0) 紫色「Unproven Plus」包
            atlas = 'unprv_boosters',
            pos = { x = 1, y = 0 },
            create_card = function(self, card, i)
                if i == 1 then
                    unprv_mathpack_opened()
                end
                return { key = unprv_pick_math_joker(), area = G.pack_cards, skip_materialize = true }
            end,
        }),
    },
}
