import Foundation

struct MockData {
    // MARK: - Quotes (20 条名句)
    static let quotes: [Quote] = [
        Quote(
            id: "1",
            content: "天行健，君子以自强不息",
            author: "《周易》",
            theme: "励志",
            difficulty: .junior,
            background: "此句出自《周易·乾卦·象传》，意思是天体运行刚健有力，君子应效法天道，自强不息。",
            hotness: 95
        ),
        Quote(
            id: "2",
            content: "己所不欲，勿施于人",
            author: "《论语·颜渊》",
            theme: "道德",
            difficulty: .primary,
            background: "孔子回答弟子仲弓的问题时说的话，意思是自己不想要的东西，就不要强加给别人。",
            hotness: 88
        ),
        Quote(
            id: "3",
            content: "路漫漫其修远兮，吾将上下而求索",
            author: "屈原《离骚》",
            theme: "探索",
            difficulty: .senior,
            background: "屈原表达了自己追求真理、不断探索的决心。",
            hotness: 92
        ),
        Quote(
            id: "4",
            content: "读书破万卷，下笔如有神",
            author: "杜甫《奉赠韦左丞丈二十二韵》",
            theme: "学习",
            difficulty: .junior,
            background: "形容博览群书，写作文思敏捷。",
            hotness: 85
        ),
        Quote(
            id: "5",
            content: "海内存知己，天涯若比邻",
            author: "王勃《送杜少府之任蜀州》",
            theme: "友情",
            difficulty: .junior,
            background: "只要四海之内有知心朋友，即使远在天涯，也如同近在咫尺。",
            hotness: 90
        ),
        Quote(
            id: "6",
            content: "人生自古谁无死，留取丹心照汗青",
            author: "文天祥《过零丁洋》",
            theme: "爱国",
            difficulty: .senior,
            background: "表达了诗人为国捐躯、以死明志的决心。",
            hotness: 93
        ),
        Quote(
            id: "7",
            content: "会当凌绝顶，一览众山小",
            author: "杜甫《望岳》",
            theme: "志向",
            difficulty: .junior,
            background: "表达了诗人不怕困难、敢于攀登绝顶、俯视一切的雄心和气概。",
            hotness: 87
        ),
        Quote(
            id: "8",
            content: "春蚕到死丝方尽，蜡炬成灰泪始干",
            author: "李商隐《无题》",
            theme: "奉献",
            difficulty: .senior,
            background: "比喻无私奉献的精神，直到生命的最后一刻。",
            hotness: 89
        ),
        Quote(
            id: "9",
            content: "少壮不努力，老大徒伤悲",
            author: "《乐府诗集·长歌行》",
            theme: "励志",
            difficulty: .primary,
            background: "年轻时不努力，到老了只能白白地伤心叹息。",
            hotness: 82
        ),
        Quote(
            id: "10",
            content: "谁言寸草心，报得三春晖",
            author: "孟郊《游子吟》",
            theme: "感恩",
            difficulty: .junior,
            background: "比喻子女难以报答母亲的恩情。",
            hotness: 86
        ),
        Quote(
            id: "11",
            content: "宝剑锋从磨砺出，梅花香自苦寒来",
            author: "《警世贤文·勤奋篇》",
            theme: "励志",
            difficulty: .junior,
            background: "宝剑的锋利需要经过磨砺，梅花的香气来自于寒冬的考验。",
            hotness: 91
        ),
        Quote(
            id: "12",
            content: "纸上得来终觉浅，绝知此事要躬行",
            author: "陆游《冬夜读书示子聿》",
            theme: "实践",
            difficulty: .senior,
            background: "从书本上得到的知识终归是浅薄的，要真正理解必须亲身实践。",
            hotness: 84
        ),
        Quote(
            id: "13",
            content: "横看成岭侧成峰，远近高低各不同",
            author: "苏轼《题西林壁》",
            theme: "哲理",
            difficulty: .junior,
            background: "从不同角度看问题，会有不同的认识。",
            hotness: 83
        ),
        Quote(
            id: "14",
            content: "青山遮不住，毕竟东流去",
            author: "辛弃疾《菩萨蛮·书江西造口壁》",
            theme: "哲理",
            difficulty: .senior,
            background: "历史潮流不可阻挡，比喻正义必将战胜邪恶。",
            hotness: 80
        ),
        Quote(
            id: "15",
            content: "长风破浪会有时，直挂云帆济沧海",
            author: "李白《行路难》",
            theme: "志向",
            difficulty: .senior,
            background: "尽管前路艰险，但相信总有一天会乘风破浪，实现理想。",
            hotness: 94
        ),
        Quote(
            id: "16",
            content: "不畏浮云遮望眼，自缘身在最高层",
            author: "王安石《登飞来峰》",
            theme: "哲理",
            difficulty: .senior,
            background: "不怕浮云遮挡视线，因为自己站在最高处。",
            hotness: 81
        ),
        Quote(
            id: "17",
            content: "竹外桃花三两枝，春江水暖鸭先知",
            author: "苏轼《惠崇春江晚景》",
            theme: "自然",
            difficulty: .junior,
            background: "描写春天到来时，鸭子最先感知到江水变暖。",
            hotness: 78
        ),
        Quote(
            id: "18",
            content: "落红不是无情物，化作春泥更护花",
            author: "龚自珍《己亥杂诗》",
            theme: "奉献",
            difficulty: .junior,
            background: "凋落的花朵并非无情之物，化作春泥后还能滋养新花。",
            hotness: 88
        ),
        Quote(
            id: "19",
            content: "问渠那得清如许，为有源头活水来",
            author: "朱熹《观书有感》",
            theme: "学习",
            difficulty: .senior,
            background: "比喻只有不断学习新知识，才能保持思想的活力。",
            hotness: 79
        ),
        Quote(
            id: "20",
            content: "但愿人长久，千里共婵娟",
            author: "苏轼《水调歌头·明月几时有》",
            theme: "思念",
            difficulty: .junior,
            background: "希望人们能够长久地在一起，即使相隔千里也能共赏明月。",
            hotness: 96
        )
    ]
    
