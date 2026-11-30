; VVOVV! nagi専用現実世界シナリオ・日時連携

[iscript]

TYRANO.kag.stat.f.realworld_dialogues.nagi = {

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

            arrival:{

                location:"駅前",

                background:null,

                character:null,

                speaker:"",

                text:"待ち合わせ当日。約束の時間に駅へ向かった。",

                next:"appearance"

            },

            appearance:{

                location:"駅前",

                background:null,

                character:null,

                speaker:"",

                text:"少し離れたところに、眼鏡をかけた細身の男性が立っている。",

                next:"greeting"

            },

            greeting:{

                location:"駅前",

                background:null,

                character:null,

                speaker:"nagi",

                text:"……もしかして、待たせた？",

                choices:[

                    {
                        text:"全然、今来たところ",
                        affection:2,
                        next:"relief"
                    },

                    {
                        text:"少し待ったかな",
                        affection:0,
                        next:"apology"
                    },

                    {
                        text:"緊張してる？",
                        affection:3,
                        next:"nervous"
                    }

                ]

            },

            relief:{

                location:"駅前",

                speaker:"nagi",

                text:"そっか。ならよかった。",

                next:"invitation"

            },

            apology:{

                location:"駅前",

                speaker:"nagi",

                text:"悪い。ちょっと準備に時間かかった。",

                next:"invitation"

            },

            nervous:{

                location:"駅前",

                speaker:"nagi",

                text:"……別に。いや、まあ少しだけ。",

                next:"invitation"

            },

            invitation:{

                location:"駅前",

                speaker:"nagi",

                text:"とりあえず、どこか座って話さない？",

                choices:[

                    {
                        text:"カフェに行こう",
                        affection:2,
                        next:"cafe"
                    },

                    {
                        text:"少し歩かない？",
                        affection:1,
                        next:"park"
                    }

                ]

            },

            cafe:{

                time:{
                    day:4,
                    hour:13,
                    minute:30
                },

                location:"カフェ",

                background:null,

                speaker:"nagi",

                text:"こうやって直接話すの、なんか変な感じするな。",

                next:"cafe_passage"

            },

            cafe_passage:{

                time:{
                    day:4,
                    hour:16,
                    minute:30
                },

                speaker:"",

                text:"飲み物を片手に話しているうちに、いつの間にか数時間が経っていた。",

                next:"conversation"

            },

            park:{

                time:{
                    day:4,
                    hour:13,
                    minute:30
                },

                location:"公園",

                background:null,

                speaker:"nagi",

                text:"静かでいいな、ここ。",

                next:"park_passage"

            },

            park_passage:{

                time:{
                    day:4,
                    hour:16,
                    minute:30
                },

                speaker:"",

                text:"公園を散歩したり、ベンチに座って話したりしているうちに、日が傾き始めていた。",

                next:"conversation"

            },

            conversation:{

                speaker:"nagi",

                text:"実際に会ってみて、どうだった？",

                choices:[

                    {
                        text:"会えてよかった",
                        affection:5,
                        next:"happy"
                    },

                    {
                        text:"通話のときと変わらないね",
                        affection:2,
                        next:"normal"
                    },

                    {
                        text:"まだ少し緊張する",
                        affection:1,
                        next:"shy"
                    }

                ]

            },

            happy:{

                speaker:"nagi",

                text:"……俺も。",

                next:"farewell"

            },

            normal:{

                speaker:"nagi",

                text:"まあ、同じ人間だからな。",

                next:"farewell"

            },

            shy:{

                speaker:"nagi",

                text:"俺もだから、気にしなくていいよ。",

                next:"farewell"

            },

            farewell:{

                time:{
                    day:4,
                    hour:17,
                    minute:30
                },

                location:"駅前",

                background:null,

                speaker:"nagi",

                text:"今日はありがとな。また連絡する。",

                next:"ending"

            },

            ending:{

                speaker:"",

                text:"こうして、初めての待ち合わせは終わった。",

                end:true

            }

        }

    }

};

[endscript]

[return]