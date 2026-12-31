-- 质数系列（v1.4）：质数牌组 + 格林-陶定理
-- PRIME_SET 供质数牌组 / 格林-陶定理 / 其它质数牌效果共用。

local PRIME_SET = { [2] = true, [3] = true, [5] = true, [7] = true, [11] = true, [13] = true }
UNPRV.prime_set = PRIME_SET  -- 供优惠券计分效果（UNPRV.calculate）查询

-- 质数牌组（2026-12-31 重做）：
-- 1) 牌背用自建图集 unprv_prime_back（assets/1x|2x/prime_back.png，71x95），
--    不再借用 centers 图集坐标（旧版 {0,4} 其实是挑战牌组 b_challenge 的背图）。
-- 2) 起始牌堆走 SMODS 内置的 initial_deck 白名单（lovely/playing_card.toml 对
--    Game:start_run 的补丁直接过滤 card_protos），由原版 card_from_control 建牌，
--    所以每张都是干净的 c_base 标准牌，不会带随机增强/版本（旧版 create_card 的坑）。
--    ranks/suits 用的是 SMODS 点数/花色键：J = 'Jack'、K = 'King'。
-- 3) 开局送的哥德巴赫猜想在 apply 里排队列事件，等新一局的 G.jokers 建好后再发。
-- 4) 牌组第二页（2026-12-31）：不能只写 SMODS.Back 的 order——
--    SMODS.insert_pool 会把 order 强制改成「池里上一张.order + 1」，而且 injectItems 排序时
--    已解锁牌组会减 100 提前（原版 15 个牌组大多还锁着），质数牌组会被顶到红色牌组后面第 1 位。
--    这里在 injectItems 之后直接把 order 设成一个无论解没解锁都排在原版 15 个牌组之后的值并重排，
--    这样牌组选择第 1 页只放原版 10 个牌组，质数牌组落到第 2 页末尾。
UNPRV.PRIME_BACK_KEY = 'b_unprv_prime'
UNPRV.PRIME_BACK_ORDER = 200

function UNPRV.fix_prime_back_order()
    if not (G.P_CENTERS and G.P_CENTER_POOLS and G.P_CENTER_POOLS.Back) then return end
    local back = G.P_CENTERS[UNPRV.PRIME_BACK_KEY]
    if not back then return end
    back.order = UNPRV.PRIME_BACK_ORDER
    table.sort(G.P_CENTER_POOLS.Back, function(a, b)
        return (a.order - (a.unlocked and 100 or 0)) < (b.order - (b.unlocked and 100 or 0))
    end)
end

local unprv_primes_inject_ref = SMODS.injectItems
function SMODS.injectItems(...)
    local res = unprv_primes_inject_ref(...)
    local ok, err = pcall(UNPRV.fix_prime_back_order)
    if not ok then print('[unprv prime] fix_prime_back_order failed: ' .. tostring(err)) end
    return res
end

SMODS.Back({
    key = 'prime',
    atlas = 'unprv_prime_back',
    pos = { x = 0, y = 0 },
    config = {},
    initial_deck = {
        ranks = { '2', '3', '5', '7', 'Jack', 'King' },
        suits = { 'Spades', 'Hearts', 'Clubs', 'Diamonds' },
    },
    apply = function(self, back)
        G.E_MANAGER:add_event(Event({
            func = function()
                local ok, err = pcall(add_joker, 'j_unprv_goldbach', nil, true)
                if not ok then print('[unprv prime] add_joker failed: ' .. tostring(err)) end
                return true
            end,
        }))
    end,
})

return {
    items = {
        SMODS.Joker({
            key = 'green_tao',
            config = {
                extra = { x_mult = 3 },
            },
            rarity = 2,          -- Uncommon
            cost = 6,
            -- 占位：原版（3,2）帧
            atlas = 'unprv_jokers',
            pos = { x = 0, y = 1 },
            soul_pos = { x = 4, y = 4 },
            blueprint_compat = true,
            eternal_compat = true,
            perishable_compat = true,
            order = 48,
            loc_vars = function(self, info_queue, center)
                local e = center.ability.extra
                return { vars = { UNPRV.fmt(e.x_mult) } }
            end,
            calculate = function(self, card, context)
                -- ≥3 张质数牌成等差（3,5,7 / 3,7,J）：X3
                if context.joker_main then
                    local primes = {}
                    -- 用打出的牌（full_hand）而非计分牌：七桥 debuff 后 3/5 仍算数
                    for _, c in ipairs(context.full_hand or {}) do
                        local id = c:get_id()
                        if PRIME_SET[id] then
                            primes[id] = true
                        end
                    end
                    local ids = {}
                    for id in pairs(primes) do
                        ids[#ids + 1] = id
                    end
                    table.sort(ids)
                    for i = 1, #ids do
                        for j = i + 1, #ids do
                            for k = j + 1, #ids do
                                if ids[j] - ids[i] == ids[k] - ids[j] then
                                    local e = card.ability.extra
                                    return {
                                        message = 'X' .. UNPRV.fmt(e.x_mult),
                                        xmult = e.x_mult,
                                        colour = G.C.MULT,
                                    }
                                end
                            end
                        end
                    end
                end
            end,
        }),
    },
}
