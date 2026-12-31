-- 阿达·洛芙莱斯：冯·诺依曼的隔代搭档（设计 2026-08-06）
-- 冯·诺依曼在场时，将其累计倍率 M 转化为本手牌 X(1.01)^M
-- 风味：她为不存在的机器写程序，一百年后机器终于造好了。

return {
    items = {
        SMODS.Joker({
            key = 'lovelace',
            config = {
                extra = { mult = 8, base = 1.01 },
            },
            rarity = 2,          -- Uncommon
            cost = 6,
            atlas = 'unprv_jokers',
            pos = { x = 3, y = 0 },
            blueprint_compat = true,
            eternal_compat = true,
            perishable_compat = true,
            order = 37,
            loc_vars = function(self, info_queue, center)
                local e = center.ability.extra
                -- base 对档位很敏感（X(base^M)），单独保留 4 位小数
                local b = string.format('%.4f', e.base):gsub('0+$', ''):gsub('%.$', '')
                return { vars = { UNPRV.fmt(e.mult), b } }
            end,
            calculate = function(self, card, context)
                -- 基础效果：每手牌 +mult 倍率（她写下了第一个算法）
                -- 找场上的冯·诺依曼本体（无词条的那张，累计倍率存在它身上）
                if context.joker_main then
                    local e = card.ability.extra
                    local vn = nil
                    for _, j in ipairs(G.jokers and G.jokers.cards or {}) do
                        if j.config.center.key == 'j_unprv_vonneumann' and not j.ability.extra.augment then
                            vn = j
                            break
                        end
                    end
                    if vn then
                        local m = vn.ability.extra.mult or 0
                        if m > 0 then
                            local x = e.base ^ m
                            return {
                                message = '+' .. UNPRV.fmt(e.mult) .. ' / X' .. string.format('%.2f', x),
                                mult = e.mult,
                                xmult = x,
                                colour = G.C.XMULT,
                            }
                        end
                    end
                    return {
                        message = '+' .. UNPRV.fmt(e.mult),
                        mult = e.mult,
                        colour = G.C.MULT,
                    }
                end
            end,
        }),
    },
}
