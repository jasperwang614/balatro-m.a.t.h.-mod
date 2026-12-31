return {
    descriptions = {
        Joker = {
            j_unprv_hailstone = {
                name = "冰雹猜想",
                text = {
                    "每张计分数字牌的{C:attention}3n+1{}序列",
                    "每走 {C:attention}1{} 步，{C:mult}+#1#{} 倍率",
                    "{C:inactive}同手牌计分 2 与 7 时，{X:mult,C:white}X#2#{C:inactive} 倍率{}",
                },
            },
            j_unprv_pythagoras = {
                name = "毕达哥拉斯",
                text = {
                    "每张{C:attention}计分牌{}获得",
                    "{C:chips}+点数^#1#{} 筹码（A 按 14：14^#1#=#2#；K=13：13^#1#=#3#）",
                    "如 5^#1#=#4#、7^#1#=#5#",
                    "{C:inactive}万物皆数。{}",
                },
            },
            j_unprv_riemann = {
                name = "黎曼",
                text = {
                    "每手牌结束后，按本手牌张数",
                    "{C:mult}+#1#{} 倍率/张（黎曼和：积分累加）",
                    "{C:inactive}ζ(s) 的非平凡零点都在临界线上。{}",
                },
            },
            j_unprv_poincare = {
                name = "庞加莱",
                text = {
                    "打出 {C:attention}#3#{} 张牌时：{C:mult}+#1#{} 倍率",
                    "{C:inactive}佩雷尔曼在场时改为 {X:mult,C:white}X#2#{}（猜想已被证明）{}",
                },
            },
            j_unprv_godel = {
                name = "哥德尔",
                text = {
                    "每手牌结束 {C:mult}+#1#{} 倍率",
                    "累计倍率首次超过 {C:attention}#2#{} 时 {X:mult,C:white}X#3#{}",
                    "{C:inactive}本语句不可证明。{}",
                },
            },
            j_unprv_hilbert = {
                name = "希尔伯特旅馆",
                text = {
                    "手牌上限 {C:attention}+#1#{}",
                    "回合结束手牌{C:attention}恰好满员{}时，随机{C:attention}1{}张手牌获得",
                    "{C:dark_edition}随机版本{}（闪箔/全息/多彩）",
                    "{C:inactive}旅馆永远满员，永远有房间。{}",
                },
            },
            j_unprv_fields = {
                name = "菲尔兹奖",
                text = {
                    "每有 {C:attention}1{} 张数学家小丑：",
                    "{C:mult}+#1#{} 倍率、{C:chips}+#2#{} 筹码",
                    "回合结束每张{C:money}+$#4#{}",
                    "当前数学家 {C:attention}#3#{}",
                    "{C:inactive}数学界的最高荣誉。{}",
                },
            },
            j_unprv_vonneumann = {
                name = "冯·诺依曼",
                text = {
                    "每打出一手牌，本卡复制 {C:attention}1{} 张负片",
                    "本体+复制体最多 {C:attention}29{} 张",
                    "复制体随机获得 {C:attention}1{} 个状态词条",
                    "每个词条触发：本卡永久 {C:mult}+2{} 倍率、{C:chips}+29{} 筹码",
                    "累计 {C:mult}+#1#{} 倍率 / {C:chips}+#2#{} 筹码",
                    "{C:inactive}29 个状态的通用构造器。{}",
                },
            },
            j_unprv_vonneumann_aug = {
                name = "冯·诺依曼",
                text = {
                    "每打出一手牌复制 {C:attention}1{} 张负片（最多 29 张）",
                    "状态词条：{C:attention}#1#{}",
                },
            },
            j_unprv_lovelace = {
                name = "阿达·洛芙莱斯",
                text = {
                    "每手牌 {C:mult}+#1#{} 倍率",
                    "若{C:attention}冯·诺依曼{}在场，将其累计倍率 M 转化为",
                    "本手牌 {X:mult,C:white}X(#2#^M){} 倍率",
                    "{C:inactive}她为不存在的机器写程序，一百年后机器终于造好了。{}",
                },
            },
            j_unprv_attention = {
                name = "Attention Is All You Need",
                text = {
                    "其他{C:attention}小丑牌{}触发时：{C:chips}+筹码{}（小丑牌数+手牌数），{C:mult}+#1#×(1+剩余出牌数){}",
                    "{C:inactive}自注意力：每个位置关注所有位置，O(n²){}",
                    "{C:inactive}《Attention Is All You Need》— Vaswani et al., NeurIPS 2017{}",
                },
            },
            j_unprv_edvac = {
                name = "EDVAC",
                text = {
                    "每回合开始，随机加载场上 {C:attention}1{} 张小丑的程序",
                    "本回合{C:attention}复制它的效果{}",
                    "当前程序：{C:attention}#1#{}",
                    "{C:inactive}电子离散变量自动计算机，存储程序的起点。{}",
                },
            },
            j_unprv_twoseven = {
                name = "约率 22/7",
                text = {
                    "计分含 {C:attention}2{} 和 {C:attention}7{}：{X:mult,C:white}X#1#{}",
                    "每回合 {C:attention}#2#%{} 概率被祖冲之超越销毁",
                    "销毁后{C:attention}密率{}进入商店",
                    "{C:inactive}够用了几百年。{}",
                },
            },
            j_unprv_sqrt2 = {
                name = "√2",
                text = {
                    "每张计分 {C:attention}2{}：{X:mult,C:white}X#1#{}",
                    "每回合 {C:attention}#2#%{} 概率被扔进海里销毁",
                    "销毁后生成{C:attention}无理数时代{}",
                    "{C:inactive}他们把我扔进了海里。{}",
                },
            },
            j_unprv_irrational = {
                name = "无理数时代",
                text = {
                    "打出的{C:attention}奇数牌{}不再计分",
                    "牌组中每张{C:attention}奇数牌{}：偶数计分牌的",
                    "倍率与筹码逐张取 {C:attention}#3#{} 次幂",
                    "当前指数：{X:mult,C:white}^#1#{}（奇数牌 #2# 张）",
                    "{C:inactive}但数字留了下来。{}",
                },
            },
            j_unprv_group_theory = {
                name = "群论",
                text = {
                    "牌组每有 {C:attention}#1#{} 张{C:attention}数字牌{}（2~10）",
                    "本卡叠 1 次 {X:mult,C:white}X#4#{} 倍率（叠乘）",
                    "当前次数：{C:attention}#2#{} → {X:mult,C:white}X#3#{}",
                    "{C:inactive}他死了。群论活了下来。{}",
                },
            },
            j_unprv_newton = {
                name = "牛顿",
                text = {
                    "每手牌永久 {X:mult,C:white}X#2#{} 倍率",
                    "当前 {X:mult,C:white}X#1#{} 倍率",
                    "{C:inactive}莱布尼茨在场时减半{}",
                    "{C:inactive}我只是拾贝的孩子。{}",
                },
            },
            j_unprv_leibniz = {
                name = "莱布尼茨",
                text = {
                    "每手牌永久 {C:chips}+#2#{} 筹码",
                    "当前 {C:chips}+#1#{} 筹码",
                    "{C:inactive}牛顿在场时减半{}",
                    "{C:inactive}∫ 和 d，皆出我手。{}",
                },
            },
            j_unprv_bernoulli = {
                name = "伯努利家族",
                text = {
                    "每回合随机换一位伯努利",
                    "{C:inactive}你分不清今天是哪一个。{}",
                },
            },
            j_unprv_bernoulli_jacob = {
                name = "伯努利家族",
                text = {
                    "今天是{C:attention}雅各布·伯努利{}",
                    "每手牌 {C:mult}+#1#{} 倍率",
                    "{C:inactive}你分不清今天是哪一个。{}",
                },
            },
            j_unprv_bernoulli_johann = {
                name = "伯努利家族",
                text = {
                    "今天是{C:attention}约翰·伯努利{}",
                    "本手筹码为 {C:attention}0{} 时重算：{C:chips}+#3#{}",
                    "{C:inactive}你分不清今天是哪一个。{}",
                },
            },
            j_unprv_bernoulli_daniel = {
                name = "伯努利家族",
                text = {
                    "今天是{C:attention}丹尼尔·伯努利{}",
                    "{C:green}50%{} 概率 {X:mult,C:white}X#2#{}，否则 {X:mult,C:white}X#4#{}",
                    "{C:inactive}你分不清今天是哪一个。{}",
                },
            },
            j_unprv_green_tao = {
                name = "格林-陶定理",
                text = {
                    "≥{C:attention}3{} 张质数牌成{C:attention}等差{}",
                    "（如 3,5,7 / 3,7,J）：{X:mult,C:white}X#1#{}",
                    "{C:inactive}证出它那年，陶哲轩 29 岁。{}",
                },
            },
            j_unprv_goldbach = {
                name = "哥德巴赫猜想",
                text = {
                    "若打出的牌中两张{C:attention}质数牌{}之和",
                    "等于另一张{C:attention}偶数牌{}：{X:mult,C:white}X#1#{}",
                    "{C:inactive}质数：2/3/5/7/J · 偶数：4/6/8/10/Q/A{}",
                    "{C:inactive}每个大于 2 的偶数，都是两个质数的相遇{}",
                },
            },
            j_unprv_catalan = {
                name = "卡塔兰猜想",
                text = {
                    "打出的牌同时含 {C:attention}8{} 和 {C:attention}9{}",
                    "：{X:mult,C:white}X#1#{} 倍率",
                    "{C:inactive}2³ 和 3²，全世界仅此一对{}",
                },
            },
            j_unprv_margin = {
                name = "页边太窄",
                text = {
                    "本回合弃牌数与出牌数每比选盲时少 {C:attention}1{} 次",
                    "获得 {C:chips}+#1#{} 筹码与",
                    "{C:mult}+次数^(#2# + 次数×#3#){} 倍率",
                    "当前已少：{C:attention}#4#{} 次",
                    "本手：{C:chips}+#5#{} 筹码，{C:mult}+#6#{} 倍率",
                    "{C:inactive}我有一个绝妙的证明，但页边太窄，写不下。{}",
                },
            },
            j_unprv_galois = {
                name = "决斗前夜",
                text = {
                    "仅剩 {C:attention}1{} 次出牌机会时",
                    "本手牌 {X:mult,C:white}X#1#{} 倍率",
                    "{C:inactive}我没有时间了。{}",
                },
            },
            j_unprv_zhang = {
                name = "蛰伏七年",
                text = {
                    "蛰伏 {C:attention}#1#/#2#{} 回合，无任何效果",
                    "期满后：获得 {C:attention}#3#{} 张{C:dark_edition}负片{}传奇小丑",
                    "与 {C:attention}#4#{} 张{C:dark_edition}负片{}消耗牌（仅一次）",
                    "{C:inactive}七年没有一篇论文，然后是一篇震动世界的{}",
                },
            },
            j_unprv_zhang_awake = {
                name = "蛰伏七年",
                text = {
                    "{C:attention}蛰伏结束{}：回报已一次性发放",
                    "此卡不再生效，可出售",
                    "{C:inactive}七年没有一篇论文，然后是一篇震动世界的{}",
                },
            },
            j_unprv_perelman = {
                name = "拒领百万",
                text = {
                    "{C:attention}无法出售{}",
                    "利息与跳过的盲注奖励被拒领：",
                    "每 {C:money}$1{} → {C:mult}+#3#{} 倍率",
                    "累计少吃 {C:money}$#4#{} → {X:mult,C:white}X#5#{}",
                    "已少吃 {C:money}$#1#{} · {C:mult}+#2#{} 倍率",
                    "{C:inactive}我不需要被承认{}",
                },
            },
            j_unprv_zuratio = {
                name = "密率",
                text = {
                    "打出的牌同时含 {C:attention}3{}、{C:attention}5{}、{C:attention}A{}",
                    "{X:mult,C:white}X#1#{} 倍率",
                    "{C:inactive}355/113，领先世界千年{}",
                },
            },
            j_unprv_calabiyau = {
                name = "卡拉比-丘流形",
                text = {
                    "每回合輪換一個「視角」：",
                    "{C:chips}+#2#{} 籌碼 → {C:mult}+#3#{} 倍率 → {X:mult,C:white}X#4#{} 倍率 → {C:money}+$#5#{}",
                    "當前視角：#1#",
                    "「落花人獨立，微雨燕雙飛。」",
                },
            },
            j_unprv_maxwell = {
                name = "麦克斯韦妖",
                text = {
                    "{C:attention}#1#{} 张计分牌点数严格单调",
                    "（递增或递减）：{X:mult,C:white}X#2#{} 倍率",
                    "{C:inactive}它坐在门边，只放快的过去{}",
                },
            },
            j_unprv_heatdeath = {
                name = "热寂",
                text = {
                    "每回合首次出牌获得",
                    "{X:mult,C:white}X#1#{} ~ {X:mult,C:white}X#2#{} 随机倍率",
                    "之后每次出牌 ×#3#（最低 {X:mult,C:white}X1{}）",
                    "{C:inactive}所有温差终将消失{}",
                },
            },
            j_unprv_shannon = {
                name = "香农熵",
                text = {
                    "打出的牌中每种",
                    "{C:attention}不同点数{}：{C:mult}+#1#{} 倍率",
                    "{C:inactive}信息量，就是意外的程度{}",
                },
            },
            j_unprv_binary = {
                name = "二进制",
                text = {
                    "计分{C:attention}偶数{}牌：筹码 {C:attention}×#1#{}（左移一位）",
                    "计分{C:attention}奇数{}牌：{C:mult}+#2#{} 倍率",
                    "{C:inactive}万物皆比特{}",
                },
            },
            j_unprv_notice = {
                name = "注意到……",
                text = {
                    "每回合随机“注意到” {C:attention}1{} 张手牌",
                    "该牌本回合计分 {X:mult,C:white}X#1#{}",
                    "{C:inactive}注意到：这张牌能赢{}",
                },
            },
            j_unprv_wlog = {
                name = "不妨设",
                text = {
                    "每回合一次：{C:attention}点击本卡{}，再点击",
                    "一张手牌，将其点数{C:attention}设{}为任意值",
                    "{C:inactive}不妨设这张是 K{}",
                    "{C:red}#1#{}",
                },
            },
            j_unprv_symmetry = {
                name = "由对称性",
                text = {
                    "打出的牌呈{C:attention}回文{}排列（至少 {C:attention}#2# 张）",
                    "（如 5、8、3、8、5）：{X:mult,C:white}X#1#{} 倍率",
                    "{C:inactive}由对称性，显然成立{}",
                },
            },
            j_unprv_oneten = {
                name = "1+1=10",
                text = {
                    "打出的牌含 {C:attention}#1# 张以上 A{} 时",
                    "每张 A：{C:chips}+#2#{} 筹码",
                    "{C:inactive}世界上有 10 种人：懂二进制的和不懂的{}",
                },
            },
            j_unprv_nines = {
                name = "0.999…=1",
                text = {
                    "打出的牌全部是 {C:attention}9{}：{C:chips}+#1#{} 筹码",
                    "{C:inactive}这是定理，不服憋着{}",
                },
            },
            j_unprv_montecarlo = {
                name = "蒙特卡洛方法",
                text = {
                    "每手牌随机撒点估算 {C:attention}π{}",
                    "估值越准，倍率越高（最高 {X:mult,C:white}X#1#{}）",
                    "{C:inactive}在赌场算 π，专业对口{}",
                },
            },
            j_unprv_seventythree = {
                name = "73",
                text = {
                    "打出的牌同时含 {C:attention}7{} 和 {C:attention}3{}",
                    "{X:mult,C:white}X#1#{} 倍率",
                    "{C:inactive}73 是最好的数字{}",
                },
            },
            j_unprv_oddeven = {
                name = "奇变偶不变",
                text = {
                    "每回合第一手牌最多 {C:attention}#2#{} 张奇数",
                    "永久 {C:attention}+1{} 变偶（牌堆有奇数则必抽到）",
                    "每转换 1 张牌，出售价 {C:money}+$#1#{}",
                    "{C:inactive}……符号看象限{}",
                },
            },
            j_unprv_euler = {
                name = "e",
                text = {
                    "出牌时以 {C:attention}#1#/出牌数{} 的概率",
                    "将{C:chips}筹码{}或{C:mult}倍率{}取 {C:attention}#1#{} 次幂",
                    "再乘以{C:attention}出牌数{}",
                    "{C:inactive}含 2/7/A/8 必触发；累计 $27 利息后入店{}",
                    "{C:inactive}lim(1+1/n)ⁿ，n 越大，越接近神{}",
                },
            },
            j_unprv_zero = {
                name = "零",
                text = {
                    "每回合一次：{C:attention}点击本卡{}再点击手牌",
                    "令其不存在：牌型判定中视为{C:attention}任意点数{}",
                    "每零化一张永久 {C:chips}+#4#{} 筹码",
                    "已零化 {C:attention}#1#{} 张 · {C:chips}+#2#{} 筹码",
                    "{C:red}#3#{}",
                    "{C:inactive}佛罗伦萨曾立法禁用这个数字{}",
                },
            },
            j_unprv_wheat = {
                name = "棋盘麦粒",
                text = {
                    "{C:mult}+#1#{} 倍率，每回合{C:attention}×#2#{}",
                    "达到 {C:attention}#3#{} 时被国库没收：{C:money}+$#4#{}",
                    "{C:inactive}国王以为自己占了便宜{}",
                },
            },
            j_unprv_kaprekar = {
                name = "数字黑洞 6174",
                text = {
                    "{C:attention}#3#{} 张计分牌重排之差 ÷#2#",
                    "转为{C:chips}筹码{}",
                    "打出 6、1、7、4：{X:mult,C:white}X#1#{}",
                    "{C:inactive}所有四位数都逃不进来{}",
                },
            },
            j_unprv_phi = {
                name = "φ · 黄金分割",
                text = {
                    "打出的牌含{C:attention}斐波那契{}连续两项",
                    "（1,2 / 2,3 / 3,5 / 5,8）：{X:mult,C:white}X#1#{}",
                },
            },
            j_unprv_seven77 = {
                name = "777",
                text = {
                    "打出的牌含 {C:attention}#1# 张以上 7{}",
                    "{X:mult,C:white}X#2#{} 且 {C:money}+$#3#{}",
                    "{C:inactive}老虎机的圣音{}",
                },
            },
            j_unprv_point24 = {
                name = "24 点",
                text = {
                    "打出的 {C:attention}#1#{} 张牌能用 +−×÷",
                    "算出 {C:attention}24{}：{X:mult,C:white}X#2#{} 倍率",
                    "{C:inactive}头不用拍，口算就行{}",
                },
            },
            j_unprv_pareto = {
                name = "二八定律",
                text = {
                    "本手牌只打出 {C:attention}1{} 张牌",
                    "{X:mult,C:white}X#1#{} 倍率",
                    "{C:inactive}20% 的牌，干了 80% 的活{}",
                },
            },
            j_unprv_centrallimit = {
                name = "中心极限定理",
                text = {
                    "点数越接近{C:attention}均值 7{} 奖励越高",
                    "7：+#1# · 6/8：+#2# · 5/9：+#3# · 4/10：+#4# 倍率",
                    "{C:inactive}样本多了，世界就是一口钟{}",
                },
            },
            j_unprv_q84 = {
                name = "1984 / 1Q84",
                text = {
                    "{C:inactive}老大哥正在看着你。{}",
                },
            },
            j_unprv_kun = {
                name = "Kun",
                text = {
                    "计分牌含 {C:attention}2{} 和 {C:attention}5{}，",
                    "或单出一张 {C:attention}K{}：练习一次",
                    "每练习一次永久 {X:mult,C:white}X#3#{}",
                    "所有计分手牌都吃到当前倍率",
                    "与 {C:attention}G2 in box{} 同场：额外练习一次",
                    "{C:inactive}练习时长两年半的个.......{}",
                },
            },
            j_unprv_kun_count = {
                name = "Kun",
                text = {
                    "计分牌含 {C:attention}2{} 和 {C:attention}5{}，",
                    "或单出一张 {C:attention}K{}：练习一次",
                    "每练习一次永久 {X:mult,C:white}X#3#{}",
                    "已练习 {C:attention}#1#{} 次 · 当前 {X:mult,C:white}X#2#{}",
                    "所有计分手牌都吃到当前倍率",
                    "与 {C:attention}G2 in box{} 同场：额外练习一次",
                    "{C:inactive}练习时长两年半的个.......{}",
                },
            },
            j_unprv_ramanujan = {
                name = "1729",
                text = {
                    "打出的牌含 {C:attention}1、7、2、9{}",
                    "{X:mult,C:white}X#1#{} 倍率",
                    "{C:inactive}出租车数：两种立方和的相遇{}",
                },
            },
            j_unprv_euler_identity = {
                name = "欧拉恒等式",
                text = {
                    "每张计分 {C:attention}3{}(π)：{X:mult,C:white}X#1#{}",
                    "场上持有 e：{X:mult,C:white}X#2#{}（e^π）",
                    "{C:inactive}e + 3 + A = e^{iπ}+1=0：{X:mult,C:white}X#3#{}",
                },
            },
            j_unprv_wiles = {
                name = "怀尔斯",
                text = {
                    "计分牌含{C:attention}勾股数{}(3,4,5 等)：",
                    "{X:mult,C:white}X#1#{} 倍率",
                    "{C:inactive}费马说写不下，怀尔斯写了 108 页。{}",
                },
            },
            j_unprv_g2inbox = {
                name = "G2 in box",
                text = {
                    "若打出的牌可解{C:attention}鸡兔同笼{}：",
                    "头数=牌数，脚数=点数总和{C:attention}(A=1){}",
                    "兔=(脚−2头)/2：每只兔 {X:mult,C:white}X(1+兔){}",
                    "每只鸡 {C:chips}+#1#{} 筹码",
                    "{C:inactive}G 谐音鸡、2 念 two、in box 是笼子{}",
                },
            },
            j_unprv_chen = {
                name = "陈景润 1+2",
                text = {
                    "持有{C:attention}哥德巴赫猜想{}时：",
                    "其效果升至 {X:mult,C:white}X#3#{}，本卡 {X:mult,C:white}X#1#{}",
                    "且每手牌塞入 {C:attention}1{} 张{C:attention}质数牌{}",
                    "{C:inactive}未持有：{C:mult}+#2#{} 倍率（还在证）{}",
                    "{C:inactive}他把 1+2 证出来了，把 1+1 留给了后来人{}",
                },
            },
            j_unprv_gauss = {
                name = "高斯求和",
                text = {
                    "打出的牌含 {C:attention}A、2、3、4、5{}",
                    "（1+2+3+4+5=15）：",
                    "{C:chips}+#1#{} 筹码，且 {X:mult,C:white}X#2#{} 倍率",
                    "{C:inactive}老师问 1 加到 100，高斯十岁就算完了{}",
                },
            },
            j_unprv_goodstein = {
                name = "古德斯坦定理",
                text = {
                    "每手牌结算时，当前{C:mult}倍率{}变为",
                    "{C:mult}倍率^{倍率}{}（例：X10 → 10^{10}）",
                    "{C:inactive}序列终会归零，只是没人等得到那一天。{}",
                },
            },
            j_unprv_wilson = {
                name = "威尔逊定理",
                text = {
                    "每张{C:attention}计分牌{}使倍率变为",
                    "{X:mult,C:white}X(点数!){}：5!=X120、10!=X3.6e6",
                    "J=X4.0e7、Q=X4.8e8、K(13)!=X6.2e9",
                    "A 按 1! 算（无效果）",
                    "{C:inactive}(p−1)! ≡ −1 (mod p)：阶乘是质数试纸。{}",
                },
            },
            j_unprv_monster = {
                name = "魔群",
                text = {
                    "牌组中每有 {C:attention}#3#{} 张{C:attention}数字牌{}（2~10）",
                    "本卡叠 1 次 {X:mult,C:white}X#4#{}（叠乘）",
                    "当前 {C:attention}#1#{} 张 → {X:mult,C:white}X#2#{}",
                    "{C:inactive}196884 维的怪物，正看着你的牌组。{}",
                },
            },
            j_unprv_weierstrass = {
                name = "魏尔斯特拉斯函数",
                text = {
                    "每张计分 {C:attention}3{}：{X:mult,C:white}X#1#{} 倍率/张",
                    "场上持有 {C:attention}e{}（欧拉）时改为 {X:mult,C:white}X#2#{}",
                    "本手所有{C:attention}计分牌{}重触发 {C:attention}#3#{} 次",
                    "同手打出 {C:attention}3{} 与 {C:attention}A{} 且持有 e：",
                    "再乘 {X:mult,C:white}X#4#{}",
                    "{C:inactive}处处连续，处处不可导。{}",
                },
            },
            j_unprv_vitali = {
                name = "维塔利集",
                text = {
                    "每手牌打出的每张牌，各{C:attention}复制 1 张{}加入牌组",
                    "每有 1 张牌加入牌组，本卡永久",
                    "{X:mult,C:white}+#1#{} 倍率（当前 {X:mult,C:white}X#2#{}）",
                    "{C:attention}激活{}（本局 1 次 · #3#）：",
                    "将牌组中每张牌复制 1 张放入抽牌堆",
                    "{C:inactive}选择公理说：这块集合没有体积。{}",
                },
            },
            j_unprv_galileo = {
                name = "伽利略悖论",
                text = {
                    "小丑栏上限 {C:attention}+#1#{}，手牌上限 {C:attention}+#2#{}",
                    "每次出牌后，手牌中随机 {C:attention}1{} 张牌",
                    "获得{C:dark_edition}多彩{}版本",
                    "{C:inactive}整体和它的真子集一样多，那就全都要。{}",
                },
            },
            j_unprv_bertrand = {
                name = "贝特朗悖论",
                text = {
                    "本局所有{C:attention}概率判定{}必定成功",
                    "（幸运牌、血石、8 球、e 的触发……）",
                    "玻璃碎裂、自毁类判定永不触发",
                    "{C:inactive}答案取决于你怎么选——现在由你来选。{}",
                },
            },
            j_unprv_unproven_chaos = {
                name = "未证混沌",
                text = {
                    "盲注分数不够、本该结束时，{C:attention}不会结束游戏{}：",
                    "随机{C:attention}永久销毁{}场上 1 张其他小丑牌",
                    "（绝不销毁本卡；永恒小丑不受影响）",
                    "若没有其他小丑可销毁，改为随机销毁 1 张{C:attention}消耗牌{}",
                    "两者都没有时，照常游戏结束",
                    "{C:inactive}只要还没被证明是错的，就不算输。{}",
                },
                unlock = {
                    "单局内同时持有 3 张{C:attention}悖论{}小丑",
                },
            },
            j_unprv_variable = {
                name = "变量",
                text = {
                    "商店中每次刷出的{C:attention}小丑牌{}，有 {C:green}#1#%{} 概率",
                    "直接是一张{C:attention}传奇{}小丑（任意传奇）",
                    "{C:inactive}把常量换成变量，答案就不再唯一。{}",
                },
            },
        },
        Tarot = {
            c_unprv_monty = {
                name = "蒙提霍尔问题",
                text = {
                    "获得 {C:attention}1{} 张随机牌",
                    "{C:green}50%{} 概率再获得 {C:attention}1{} 张",
                    "{C:inactive}你换门了吗？{}",
                },
            },
            c_unprv_draft = {
                name = "草稿",
                text = {
                    "高亮 {C:attention}1{} 张手牌后使用",
                    "该牌下一次被打出时，随机变成",
                    "同手{C:attention}其他牌{}的点数",
                    "结算后{C:attention}还原{}",
                    "{C:inactive}字写错了，先这么着。{}",
                },
            },
            c_unprv_entropy = {
                name = "熵增",
                text = {
                    "选择一张{C:attention}小丑{}：随机抽一个倍数",
                    "（{C:attention}1~100{} 的自然数，或极低概率的 {C:attention}0.1{}）",
                    "把它{C:attention}所有数值{}（倍率/筹码/每 N 张",
                    "计数目标等）都乘上这个数——{C:attention}×0.1{} 时",
                    "「每 5 张」会变成「每 0.5 张」",
                    "{C:inactive}宇宙趋向无序，你也不例外{}",
                },
            },
            c_unprv_fourcolor = {
                name = "四色定理 1976",
                text = {
                    "手牌集齐{C:attention}四花色{}时可用：",
                    "随机 {C:attention}1{} 张牌变为{C:dark_edition}多彩版{}",
                },
            },
        },
        Spectral = {
            c_unprv_banach = {
                name = "巴拿赫-塔斯基悖论",
                text = {
                    "销毁 {C:attention}1{} 张手牌",
                    "加入 {C:attention}2{} 张它的完全复制",
                    "{C:inactive}体积不守恒，直觉不作数{}",
                },
            },
            c_unprv_russell = {
                name = "罗素的信",
                text = {
                    "指定 {C:attention}1{} 个小丑失效 {C:attention}1{} 回合",
                    "下一手牌 {X:mult,C:white}X#1#{} 倍率",
                    "{C:inactive}亲爱的弗雷格，很遗憾地通知您……{}",
                },
            },
            c_unprv_counterexample = {
                name = "反例",
                text = {
                    "永久销毁你场上的{C:attention}所有小丑{}（永恒除外）",
                    "生成一张随机{C:attention}悖论{}稀有度小丑",
                    "{C:inactive}推翻一个猜想，只需要一个反例。{}",
                },
            },
        },
        Back = {
            b_unprv_prime = {
                name = "质数牌组",
                text = {
                    "全副仅 {C:attention}24{} 张质数牌",
                    "（2/3/5/7/J/K × 四花色）",
                    "开局自带{C:attention}哥德巴赫猜想{}",
                    "{C:inactive}素数是最孤独的数字。{}",
                },
            },
        },
        Blind = {
            bl_unprv_konigsberg = {
                name = "七桥问题",
                text = {
                    "每种花色本回合",
                    "只能计分一次",
                },
            },
        },
        Other = {
            unprv_notice = {
                name = "被注意到",
                text = {
                    "本回合内，这张牌计分时",
                    "额外获得「注意到」提供的 {X:mult,C:white}X{} 倍率",
                    "{C:inactive}回合结束时移除此标记{}",
                },
            },
            unprv_letter = {
                name = "作废",
                text = {
                    "本回合内，该小丑失效",
                    "{C:inactive}回合结束时解除{}",
                },
            },
            unprv_draft = {
                name = "草稿",
                text = {
                    "下一次被打出时，随机抄同手另一张牌的点数",
                    "{C:inactive}结算后还原，不改变牌组{}",
                },
            },
            unprv_zero = {
                name = "不存在",
                text = {
                    "这张牌永远不计分，",
                    "也不触发「每张计分牌」类效果",
                    "牌型判定中仍可视作任意点数",
                },
            },
            p_unprv_mathpack = {
                name = "数学小丑包",
                text = {
                    "从最多{C:attention}#2#张{C:joker}数学小丑{}中",
                    "选择{C:attention}#1#{}张",
                },
            },
            p_unprv_mega_mathpack = {
                name = "超级数学小丑包",
                text = {
                    "从最多{C:attention}#2#张{C:joker}数学小丑{}中",
                    "选择{C:attention}#1#{}张",
                },
            },
        },
        Voucher = {
            v_unprv_disquisitiones = {
                name = "累加器",
                text = {
                    "每张{C:attention}计分牌{} {C:mult}+#1#{} 倍率（不限点数花色）",
                    "本局每累计计分 {C:attention}#3#{} 张牌，此数值永久 {C:attention}+1{}",
                    "（已累计 {C:attention}#2#/#3#{}）",
                    "{C:inactive}我全都要！{}",
                },
            },
            v_unprv_principia = {
                name = "积积复积积",
                text = {
                    "若打出的牌{C:attention}全部是数字牌{}（2~10）",
                    "本手牌{C:attention}整手结算两遍{}：牌面、小丑",
                    "效果与{C:attention}X 倍率{}都再触发一遍，两遍得分相加",
                    "{C:inactive}积，积，复积积。{}",
                },
            },
            v_unprv_geb = {
                name = "怪圈",
                text = {
                    "每使用一张{C:attention}消耗牌{}后",
                    "重新生成一张{C:attention}相同的消耗牌{}",
                    "塔罗、星球、幻灵与本 mod 消耗牌皆可",
                    "{C:inactive}这，这，这是谁塞给我的？{}",
                },
            },
        },
        Edition = {
            e_unprv_dual = {
                name = "对偶",
                text = {
                    "{C:chips}+筹码{} 与 {C:mult}+倍率{}",
                    "效果互换",
                    "{C:inactive}谁规定筹码不能是倍率？{}",
                },
            },
        },
    },
    misc = {
        labels = {
            k_unprv_paradox = "悖论",
            k_unproven = "unproven",
            unprv_notice = "被注意到",
            unprv_letter = "作废",
            unprv_draft = "草稿",
            unprv_zero = "不存在",
        },
        challenge_names = {
            c_unprv_tour = "未证之旅",
        },
        achievement_names = {
            ach_unprv_q84 = "老大哥在看着",
            ach_unprv_q84_hidden = "？？？",
            ach_unprv_g2inbox = "鸡兔同笼",
            ach_unprv_chain_galois = "群论永生",
            ach_unprv_chain_galois_hidden = "？？？",
            ach_unprv_vn29 = "通用构造器",
            ach_unprv_bernoulli_fields = "一门八杰",
            ach_unprv_maths_win = "数学家集结",
            ach_unprv_e_gate = "e 的极限",
            ach_unprv_mathpack = "数学包收藏家",
        },
        achievement_descriptions = {
            ach_unprv_q84 = "触发 1984 / 1Q84 的隐藏顺序条件",
            ach_unprv_q84_hidden = "？？？",
            ach_unprv_g2inbox = "触发 G2 in box 的解笼条件",
            ach_unprv_chain_galois = "决斗前夜消亡后，群论诞生",
            ach_unprv_chain_galois_hidden = "？？？",
            ach_unprv_vn29 = "冯·诺依曼滚满 29 张复制体",
            ach_unprv_bernoulli_fields = "伯努利家族与菲尔兹奖计数达到 10",
            ach_unprv_maths_win = "单局持有 5 位不同数学家小丑并获胜",
            ach_unprv_e_gate = "满足 e 的商店门槛",
            ach_unprv_mathpack = "累计打开 5 个数学小丑包",
        },
        v_text = {
            ch_c_unprv_tour_start = {
                "开局：{C:attention}菲尔兹奖{} + {C:attention}3{} 张随机负片数学家",
            },
            ch_c_unprv_tour_explore = {
                "其余数学内容请在{C:attention}商店{}与{C:attention}Boss 盲注{}中探索",
            },
        },
        dictionary = {
            k_unprv_conjecturer = "猜想者",
            k_unprv_paradox = "悖论",
            k_unproven = "unproven",
            k_unprv_counterintuitive = "反直觉",
            unprv_chaos_saved = "未证混沌！",
            unprv_e_chips = "筹码^e",
            unprv_e_mult = "倍率^e",
            unprv_irr_pow = "倍率·筹码 ^#1#",
            unprv_margin_used = "已少 #1# 次",
            unprv_vitali_activate = "激活",
            unprv_vitali_ready = "未使用",
            unprv_vitali_spent = "已使用",
            unprv_wlog_title = "将这张牌设为……",
            unprv_wlog_target = "点选点数（2~A）",
            unprv_wlog_hint = "选择一张手牌",
            unprv_wlog_used = "本回合已使用",
            unprv_wlog_done = "已设为",
            unprv_wlog_cancel = "取消",
            unprv_wlog_canceled = "已取消",
            unprv_calabiyau_v0 = "+#1# 籌碼",
            unprv_calabiyau_v1 = "+#1# 倍率",
            unprv_calabiyau_v2 = "X#1# 倍率",
            unprv_calabiyau_v3 = "+$#1#",
            unprv_zero_done = "已令其不存在",
            unprv_zero_already = "这张牌已不存在",
            unprv_entropy_roll = "熵增 ×#1#",
            unprv_entropy_none = "无数字可随机",
            unprv_russell_pending = "信已寄出，逻辑被击穿",
            k_booster_group_p_unprv_mathpack = "数学小丑包",
            k_booster_group_p_unprv_mega_mathpack = "超级数学小丑包",
            unprv_vn_aug_prime = "素数：每张质数牌 +4 倍率",
            unprv_vn_aug_composite = "合数：每张偶数牌 +3 筹码",
            unprv_vn_aug_divide = "整除：每张 A +8 筹码",
            unprv_vn_aug_modulo = "取模：每张 K +8 筹码",
            unprv_vn_aug_limit = "极限：每张计分牌 +2 倍率",
            unprv_vn_aug_deriv = "导数：每张计分牌 +3 筹码",
            unprv_vn_aug_exponent = "指数：首张计分牌 +8 倍率",
            unprv_vn_aug_axiom = "公理：+5 倍率",
            unprv_vn_aug_lemma = "引理：+5 筹码",
            unprv_vn_aug_theorem = "定理：+8 倍率",
            unprv_vn_aug_corollary = "推论：+8 筹码",
            unprv_vn_aug_conjecture = "猜想：50% 概率 +12 倍率",
            unprv_vn_aug_probability = "概率：25% 概率 X2",
            unprv_vn_aug_expectation = "期望：+6 倍率",
            unprv_vn_aug_variance = "方差：随机 +0~15 倍率",
            unprv_vn_aug_chaos = "混沌：随机 X1~X1.5",
            unprv_vn_aug_squeeze = "夹逼：打出 3 张牌时 +10 倍率",
            unprv_vn_aug_bisect = "二分：手牌 ≤2 张时 +15 倍率",
            unprv_vn_aug_matrix = "矩阵：对子时 +12 倍率",
            unprv_vn_aug_determinant = "行列式：葫芦时 +20 倍率",
            unprv_vn_aug_dot = "内积：顺子时 +15 倍率",
            unprv_vn_aug_vector = "向量：同花时 +12 筹码",
            unprv_vn_aug_group = "群论：打出 5 张牌时 +20 倍率",
            unprv_vn_aug_log = "对数：+2 倍率 × 出牌数",
            unprv_vn_aug_induction = "归纳：每手牌 +1 倍率（回合内）",
            unprv_vn_aug_integral = "积分：每手牌 +5 倍率（回合内）",
            unprv_vn_aug_recursion = "递归：每手牌永久 +1 倍率",
            unprv_vn_aug_game = "博弈：本手得分高于上一手时 +12 倍率",
            unprv_vn_aug_proof = "反证：每回合首手 +6 倍率",
            unprv_edvac_none = "未加载",
        },
    },
}
