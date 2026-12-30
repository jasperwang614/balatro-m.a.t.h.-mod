--- 未证之牌 UNPROVEN · main.lua
--- 内容线：猜想 / 大事件 / 熵 / 梗 / 名数
UNPRV = SMODS.current_mod

-- 数值安全转换：兼容 Amulet 大数系统把筹码/倍率存成字符串或大数对象的情况。
-- 注意：Talisman 大数（TalismanOmega，userdata/table）必须借 tostring 转回普通数字，
-- 否则落到下面的 0，会让 actors/memes/entropy/vonneumann/consumables/events 里
-- 所有基于 chip_total / cur.chips / cur.mult / cashout_dollars 的判定在开 Amulet 时全算成 0（整张卡失效）。
function UNPRV.num(v)
    if type(v) == "number" then
        return v
    end
    if type(v) == "string" then
        local s = v:gsub(",", "")
        s = s:gsub("%s+", "")
        return tonumber(s) or 0
    end
    local ok, s = pcall(tostring, v)
    if ok and s then
        -- 注意：gsub 返回 (字符串, 替换次数) 两个值，必须用单变量接收，
        -- 否则第二个值会作为 tonumber 的 base 参数（base 须 2~36），触发 "base out of range"。
        s = s:gsub(",", "")
        s = s:gsub("%s+", "")
        local n = tonumber(s)
        if n then return n end
    end
    return 0
end

-- 开发调试：开新局自动把“当前测试中的卡”加入小丑栏，省去控制台刷卡。
-- 列表里放当前测试卡 + 联动测试用的原版卡（如泼溅 j_splash）；做下一张时改这里。
-- 正式发布时置为 nil 或删掉本段。
-- 2026-11-14 关闭：Kun 测试已完成，正式版不再自动送卡。需要重新测时把下面两行注释放开。
-- local DEBUG_ADD_CARDS = { 'j_unprv_kun', 'j_unprv_g2inbox' }
-- local DEBUG_ADD_CONSUMABLES = { 'c_unprv_xxx' }
local DEBUG_ADD_CARDS = nil
local DEBUG_ADD_CONSUMABLES = nil

if DEBUG_ADD_CARDS or DEBUG_ADD_CONSUMABLES then
    local game_start_run_ref = Game.start_run
    function Game:start_run(args)
        game_start_run_ref(self, args)
        if G.GAME and not G.GAME.unprv_debug_cards_added and G.GAME.challenge ~= 'c_unprv_tour' then
            G.GAME.unprv_debug_cards_added = true
            if DEBUG_ADD_CARDS then
                for _, center_key in ipairs(DEBUG_ADD_CARDS) do
                    pcall(add_joker, center_key)
                end
            end
            if DEBUG_ADD_CONSUMABLES then
                for _, center_key in ipairs(DEBUG_ADD_CONSUMABLES) do
                    pcall(function()
                        local c = SMODS.create_card({ key = center_key, area = G.consumeables })
                        if c then
                            c:add_to_deck()
                            G.consumeables:emplace(c)
                        end
                    end)
                end
            end
        end
    end
end

-- 调试：Boss 盲注只刷出“钩子”（The Hook，bl_hook：每打出一手牌随机弃 2 张手牌）。
-- 走原版 get_new_boss() 自带的调试后门 G.FORCE_BOSS：开局选 Boss、过 ante 的 reset_blinds、
-- $10/Boss 标签重掷全部经过该函数，一律返回钩子；showdown ante（Ante 8 等整倍数）也被覆盖。
-- Cryptid/Kino 对 get_new_boss 的包装都先调原版函数，后门不会被绕过。
-- 再挂一层 start_run 后处理，把存档里已摇好的 blind_choices.Boss 也改成钩子，
-- 这样“继续旧存档”时当前/下一个 Boss 立即生效（战斗中途存的局不影响正在打的那个）。
-- 正式发布时置为 nil 或删掉本段。
-- 2026-11-14 关闭：钩子测试已完成，Boss 恢复原版随机（G.FORCE_BOSS 不再设置）。
-- 需要重测时把下一行改回 local DEBUG_FORCE_BOSS = 'bl_hook'。
local DEBUG_FORCE_BOSS = nil

