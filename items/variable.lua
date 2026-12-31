-- 变量（VARIABLE）：「把常量换成变量」——持有时，商店里刷出的小丑牌有机会直接是传奇。
-- 实现：包一层全局 create_card。只有「商店小丑位」这次调用
-- （_type == 'Joker' 且 area == G.shop_jokers、且不是强制指定 key）才可能把 legendary 置 true，
-- 走原版 get_current_pool('Joker', nil, true, 'sho') → G.P_JOKER_RARITY_POOLS[4]。
-- 不改 SMODS 的 object_weights 全局开关（那会连带改掉 Boss/优惠券/版本等的抽取方式），
-- 只对「商店小丑牌是不是传奇」这一个判定下手，影响面最小。
-- 多张「变量」各自独立判定（概率叠加口径：1-(1-p)^n）。

UNPRV.VARIABLE_KEY = 'j_unprv_variable'

function UNPRV.variable_legendary_roll()
    if not (G and G.jokers and G.GAME and G.GAME.pseudorandom) then return false end
    for _, j in ipairs(G.jokers.cards or {}) do
        local c = j.config and j.config.center
        if c and c.key == UNPRV.VARIABLE_KEY and not j.debuff and not j.getting_sliced then
            local chance = UNPRV.eff(j, 'chance') or 0
            if chance > 0 and pseudorandom(pseudoseed('unprv_variable_shop')) < chance then
                return true
            end
        end
    end
    return false
end

local unprv_create_card_ref = create_card
function create_card(_type, area, legendary, _rarity, skip_materialize, soulable, forced_key, key_append)
    if not legendary and _type == 'Joker' and area == G.shop_jokers and not forced_key then
        local ok, hit = pcall(UNPRV.variable_legendary_roll)
        if ok and hit then
            legendary = true
        end
    end
    return unprv_create_card_ref(_type, area, legendary, _rarity, skip_materialize, soulable, forced_key, key_append)
end

return {
    items = {
        SMODS.Joker({
            key = 'variable',
            config = { extra = { chance = 0.02 } },  -- 2%：每次商店刷出小丑牌时独立判定
            rarity = 2,          -- Uncommon（罕见）
            cost = 8,
            atlas = 'unprv_variable',
            pos = { x = 0, y = 0 },
            blueprint_compat = false,
            eternal_compat = true,
            perishable_compat = true,
            order = 69,
            loc_vars = function(self, info_queue, center)
                local e = center.ability.extra
                return { vars = { UNPRV.fmt((e.chance or 0) * 100) } }
            end,
        }),
    },
}
