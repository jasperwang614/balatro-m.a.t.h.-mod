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

-- 把一张“新扑克牌”（复制品 / create_card 生成的 Base·Enhanced 牌）永久加入牌组。
-- 底层走 Steamodded 现成封装 SMODS.add_to_deck(card, { area, playing_card })：
--   card:add_to_deck() + G.deck.config.card_limit + 1 + table.insert(G.playing_cards, card) + area:emplace(card)
-- （原版 DNA / Cryptid 手写的正是这四步；之前牌堆显示「104:52」就是漏了卡上限与 G.playing_cards 登记）
-- 这里只多做一件 SMODS 不管的事：给没有编号的新牌（create_card 生成的 Base 牌）补唯一 playing_card 编号。
function UNPRV.deck_add_card(card, area)
    if not card then return end
    area = area or G.deck
    if not card.playing_card then
        G.playing_card = (G.playing_card and G.playing_card + 1) or 1
        card.playing_card = G.playing_card
        if card.params then card.params.playing_card = G.playing_card end
    end
    if SMODS.add_to_deck then
        return SMODS.add_to_deck(card, { area = area, playing_card = card.playing_card })
    end
    -- 回退：旧版 SMODS 没有 add_to_deck 封装时手写原版四步
    if not card.added_to_deck then card:add_to_deck() end
    table.insert(G.playing_cards, card)
    G.deck.config.card_limit = G.deck.config.card_limit + 1
    area:emplace(card)
    return card
end

-- 复制一张扑克牌并直接入册：走 SMODS.copy_card 封装（copy_card → SMODS.add_to_deck）。
-- 编号由这里统一自增分配，避免多张复制牌共用同一编号。
function UNPRV.copy_playing_card(src, area)
    if not src then return end
    area = area or G.deck
    G.playing_card = (G.playing_card and G.playing_card + 1) or 1
    local pc = G.playing_card
    if SMODS.copy_card then
        return SMODS.copy_card(src, { area = area, playing_card = pc })
    end
    return UNPRV.deck_add_card(copy_card(src, nil, nil, pc), area)
end

-- 批量往同一牌区塞 N 张牌时，CardArea:emplace 每张都会 set_ranks()（遍历全牌区）+ align_cards()（遍历全牌区算坐标），
-- 牌组上百张时是 O(n²) 的主要卡顿源。suspend_area_align 让这两步在批量期间临时空转，restore 时统一补一次。
-- 用法：local restore = UNPRV.suspend_area_align(G.deck); ...循环...; restore()
function UNPRV.suspend_area_align(area)
    if not area then return function() end end
    local had_ranks = rawget(area, 'set_ranks')
    local had_align = rawget(area, 'align_cards')
    area.set_ranks = function() end
    area.align_cards = function() end
    return function()
        area.set_ranks = had_ranks
        area.align_cards = had_align
        area:set_ranks()
        area:align_cards()
    end
end