if DEBUG_FORCE_BOSS then
	G.FORCE_BOSS = DEBUG_FORCE_BOSS
	local start_run_force_boss_ref = Game.start_run
	function Game:start_run(args)
		start_run_force_boss_ref(self, args)
		if G.GAME and G.GAME.round_resets and G.GAME.round_resets.blind_choices then
			G.GAME.round_resets.blind_choices.Boss = DEBUG_FORCE_BOSS
		end
	end
end

-- 调试：第一手牌必含 3 和 A（测欧拉恒等式终极彩蛋 e+3+A），正式发布删掉本段
-- 2026-08-02：欧拉恒等式已实测，关闭以免干扰新卡测试
local DEBUG_RIG_E3A = false

local function debug_ensure_rank(rank_id)
    if not (G.hand and G.hand.cards and G.deck and G.deck.cards) then
        return
    end
    for _, c in ipairs(G.hand.cards) do
        if c:get_id() == rank_id then
            return
        end
    end
    for i = #G.deck.cards, 1, -1 do
        local dc = G.deck.cards[i]
        if dc:get_id() == rank_id then
            for _, hc in ipairs(G.hand.cards) do
                if hc:get_id() ~= rank_id then
                    if hc.area then
                        hc.area:remove_card(hc)
                    end
                    if dc.area then
                        dc.area:remove_card(dc)
                    end
                    hc:add_to_deck()
                    G.deck:emplace(hc)
                    dc:add_to_deck()
                    G.hand:emplace(dc)
                    return
                end
            end
        end
    end
end

if DEBUG_RIG_E3A then
    local set_round_rig_ref = Game.set_round
    function Game:set_round(r)
        set_round_rig_ref(self, r)
        if G.GAME and not G.GAME.unprv_debug_e3a_done then
            G.GAME.unprv_debug_e3a_done = true
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.2,
                func = function()
                    if not (G.hand and #G.hand.cards >= 2) then
                        return false
                    end
                    debug_ensure_rank(3)
                    debug_ensure_rank(14)
                    return true
                end,
            }))
        end
    end
end


-- 开发期暂用原版图集占位（各 Joker 不写 atlas，SMODS 默认用原版 Joker 图集，
-- 用 pos 指向原版图案）。
-- 美术图集完成后：放 assets/1x/jokers.png 与 assets/2x/jokers.png，启用下面两行，
-- 并把每张卡 atlas 改回 "unprv_jokers"。
SMODS.Atlas({ key = "unprv_jokers", path = "jokers.png", px = 71, py = 95 })
SMODS.Atlas({ key = "unprv_wheat", path = "wheat.png", px = 85, py = 114 })
SMODS.Atlas({ key = "unprv_q84", path = "q84.png", px = 50, py = 114 })
SMODS.Atlas({ key = "modicon", path = "modicon.png", px = 71, py = 71 })

-- “注意到……”的角标贴纸：被注意到的牌在左上角打一个常驻标签，
-- 复用原版 stickers 图集 (5,0) 帧做占位（红系图标=醒目），回合结束摘除。
SMODS.Sticker({
    key = "unprv_notice",
    pos = { x = 5, y = 0 },
    badge_colour = HEX("e04848"),
    prefix_config = { key = false },
    should_apply = false,
    order = 5,
})

-- “罗素的信”的失效角标：被指定的小丑在回合内打上红色角标，
-- 复用原版 stickers 图集 (5,0) 帧做占位，回合结束摘除。
SMODS.Sticker({
    key = "unprv_letter",
    pos = { x = 5, y = 0 },
    badge_colour = HEX("8a2f2f"),
    prefix_config = { key = false },
    should_apply = false,
    order = 6,
})

-- “草稿”的涂改角标：被涂改的牌在左上方打一个铅笔色标签，结算后摘除。
SMODS.Sticker({
    key = "unprv_draft",
    pos = { x = 5, y = 0 },
    badge_colour = HEX("b5a642"),
    prefix_config = { key = false },
    should_apply = false,
    order = 7,
})

local function load_folder(folder)
    local files = NFS.getDirectoryItems(UNPRV.path .. folder)
    table.sort(files)
    for _, f in ipairs(files) do
        if f:match("%.lua$") then
            assert(SMODS.load_file(folder .. "/" .. f))()
        end
    end
end

load_folder("items")

