-- 未证混沌（UNPROVEN CHAOS）：「unproven」稀有度奖励卡
-- 解锁：单局内小丑栏同时集齐 3 张悖论（unprv_paradox）稀有度小丑。
-- 效果：盲注分数不够、本该游戏结束时——
--   1) 随机永久销毁场上 1 张其他小丑牌（不会销毁自己；永恒小丑不碰）；
--   2) 若没有可销毁的其他小丑，则改为随机销毁 1 张消耗牌；
--   3) 两者都没有 → 照常游戏结束。
-- 实现照 Mr. Bones：end_of_round 的 game_over 上下文里返回 { saved = true }，
-- SMODS 会置 SMODS.saved 并把 game_over 压掉（见 smods/src/utils.lua update_context_flags）。

UNPRV.PARADOX_UNLOCK_KEY = 'j_unprv_unproven_chaos'
UNPRV.PARADOX_UNLOCK_NEED = 3

function UNPRV.count_paradox_jokers()
    local n = 0
    for _, j in ipairs((G.jokers and G.jokers.cards) or {}) do
        local c = j.config and j.config.center
        if c and c.rarity == 'unprv_paradox' then
            n = n + 1
        end
    end
    return n
end

-- 检查并解锁（只在非种子/非挑战局生效，与原版解锁口径一致）
function UNPRV.check_paradox_unlock()
    local center = G.P_CENTERS and G.P_CENTERS[UNPRV.PARADOX_UNLOCK_KEY]
    if not center or center.unlocked then return false end
    if not (G.GAME and G.jokers and G.jokers.cards) then return false end
    if G.GAME.seeded or G.GAME.challenge then return false end
    if UNPRV.count_paradox_jokers() < UNPRV.PARADOX_UNLOCK_NEED then return false end
    -- 优先走原版 check_for_unlock：SMODS 的 unlock.toml 补丁会对每张锁定卡调用 card:check_for_unlock(args)，
    -- 由本卡的 check_for_unlock 判定后调 unlock_card（带存档、通知、解锁成就式的提示）
    pcall(check_for_unlock, { type = 'unprv_paradox_three' })
    -- 兜底：钩子没生效时直接解锁
    if not center.unlocked then
        pcall(unlock_card, center)
    end
    return center.unlocked == true
end

-- 每帧只在安全状态（选牌 / 商店 / 选盲注）里查一次，避开 HAND_PLAYED 结算队列
local unprv_chaos_update_ref = Game.update
function Game:update(dt)
    unprv_chaos_update_ref(self, dt)
    if not (G.GAME and G.jokers and G.STATE) then return end
    local center = G.P_CENTERS and G.P_CENTERS[UNPRV.PARADOX_UNLOCK_KEY]
    if not center or center.unlocked then return end
    local S = G.STATES
    if G.STATE == S.SELECTING_HAND or G.STATE == S.SHOP or G.STATE == S.BLIND_SELECT then
        local ok, err = pcall(UNPRV.check_paradox_unlock)
        if not ok then print('[unprv] check_paradox_unlock failed: ' .. tostring(err)) end
    end
end

return {
    items = {
        SMODS.Joker({
            key = 'unproven_chaos',
            config = { extra = {} },
            -- 等级与标签都叫 unproven（稀有度对象在 main.lua 注册）
            rarity = 'unproven',
            cost = 20,
            atlas = 'unprv_chaos',
            pos = { x = 0, y = 0 },
            soul_pos = { x = 0, y = 1 },
            blueprint_compat = false,
            eternal_compat = true,
            perishable_compat = true,
            order = 68,
            unlocked = false,
            unlock_condition = { type = 'unprv_paradox_three' },
            check_for_unlock = function(self, args)
                if args and args.type == 'unprv_paradox_three' then
                    return UNPRV.count_paradox_jokers() >= UNPRV.PARADOX_UNLOCK_NEED
                end
                return false
            end,
            calculate = function(self, card, context)
                if not context.end_of_round or not context.game_over then return end
                if context.individual or context.repetition or context.retrigger_joker or context.blueprint then return end
                if card.getting_sliced then return end
                local seed = 'unprv_chaos_' .. (G.GAME.round or 0) .. '_' .. (G.GAME.hands_played or 0)
                local victim = nil
                -- 1) 优先销毁其他小丑（不碰自己、不碰永恒、不碰正在溶解的；口径同原版 Madness）
                local jokers = {}
                for _, j in ipairs((G.jokers and G.jokers.cards) or {}) do
                    if j ~= card and not j.getting_sliced and not (j.ability and j.ability.eternal) then
                        jokers[#jokers + 1] = j
                    end
                end
                if #jokers > 0 then
                    victim = pseudorandom_element(jokers, pseudoseed(seed .. '_joker'))
                else
                    -- 2) 没有可销毁的小丑 → 用消耗牌替代
                    local cons = {}
                    for _, c in ipairs((G.consumeables and G.consumeables.cards) or {}) do
                        if not c.getting_sliced then
                            cons[#cons + 1] = c
                        end
                    end
                    if #cons > 0 then
                        victim = pseudorandom_element(cons, pseudoseed(seed .. '_consumable'))
                    end
                end
                -- 3) 都没得销毁 → 照常游戏结束
                if not victim then return end
                victim.getting_sliced = true
                G.E_MANAGER:add_event(Event({
                    func = function()
                        card:juice_up(0.8, 0.8)
                        play_sound('tarot1')
                        victim:start_dissolve({ G.C.RED }, nil, 1.6)
                        return true
                    end,
                }))
                return {
                    message = localize('unprv_chaos_saved'),
                    saved = true,
                    colour = G.C.RED,
                }
            end,
        }),
    },
}