-- 开发调试：开新局自动把“当前测试中的卡”加入小丑栏，省去控制台刷卡。
-- 列表里放当前测试卡 + 联动测试用的原版卡（如泼溅 j_splash）；做下一张时改这里。
-- 正式发布时置为 nil 或删掉本段。
-- 2026-11-14 关闭：Kun 测试已完成，正式版不再自动送卡。需要重新测时把下面两行注释放开。
-- local DEBUG_ADD_CARDS = { 'j_unprv_kun', 'j_unprv_g2inbox' }
-- local DEBUG_ADD_CONSUMABLES = { 'c_unprv_xxx' }
-- 2026-12-31 关闭（发版 v1.4.4）：悖论 7 张验收完毕。需要重新测时把下面两行注释放开。
-- local DEBUG_ADD_CARDS = { 'j_unprv_goodstein', 'j_unprv_wilson', 'j_unprv_monster', 'j_unprv_weierstrass', 'j_unprv_vitali', 'j_unprv_galileo', 'j_unprv_bertrand', 'j_unprv_unproven_chaos', 'j_unprv_variable' }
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
                    local ok, err = pcall(add_joker, center_key)
                    if not ok then print('[unprv debug] add_joker failed: ' .. tostring(center_key) .. ' -> ' .. tostring(err)) end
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
-- 主菜单标题画面右上角的 UNPROVEN 字样 logo（原图白底已抠透明、外加白色描边光晕，
-- 1x 512x196 / 2x 1024x391）
SMODS.Atlas({ key = "unprv_logo", path = "unprv_logo.png", px = 512, py = 196 })
-- 质数牌组牌背（自建图集，71x95，1x/2x 在 assets/*/prime_back.png；不再借用 centers 图集坐标）
SMODS.Atlas({ key = "unprv_prime_back", path = "prime_back.png", px = 71, py = 95 })
-- 4 个角标贴纸合用的自建图集（4 帧：0 注意到! / 1 罗素的信 R / 2 草稿涂改液 / 3 零 0）
SMODS.Atlas({ key = "unprv_stickers", path = "unprv_stickers.png", px = 71, py = 95 })
-- 消耗牌图集（71×95/帧）：(0,0) 熵增 (1,0) 四色定理 (2,0) 蒙提霍尔 (3,0) 草稿（塔罗，原版烫金纸面风）
-- (0,1) 反例（幻灵，蓝金风格）
SMODS.Atlas({ key = "unprv_tarots", path = "unprv_tarots.png", px = 71, py = 95 })
-- 数学小丑包图集：0 小包 Unproven / 1 超级包 Unproven Plus
SMODS.Atlas({ key = "unprv_boosters", path = "unprv_boosters.png", px = 71, py = 95 })
-- 优惠券图集：0 累加器 / 1 积积复积积 / 2 怪圈
SMODS.Atlas({ key = "unprv_vouchers", path = "unprv_vouchers.png", px = 71, py = 95 })
-- 盲注图标（34×34/帧、21 帧/行，对齐原版 BlindChips 动画图集）：七桥问题
SMODS.Atlas({ key = "unprv_blinds", path = "unprv_blinds.png", px = 34, py = 34, frames = 21, atlas_table = "ANIMATION_ATLAS" })
-- 悖论小丑图集（71×95/帧，7 列 × 2 行 = 14 帧）：row0 = 底层（深靛紫等高线大理石卡＋奶油铭牌），
-- row1 = 手绘插画浮层（soul_pos 叠在底层上，原版传奇小丑的同款分层逻辑）；
-- 列序 0 goodstein / 1 wilson / 2 monster / 3 weierstrass / 4 vitali / 5 galileo / 6 bertrand
SMODS.Atlas({ key = "unprv_paradox", path = "unprv_paradox.png", px = 71, py = 95 })
-- 未证混沌图集：(0,0) 扑克漩涡底层 + (0,1) 绳结 "unproven chaos" 浮层
SMODS.Atlas({ key = "unprv_chaos", path = "unprv_chaos.png", px = 71, py = 95 })
-- 变量：单帧完整卡面（无分层）
SMODS.Atlas({ key = "unprv_variable", path = "unprv_variable.png", px = 71, py = 95 })
-- 杂项两帧：0 鸡兔同笼（g2inbox）、1 奇变偶不变（oddeven）
SMODS.Atlas({ key = "unprv_misc", path = "unprv_misc.png", px = 71, py = 95 })

-- 「悖论 PARADOX」稀有度：不会在商店或卡包刷出（权重 0），
-- 只能由幻灵牌「反例」生成。配色用主菜单同款深绿。
SMODS.Rarity({
    key = "unprv_paradox",
    loc_txt = {},
    badge_colour = HEX("1a5c2e"),
    default_weight = 0,
})

-- 「unproven」稀有度：高于传奇的隐藏奖励档，目前只有「未证混沌」一张。
-- 等级与卡面标签（徽章文字）都叫 unproven（见本地化 k_unproven）。
-- 单局集齐 3 张悖论小丑解锁；解锁前 get_weight 返回 0（不进任何随机池），
-- 解锁后才会以极低权重出现在商店/小丑包中（权重 0.4%）。
SMODS.Rarity({
    key = "unproven",
    -- 注意：mod 的 prefix 是 unprv，不关掉 key 前缀的话这个稀有度会被注册成
    -- unprv_unproven，而小丑的 rarity = 'unproven' 就找不到池子（启动崩溃）。
    -- 关掉后稀有度 key 保持 unproven，徽章/标签本地化键就是 k_unproven。
    prefix_config = { key = false },
    loc_txt = {},
    badge_colour = HEX("6b21a8"),
    default_weight = 0.004,
    pools = { ["Joker"] = true },
    get_weight = function(self, weight, object_type)
        local center = G.P_CENTERS and G.P_CENTERS["j_unprv_unproven_chaos"]
        if center and center.unlocked then
            return weight
        end
        return 0
    end,
})

-- “注意到……”的角标贴纸：被注意到的牌在左上角打一个常驻标签（红色像素感叹号），
-- 回合结束摘除。贴纸图形走自建图集 unprv_stickers 第 0 帧。
SMODS.Sticker({
    key = "unprv_notice",
    atlas = "unprv_stickers",
    pos = { x = 0, y = 0 },
    badge_colour = HEX("e04848"),
    prefix_config = { key = false },
    should_apply = false,
    order = 5,
})

-- “罗素的信”的失效角标：被指定的小丑在回合内打上暗红 R 角标（letterpress 体），
-- 回合结束摘除。贴纸图形走自建图集 unprv_stickers 第 1 帧。
SMODS.Sticker({
    key = "unprv_letter",
    atlas = "unprv_stickers",
    pos = { x = 1, y = 0 },
    badge_colour = HEX("8a2f2f"),
    prefix_config = { key = false },
    should_apply = false,
    order = 6,
})

-- “草稿”的涂改角标：被涂改的牌在左上方打一个白色涂改液三道杠标签，结算后摘除。
-- 贴纸图形走自建图集 unprv_stickers 第 2 帧。
SMODS.Sticker({
    key = "unprv_draft",
    atlas = "unprv_stickers",
    pos = { x = 2, y = 0 },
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

-- 单卡数值档位系统：必须先于 items 加载（items 里的卡片定义只在运行时读取它）
assert(SMODS.load_file("balance.lua"))()

load_folder("items")

-- 主菜单黑绿漩涡背景
G.C.UNPRV_GREEN = HEX("1a5c2e")
G.C.UNPRV_BLACK = HEX("050505")

-- 标题画面右上角的 UNPROVEN logo（照 Kino 的思路，但不依赖 Lovely：
-- 自己建 Sprite 挂在 G.title_top 上，显隐/溶解进度都跟随原版 SPLASH_LOGO）。
-- 要改大小/位置只动这两个常量：宽度与屏幕同坐标系（屏幕 20x11.5），
-- offset 相对 title_top 中心（x 向右为正，y 向下为正）。
UNPRV_LOGO_W = 7.4
UNPRV_LOGO_OFFSET = { x = 5.75, y = 3.2 }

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
    if UNPRV.splash_logo then UNPRV.splash_logo:remove(); UNPRV.splash_logo = nil end
    local logo_atlas = G.ASSET_ATLAS["unprv_logo"]
    if logo_atlas and G.title_top then
        local logo = Sprite(0, 0, UNPRV_LOGO_W, UNPRV_LOGO_W * (logo_atlas.py / logo_atlas.px), logo_atlas, { x = 0, y = 0 })
        logo:set_alignment({
            major = G.title_top,
            instance_type = "NODE",
            type = "cm",
            bond = "Strong",
            offset = { x = UNPRV_LOGO_OFFSET.x, y = UNPRV_LOGO_OFFSET.y },
        })
        logo:define_draw_steps({{ shader = "dissolve" }})
        logo.dissolve_colours = { G.C.WHITE, G.C.WHITE }
        logo.dissolve = G.SPLASH_LOGO and G.SPLASH_LOGO.dissolve or 1
        logo.states.visible = false
        UNPRV.splash_logo = logo
    end
    local sel = (UNPRV_MENU_LIST or {})[(UNPRV_CFG and UNPRV_CFG.menu_card) or 1]
    if sel and sel.key then
    local newcard = create_card('Joker', G.title_top, nil, nil, nil, nil, sel.key, 'unprv')
    G.title_top.T.w = G.title_top.T.w * 1.7675
    G.title_top.T.x = G.title_top.T.x - 0.8
    G.title_top:emplace(newcard)
    end
    return ret
end

-- 把 logo 画到标题画面上（跟 G.SPLASH_LOGO 同一套显隐与溶解进度）
-- 注意：原版 G.SPLASH_LOGO 是在 Game:draw 内部、OVERLAY_MENU 之前画的；
-- 我们这里是在原函数之后补画，所以有 OVERLAY_MENU（模组管理、设置弹窗等）时必须跳过，
-- 否则 logo 会盖在覆盖层上面。
local unprv_draw_ref = Game.draw
function Game:draw()
    local logo = UNPRV.splash_logo
    if logo then
        local src = G.SPLASH_LOGO
        local covered = G.OVERLAY_MENU ~= nil
        logo.states.visible = not covered and ((src and src.states.visible) or false)
        logo.dissolve = src and src.dissolve or -1
    end
    unprv_draw_ref(self)
    if logo and logo.states.visible then
        love.graphics.push()
        logo:translate_container()
        logo:draw()
        love.graphics.pop()
    end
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
-- 单卡数值档位（2026-12-31 家豪定）：每张卡独立一档、各有自己的系数表（见 balance.lua）
UNPRV_CFG.card_tier = type(UNPRV_CFG.card_tier) == 'table' and UNPRV_CFG.card_tier or {}
G.FUNCS.unprv_crazy_cycle = function(args) UNPRV_CFG.crazy = args.to_key - 1 end

-- 单卡档位选择回调：args.cycle_config.id 形如 'unprv_tier_<卡 key>'
G.FUNCS.unprv_card_tier_cycle = function(args)
    local id = args and args.cycle_config and args.cycle_config.id
    if type(id) ~= 'string' then return end
    local key = id:match('^unprv_tier_(.+)$')
    if not key or not (UNPRV_BALANCE and UNPRV_BALANCE[key]) then return end
    UNPRV_CFG.card_tier[key] = args.to_key
    -- 热配置：切档后立刻落盘（不等退出模组菜单，避免直接关游戏丢档位）
    if SMODS.save_mod_config and SMODS.current_mod then pcall(SMODS.save_mod_config, SMODS.current_mod) end
end

-- 计分挂钩：UNPRV.calculate 定义在 items/consumables.lua，SMODS 会自动把 mod 对象上的 calculate 当作 individual 计分目标调用（见该处注释）。
SMODS.current_mod.optional_features = function() return { retrigger_joker = true } end
local Card_calculate_joker_ref = Card.calculate_joker
function Card:calculate_joker(context)
    if context and context.retrigger_joker_check and self == context.other_card and context.other_card and context.other_card.config.center and context.other_card.config.center.mod and context.other_card.config.center.set == 'Joker' and context.other_card.config.center.mod and context.other_card.config.center.mod.id == 'unproven' and UNPRV_CFG.crazy and UNPRV_CFG.crazy > 0 then
        return { repetitions = UNPRV_CFG.crazy }
    end
    local center = self.config and self.config.center
    local is_unprv = center and center.set == 'Joker' and center.mod and center.mod.id == 'unproven'
    if not is_unprv or type(UNPRV.with_balance) ~= 'function' then
        return Card_calculate_joker_ref(self, context)
    end
    -- 单卡档位：在这张卡自己的系数代理（balance.lua · with_balance）下跑原版 calculate。
    -- 默认档 / 没有系数表的卡不建代理，原样直通，零开销。
    return UNPRV.with_balance(self, function()
        return Card_calculate_joker_ref(self, context)
    end)
end

-- 单卡档位：卡面 tooltip（loc_vars）也在同一套系数代理下计算，显示的就是当前档位的数值。
-- SMODS 的物件在 injectItems 时才注入 G.P_CENTERS，所以挂在 injectItems 之后做一次。
function UNPRV.wrap_loc_vars()
    for key in pairs(UNPRV_BALANCE) do
        local center = G.P_CENTERS and G.P_CENTERS[key]
        if center and center.set == 'Joker' and type(center.loc_vars) == 'function' and not center.unprv_loc_wrapped then
            local raw = center.loc_vars
            center.loc_vars = function(self, info_queue, card)
                local target = card
                -- card 为空、或被传成 center 本身（SMODS RunSelect 的 grab_tooltips 就这么调）时，
                -- 建一张假卡来承载 ability.extra
                if not (target and target.ability and target.ability.extra) and self and self.create_fake_card then
                    local ok, fake = pcall(self.create_fake_card, self)
                    if ok then target = fake end
                end
                if not target or type(UNPRV.with_balance) ~= 'function' then
                    return raw(self, info_queue, card)
                end
                return UNPRV.with_balance(target, function()
                    return raw(self, info_queue, target)
                end)
            end
            center.unprv_loc_wrapped = true
        end
    end
end
local unprv_inject_items_ref = SMODS.injectItems
function SMODS.injectItems(...)
    local res = unprv_inject_items_ref(...)
    if not UNPRV.loc_vars_wrapped then
        UNPRV.loc_vars_wrapped = true
        local ok, err = pcall(UNPRV.wrap_loc_vars)
        if not ok then print('[unprv] wrap_loc_vars failed: ' .. tostring(err)) end
    end
    return res
end

-- 模组页面「单卡数值」页签：每张带系数表的卡一行，各自选 5 档
local function unprv_tier_cards()
    local list = {}
    for key, def in pairs(UNPRV_BALANCE) do
        local center = G.P_CENTERS and G.P_CENTERS[key]
        if center and center.set == 'Joker' and (def[1] or def[2] or def[4] or def[5]) then
            list[#list + 1] = center
        end
    end
    table.sort(list, function(a, b)
        local oa, ob = a.order or 0, b.order or 0
        if oa ~= ob then return oa < ob end
        return tostring(a.key) < tostring(b.key)
    end)
    return list
end

local function unprv_tier_tab()
    local rows = {}
    for _, center in ipairs(unprv_tier_cards()) do
        local key = center.key
        local name = localize{ type = 'name_text', key = key, set = 'Joker' }
        rows[#rows + 1] = {
            n = G.UIT.R, config = { align = 'cm', padding = 0.03 }, nodes = {
                { n = G.UIT.C, config = { align = 'cl', minw = 2.8, maxw = 2.8, padding = 0.05 }, nodes = {
                    { n = G.UIT.T, config = { text = name, scale = 0.4, colour = G.C.UI.TEXT_LIGHT, shadow = true } },
                } },
                { n = G.UIT.C, config = { align = 'cm' }, nodes = {
                    create_option_cycle({
                        id = 'unprv_tier_' .. key,
                        options = UNPRV_TIER_NAMES,
                        current_option = UNPRV.tier_of(key),
                        w = 2.0, h = 0.55, text_scale = 0.42, scale = 0.95,
                        colour = G.C.BLUE,
                        opt_callback = 'unprv_card_tier_cycle',
                        focus_args = { snap_to = true, nav = 'wide' },
                    }),
                } },
            },
        }
    end
    local box = SMODS.UIScrollBox({
        content = {
            definition = { n = G.UIT.ROOT, config = { align = 'cm', colour = G.C.CLEAR }, nodes = rows },
            config = { align = 'cm' },
        },
        overflow = { node_config = { maxh = 4.7 } },
        sync_mode = 'offset',
    })
    local bar = SMODS.GUI.scrollbar({
        h = 4.7, w = 0.28, knob_h = 0.8,
        colour = G.C.BLUE,
        bg_colour = { 0, 0, 0, 0.15 },
        scroll_collision_obj = box,
        scroll_mult = 1.6,
    })
    bar.config.align = 'tm'
    return {
        n = G.UIT.ROOT,
        config = { align = 'cm', colour = G.C.CLEAR, r = 0.1, padding = 0.1, minw = 6.5 },
        nodes = {
            { n = G.UIT.R, config = { align = 'cm', padding = 0.08 }, nodes = {
                { n = G.UIT.T, config = { text = '单卡数值档位：收敛 / 稳健 / 默认 / 狂放 / 失控', scale = 0.45, colour = G.C.WHITE, shadow = true } },
            } },
            { n = G.UIT.R, config = { align = 'cm', padding = 0.1 }, nodes = {
                { n = G.UIT.C, config = { align = 'tl', r = true, colour = G.C.BLACK }, nodes = {
                    { n = G.UIT.R, config = { minh = 0.05, colour = G.C.L_BLACK } },
                    { n = G.UIT.R, nodes = { { n = G.UIT.O, config = { object = box } } } },
                } },
                bar,
            } },
        },
    }
end

SMODS.current_mod.extra_tabs = function()
    return {
        {
            label = '单卡数值',
            tab_definition_function = unprv_tier_tab,
        },
    }
end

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


-- 存档自愈：老存档里复制出来的牌若没登记进 G.playing_cards / 没抬高牌堆上限，
-- 牌堆会显示「104:52」这类错比例。读档（继续游戏也走 Game:start_run）后，
-- 把四个牌区里还没登记进总账的扑克牌补进去，并把 G.deck.config.card_limit 对齐为 #G.playing_cards。
function UNPRV.repair_playing_cards()
    if not (G.playing_cards and G.deck and G.deck.config) then return end
    local seen = {}
    for _, c in ipairs(G.playing_cards) do
        if c then seen[c] = true end
    end
    for _, area in ipairs({ G.deck, G.hand, G.discard, G.play }) do
        for _, c in ipairs((area and area.cards) or {}) do
            if c and c.ability and (c.ability.set == 'Default' or c.ability.set == 'Enhanced' or c.ability.set == 'Base') and not seen[c] then
                seen[c] = true
                table.insert(G.playing_cards, c)
            end
        end
    end
    if G.deck.config.card_limit ~= #G.playing_cards then
        G.deck.config.card_limit = #G.playing_cards
    end
end

-- 兜底：牌组被下架（如 2026-12-31 下架的质数牌组）后，老存档的 selected_back_key
-- 若已不在 G.P_CENTERS 里，读档时回退到红牌组，避免后续代码取 G.P_CENTERS[key] 拿到 nil。
function UNPRV.repair_selected_back()
    if not (G and G.GAME and G.P_CENTERS) then return end
    local sbk = G.GAME.selected_back_key
    local key = type(sbk) == 'table' and sbk.key or sbk
    if type(key) ~= 'string' or key == 'MANUAL_REPLACE' then return end
    if G.P_CENTERS[key] then return end
    G.GAME.selected_back_key = 'b_red'
    if not G.GAME.selected_back then
        G.GAME.selected_back = Back(G.P_CENTERS.b_red)
    end
end

-- 质数牌组只有 24 张牌：原版牌堆按 thin_draw=9 抽样绘制（24 张只画 4 层），
-- 叠加间距又按 52 张算，看起来像几张牌背叠在一起。选中该牌组时改为逐张绘制（thin_draw=1），
-- 并把堆叠总高按实际张数放大到与原版 52 张牌堆同样的视觉厚度（0.15）。
function UNPRV.tune_prime_deck_pile()
    if not (G.deck and G.deck.config and G.GAME) then return end
    local sbk = G.GAME.selected_back_key
    local key = type(sbk) == 'table' and sbk.key or sbk
    if key ~= 'b_unprv_prime' then return end
    local n = #(G.playing_cards or {})
    if n < 1 then n = 24 end
    G.deck.config.thin_draw = 1
    G.deck.config.deck_height = 0.15 * 52 / n
end

local unprv_repair_start_run_ref = Game.start_run
function Game:start_run(args)
    unprv_repair_start_run_ref(self, args)
    local ok, err = pcall(UNPRV.repair_playing_cards)
    if not ok then print('[unprv] repair_playing_cards failed: ' .. tostring(err)) end
    local ok2, err2 = pcall(UNPRV.repair_selected_back)
    if not ok2 then print('[unprv] repair_selected_back failed: ' .. tostring(err2)) end
    local ok3, err3 = pcall(UNPRV.tune_prime_deck_pile)
    if not ok3 then print('[unprv] tune_prime_deck_pile failed: ' .. tostring(err3)) end
end