-- 主菜单黑绿漩涡背景
G.C.UNPRV_GREEN = HEX("1a5c2e")
G.C.UNPRV_BLACK = HEX("050505")
local unprv_main_menu_ref = Game.main_menu
function Game:main_menu(change_context)
    local ret = unprv_main_menu_ref(self, change_context)
    G.SPLASH_BACK:define_draw_steps({
        {
            shader = "splash",
            send = {
                { name = "time", ref_table = G.TIMERS, ref_value = "REAL_SHADER" },
                { name = "vort_speed", val = 0.4 },
                { name = "colour_1", ref_table = G.C, ref_value = "UNPRV_GREEN" },
                { name = "colour_2", ref_table = G.C, ref_value = "UNPRV_BLACK" },
            },
        },
    })
    local sel = (UNPRV_MENU_LIST or {})[(UNPRV_CFG and UNPRV_CFG.menu_card) or 1]
    if sel and sel.key then
    local newcard = create_card('Joker', G.title_top, nil, nil, nil, nil, sel.key, 'unprv')
    G.title_top.T.w = G.title_top.T.w * 1.7675
    G.title_top.T.x = G.title_top.T.x - 0.8
    G.title_top:emplace(newcard)
    end
    return ret
end

-- 配置：主菜单展示卡选择
UNPRV_CFG = SMODS.current_mod.config
local UNPRV_MENU_CARDS = {
    { key = 'j_unprv_zero', label = '0' },
    { key = 'j_unprv_attention', label = 'Attention' },
    { key = 'j_unprv_binary', label = '101' },
    { key = 'j_unprv_notice', label = 'Notice' },
    { key = 'j_unprv_kun', label = 'Kun' },
    { key = 'j_unprv_wlog', label = 'WLOG' },
    { key = 'j_unprv_heatdeath', label = 'Heat Death' },
    { key = nil, label = 'None' },
}
UNPRV_MENU_LIST = UNPRV_MENU_CARDS
G.FUNCS.unprv_menu_card_cycle = function(args)
    UNPRV_CFG.menu_card = args.to_key
end

-- 疯狂模式 + 禁用小丑
UNPRV_CFG.crazy_idx = UNPRV_CFG.crazy_idx or 1
UNPRV_CFG.crazy = (UNPRV_CFG.crazy_idx or 1) - 1
UNPRV_CFG.disabled = UNPRV_CFG.disabled or {}
local unprv_calc_ref = SMODS.calculate_context
SMODS.current_mod.optional_features = function() return { retrigger_joker = true } end
local Card_calculate_joker_ref = Card.calculate_joker
function Card:calculate_joker(context)
    if context and context.retrigger_joker_check and self == context.other_card and context.other_card and context.other_card.config.center and context.other_card.config.center.mod and context.other_card.config.center.set == 'Joker' and context.other_card.config.center.mod and context.other_card.config.center.mod.id == 'unproven' and UNPRV_CFG.crazy and UNPRV_CFG.crazy > 0 then
        return { repetitions = UNPRV_CFG.crazy }
    end
    return Card_calculate_joker_ref(self, context)
end
G.FUNCS.unprv_crazy_cycle = function(args) UNPRV_CFG.crazy = args.to_key - 1 end

SMODS.current_mod.config_tab = function()
    local labels = {}
    for i, c in ipairs(UNPRV_MENU_CARDS) do labels[i] = c.label end
    return {
        n = G.UIT.ROOT,
        config = { r = 0.1, minw = 5, align = 'tm', padding = 0.2, colour = G.C.BLACK },
        nodes = {
            { n = G.UIT.R, config = { align = 'cm', padding = 0.1 }, nodes = {
                create_option_cycle({
                    label = 'Menu Card / 主菜单展示卡',
                    options = labels,
                    ref_table = UNPRV_CFG,
                    ref_value = 'menu_card',
                    current_option = UNPRV_CFG.menu_card or 1,
                    opt_callback = 'unprv_menu_card_cycle',
                }),
            } },
            { n = G.UIT.R, config = { align = 'cm', padding = 0.1 }, nodes = {
                create_option_cycle({
                    label = 'Crazy Mode / 疯狂模式重触发',
                    options = {'0','1','2','3'},
                    ref_table = UNPRV_CFG,
                    ref_value = 'crazy_idx',
                    current_option = (UNPRV_CFG.crazy or 0) + 1,
                    opt_callback = 'unprv_crazy_cycle',
                }),
            } },
        },
    }
end

