
; VVOVV! ノルテ専用DMシナリオ・日時連携
; プレイヤー主導・性格反映・段階的な名前呼び
; 対面の誘いに対する拒絶・再検討分岐
; デモ版終了イベント対応
; 会話の整合性・立ち絵の服装対応
; 内部識別子：norte

[iscript]

TYRANO.kag.stat.f.dialogues.norte = {

    // 初回DM

    start:{
        messages:[],
        choices:[
            {
                text:"はじめまして！",
                replies:[
                    "あ、どうも"
                ],
                affection:1,
                next:"reason"
            },
            {
                text:"音楽の投稿が気になってDMしました",
                replies:[
                    "あー",
                    "音楽好きなんですか",
                    "僕もよく聴きますよ"
                ],
                affection:3,
                next:"reason"
            },
            {
                text:"ノルテさんと仲良くなりたいです！",
                replies:[
                    "え",
                    "急になんですか",
                    "怖いんですけど"
                ],
                affection:-1,
                next:"reason"
            }
        ]
    },

    // 会話のきっかけ

    reason:{
        messages:[],
        choices:[
            {
                text:"普段何してるんですか？",
                replies:[
                    "何もしてないです",
                    "まあ音楽聴いたりとか"
                ],
                affection:1,
                next:"introduction"
            },
            {
                text:"投稿の言葉選びが独特ですね",
                replies:[
                    "そうですかね",
                    "語感がいい言葉ってあるじゃないですか",
                    "意味はどうでもいいんですけど"
                ],
                affection:2,
                next:"introduction"
            },
            {
                text:"暇人なんですか？",
                replies:[
                    "失礼だろ！！！",
                    "まあ暇ですけど"
                ],
                affection:1,
                next:"introduction"
            }
        ]
    },

    // 自己紹介
    // この段階では相手の名前を呼ばない

    introduction:{
        messages:[],
        choices:[
            {
                text:"そういえば、{player}っていいます",
                replies:[
                    "あ、はい",
                    "よろしくお願いします"
                ],
                affection:1,
                next:"hobby"
            },
            {
                text:"ノルテさんって呼んでもいいですか？",
                replies:[
                    "別にいいですよ",
                    "そのための名前ですし"
                ],
                affection:1,
                next:"hobby"
            },
            {
                text:"{pronoun}の名前覚えてくださいね！",
                replies:[
                    "えぇ……",
                    "まあ覚えられたら"
                ],
                affection:-1,
                next:"hobby"
            }
        ]
    },

    // 音楽・趣味について

    hobby:{
        messages:[],
        choices:[
            {
                text:"どんな曲が好きなんですか？",
                replies:[
                    "色々聴きますけど",
                    "イントロがいい曲は好きですね",
                    "イントロだけで満足することもあります",
                    "そこだけ何回も聴いたりしますね",
                    "まあ曲にもよりますけど"
                ],
                affection:3,
                next:"music"
            },
            {
                text:"音楽よく聴くんですか？",
                replies:[
                    "聴きますね",
                    "同じ曲ばっかりですけど",
                    "飽きるまで聴くので"
                ],
                affection:2,
                next:"music"
            },
            {
                text:"恋愛とか興味ないんですか？",
                replies:[
                    "なんですか急に",
                    "別に今する話じゃなくないですか"
                ],
                affection:-2,
                next:"music"
            }
        ]
    },

    // 好きなものについて話す
    // 直前の選択肢に依存しない会話

    music:{
        messages:[],
        choices:[
            {
                text:"同じ曲を何回も聴くタイプですか？",
                replies:[
                    "そうですね",
                    "気に入った曲は飽きるまで聴いてます",
                    "ひどいときは一週間くらい同じ曲しか聴かないですね"
                ],
                affection:3,
                next:"joke"
            },
            {
                text:"曲を聴くときは歌詞とメロディどっちを重視しますか？",
                replies:[
                    "メロディですかね",
                    "歌詞はあんまり意識してないです",
                    "音がよければいいので"
                ],
                affection:2,
                next:"joke"
            },
            {
                text:"ノルテさん、意外と話したがりですね",
                replies:[
                    "聞かれたから答えてるだけですけど！？",
                    "話したがりではないです"
                ],
                affection:1,
                next:"joke"
            }
        ]
    },

    // 冗談・距離感

    joke:{
        messages:[],
        choices:[
            {
                text:"ノルテさんって面白いですね",
                replies:[
                    "普通に話してるだけなんですけど",
                    "何が面白いんですか"
                ],
                affection:2,
                next:"boundary"
            },
            {
                text:"実は{pronoun}と話せて嬉しいんでしょ？",
                replies:[
                    "え、気持ち悪い",
                    "何言ってるんですか"
                ],
                affection:-3,
                next:"boundary"
            },
            {
                text:"ノルテさんってコミュ障？",
                replies:[
                    "違いますけど！？",
                    "話したいと話しかけたいは別ですからね",
                    "なんなんですか本当に"
                ],
                affection:1,
                next:"boundary"
            }
        ]
    },

    // 冗談に対する反応
    // 不快な話題と普通のいじりを区別する

    boundary:{
        messages:[],
        choices:[
            {
                text:"ノルテさんって怒らせたら面白そう笑",
                replies:[
                    "何が面白いんですか！？",
                    "性格悪いだろ！！！"
                ],
                affection:2,
                next:"call"
            },
            {
                text:"下ネタとか話せるタイプ？",
                replies:[
                    "無理です",
                    "普通に気持ち悪いのでやめてください"
                ],
                affection:-5,
                next:"call"
            },
            {
                text:"ノルテさん、ノルテさん、ノルテさん",
                replies:[
                    "うるさい",
                    "死ねっ！",
                    "何なんですか"
                ],
                affection:0,
                next:"call"
            }
        ]
    },

    // プレイヤーから通話に誘う

    call:{
        messages:[],
        choices:[
            {
                text:"よかったら通話しませんか？",
                replies:[
                    "え、通話ですか",
                    "まあ暇なのでいいですけど",
                    "そっちからかけてください"
                ],
                affection:2,
                next:null,
                event:"call_postponed"
            },
            {
                text:"今度暇なとき通話しましょう",
                replies:[
                    "あー、はい",
                    "暇だったら出ますよ"
                ],
                affection:1,
                next:null,
                event:"call_postponed"
            },
            {
                text:"今日はこの辺にしようかな",
                replies:[
                    "あ、はい",
                    "お疲れ様です"
                ],
                affection:0,
                next:null,
                event:"call_declined"
            }
        ]
    },

    // 初回通話後

    after_call:{
        messages:[],
        choices:[
            {
                text:"楽しかった！",
                replies:[
                    "あー、はい",
                    "結構話しましたね"
                ],
                affection:2,
                next:"relationship"
            },
            {
                text:"また話そうね",
                replies:[
                    "まあ暇だったら",
                    "寝てたら出ませんけど"
                ],
                affection:2,
                next:"relationship"
            },
            {
                text:"ノルテさんの声好きかも",
                replies:[
                    "え",
                    "気持ち悪いです",
                    "何言ってるんですか"
                ],
                affection:-2,
                next:"relationship"
            }
        ]
    },

    // 少し打ち解けた段階

    relationship:{
        messages:[],
        choices:[
            {
                text:"思ってたより話しやすかった",
                replies:[
                    "どういう印象だったんですか",
                    "まあ普通に話しますよ"
                ],
                affection:2,
                next:"meeting"
            },
            {
                text:"ノルテさん、意外とよく喋るよね",
                replies:[
                    "意外とって何ですか！？",
                    "僕だって喋りますけど"
                ],
                affection:2,
                next:"meeting"
            },
            {
                text:"声小さくない？",
                replies:[
                    "これが通常音量ですけど！？",
                    "音量上げてください"
                ],
                affection:1,
                next:"meeting"
            }
        ]
    },

    // プレイヤーから対面に誘う
    // ノルテは最初の誘いを拒絶する

    meeting:{
        messages:[],
        choices:[
            {
                text:"ノルテさん、今度遊ばない？",
                replies:[
                    "え",
                    "嫌です"
                ],
                affection:0,
                next:"meeting_reconsider"
            },
            {
                text:"今度一緒にカフェ行かない？",
                replies:[
                    "えぇ……",
                    "実際に会うんですか",
                    "嫌なんですけど"
                ],
                affection:0,
                next:"meeting_reconsider"
            },
            {
                text:"会うのはもう少し仲良くなってからかな",
                replies:[
                    "まあそうですね",
                    "別に急ぐことでもないですし"
                ],
                affection:1,
                next:null,
                event:"meeting_postponed"
            },
            {
                text:"ネットだけの関係が気楽だよね",
                replies:[
                    "まあわかります",
                    "会わなくても話せますからね"
                ],
                affection:-2,
                next:null,
                event:"meeting_declined"
            }
        ]
    },

    // 対面の再検討
    // 拒絶を尊重するか、強引に誘うか

    meeting_reconsider:{
        messages:[],
        choices:[
            {
                text:"そっか、じゃあ無理しなくていいよ",
                replies:[
                    "まあ",
                    "カフェとかなら別にいいですけど",
                    "ワッフルの店で気になってるところがあるんですよね"
                ],
                affection:2,
                next:"meeting_cafe"
            },
            {
                text:"ワッフルとか食べに行けたらいいなと思って",
                replies:[
                    "あー",
                    "ワッフルですか",
                    "気になってる店はありますけど"
                ],
                affection:1,
                next:"meeting_cafe"
            },
            {
                text:"なんで？ {pronoun}に会いたくないの？",
                replies:[
                    "え、気持ち悪い",
                    "そういうのが嫌なんですよ",
                    "会わないです"
                ],
                affection:-4,
                next:null,
                event:"meeting_declined"
            }
        ]
    },

    // ノルテが自分から再検討した後の確認

    meeting_cafe:{
        messages:[],
        choices:[
            {
                text:"じゃあそのお店行かない？",
                replies:[
                    "まあ",
                    "それならいいですよ"
                ],
                affection:1,
                next:"meeting_wait_schedule"
            },
            {
                text:"ワッフル美味しそうだね、行ってみたい",
                replies:[
                    "そうなんですよ",
                    "前から気になってたので",
                    "まあ行きますか"
                ],
                affection:1,
                next:"meeting_wait_schedule"
            },
            {
                text:"無理ならまた今度にしよう",
                replies:[
                    "あー、はい",
                    "また機会があれば"
                ],
                affection:0,
                next:null,
                event:"meeting_postponed"
            }
        ]
    },

    // 翌日へ進む

    meeting_wait_schedule:{
        messages:[],
        choices:[
            {
                text:"翌日へ進む",
                advanceOnly:true,
                next:"meeting_schedule"
            }
        ]
    },

    // 木曜日・待ち合わせの相談

    meeting_schedule:{
        time:{
            relativeNext:true,
            hour:20,
            minute:0
        },
        messages:[],
        choices:[
            {
                text:"この前のカフェ、土曜日の13時で都合のいい日ありますか？",
                replies:[
                    "あ、大丈夫ですよ",
                    "{meetingDate}の13時、駅の中央改札前とかでいいですか"
                ],
                affection:0,
                next:"meeting_place"
            },
            {
                text:"土曜日の13時で空いてる日ある？",
                replies:[
                    "空いてますね",
                    "カフェの件ですか",
                    "{meetingDate}の13時、駅の中央改札前でいいですかね"
                ],
                affection:0,
                next:"meeting_place"
            }
        ]
    },

    meeting_place:{
        messages:[],
        choices:[
            {
                text:"わかった！ ワッフル楽しみ！",
                replies:[
                    "あー",
                    "あれ美味しそうなんですよね"
                ],
                affection:0,
                next:"meeting_wait_confirmation"
            },
            {
                text:"了解、よろしくね",
                replies:[
                    "はい",
                    "{meetingDate}の13時ですね"
                ],
                affection:0,
                next:"meeting_wait_confirmation"
            }
        ]
    },

    // 前日へ進む

    meeting_wait_confirmation:{
        messages:[],
        choices:[
            {
                text:"デート前日へ進む",
                advanceOnly:true,
                next:"meeting_confirmation"
            }
        ]
    },

    // 金曜日・前日の確認

    meeting_confirmation:{
        time:{
            meetingOffset:-1,
            hour:21,
            minute:0
        },
        messages:[],
        choices:[
            {
                text:"明日13時ね！ ちょっと緊張する",
                replies:[
                    "まあ僕も多少は",
                    "普通にワッフル食べるだけですけどね"
                ],
                affection:0,
                next:"meeting_wait_day"
            },
            {
                text:"明日楽しみにしてるよ",
                replies:[
                    "あー、はい",
                    "寝坊しないようにします"
                ],
                affection:0,
                next:"meeting_wait_day"
            },
            {
                text:"ノルテさん、明日ちゃんと起きてね",
                replies:[
                    "起きるわ！！！",
                    "何だと思ってるんですか",
                    "まあアラームはかけますけど"
                ],
                affection:0,
                next:"meeting_wait_day"
            }
        ]
    },

    // 待ち合わせ当日へ進む

    meeting_wait_day:{
        messages:[],
        choices:[
            {
                text:"待ち合わせ当日へ進む",
                advanceOnly:true,
                next:"meeting_day"
            }
        ]
    },

    // 土曜日・当日の連絡
    // 立ち絵の服装に合わせた特徴

    meeting_day:{
        time:{
            meetingOffset:0,
            hour:12,
            minute:45
        },
        messages:[],
        choices:[
            {
                text:"もう駅着いた？",
                replies:[
                    "もうすぐ着きます",
                    "茶色のカーディガン着て眼鏡かけてます",
                    "多分わかると思います"
                ],
                affection:0,
                next:null,
                event:"meeting_accepted"
            },
            {
                text:"もう駅にいるよ！",
                replies:[
                    "早くないですか",
                    "僕ももうすぐ着きます",
                    "茶色のカーディガン着て眼鏡かけてるので",
                    "ちょっと待っててください"
                ],
                affection:0,
                next:null,
                event:"meeting_accepted"
            }
        ]
    },

    // 第1回対面後・好感度が高い場合
    // ここから初めてプレイヤーの名前を呼ぶ

    after_meeting_high:{
        messages:[],
        choices:[
            {
                text:"今日は楽しかった！ また会いたい",
                replies:[
                    "まあ普通に楽しかったですよ",
                    "{player}さん、思ってたより話しやすかったです"
                ],
                affection:3,
                next:"name_reaction"
            },
            {
                text:"またワッフル食べに行こうね",
                replies:[
                    "いいですよ",
                    "そういえば{player}さん、他に好きな食べ物とかあります？"
                ],
                affection:3,
                next:"name_reaction"
            },
            {
                text:"もうちょっと一緒にいたかったな",
                replies:[
                    "えぇ……",
                    "{player}さん、そういうこと普通に言いますよね",
                    "まあまた会えばいいじゃないですか"
                ],
                affection:0,
                next:"name_reaction"
            }
        ]
    },

    // 初めて名前を呼ばれたことへの反応
    // 高好感度ルート専用
    // デモ版終了地点

    name_reaction:{
        messages:[],
        choices:[
            {
                text:"あれ、初めて名前呼んでくれたね",
                replies:[
                    "え",
                    "そうでしたっけ",
                    "別に意識してないですけど"
                ],
                affection:1,
                next:null,
                event:"demo_completed"
            },
            {
                text:"名前呼んでくれて嬉しい！",
                replies:[
                    "気持ち悪いです",
                    "名前くらい呼びますけど"
                ],
                affection:-1,
                next:null,
                event:"demo_completed"
            },
            {
                text:"ノルテさん、また遊ぼうね",
                replies:[
                    "あー、はい",
                    "また暇なときに"
                ],
                affection:2,
                next:null,
                event:"demo_completed"
            }
        ]
    },

    // 第1回対面後・好感度が中程度の場合
    // まだ名前は呼ばない
    // デモ版終了地点

    after_meeting_normal:{
        messages:[],
        choices:[
            {
                text:"また会いたいな",
                replies:[
                    "まあ予定が合えば",
                    "また行きましょう"
                ],
                affection:3,
                next:null,
                event:"demo_completed"
            },
            {
                text:"また暇なときにね",
                replies:[
                    "あー、はい",
                    "暇なときにでも"
                ],
                affection:1,
                next:null,
                event:"demo_completed"
            },
            {
                text:"今日はありがとう",
                replies:[
                    "あ、はい",
                    "お疲れ様です"
                ],
                affection:0,
                next:null,
                event:"demo_completed"
            }
        ]
    },

    // 第1回対面後・好感度が低い場合
    // デモ版終了地点

    after_meeting_low:{
        messages:[],
        choices:[
            {
                text:"今日は楽しかったよ",
                replies:[
                    "あー、はい",
                    "それならよかったです"
                ],
                affection:1,
                next:null,
                event:"demo_completed"
            },
            {
                text:"お疲れさま",
                replies:[
                    "お疲れ様です"
                ],
                affection:0,
                next:null,
                event:"demo_completed"
            }
        ]
    },

    // 既存エンディング用の暫定シナリオ
    // 正式版制作に備えて保持する
    // デモ版の通常進行では到達しない
    // 中好感度ルートからも到達するため名前は呼ばない

    confession:{
        messages:[],
        choices:[
            {
                text:"ノルテさんのことが好きかも",
                replies:[
                    "えぇ……",
                    "急に何言ってるんですか",
                    "まあ嫌いではないですけど",
                    "そういうの恥ずかしいので"
                ],
                affection:10,
                next:null,
                event:"confession_accepted"
            },
            {
                text:"もっと仲良くなってから考えたいな",
                replies:[
                    "まあそうですね",
                    "別に急ぐ必要ないですし"
                ],
                affection:0,
                next:null,
                event:"confession_postponed"
            },
            {
                text:"これからも友達でいようね",
                replies:[
                    "あ、はい",
                    "まあ普通に話しましょう"
                ],
                affection:-5,
                next:null,
                event:"confession_declined"
            }
        ]
    }

};

[endscript]

[return]