    // MARK: - Current User
    static let currentUser = User(
        id: "mock-user-001",
        email: "test@example.com",
        emailVerified: true,
        nickname: "测试用户",
        grade: .junior,
        level: 5,
        experience: 1250,
        createdAt: Date(),
        lastLoginAt: Date()
    )
    
    // MARK: - Selection Rounds (3 轮选择)
    static let selectionRounds: [[SelectionOption]] = [
        // 第一轮：情感基调
        [
            SelectionOption(id: "1-1", dimension: "情感基调", level: "积极向上", description: "展现乐观、向上的情感基调"),
            SelectionOption(id: "1-2", dimension: "情感基调", level: "深沉内敛", description: "展现深沉、内敛的情感基调"),
            SelectionOption(id: "1-3", dimension: "情感基调", level: "激昂热烈", description: "展现激昂、热烈的情感基调")
        ],
        // 第二轮：写作角度
        [
            SelectionOption(id: "2-1", dimension: "写作角度", level: "第一人称", description: "以「我」的视角展开叙述"),
            SelectionOption(id: "2-2", dimension: "写作角度", level: "第三人称", description: "以旁观者的视角展开叙述")
        ],
        // 第三轮：表达风格
        [
            SelectionOption(id: "3-1", dimension: "表达风格", level: "细腻描写", description: "注重细节刻画，情感表达细腻"),
            SelectionOption(id: "3-2", dimension: "表达风格", level: "简洁有力", description: "语言简洁，直击要点"),
            SelectionOption(id: "3-3", dimension: "表达风格", level: "华丽辞藻", description: "运用丰富的修辞手法"),
            SelectionOption(id: "3-4", dimension: "表达风格", level: "朴实无华", description: "语言朴素，真情实感")
        ]
    ]
    
    // MARK: - Generated Paragraph
    static let generatedParagraph = GeneratedParagraph(
        id: "mock-gen-001",
        content: """
天行健，君子以自强不息。这句话告诉我们，要像天体运行一样刚健有力，永不停息地奋斗。在学习和生活中，我们会遇到各种困难和挫折，但只要保持自强不息的精神，就一定能够克服困难，实现自己的目标。

正如古人所说，"宝剑锋从磨砺出，梅花香自苦寒来"，只有经历了磨炼，才能成就更好的自己。我们应该以积极向上的态度面对人生，不断提升自己，追求卓越。
""",
        wordCount: 120,
        overallScore: 82,
        dimensions: ScoreDimensions(
            ideaDepth: 20,
            expressionAccuracy: 22,
            contentRichness: 21,
            structureCompleteness: 19
        ),
        suggestions: [
            "文章主题鲜明，对名句的理解准确",
            "建议增加具体事例，使论述更有说服力",
            "结尾部分可以再升华一下主题"
        ],
        traceId: "mock-trace-123",
        createdAt: Date()
    )
}

