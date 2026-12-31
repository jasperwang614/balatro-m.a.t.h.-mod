-- Attention Is All You Need
-- 其他小丑牌触发时固定触发：筹码 = 小丑牌数 + 手牌数；倍率 = +(1 + 当前剩余出牌数)

return {
    items = {
        SMODS.Joker({
            key = 'attention',
            config = { extra = { mult_base = 1 } },
            rarity = 2,          -- Uncommon
            cost = 6,
            atlas = 'unprv_jokers',
            pos = { x = 1, y = 6 },
            blueprint_compat = true,
            eternal_compat = true,
            perishable_compat = true,
            order = 38,
            loc_vars = function(self, info_queue, center)
                local e = center.ability.extra
                return { vars = { UNPRV.fmt(e.mult_base or 1) } }
            end,
            calculate = function(self, card, context)
                if context.other_joker and context.other_joker ~= card then
                    local chips = #(G.jokers and G.jokers.cards or {}) + #(G.hand and G.hand.cards or {})
                    local mult = (card.ability.extra.mult_base or 1) * (1 + (G.GAME.current_round and G.GAME.current_round.hands_left or 0))
                    return {
                        message = '+' .. chips .. ' +' .. UNPRV.fmt(mult),
                        chips = chips,
                        mult = mult,
                        colour = G.C.MULT,
                    }
                end
            end,
        }),
    },
}
