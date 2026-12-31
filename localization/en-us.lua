return {
    descriptions = {
        Joker = {
            j_unprv_hailstone = {
                name = "Hailstone",
                text = {
                    "Each scoring number card gives",
                    "{C:mult}+#1#{} Mult per step of its {C:attention}3n+1{} sequence",
                    "{C:inactive}Score 2 and 7 together: {X:mult,C:white}X#2#{C:inactive} Mult{}",
                },
            },
            j_unprv_pythagoras = {
                name = "Pythagoras",
                text = {
                    "Each {C:attention}scoring card{} gives",
                    "{C:chips}+rank^#1#{} Chips (A=14: 14^#1#=#2#, K=13: 13^#1#=#3#)",
                    "e.g. 5^#1#=#4#, 7^#1#=#5#",
                    "{C:inactive}All is number.{}",
                },
            },
            j_unprv_riemann = {
                name = "Riemann",
                text = {
                    "After each hand played, gain",
                    "{C:mult}+#1#{} Mult per card in that hand (Riemann sum)",
                    "{C:inactive}The zeros lie on the critical line.{}",
                },
            },
            j_unprv_poincare = {
                name = "Poincare",
                text = {
                    "When you play {C:attention}#3#{} cards: {C:mult}+#1#{} Mult",
                    "{C:inactive}With Perelman: {X:mult,C:white}X#2#{} instead (conjecture proven){}",
                },
            },
            j_unprv_godel = {
                name = "Godel",
                text = {
                    "After each hand, gain {C:mult}+#1#{} Mult",
                    "First time Mult exceeds {C:attention}#2#{}: {X:mult,C:white}X#3#{}",
                    "{C:inactive}This statement is unprovable.{}",
                },
            },
            j_unprv_hilbert = {
                name = "Hilbert's Hotel",
                text = {
                    "{C:attention}+#1#{} Hand Size",
                    "At end of round, if hand is {C:attention}exactly full{},",
                    "a random card gains a {C:dark_edition}random Edition{} (Foil/Holo/Polychrome)",
                    "{C:inactive}Full forever, but always room for one more.{}",
                },
            },
            j_unprv_fields = {
                name = "Fields Medal",
                text = {
                    "For each {C:attention}mathematician{} Joker:",
                    "{C:mult}+#1#{} Mult, {C:chips}+#2#{} Chips",
                    "End of round: {C:money}+$#4#{} each",
                    "Mathematicians: {C:attention}#3#{}",
                    "{C:inactive}The highest honor in mathematics.{}",
                },
            },
            j_unprv_vonneumann = {
                name = "von Neumann",
                text = {
                    "After each hand played, this card copies itself",
                    "as a {C:attention}Negative{} Joker (max {C:attention}29{} total)",
                    "Each copy gains {C:attention}1{} random state augment",
                    "Each augment trigger: this card permanently gains",
                    "{C:mult}+2{} Mult and {C:chips}+29{} Chips",
                    "Total: {C:mult}+#1#{} Mult / {C:chips}+#2#{} Chips",
                    "{C:inactive}The 29-state universal constructor.{}",
                },
            },
            j_unprv_vonneumann_aug = {
                name = "von Neumann",
                text = {
                    "Copies itself each hand (max 29)",
                    "State augment: {C:attention}#1#{}",
                },
            },
            j_unprv_lovelace = {
                name = "Ada Lovelace",
                text = {
                    "{C:mult}+#1#{} Mult per hand",
                    "If {C:attention}von Neumann{} is held, turn his total Mult M",
                    "into {X:mult,C:white}X(#2#^M){} Mult for this hand",
                    "{C:inactive}She wrote programs for a machine that never existed. A century later, it did.{}",
                },
            },
            j_unprv_attention = {
                name = "Attention Is All You Need",
                text = {
                    "When another {C:attention}Joker{} triggers: {C:chips}+Chips{} (Jokers+hand), {C:mult}+#1#×(1+hands left){}",
                    "{C:inactive}Self-attention: every position attends to all positions, O(n²){}",
                    "{C:inactive}Vaswani et al., NeurIPS 2017{}",
                },
            },
            j_unprv_edvac = {
                name = "EDVAC",
                text = {
                    "At the start of each round, load a random Joker's",
                    "program and {C:attention}copy its effect{} this round",
                    "Current program: {C:attention}#1#{}",
                    "{C:inactive}Electronic Discrete Variable Automatic Computer, birthplace of the stored program.{}",
                },
            },
            j_unprv_twoseven = {
                name = "22/7",
                text = {
                    "If scored hand contains {C:attention}2{} and {C:attention}7{}: {X:mult,C:white}X#1#{}",
                    "Each round, {C:attention}#2#%{} chance to be surpassed and destroyed",
                    "When destroyed, {C:attention}Zu's Ratio{} enters the shop",
                    "{C:inactive}Good enough for centuries.{}",
                },
            },
            j_unprv_sqrt2 = {
                name = "√2",
                text = {
                    "Each scoring {C:attention}2{}: {X:mult,C:white}X#1#{}",
                    "Each round, {C:attention}#2#%{} chance to be thrown into the sea",
                    "When destroyed, generates the {C:attention}Age of Irrationals{}",
                    "{C:inactive}They threw me into the sea.{}",
                },
            },
            j_unprv_irrational = {
                name = "Age of Irrationals",
                text = {
                    "Played {C:attention}odd{} cards no longer score",
                    "For each {C:attention}odd{} card in your deck,",
                    "even scoring cards raise their Mult & Chips",
                    "to the {C:attention}#3#{} power once more",
                    "Current exponent: {X:mult,C:white}^#1#{} (#2# odd cards)",
                    "{C:inactive}But the number survived.{}",
                },
            },
            j_unprv_group_theory = {
                name = "Group Theory",
                text = {
                    "For every {C:attention}#1#{} {C:attention}number cards{} (2~10)",
                    "in your deck, gain {X:mult,C:white}X#4#{} Mult (stacking)",
                    "Current stacks: {C:attention}#2#{} → {X:mult,C:white}X#3#{}",
                    "{C:inactive}He died. Group theory lived.{}",
                },
            },
            j_unprv_newton = {
                name = "Newton",
                text = {
                    "Gain {X:mult,C:white}X#2#{} Mult permanently each hand",
                    "Currently {X:mult,C:white}X#1#{} Mult",
                    "{C:inactive}Halved while Leibniz is held{}",
                    "{C:inactive}I only picked up pebbles on the shore.{}",
                },
            },
            j_unprv_leibniz = {
                name = "Leibniz",
                text = {
                    "Gain {C:chips}+#2#{} Chips permanently each hand",
                    "Currently {C:chips}+#1#{} Chips",
                    "{C:inactive}Halved while Newton is held{}",
                    "{C:inactive}∫ and d, both from my hand.{}",
                },
            },
            j_unprv_bernoulli = {
                name = "The Bernoullis",
                text = {
                    "A different Bernoulli takes over each round",
                    "{C:inactive}You can never tell which one it is today.{}",
                },
            },
            j_unprv_bernoulli_jacob = {
                name = "The Bernoullis",
                text = {
                    "Today: {C:attention}Jacob Bernoulli{}",
                    "{C:mult}+#1#{} Mult each hand",
                    "{C:inactive}You can never tell which one it is today.{}",
                },
            },
            j_unprv_bernoulli_johann = {
                name = "The Bernoullis",
                text = {
                    "Today: {C:attention}Johann Bernoulli{}",
                    "If this hand scores {C:attention}0{}, recompute: {C:chips}+#3#{}",
                    "{C:inactive}You can never tell which one it is today.{}",
                },
            },
            j_unprv_bernoulli_daniel = {
                name = "The Bernoullis",
                text = {
                    "Today: {C:attention}Daniel Bernoulli{}",
                    "{C:green}50%{} chance {X:mult,C:white}X#2#{}, otherwise {X:mult,C:white}X#4#{}",
                    "{C:inactive}You can never tell which one it is today.{}",
                },
            },
            j_unprv_green_tao = {
                name = "Green-Tao Theorem",
                text = {
                    "{C:attention}3+{} prime cards in arithmetic progression",
                    "(e.g. 3,5,7 / 3,7,J): {X:mult,C:white}X#1#{}",
                    "{C:inactive}He proved it at 29.{}",
                },
            },
            j_unprv_goldbach = {
                name = "Goldbach",
                text = {
                    "If two {C:attention}prime{} cards in your played hand",
                    "sum to another {C:attention}even{} card: {X:mult,C:white}X#1#{} Mult",
                    "{C:inactive}Primes: 2/3/5/7/J · Evens: 4/6/8/10/Q/A{}",
                    "{C:inactive}Every even number > 2 is two primes meeting.{}",
                },
            },
            j_unprv_catalan = {
                name = "Catalan",
                text = {
                    "If your played hand contains {C:attention}8{} and {C:attention}9{}:",
                    "{X:mult,C:white}X#1#{} Mult",
                    "{C:inactive}2^3 and 3^2, the only consecutive powers{}",
                },
            },
            j_unprv_shannon = {
                name = "Shannon Entropy",
                text = {
                    "{C:mult}+#1#{} Mult for each",
                    "{C:attention}distinct rank{} in played hand",
                },
            },
            j_unprv_binary = {
                name = "Binary",
                text = {
                    "Scoring {C:attention}even{} cards: {C:chips}Chips x#1#{} (left shift)",
                    "Scoring {C:attention}odd{} cards: {C:mult}+#2#{} Mult",
                    "{C:inactive}Everything is bits.{}",
                },
            },
            j_unprv_symmetry = {
                name = "By Symmetry",
                text = {
                    "If your played cards form a {C:attention}palindrome{} ({C:attention}#2#+{} cards)",
                    "(e.g. 5, 8, 3, 8, 5): {X:mult,C:white}X#1#{} Mult",
                },
            },
            j_unprv_oneten = {
                name = "1+1=10",
                text = {
                    "If your played hand has {C:attention}#1#+ Aces{}:",
                    "each Ace gives {C:chips}+#2#{} Chips",
                    "{C:inactive}There are 10 kinds of people{}",
                },
            },
            j_unprv_nines = {
                name = "0.999... = 1",
                text = {
                    "If every played card is a {C:attention}9{}: {C:chips}+#1#{} Chips",
                    "{C:inactive}It's a theorem. Deal with it.{}",
                },
            },
            j_unprv_seventythree = {
                name = "73",
                text = {
                    "If your played hand contains {C:attention}7{} and {C:attention}3{}:",
                    "{X:mult,C:white}X#1#{} Mult",
                    "{C:inactive}73 is the best number{}",
                },
            },
            j_unprv_zuratio = {
                name = "Zu's Ratio",
                text = {
                    "If your played hand contains {C:attention}3{}, {C:attention}5{} and {C:attention}Ace{}:",
                    "{X:mult,C:white}X#1#{} Mult",
                    "{C:inactive}355/113, a millennium ahead{}",
                },
            },
            j_unprv_euler = {
                name = "e",
                text = {
                    "With {C:attention}#1#/played cards{} chance, raise",
                    "{C:chips}Chips{} or {C:mult}Mult{} to the power of {C:attention}#1#{}",
                    "then multiply by {C:attention}played cards{}",
                    "{C:inactive}2/7/A/8 guarantees; enters shop after $27 total interest{}",
                    "{C:inactive}lim(1+1/n)ⁿ, ever closer to god{}",
                },
            },
            j_unprv_seven77 = {
                name = "777",
                text = {
                    "If your played hand has {C:attention}#1#+ sevens{}:",
                    "{X:mult,C:white}X#2#{} and {C:money}+$#3#{}",
                },
            },
            j_unprv_oddeven = {
                name = "Odd to Even",
                text = {
                    "Up to {C:attention}#2#{} odd cards in your first hand",
                    "of each round gain +{C:attention}1{} rank (odds guaranteed if in deck)",
                    "gains {C:money}+$#1#{} sell value per transformed card",
                    "{C:inactive}Odd changes, even stays - check the quadrant.{}",
                },
            },
            j_unprv_phi = {
                name = "phi - Golden Ratio",
                text = {
                    "If your played hand has {C:attention}consecutive Fibonacci{} ranks",
                    "(1,2 / 2,3 / 3,5 / 5,8): {X:mult,C:white}X#1#{} Mult",
                },
            },
            j_unprv_montecarlo = {
                name = "Monte Carlo",
                text = {
                    "Randomly darts to estimate {C:attention}pi{} each hand",
                    "closer estimate = higher Mult (up to {X:mult,C:white}X#1#{})",
                    "{C:inactive}Calculating pi in a casino. On theme.{}",
                },
            },
            j_unprv_point24 = {
                name = "24 Game",
                text = {
                    "If #1# of your played cards can make",
                    "{C:attention}24{} with +-x/: {X:mult,C:white}X#2#{} Mult",
                },
            },
            j_unprv_pareto = {
                name = "Pareto",
                text = {
                    "If you play exactly {C:attention}1{} card:",
                    "{X:mult,C:white}X#1#{} Mult",
                    "{C:inactive}20% of the cards do 80% of the work.{}",
                },
            },
            j_unprv_centrallimit = {
                name = "Central Limit Theorem",
                text = {
                    "Ranks closer to the {C:attention}mean (7){} give more Mult",
                    "7: +#1#, 6/8: +#2#, 5/9: +#3#, 4/10: +#4#",
                    "{C:inactive}With enough samples, the world is a bell curve.{}",
                },
            },
            j_unprv_q84 = {
                name = "1984 / 1Q84",
                text = {
                    "{C:inactive}Big Brother is watching you.{}",
                },
            },
            j_unprv_kun = {
                name = "Kun",
                text = {
                    "Scoring hand contains {C:attention}2{} and {C:attention}5{},",
                    "or a lone {C:attention}K{}: practice once",
                    "Each practice permanently {X:mult,C:white}X#3#{}",
                    "All scoring hands gain the current multiplier",
                    "With {C:attention}G2 in box{}: practice one extra time",
                    "{C:inactive}An individual trainee with two and a half years of practice.......{}",
                },
            },
            j_unprv_kun_count = {
                name = "Kun",
                text = {
                    "Scoring hand contains {C:attention}2{} and {C:attention}5{},",
                    "or a lone {C:attention}K{}: practice once",
                    "Each practice permanently {X:mult,C:white}X#3#{}",
                    "Practiced {C:attention}#1#{} times · current {X:mult,C:white}X#2#{}",
                    "All scoring hands gain the current multiplier",
                    "With {C:attention}G2 in box{}: practice one extra time",
                    "{C:inactive}An individual trainee with two and a half years of practice.......{}",
                },
            },
            j_unprv_ramanujan = {
                name = "1729",
                text = {
                    "If your played hand contains {C:attention}1, 7, 2, 9{}:",
                    "{X:mult,C:white}X#1#{} Mult",
                    "{C:inactive}The taxicab number: two cubes, two ways.{}",
                },
            },
            j_unprv_euler_identity = {
                name = "Euler's Identity",
                text = {
                    "Each scoring {C:attention}3{} (pi): {X:mult,C:white}X#1#{} Mult",
                    "While holding e: {X:mult,C:white}X#2#{} (e^pi)",
                    "{C:inactive}e + 3 + A = e^{i*pi}+1=0: {X:mult,C:white}X#3#{} Mult",
                },
            },
            j_unprv_heatdeath = {
                name = "Heat Death",
                text = {
                    "First hand each round gains a random",
                    "{X:mult,C:white}X#1#{}-{X:mult,C:white}X#2#{} Mult, ×#3#",
                    "each hand after (min {X:mult,C:white}X1{})",
                    "{C:inactive}All temperature differences will fade.{}",
                },
            },
            j_unprv_wheat = {
                name = "Wheat on Chessboard",
                text = {
                    "{C:mult}+#1#{} Mult, {C:attention}×#2#{} each round",
                    "at {C:attention}#3#{} it is seized: {C:money}+$#4#{}",
                    "{C:inactive}The king thought he got a deal.{}",
                },
            },
            j_unprv_margin = {
                name = "Fermat's Margin",
                text = {
                    "Each time your {C:attention}discards + hands{} left drops",
                    "{C:attention}1{} below the value at blind selection:",
                    "gain {C:chips}+#1#{} Chips and",
                    "{C:mult}+used^(#2# + used×#3#){} Mult",
                    "Used this round: {C:attention}#4#{}",
                    "This hand: {C:chips}+#5#{} Chips, {C:mult}+#6#{} Mult",
                    "{C:inactive}I have a truly marvelous proof, but this margin is too narrow.{}",
                },
            },
            j_unprv_wiles = {
                name = "Wiles",
                text = {
                    "If your played hand contains a {C:attention}Pythagorean triple{}:",
                    "{X:mult,C:white}X#1#{} Mult",
                    "{C:inactive}Fermat couldn't fit it; Wiles wrote 108 pages.{}",
                },
            },
            j_unprv_g2inbox = {
                name = "G2 in box",
                text = {
                    "If your played hand solves the {C:attention}chickens & rabbits{} puzzle:",
                    "heads = cards played, feet = total ranks {C:attention}(A=1){}",
                    "rabbits = (feet - 2*heads)/2: each rabbit {X:mult,C:white}X(1+rabbit){}",
                    "each chicken {C:chips}+#1#{} Chips",
                    "{C:inactive}G (ji = chicken) + 2 (two = tu = rabbit) + in box = the cage.{}",
                },
            },
            j_unprv_chen = {
                name = "Chen 1+2",
                text = {
                    "While holding {C:attention}Goldbach{}:",
                    "it rises to {X:mult,C:white}X#3#{}, this Joker {X:mult,C:white}X#1#{},",
                    "and each hand adds {C:attention}1{} {C:attention}prime{} card to your hand",
                    "{C:inactive}Without it: {C:mult}+#2#{} Mult (still proving){}",
                    "{C:inactive}He proved 1+2; he left 1+1 for those after him.{}",
                },
            },
            j_unprv_gauss = {
                name = "Gauss Sum",
                text = {
                    "If your played hand contains {C:attention}A, 2, 3, 4, 5{}",
                    "(1+2+3+4+5=15):",
                    "{C:chips}+#1#{} Chips and {X:mult,C:white}X#2#{} Mult",
                    "{C:inactive}Sum 1 to 100? Gauss did it at age ten.{}",
                },
            },
            j_unprv_galois = {
                name = "Galois' Last Night",
                text = {
                    "If you only have {C:attention}1{} hand left:",
                    "this hand gains {X:mult,C:white}X#1#{} Mult",
                    "{C:inactive}I have no time.{}",
                },
            },
            j_unprv_zhang = {
                name = "Zhang's Seven Years",
                text = {
                    "Dormant for {C:attention}#1#/#2#{} rounds, no effect",
                    "When complete: gain {C:attention}#3#{} {C:dark_edition}Negative{} Legendary Jokers",
                    "and {C:attention}#4#{} {C:dark_edition}Negative{} Consumables (once)",
                    "{C:inactive}Seven years of silence, then a world-shaking paper.{}",
                },
            },
            j_unprv_zhang_awake = {
                name = "Zhang's Seven Years",
                text = {
                    "{C:attention}Dormancy over{}: payoff granted once",
                    "This Joker is spent",
                    "{C:inactive}Seven years of silence, then a world-shaking paper.{}",
                },
            },
            j_unprv_maxwell = {
                name = "Maxwell's Demon",
                text = {
                    "If your {C:attention}#1#{} scoring cards are strictly",
                    "{C:attention}monotonic{} in rank (up or down):",
                    "{X:mult,C:white}X#2#{} Mult",
                    "{C:inactive}It sits at the gate, letting only the fast through.{}",
                },
            },
            j_unprv_notice = {
                name = "Notice That...",
                text = {
                    "Each round, randomly {C:attention}notice{} 1 card",
                    "in your hand. It scores {X:mult,C:white}X#1#{} this round",
                    "{C:inactive}Notice: this card can win.{}",
                },
            },
            j_unprv_kaprekar = {
                name = "6174",
                text = {
                    "Rearrange your {C:attention}#3#{} scoring cards:",
                    "descending - ascending, {C:chips}÷#2#{} Chips",
                    "Play 6, 1, 7, 4: {X:mult,C:white}X#1#{} Mult",
                    "{C:inactive}Every 4-digit number falls into the hole.{}",
                },
            },
            j_unprv_wlog = {
                name = "WLOG",
                text = {
                    "Once per round: {C:attention}click this joker{}, then click",
                    "a card in hand to {C:attention}set its rank{} to any value",
                    "{C:inactive}WLOG, this card is a K.{}",
                    "{C:red}#1#{}",
                },
            },
            j_unprv_perelman = {
                name = "Perelman",
                text = {
                    "{C:attention}Cannot be sold{}",
                    "Interest and skipped blind rewards are refused:",
                    "each {C:money}$1{} → {C:mult}+#3#{} Mult",
                    "Refuse {C:money}$#4#{} total → {X:mult,C:white}X#5#{} Mult",
                    "Refused {C:money}$#1#{} · {C:mult}+#2#{} Mult",
                    "{C:inactive}I don't need to be recognized.{}",
                },
            },
            j_unprv_calabiyau = {
                name = "Calabi–Yau Manifold",
                text = {
                    "Each round, rotate to a new \"view\":",
                    "{C:chips}+#2#{} Chips → {C:mult}+#3#{} Mult → {X:mult,C:white}X#4#{} Mult → {C:money}+$#5#{}",
                    "Current view: #1#",
                    "「落花人獨立，微雨燕雙飛。」",
                },
            },
            j_unprv_zero = {
                name = "Zero",
                text = {
                    "Once per round: {C:attention}click this joker{}, then click",
                    "a card in hand to make it {C:attention}nonexistent{}:",
                    "counts as {C:attention}any rank{} for hand type, never scores",
                    "Each zeroed card: permanent {C:chips}+#4#{} Chips",
                    "Zeroed {C:attention}#1#{} · {C:chips}+#2#{} Chips",
                    "{C:red}#3#{}",
                    "{C:inactive}Florence once banned this number by law.{}",
                },
            },
            j_unprv_goodstein = {
                name = "Goodstein's Theorem",
                text = {
                    "Each hand scored: current {C:mult}Mult{} becomes",
                    "{C:mult}Mult^Mult{} (e.g. X10 → 10^{10})",
                    "{C:inactive}The sequence always hits zero. Nobody lives long enough to see it.{}",
                },
            },
            j_unprv_wilson = {
                name = "Wilson's Theorem",
                text = {
                    "Each {C:attention}scoring card{} gives",
                    "{X:mult,C:white}X(rank!){}: 5!=X120, 10!=X3.6e6",
                    "J=X4.0e7, Q=X4.8e8, K(13)!=X6.2e9",
                    "A counts as 1! (no effect)",
                    "{C:inactive}(p−1)! ≡ −1 (mod p): factorial is a primality test.{}",
                },
            },
            j_unprv_monster = {
                name = "Monster Group",
                text = {
                    "For every {C:attention}#3#{} number card (2~10) in your deck:",
                    "this Joker gains {X:mult,C:white}X#4#{} (multiplicative)",
                    "Now {C:attention}#1#{} cards → {X:mult,C:white}X#2#{}",
                    "{C:inactive}A 196884-dimensional monster is watching your deck.{}",
                },
            },
            j_unprv_weierstrass = {
                name = "Weierstrass Function",
                text = {
                    "Each scoring {C:attention}3{}: {X:mult,C:white}X#1#{} Mult",
                    "With {C:attention}e{} (Euler) on the field: {X:mult,C:white}X#2#{}",
                    "All {C:attention}scoring cards{} retrigger {C:attention}#3#{} times",
                    "Play {C:attention}3{} and {C:attention}A{} with e:",
                    "an extra {X:mult,C:white}X#4#{}",
                    "{C:inactive}Continuous everywhere, differentiable nowhere.{}",
                },
            },
            j_unprv_vitali = {
                name = "Vitali Set",
                text = {
                    "Each card played is {C:attention}duplicated{} into",
                    "your deck permanently",
                    "Each card added to your deck: this Joker",
                    "permanently gains {X:mult,C:white}+#1#{} Mult (now {X:mult,C:white}X#2#{})",
                    "{C:attention}Activate{} (once per run · #3#):",
                    "copy every card in your deck into your draw pile",
                    "{C:inactive}The Axiom of Choice says: this set has no volume.{}",
                },
            },
            j_unprv_galileo = {
                name = "Galileo's Paradox",
                text = {
                    "{C:attention}+#1#{} Joker slots, {C:attention}+#2#{} hand size",
                    "Each hand played, a random card in hand",
                    "gains a {C:dark_edition}Polychrome{} edition",
                    "{C:inactive}The whole is as large as its proper part — so take it all.{}",
                },
            },
            j_unprv_bertrand = {
                name = "Bertrand's Paradox",
                text = {
                    "All {C:attention}probability checks{} this run succeed",
                    "(Lucky Cards, Bloodstone, 8 Ball, e triggers...)",
                    "Self-destructive rolls never trigger",
                    "{C:inactive}The answer depends on how you choose — now you choose.{}",
                },
            },
            j_unprv_unproven_chaos = {
                name = "Unproven Chaos",
                text = {
                    "When you fall short of the Blind and the run would end, {C:attention}it doesn't{}:",
                    "randomly and {C:attention}permanently destroy{} 1 other Joker",
                    "(never itself; Eternal Jokers are spared)",
                    "If there is no other Joker to destroy, randomly destroy 1 {C:attention}Consumable{} instead",
                    "If neither exists, the run ends as usual",
                    "{C:inactive}If nobody has disproved you yet, you haven't lost.{}",
                },
                unlock = {
                    "Hold 3 {C:attention}Paradox{} Jokers at once in a single run",
                },
            },
            j_unprv_variable = {
                name = "Variable",
                text = {
                    "Each {C:attention}Joker{} rolled in the shop has a {C:green}#1#%{} chance",
                    "to be a {C:attention}Legendary{} Joker (any Legendary)",
                    "{C:inactive}Turn a constant into a variable and the answer is no longer unique.{}",
                },
            },
        },
        Tarot = {
            c_unprv_entropy = {
                name = "Entropy",
                text = {
                    "Select a {C:attention}Joker{}: roll a random multiplier",
                    "({C:attention}1~100{} natural numbers, or a rare {C:attention}0.1{})",
                    "and multiply {C:attention}all of its numbers{} by it",
                    "(Mult, Chips, per-N count targets, etc.) — {C:attention}×0.1{} turns",
                    "\"every 5 cards\" into \"every 0.5 cards\"",
                    "{C:inactive}The universe tends toward disorder. You are no exception.{}",
                },
            },
            c_unprv_fourcolor = {
                name = "Four Color Theorem 1976",
                text = {
                    "Usable when your hand has {C:attention}all four suits{}:",
                    "randomly turn {C:attention}1{} card into a {C:dark_edition}Polychrome{}",
                },
            },
            c_unprv_monty = {
                name = "Monty Hall Problem",
                text = {
                    "Add {C:attention}1{} random card to your hand",
                    "{C:green}50%{} chance to add {C:attention}1{} more",
                    "{C:inactive}Do you switch?{}",
                },
            },
            c_unprv_draft = {
                name = "Draft",
                text = {
                    "Use on {C:attention}1{} card in your hand",
                    "The next time it is played, it randomly becomes",
                    "the rank of another card in that hand",
                    "Reverts after scoring",
                    "{C:inactive}Scribbled, but good enough for now.{}",
                },
            },
        },
        Spectral = {
            c_unprv_banach = {
                name = "Banach-Tarski Paradox",
                text = {
                    "Destroy {C:attention}1{} card in your hand",
                    "Add {C:attention}2{} exact copies of it",
                    "{C:inactive}Volume is not conserved. Intuition does not apply.{}",
                },
            },
            c_unprv_russell = {
                name = "Russell's Letter",
                text = {
                    "Make {C:attention}1{} Joker fail for {C:attention}1{} round",
                    "Your next hand: {X:mult,C:white}X#1#{} Mult",
                    "{C:inactive}Dear Frege, regrettably I must inform you...{}",
                },
            },
            c_unprv_counterexample = {
                name = "Counterexample",
                text = {
                    "Permanently destroy all your {C:attention}Jokers{} (except Eternal)",
                    "Create a random {C:attention}Paradox{} Joker",
                    "{C:inactive}To refute a conjecture, all you need is one counterexample.{}",
                },
            },
        },
        Back = {
            b_unprv_prime = {
                name = "Prime Deck",
                text = {
                    "Only {C:attention}24{} prime cards",
                    "(2/3/5/7/J/K × four suits)",
                    "Start with {C:attention}Goldbach's Conjecture{}",
                    "{C:inactive}Primes are the loneliest numbers.{}",
                },
            },
        },
        Blind = {
            bl_unprv_konigsberg = {
                name = "The Seven Bridges",
                text = {
                    "Each suit can only score",
                    "once per round",
                },
            },
        },
        Other = {
            unprv_notice = {
                name = "Noticed",
                text = {
                    "This round, this card scores with",
                    "the {X:mult,C:white}X{} Mult bonus from Noticed",
                    "{C:inactive}Removed at end of round{}",
                },
            },
            unprv_letter = {
                name = "Voided",
                text = {
                    "This Joker is disabled for this round",
                    "{C:inactive}Cleared at end of round{}",
                },
            },
            unprv_draft = {
                name = "Draft",
                text = {
                    "When next played, copies the rank",
                    "of a random other card in the played hand",
                    "{C:inactive}Reverts after scoring; the deck is unchanged{}",
                },
            },
            unprv_zero = {
                name = "Nonexistent",
                text = {
                    "This card never scores and never triggers",
                    "\"each scoring card\" effects",
                    "Still counts as any rank for poker hands",
                },
            },
            p_unprv_mathpack = {
                name = "Math Joker Pack",
                text = {
                    "Choose {C:attention}#1#{} of up to",
                    "{C:attention}#2#{} {C:joker}Math Jokers{}",
                },
            },
            p_unprv_mega_mathpack = {
                name = "Mega Math Joker Pack",
                text = {
                    "Choose {C:attention}#1#{} of up to",
                    "{C:attention}#2#{} {C:joker}Math Jokers{}",
                },
            },
        },
        Voucher = {
            v_unprv_disquisitiones = {
                name = "Accumulator",
                text = {
                    "Each scoring card: {C:mult}+#1#{} Mult (any rank or suit)",
                    "Every {C:attention}#3#{} cards scored this run permanently adds {C:attention}+1{}",
                    "({C:attention}#2#/#3#{} so far)",
                    "{C:inactive}I want it all!{}",
                },
            },
            v_unprv_principia = {
                name = "Ji Ji Fu Ji Ji",
                text = {
                    "If every played card is a {C:attention}number card{} (2~10),",
                    "the whole hand {C:attention}scores twice{}: cards, Jokers",
                    "and {C:attention}X-multipliers{} all trigger again",
                    "{C:inactive}Integrate, integrate, integrate again.{}",
                },
            },
            v_unprv_geb = {
                name = "Strange Loop",
                text = {
                    "After each {C:attention}consumable{} used,",
                    "regenerate a {C:attention}copy of itself{}",
                    "Works for Tarot, Planet, Spectral and mod consumables",
                    "{C:inactive}W-w-who slipped this to me?{}",
                },
            },
        },
    },
    misc = {
        labels = {
            k_unprv_paradox = "Paradox",
            k_unproven = "unproven",
            unprv_notice = "Noticed",
            unprv_letter = "Voided",
            unprv_draft = "Draft",
            unprv_zero = "Nonexistent",
        },
        challenge_names = {
            c_unprv_tour = "The Unproven Journey",
        },
        achievement_names = {
            ach_unprv_q84 = "Big Brother Is Watching",
            ach_unprv_q84_hidden = "???",
            ach_unprv_g2inbox = "Chicken & Rabbit in a Box",
            ach_unprv_chain_galois = "Group Theory Lives",
            ach_unprv_chain_galois_hidden = "???",
            ach_unprv_vn29 = "Universal Constructor",
            ach_unprv_bernoulli_fields = "Eight in One Family",
            ach_unprv_maths_win = "Math Team",
            ach_unprv_e_gate = "The Limit of e",
            ach_unprv_mathpack = "Pack Collector",
        },
        achievement_descriptions = {
            ach_unprv_q84 = "Trigger 1984 / 1Q84's hidden sequence",
            ach_unprv_q84_hidden = "???",
            ach_unprv_g2inbox = "Solve G2 in box's cage puzzle",
            ach_unprv_chain_galois = "Group theory is born from Galois's death",
            ach_unprv_chain_galois_hidden = "???",
            ach_unprv_vn29 = "Fill von Neumann's swarm to 29 copies",
            ach_unprv_bernoulli_fields = "Reach a Fields Medal count of 10 with the Bernoullis",
            ach_unprv_maths_win = "Win a run with 5 different mathematician Jokers",
            ach_unprv_e_gate = "Unlock e's shop gate",
            ach_unprv_mathpack = "Open 5 Math Joker Packs in total",
        },
        v_text = {
            ch_c_unprv_tour_start = {
                "Start: {C:attention}Fields Medal{} + {C:attention}3{} random negative Mathematician Jokers",
            },
            ch_c_unprv_tour_explore = {
                "Explore the rest of the math in {C:attention}shops{} and {C:attention}Boss blinds{}",
            },
        },
        dictionary = {
            k_unproven = "unproven",
            unprv_chaos_saved = "Unproven Chaos!",
            unprv_e_chips = "Chips^e",
            unprv_e_mult = "Mult^e",
            unprv_irr_pow = "Mult & Chips ^#1#",
            unprv_margin_used = "#1# used",
            unprv_vitali_activate = "Activate",
            unprv_vitali_ready = "ready",
            unprv_vitali_spent = "used",
            unprv_wlog_title = "Set this card to...",
            unprv_wlog_target = "Pick a rank (2~A)",
            unprv_wlog_hint = "Select a card in hand",
            unprv_wlog_used = "Already used this round",
            unprv_wlog_done = "Set to",
            unprv_wlog_cancel = "Cancel",
            unprv_wlog_canceled = "Cancelled",
            unprv_calabiyau_v0 = "+#1# Chips",
            unprv_calabiyau_v1 = "+#1# Mult",
            unprv_calabiyau_v2 = "X#1# Mult",
            unprv_calabiyau_v3 = "+$#1#",
            unprv_zero_done = "Made it nonexistent",
            unprv_zero_already = "Already nonexistent",
            unprv_entropy_roll = "Entropy ×#1#",
            unprv_entropy_none = "Nothing to scramble",
            unprv_russell_pending = "Letter sent. Logic is broken.",
            k_booster_group_p_unprv_mathpack = "Math Joker Pack",
            k_booster_group_p_unprv_mega_mathpack = "Mega Math Joker Pack",
            unprv_vn_aug_prime = "Prime: +4 Mult per prime card",
            unprv_vn_aug_composite = "Composite: +3 Chips per even card",
            unprv_vn_aug_divide = "Divisibility: +8 Chips per Ace",
            unprv_vn_aug_modulo = "Modulo: +8 Chips per King",
            unprv_vn_aug_limit = "Limit: +2 Mult per scoring card",
            unprv_vn_aug_deriv = "Derivative: +3 Chips per scoring card",
            unprv_vn_aug_exponent = "Exponent: first scoring card +8 Mult",
            unprv_vn_aug_axiom = "Axiom: +5 Mult",
            unprv_vn_aug_lemma = "Lemma: +5 Chips",
            unprv_vn_aug_theorem = "Theorem: +8 Mult",
            unprv_vn_aug_corollary = "Corollary: +8 Chips",
            unprv_vn_aug_conjecture = "Conjecture: 50% chance +12 Mult",
            unprv_vn_aug_probability = "Probability: 25% chance X2",
            unprv_vn_aug_expectation = "Expectation: +6 Mult",
            unprv_vn_aug_variance = "Variance: +0~15 Mult at random",
            unprv_vn_aug_chaos = "Chaos: random X1~X1.5",
            unprv_vn_aug_squeeze = "Squeeze: +10 Mult when playing 3 cards",
            unprv_vn_aug_bisect = "Bisection: +15 Mult when playing 2 or fewer",
            unprv_vn_aug_matrix = "Matrix: +12 Mult on Pair",
            unprv_vn_aug_determinant = "Determinant: +20 Mult on Full House",
            unprv_vn_aug_dot = "Dot Product: +15 Mult on Straight",
            unprv_vn_aug_vector = "Vector: +12 Chips on Flush",
            unprv_vn_aug_group = "Group: +20 Mult when playing 5 cards",
            unprv_vn_aug_log = "Logarithm: +2 Mult per card played",
            unprv_vn_aug_induction = "Induction: +1 Mult per hand (this round)",
            unprv_vn_aug_integral = "Integral: +5 Mult per hand (this round)",
            unprv_vn_aug_recursion = "Recursion: +1 Mult per hand (permanent)",
            unprv_vn_aug_game = "Game Theory: +12 Mult if this hand beats the last",
            unprv_vn_aug_proof = "Contradiction: +6 Mult on first hand of round",
            unprv_edvac_none = "Not loaded",
        },
    },
}
