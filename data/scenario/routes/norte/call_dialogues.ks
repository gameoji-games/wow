
; VVOVV! ノルテ専用通話シナリオ
; プレイヤー主導・敬語・生活・価値観・距離感
; DMとの話題重複を解消
; 既存セーブ互換性のため内部ノード名を維持
; 内部識別子：norte

[iscript]

TYRANO.kag.stat.f.call_dialogues.norte = {

    first_call: {

        ringtone:null,

        endSound:null,

        duration:5076,

        interruptionReactions:[
            {message:"あれ、切れましたけど", affection:0},
            {message:"また切れましたけど", affection:0},
            {message:"何してるんですか？", affection:-2},
            {message:"何回切るんですか。", affection:-3}
        ],
        resumeIntros:[
            "あ、今度は聞こえます？\n何の話してましたっけ。",
            "今度は大丈夫なんですか？",
            "今度は切らないでくださいよ。"
        ],

        start:"greeting",

        nodes:{

            // 通話開始

            greeting:{

                text:"あ、もしもし。聞こえます？",

                voice:null,

                choices:[
                    {
                        text:"聞こえてるよ",
                        affection:1,
                        next:"nervous"
                    },
                    {
                        text:"ノルテさん、声小さくない？",
                        affection:2,
                        next:"volume"
                    },
                    {
                        text:"ノルテさんの声好きかも",
                        affection:-3,
                        next:"compliment"
                    }
                ]

            },

            // 会話のきっかけ

            nervous:{

                text:"あー、はい。何話します？",

                voice:null,

                choices:[
                    {
                        text:"一人で過ごす時間って好き？",
                        affection:3,
                        next:"music_genre"
                    },
                    {
                        text:"休みの日って何してるの？",
                        affection:1,
                        next:"daily"
                    },
                    {
                        text:"夜更かしすること多いの？",
                        affection:1,
                        next:"night"
                    }
                ]

            },

            // 声の小ささを指摘された場合

            volume:{

                text:"これが普通ですけど！？\n音量上げてください。",

                voice:null,

                choices:[
                    {
                        text:"急に声大きくなるじゃん笑",
                        affection:2,
                        next:"anger"
                    },
                    {
                        text:"ごめんごめん笑",
                        affection:1,
                        next:"volume_apology"
                    }
                ]

            },

            volume_apology:{

                text:"まあいいですけど。\n聞こえてるならいいです。",

                voice:null,

                choices:[
                    {
                        text:"一人で過ごす時間って好き？",
                        affection:3,
                        next:"music_genre"
                    },
                    {
                        text:"休みの日って何してるの？",
                        affection:1,
                        next:"daily"
                    }
                ]

            },

            // キレ芸

            anger:{

                text:"うるさいな！！！\n……何話します？",

                voice:null,

                choices:[
                    {
                        text:"通話ってよくするの？",
                        affection:3,
                        next:"music_topic"
                    },
                    {
                        text:"休みの日って何してるの？",
                        affection:1,
                        next:"daily"
                    }
                ]

            },

            // 過度な好意に対する反応

            compliment:{

                text:"え、気持ち悪いです。\n何なんですか急に。",

                voice:null,

                choices:[
                    {
                        text:"ごめん笑",
                        affection:1,
                        next:"compliment_apology"
                    },
                    {
                        text:"本当に好きな声なんだもん",
                        affection:-3,
                        next:"distance"
                    }
                ]

            },

            compliment_apology:{

                text:"何なんですか本当に。\nまあいいですけど。",

                voice:null,

                choices:[
                    {
                        text:"一人で過ごす時間って好き？",
                        affection:3,
                        next:"music_genre"
                    },
                    {
                        text:"休みの日って何してるの？",
                        affection:1,
                        next:"daily"
                    }
                ]

            },

            // 距離感を注意する

            distance:{

                text:"いや、そういうのいいですから。\n普通に話してください。",

                voice:null,

                choices:[
                    {
                        text:"わかった。通話ってよくするの？",
                        affection:1,
                        next:"music_topic"
                    },
                    {
                        text:"ごめんね",
                        affection:1,
                        next:"distance_apology"
                    }
                ]

            },

            distance_apology:{

                text:"はい。\n別に普通に話す分にはいいので。",

                voice:null,

                choices:[
                    {
                        text:"休みの日って何してるの？",
                        affection:1,
                        next:"daily"
                    },
                    {
                        text:"夜更かしすること多いの？",
                        affection:1,
                        next:"night"
                    }
                ]

            },

            // 休日の過ごし方

            daily:{

                text:"家にいることが多いですね。\n気づいたら一日終わってます。",

                voice:null,

                choices:[
                    {
                        text:"何かに没頭することってある？",
                        affection:3,
                        next:"music"
                    },
                    {
                        text:"夜更かしすること多いの？",
                        affection:1,
                        next:"night"
                    },
                    {
                        text:"{pronoun}のこと好きになりそう？",
                        affection:-5,
                        next:"boundary"
                    }
                ]

            },

            // 一人で過ごす時間

            music_genre:{

                text:"好きですね。\n自分の好きなタイミングで好きなことができるので。",

                voice:null,

                choices:[
                    {
                        text:"ずっと一人でも寂しくならない？",
                        affection:3,
                        next:"music_recent"
                    },
                    {
                        text:"何かに没頭することってある？",
                        affection:3,
                        next:"music"
                    },
                    {
                        text:"{pronoun}も一人の時間は大事だと思う",
                        affection:2,
                        next:"music_agree"
                    }
                ]

            },

            // 通話と文字での会話

            music_topic:{

                text:"たまにですね。\n自分からかけることはあんまりないですけど。",

                voice:null,

                choices:[
                    {
                        text:"自分から誘うのって難しいよね",
                        affection:2,
                        next:"music_agree"
                    },
                    {
                        text:"一人で過ごす方が好きなの？",
                        affection:3,
                        next:"music_genre"
                    },
                    {
                        text:"DMと通話ならどっちが楽？",
                        affection:3,
                        next:"music"
                    }
                ]

            },

            // 自分のペースについて
            // 複数の質問から接続する共通ノード

            music:{

                text:"自分のペースでいられるのがいいですね。\n何かに集中してると時間も忘れますし。",

                voice:null,

                choices:[
                    {
                        text:"集中してるときに話しかけられるの嫌？",
                        affection:2,
                        next:"music_detail"
                    },
                    {
                        text:"通話中に無言になるのは平気？",
                        affection:2,
                        next:"music_share"
                    },
                    {
                        text:"時間忘れるほど集中できるんだ",
                        affection:2,
                        next:"music_repeat"
                    }
                ]

            },

            // 一人でいることと寂しさ

            music_recent:{

                text:"まあ、人と話したくなることはありますよ。\nずっと一人でいたいわけでもないので。",

                voice:null,

                choices:[
                    {
                        text:"でも自分の時間は大事なんだね",
                        affection:3,
                        next:"music_detail"
                    },
                    {
                        text:"誰かと無言で過ごすのは平気？",
                        affection:2,
                        next:"music_share"
                    },
                    {
                        text:"好きなことしてると時間忘れる？",
                        affection:2,
                        next:"music_repeat"
                    }
                ]

            },

            // 自分の時間を尊重する

            music_agree:{

                text:"無理に人に合わせる必要もないですからね。\nお互い好きにしてればいいと思いますけど。",

                voice:null,

                choices:[
                    {
                        text:"一人でいて寂しくなることはない？",
                        affection:3,
                        next:"music_recent"
                    },
                    {
                        text:"何かに没頭することってある？",
                        affection:3,
                        next:"music"
                    }
                ]

            },

            // 自分のペースを大切にする理由

            music_detail:{

                text:"まあ、何してるかによりますけど。\n自分の時間は大事にしたいですね。",

                voice:null,

                choices:[
                    {
                        text:"無理に合わせなくていい関係っていいよね",
                        affection:3,
                        next:"music_more"
                    },
                    {
                        text:"無言でも気まずくならない？",
                        affection:2,
                        next:"music_share"
                    },
                    {
                        text:"ノルテさん、結構色々考えてるんだね",
                        affection:1,
                        next:"music_tease"
                    }
                ]

            },

            // 好きなことへの没頭

            music_repeat:{

                text:"そうですね。\n気づいたら何時間も経ってることありますよ。",

                voice:null,

                choices:[
                    {
                        text:"わかる、{pronoun}もそうだよ",
                        affection:3,
                        next:"music_more"
                    },
                    {
                        text:"ご飯食べるのも忘れそう笑",
                        affection:1,
                        next:"music_repeat_tease"
                    }
                ]

            },

            music_repeat_tease:{

                text:"いや、ご飯くらい食べますけど！？\nそこまでじゃないです。",

                voice:null,

                choices:[
                    {
                        text:"それならよかった笑",
                        affection:1,
                        next:"time_notice"
                    },
                    {
                        text:"誰かと無言で過ごすのは平気？",
                        affection:2,
                        next:"music_share"
                    }
                ]

            },

            // 沈黙に対する考え方

            music_share:{

                text:"別にいいですよ。\nずっと喋ってなきゃいけないわけでもないですし。",

                voice:null,

                choices:[
                    {
                        text:"無言でも気楽な関係っていいよね",
                        affection:2,
                        next:"music_share_reply"
                    },
                    {
                        text:"じゃあずっと一緒にいられるね",
                        affection:0,
                        next:"music_share_tease"
                    }
                ]

            },

            music_share_reply:{

                text:"そうですね。\n無理に話題探すのも疲れますから。",

                voice:null,

                choices:[
                    {
                        text:"気づいたら結構話してたね",
                        affection:2,
                        next:"time_notice"
                    },
                    {
                        text:"そろそろ寝ようかな",
                        affection:0,
                        next:"ending"
                    }
                ]

            },

            music_share_tease:{

                text:"いや、そういう意味じゃないですけど。\n何でずっと一緒にいるんですか。",

                voice:null,

                choices:[
                    {
                        text:"冗談だよ笑",
                        affection:1,
                        next:"time_notice"
                    },
                    {
                        text:"そろそろ寝ようかな",
                        affection:0,
                        next:"ending"
                    }
                ]

            },

            // 気楽な人間関係

            music_more:{

                text:"まあ、気を遣いすぎるのは疲れますからね。\n普通にしていられるのが一番いいです。",

                voice:null,

                choices:[
                    {
                        text:"気づいたら結構話してたね",
                        affection:2,
                        next:"time_notice"
                    },
                    {
                        text:"またこういう話しようね",
                        affection:2,
                        next:"music_next"
                    }
                ]

            },

            // 真面目な話をしていることへの反応

            music_tease:{

                text:"僕だって考えるわ！！！\n……まあ普通のことですけど。",

                voice:null,

                choices:[
                    {
                        text:"もっとノルテさんの考え聞きたい",
                        affection:2,
                        next:"music_extra"
                    },
                    {
                        text:"そろそろ寝ようかな",
                        affection:0,
                        next:"ending"
                    }
                ]

            },

            music_extra:{

                text:"いや、何を話せばいいんですか。\n聞かれれば答えますけど。",

                voice:null,

                choices:[
                    {
                        text:"じゃあまた今度聞くね",
                        affection:2,
                        next:"music_next"
                    },
                    {
                        text:"気づいたら結構話してたね",
                        affection:2,
                        next:"time_notice"
                    }
                ]

            },

            music_next:{

                text:"あー、はい。\nまあ暇なときにでも。",

                voice:null,

                choices:[
                    {
                        text:"また話そうね",
                        affection:2,
                        next:"ending_next"
                    },
                    {
                        text:"そろそろ寝ようかな",
                        affection:0,
                        next:"ending"
                    }
                ]

            },

            // 夜更かしについて

            night:{

                text:"まあ起きてますね。\n寝ようと思ってからが長いので。",

                voice:null,

                choices:[
                    {
                        text:"寝る前って何してるの？",
                        affection:1,
                        next:"night_activity"
                    },
                    {
                        text:"また夜に話そうね",
                        affection:2,
                        next:"ending_next"
                    },
                    {
                        text:"そろそろ寝ようかな",
                        affection:0,
                        next:"ending"
                    }
                ]

            },

            night_activity:{

                text:"適当にスマホ見たりしてますね。\n調べ物してると気づいたら時間経ってるんですよ。",

                voice:null,

                choices:[
                    {
                        text:"それはわかる笑",
                        affection:2,
                        next:"night_agree"
                    },
                    {
                        text:"そろそろ寝ようかな",
                        affection:0,
                        next:"ending"
                    }
                ]

            },

            night_agree:{

                text:"寝るつもりではいるんですけどね。\nまあ寝ないんですけど。",

                voice:null,

                choices:[
                    {
                        text:"また夜に話そうね",
                        affection:2,
                        next:"ending_next"
                    },
                    {
                        text:"そろそろ切ろうか",
                        affection:0,
                        next:"ending"
                    }
                ]

            },

            // 旧シナリオのノードを維持

            morning:{

                text:"あー、そうなんですか。\n僕は寝ようと思ってからが長いので。",

                voice:null,

                choices:[
                    {
                        text:"また暇なときに話そうね",
                        affection:2,
                        next:"ending_next"
                    },
                    {
                        text:"そろそろ切ろうか",
                        affection:0,
                        next:"ending"
                    }
                ]

            },

            // 過度な距離の詰め方に対する反応

            boundary:{

                text:"え、気持ち悪いです。\n何でそういう話になるんですか。",

                voice:null,

                choices:[
                    {
                        text:"ごめん、別の話しよう",
                        affection:1,
                        next:"boundary_apology"
                    },
                    {
                        text:"わかった、そろそろ切ろう",
                        affection:0,
                        next:"ending"
                    }
                ]

            },

            boundary_apology:{

                text:"はい。\n普通の話なら別にいいです。",

                voice:null,

                choices:[
                    {
                        text:"何かに没頭することってある？",
                        affection:2,
                        next:"music"
                    },
                    {
                        text:"夜更かしすること多いの？",
                        affection:1,
                        next:"night"
                    }
                ]

            },

            // 通話時間に気づく

            time_notice:{

                text:"あ、もうこんな時間ですか。\n結構経ちましたね。",

                voice:null,

                choices:[
                    {
                        text:"また話そうね",
                        affection:2,
                        next:"ending_next"
                    },
                    {
                        text:"そろそろ切ろうか",
                        affection:0,
                        next:"ending"
                    }
                ]

            },

            // 次回の通話を提案された場合

            ending_next:{

                text:"まあ暇だったら。\n寝てたら出ませんけどね。\nはい、お疲れ様です。",

                voice:null,

                choices:[],

                end:true

            },

            // 通常の通話終了

            ending:{

                text:"あー、はい。\nじゃあ切りますか。\nお疲れ様です。",

                voice:null,

                choices:[],

                end:true

            }

        }

    }

};

[endscript]

[return]
