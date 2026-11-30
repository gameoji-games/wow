; VVOVV! nagi専用通話シナリオ

[iscript]

TYRANO.kag.stat.f.call_dialogues.nagi = {

    first_call: {

        ringtone:null,

        endSound:null,

        duration:5076,

        start:"greeting",

        nodes:{

            greeting:{

                text:"もしもし……聞こえる？",

                voice:null,

                choices:[
                    {
                        text:"聞こえてるよ",
                        affection:1,
                        next:"nervous"
                    },
                    {
                        text:"ちょっと緊張するね",
                        affection:2,
                        next:"nervous"
                    },
                    {
                        text:"意外といい声だね",
                        affection:3,
                        next:"compliment"
                    }
                ]

            },

            nervous:{

                text:"俺もこういうの慣れてないから、ちょっと緊張してる。",

                voice:null,

                choices:[
                    {
                        text:"ゆっくり話そう",
                        affection:2,
                        next:"daily"
                    },
                    {
                        text:"そんなに緊張しなくていいよ",
                        affection:1,
                        next:"daily"
                    }
                ]

            },

            compliment:{

                text:"……そういうこと急に言うなよ。恥ずかしいだろ。",

                voice:null,

                choices:[
                    {
                        text:"本当にそう思ったから",
                        affection:3,
                        next:"daily"
                    },
                    {
                        text:"ごめんごめん",
                        affection:1,
                        next:"daily"
                    }
                ]

            },

            daily:{

                text:"普段って、夜遅くまで起きてること多いの？",

                voice:null,

                choices:[
                    {
                        text:"結構夜更かしするよ",
                        affection:2,
                        next:"night"
                    },
                    {
                        text:"普段は早めに寝るかな",
                        affection:1,
                        next:"morning"
                    }
                ]

            },

            night:{

                text:"俺も。じゃあ、また夜に話せるかもな。",

                voice:null,

                choices:[
                    {
                        text:"また話そうね",
                        affection:2,
                        next:"ending"
                    },
                    {
                        text:"暇だったらね",
                        affection:0,
                        next:"ending"
                    }
                ]

            },

            morning:{

                text:"偉いな。俺も生活リズム直さないと……。",

                voice:null,

                choices:[
                    {
                        text:"無理しなくていいよ",
                        affection:2,
                        next:"ending"
                    },
                    {
                        text:"一緒に直そうか",
                        affection:2,
                        next:"ending"
                    }
                ]

            },

            ending:{

                text:"そろそろ切るか。……今日は話せてよかった。またな。",

                voice:null,

                choices:[],

                end:true

            }

        }

    }

};

[endscript]

[return]