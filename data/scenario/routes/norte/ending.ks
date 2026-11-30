; VVOVV! norte専用エンディング

[iscript]

TYRANO.kag.stat.f.ending_data.norte = {

    rules:[

        {
            event:"confession_accepted",
            ending:"good"
        },

        {
            event:"confession_declined",
            ending:"friend"
        },

        {
            event:"confession_postponed",
            ending:"normal"
        },

        {
            event:"ending_ready",
            minAffection:20,
            ending:"friend"
        },

        {
            event:"ending_ready",
            minAffection:10,
            ending:"normal"
        },

        {
            event:"ending_ready",
            ending:"bad"
        },

        {
            event:"meeting_postponed",
            ending:"normal"
        },

        {
            event:"meeting_declined",
            ending:"friend"
        }

    ],

    endings:{

        good:{

            label:"GOOD END",

            title:"新しい関係",

            color:"#EF6680",

            symbol:"♥",

            background:null,

            bgm:null,

            paragraphs:[

                "画面越しに始まった関係は、いつしか日常の一部になっていた。",

                "これからは、恋人として。"

            ]

        },

        friend:{

            label:"FRIEND END",

            title:"変わらない距離",

            color:"#78A9FF",

            symbol:"◇",

            background:null,

            bgm:null,

            paragraphs:[

                "恋人になることはなかった。",

                "それでも、気軽に話せる相手が一人増えた。"

            ]

        },

        normal:{

            label:"NORMAL END",

            title:"まだ知らない未来",

            color:"#B5BAC5",

            symbol:"…",

            background:null,

            bgm:null,

            paragraphs:[

                "二人の関係に、まだ名前はない。",

                "これからどうなるのかは、誰にもわからない。"

            ]

        },

        bad:{

            label:"BAD END",

            title:"最後のオンライン",

            color:"#8D9BAE",

            symbol:"×",

            background:null,

            bgm:null,

            paragraphs:[

                "少しずつ、連絡を取ることがなくなった。",

                "最後に話した日がいつだったのか、もう思い出せない。"

            ]

        }

    }

};

[endscript]

[return]