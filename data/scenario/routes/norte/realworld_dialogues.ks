
; VVOVV! ノルテ専用現実世界シナリオ・日時連携
; 初回デート・ワッフル店・背景画像・立ち絵・イベントCG
; DM・通話との話題重複を解消
; 既存セーブ互換性のため内部ノード名を維持
; 内部識別子：norte

[iscript]

TYRANO.kag.stat.f.realworld_dialogues.norte = {

    first_meeting:{

        start:"arrival",

        startTime:{
            day:4,
            hour:13,
            minute:0
        },

        endTime:{
            day:4,
            hour:17,
            minute:30
        },

        returnTime:{
            day:4,
            hour:18,
            minute:30
        },

        nodes:{

            // 待ち合わせ

            arrival:{

                location:"駅前",
                background:"station.png",
                character:null,

                speaker:"",
                text:"待ち合わせ当日。約束の時間に駅へ向かった。",
                next:"appearance"

            },

            appearance:{

                location:"駅前",
                background:"station.png",
                character:"norte_normal.png",

                speaker:"",
                text:"少し離れたところに、茶色のカーディガンを着た細身の男性が立っている。眼鏡もかけている。恐らくノルテだろう。",
                next:"approach"

            },

            approach:{

                character:"norte_normal.png",

                speaker:"",
                text:"男性に近づき、声をかけた。",
                next:"greeting"

            },

            greeting:{

                character:"norte_shy.png",

                speaker:"norte",
                text:"……あ、どうも。",

                choices:[

                    {
                        text:"ノルテさん、こんにちは！",
                        affection:2,
                        next:"relief"
                    },

                    {
                        text:"ノルテさんで合ってる？",
                        affection:1,
                        next:"identity"
                    },

                    {
                        text:"思ってたより細いね",
                        affection:-1,
                        next:"volume"
                    }

                ]

            },

            relief:{

                character:"norte_normal.png",

                speaker:"norte",
                text:"あ、はい。こんにちは。",
                next:"awkward"

            },

            identity:{

                character:"norte_confused.png",

                speaker:"norte",
                text:"そうですけど……。",
                next:"awkward"

            },

            volume:{

                character:"norte_annoyed.png",

                speaker:"norte",
                text:"いや、会って最初に言うことがそれですか。",
                next:"awkward"

            },

            awkward:{

                character:"norte_normal.png",

                speaker:"",
                text:"少しの間、沈黙が続いた。",
                next:"nervous"

            },

            nervous:{

                character:"norte_shy.png",

                speaker:"norte",
                text:"……。",

                choices:[

                    {
                        text:"ノルテさん、緊張してる？",
                        affection:1,
                        next:"nervous_reply"
                    },

                    {
                        text:"なんか不思議な感じだね",
                        affection:2,
                        next:"strange"
                    },

                    {
                        text:"早くお店行こうか",
                        affection:1,
                        next:"invitation"
                    }

                ]

            },

            nervous_reply:{

                character:"norte_shy.png",

                speaker:"norte",
                text:"まあ、そりゃ多少は。初対面ですし。",
                next:"invitation"

            },

            strange:{

                character:"norte_normal.png",

                speaker:"norte",
                text:"そうですね。実際に会うのは初めてですからね。",
                next:"invitation"

            },

            invitation:{

                character:"norte_normal.png",

                speaker:"norte",
                text:"とりあえず行きますか。店、こっちなんで。",
                next:"walking"

            },

            walking:{

                location:"駅周辺",
                background:"street.png",
                character:"norte_normal.png",

                speaker:"",
                text:"ノルテについて、駅から少し離れた通りを歩いた。",
                next:"cafe"

            },

            // ワッフル店

            cafe:{

                time:{
                    day:4,
                    hour:13,
                    minute:30
                },

                location:"ワッフル店",
                background:"cafe.png",
                character:null,

                speaker:"",
                text:"目的の店に到着した。店内には甘い香りが漂っている。",
                next:"seat"

            },

            seat:{

                character:"norte_normal.png",

                speaker:"",
                text:"案内された席に座り、メニューを開いた。",
                next:"menu"

            },

            menu:{

                character:"norte_normal.png",

                speaker:"norte",
                text:"あー、どれにしようかな……。",

                choices:[

                    {
                        text:"ノルテさんは何が食べたい？",
                        affection:2,
                        next:"menu_interest"
                    },

                    {
                        text:"チョコのやつ美味しそう",
                        affection:1,
                        next:"menu_chocolate"
                    },

                    {
                        text:"ノルテさんと同じのにしようかな",
                        affection:0,
                        next:"menu_same"
                    }

                ]

            },

            menu_interest:{

                character:"norte_normal.png",

                speaker:"norte",
                text:"このプレーンのやつが気になってるんですよね。",
                next:"order"

            },

            menu_chocolate:{

                character:"norte_smile.png",

                speaker:"norte",
                text:"あー、それも美味しそうですね。",
                next:"order"

            },

            menu_same:{

                character:"norte_confused.png",

                speaker:"norte",
                text:"え、別に好きなの頼めばいいじゃないですか。",
                next:"order"

            },

            order:{

                character:"norte_normal.png",

                speaker:"",
                text:"それぞれ食べたいワッフルと飲み物を注文した。",
                next:"waiting"

            },

            waiting:{

                character:"norte_normal.png",

                speaker:"norte",
                text:"……。",

                choices:[

                    {
                        text:"こういうお店よく来るの？",
                        affection:2,
                        next:"cafe_frequency"
                    },

                    {
                        text:"このお店どうやって見つけたの？",
                        affection:2,
                        next:"holiday"
                    },

                    {
                        text:"ノルテさんって意外と静かだね",
                        affection:0,
                        next:"quiet"
                    }

                ]

            },

            cafe_frequency:{

                character:"norte_normal.png",

                speaker:"norte",
                text:"いや、あんまり。一人だとわざわざ来ないですね。",
                next:"food_arrival"

            },

            holiday:{

                character:"norte_normal.png",

                speaker:"norte",
                text:"たまたまネットで見つけたんですよ。写真が美味しそうだったので。",
                next:"food_arrival"

            },

            quiet:{

                character:"norte_shy.png",

                speaker:"norte",
                text:"いや、何話せばいいか分からないんですよ。",
                next:"food_arrival"

            },

            // 食事

            food_arrival:{

                time:{
                    day:4,
                    hour:14,
                    minute:0
                },

                character:"norte_normal.png",

                speaker:"",
                text:"しばらくすると、焼きたてのワッフルが運ばれてきた。",
                next:"food_reaction"

            },

            food_reaction:{

                character:"norte_smile.png",

                speaker:"norte",
                text:"おー……。美味しそう。",
                next:"eating"

            },

            // イベント一枚絵

            eating:{

                background:"norte_waffle.png",
                character:null,

                speaker:"",
                text:"ノルテはワッフルを一口食べた。",
                next:"taste"

            },

            taste:{

                background:"cafe.png",
                character:"norte_smile.png",

                speaker:"norte",
                text:"あ、これ美味しいですね。",

                choices:[

                    {
                        text:"本当だ、美味しいね！",
                        affection:3,
                        next:"taste_agree"
                    },

                    {
                        text:"一口交換しない？",
                        affection:0,
                        next:"taste_exchange"
                    },

                    {
                        text:"ノルテさん、幸せそうだね",
                        affection:1,
                        next:"taste_tease"
                    }

                ]

            },

            taste_agree:{

                character:"norte_smile.png",

                speaker:"norte",
                text:"ですよね。思ってたより美味しい。",
                next:"music_topic"

            },

            taste_exchange:{

                character:"norte_confused.png",

                speaker:"norte",
                text:"え、いや……。大丈夫です。",
                next:"music_topic"

            },

            taste_tease:{

                character:"norte_annoyed.png",

                speaker:"norte",
                text:"いや、普通に食べてるだけですけど。",
                next:"music_topic"

            },

            // 食べ物の好み
            // 旧ノード名はセーブ互換性のため維持

            music_topic:{

                character:"norte_normal.png",

                speaker:"",
                text:"食べ始めてから、ノルテの表情が少し柔らかくなった。",
                next:"music"

            },

            music:{

                character:"norte_normal.png",

                speaker:"norte",
                text:"甘いものって結構好きなんですよね。",

                choices:[

                    {
                        text:"{pronoun}も好き！ 甘いものっていいよね",
                        affection:4,
                        next:"music_agree"
                    },

                    {
                        text:"{pronoun}はしょっぱいもののほうが好きかな",
                        affection:2,
                        next:"music_lyrics"
                    },

                    {
                        text:"意外だね、甘いもの好きなんだ",
                        affection:1,
                        next:"music_question"
                    }

                ]

            },

            music_agree:{

                character:"norte_smile.png",

                speaker:"norte",
                text:"いいですよね。たまに無性に食べたくなるんですよ。",
                next:"music_detail"

            },

            music_lyrics:{

                character:"norte_normal.png",

                speaker:"norte",
                text:"あー、まあそれも分かります。甘いものばっかり食べたいわけでもないので。",
                next:"music_detail"

            },

            music_question:{

                character:"norte_confused.png",

                speaker:"norte",
                text:"意外って何ですか。普通に食べますけど。",
                next:"music_detail"

            },

            // 外食や店選びについて

            music_detail:{

                character:"norte_normal.png",

                speaker:"norte",
                text:"こういう店、気になっても行かないままになってることが多いんですよね。",

                choices:[

                    {
                        text:"分かる、調べるだけで満足しちゃう",
                        affection:3,
                        next:"music_repeat"
                    },

                    {
                        text:"気になったら行ってみればいいのに",
                        affection:1,
                        next:"music_bored"
                    },

                    {
                        text:"ノルテさんらしいね",
                        affection:1,
                        next:"music_personality"
                    }

                ]

            },

            music_repeat:{

                character:"norte_smile.png",

                speaker:"norte",
                text:"そうなんですよ。店の情報だけ保存して、そのまま忘れるんですよね。",
                next:"passage"

            },

            music_bored:{

                character:"norte_normal.png",

                speaker:"norte",
                text:"まあ、わざわざ出かけるほどでもないかなと思っちゃうんですよ。",
                next:"passage"

            },

            music_personality:{

                character:"norte_confused.png",

                speaker:"norte",
                text:"何ですか、それ。",
                next:"passage"

            },

            // 徐々に打ち解ける

            passage:{

                time:{
                    day:4,
                    hour:15,
                    minute:0
                },

                character:"norte_normal.png",

                speaker:"",
                text:"最初はぎこちなかった会話も、少しずつ途切れなくなってきた。",
                next:"conversation"

            },

            // 実際に会ってみた感想

            conversation:{

                character:"norte_normal.png",

                speaker:"norte",
                text:"なんか、実際に会って話すのって変な感じですね。",

                choices:[

                    {
                        text:"でも思ってたより自然に話せてるね",
                        affection:3,
                        next:"daily_agree"
                    },

                    {
                        text:"やっぱり通話のほうが楽？",
                        affection:0,
                        next:"daily_hobby"
                    },

                    {
                        text:"まだ緊張してるんじゃない？笑",
                        affection:1,
                        next:"daily_tease"
                    }

                ]

            },

            daily_agree:{

                character:"norte_smile.png",

                speaker:"norte",
                text:"まあ、そうですね。会う前はもうちょっと気まずくなるかと思ってました。",
                next:"distance"

            },

            daily_hobby:{

                character:"norte_annoyed.png",

                speaker:"norte",
                text:"いや、別に今が嫌だって言ってるわけじゃないですけど。",
                next:"distance"

            },

            daily_tease:{

                character:"norte_annoyed.png",

                speaker:"norte",
                text:"もうそんなに緊張してないですけど！？",
                next:"distance"

            },

            distance:{

                character:"norte_normal.png",

                speaker:"",
                text:"最初に会ったときよりも、ノルテの声が少し大きくなっている。表情の変化も分かるようになってきた。",
                next:"impression"

            },

            impression:{

                character:"norte_confused.png",

                speaker:"norte",
                text:"……何ですか？",

                choices:[

                    {
                        text:"ノルテさんと話すの楽しいなと思って",
                        affection:3,
                        next:"impression_happy"
                    },

                    {
                        text:"最初より声大きくなったね",
                        affection:1,
                        next:"impression_voice"
                    },

                    {
                        text:"ノルテさん、かわいいね",
                        affection:-3,
                        next:"impression_boundary"
                    }

                ]

            },

            impression_happy:{

                character:"norte_shy.png",

                speaker:"norte",
                text:"……ああ、そうですか。",
                next:"impression_after"

            },

            impression_voice:{

                character:"norte_confused.png",

                speaker:"norte",
                text:"え、そうですか？ 自分では分からないですけど。",
                next:"impression_after"

            },

            impression_boundary:{

                character:"norte_annoyed.png",

                speaker:"norte",
                text:"気持ち悪い。",

                choices:[

                    {
                        text:"ごめんごめん",
                        affection:1,
                        next:"boundary_apology"
                    },

                    {
                        text:"冗談だよ",
                        affection:0,
                        next:"impression_after"
                    },

                    {
                        text:"でも本当にかわいいよ",
                        affection:-3,
                        next:"boundary_anger"
                    }

                ]

            },

            boundary_apology:{

                character:"norte_annoyed.png",

                speaker:"norte",
                text:"やめてくださいよ、そういうの。",
                next:"impression_after"

            },

            boundary_anger:{

                character:"norte_angry.png",

                speaker:"norte",
                text:"死ねっ！",
                next:"impression_after"

            },

            impression_after:{

                character:"norte_normal.png",

                speaker:"",
                text:"その後も、取り留めのない話を続けた。",
                next:"time_notice"

            },

            // 店を出る

            time_notice:{

                time:{
                    day:4,
                    hour:16,
                    minute:30
                },

                character:"norte_confused.png",

                speaker:"norte",
                text:"え、もうこんな時間なんですか。",

                choices:[

                    {
                        text:"結構長く話してたね",
                        affection:2,
                        next:"time_agree"
                    },

                    {
                        text:"そろそろ出ようか",
                        affection:1,
                        next:"leaving"
                    },

                    {
                        text:"まだ話し足りないな",
                        affection:0,
                        next:"time_more"
                    }

                ]

            },

            time_agree:{

                character:"norte_normal.png",

                speaker:"norte",
                text:"そうですね。全然時間見てなかったです。",
                next:"leaving"

            },

            time_more:{

                character:"norte_annoyed.png",

                speaker:"norte",
                text:"いや、さすがにそろそろ出ましょうよ。",
                next:"leaving"

            },

            leaving:{

                location:"駅周辺",
                background:"street_evening.png",
                character:null,

                speaker:"",
                text:"会計を済ませ、店を出た。",
                next:"return_walk"

            },

            return_walk:{

                location:"駅周辺",
                background:"street_evening.png",
                character:"norte_normal.png",

                speaker:"",
                text:"日が傾き始めた通りを、駅に向かって歩いた。",
                next:"return_conversation"

            },

            return_conversation:{

                character:"norte_smile.png",

                speaker:"norte",
                text:"あの店、結構良かったですね。",

                choices:[

                    {
                        text:"また一緒に行こうよ",
                        affection:2,
                        next:"return_again"
                    },

                    {
                        text:"ノルテさんが選んだ店で正解だったね",
                        affection:3,
                        next:"return_praise"
                    },

                    {
                        text:"今度は別のお店も行ってみたいね",
                        affection:1,
                        next:"return_other"
                    }

                ]

            },

            return_again:{

                character:"norte_normal.png",

                speaker:"norte",
                text:"まあ、機会があれば。",
                next:"station"

            },

            return_praise:{

                character:"norte_shy.png",

                speaker:"norte",
                text:"たまたま見つけただけですけどね。",
                next:"station"

            },

            return_other:{

                character:"norte_normal.png",

                speaker:"norte",
                text:"あー、他にも気になってる店はありますね。",
                next:"station"

            },

            // 解散

            station:{

                location:"駅前",
                background:"station_evening.png",
                character:"norte_normal.png",

                speaker:"",
                text:"待ち合わせをした駅に戻ってきた。",
                next:"farewell"

            },

            farewell:{

                time:{
                    day:4,
                    hour:17,
                    minute:30
                },

                character:"norte_normal.png",

                speaker:"norte",
                text:"じゃあ、自分こっちなんで。",

                choices:[

                    {
                        text:"今日は楽しかったよ、またね！",
                        affection:3,
                        next:"farewell_happy"
                    },

                    {
                        text:"ノルテさん、お疲れ様！",
                        affection:2,
                        next:"farewell_normal"
                    },

                    {
                        text:"もう帰っちゃうの？",
                        affection:-1,
                        next:"farewell_more"
                    }

                ]

            },

            farewell_happy:{

                character:"norte_shy.png",

                speaker:"norte",
                text:"あ、はい。お疲れ様です。",
                next:"ending"

            },

            farewell_normal:{

                character:"norte_normal.png",

                speaker:"norte",
                text:"はい、お疲れ様です。",
                next:"ending"

            },

            farewell_more:{

                character:"norte_confused.png",

                speaker:"norte",
                text:"え、帰りますよ。",
                next:"ending"

            },

            ending:{

                background:"station_evening.png",
                character:null,

                speaker:"",
                text:"ノルテと別れ、帰路についた。",
                end:true

            }

        }

    }

};

[endscript]

[return]
