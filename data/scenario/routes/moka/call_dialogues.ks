; モカ 初回通話
[iscript]
TYRANO.kag.stat.f.call_dialogues.moka = {
    "first_call": {
        "ringtone": null,
        "endSound": null,
        "duration": 2700,
        "interruptionReactions": [
            {
                "message": "あれ？切れちゃった？",
                "affection": 0
            },
            {
                "message": "また切れたね笑",
                "affection": 0
            },
            {
                "message": "大丈夫？無理ならまた今度にしよ",
                "affection": -1
            }
        ],
        "resumeIntros": [
            "あ、聞こえる？続き話そ〜！",
            "今度は大丈夫かな？"
        ],
        "start": "greeting",
        "nodes": {
            "greeting": {
                "text": "もしもーし！聞こえる？\nなんか初めて声聞くの変な感じ笑",
                "voice": null,
                "choices": [
                    {
                        "text": "聞こえるよ！",
                        "affection": 2,
                        "next": "voice"
                    },
                    {
                        "text": "ちょっと緊張する笑",
                        "affection": 2,
                        "next": "voice"
                    }
                ]
            },
            "voice": {
                "text": "あたしも最初ちょっと緊張するよ。\nでも話し始めると止まんないんだよね笑",
                "voice": null,
                "choices": [
                    {
                        "text": "普段もよく通話するの？",
                        "affection": 2,
                        "next": "friends"
                    },
                    {
                        "text": "モカの声、明るくていいね",
                        "affection": 2,
                        "next": "shy"
                    }
                ]
            },
            "shy": {
                "text": "え、急に何！？笑\n……ありがと。そういうのちょっと照れる。",
                "voice": null,
                "choices": [
                    {
                        "text": "本当にそう思っただけだよ",
                        "affection": 2,
                        "next": "friends"
                    },
                    {
                        "text": "ごめん、びっくりした？",
                        "affection": 2,
                        "next": "friends"
                    }
                ]
            },
            "friends": {
                "text": "友達とはよく電話するよ！\nでもみんな忙しいときもあるじゃん？",
                "voice": null,
                "choices": [
                    {
                        "text": "そういうときは何してる？",
                        "affection": 2,
                        "next": "alone"
                    },
                    {
                        "text": "一人の時間も好き？",
                        "affection": 2,
                        "next": "alone"
                    }
                ]
            },
            "alone": {
                "text": "動画見たり音楽聴いたりかな。\n一人も嫌いじゃないけど、夜は誰かと話したくなるときある。",
                "voice": null,
                "choices": [
                    {
                        "text": "そういう日もあるよね",
                        "affection": 3,
                        "next": "comfort"
                    },
                    {
                        "text": "一人でいるのも落ち着くよ",
                        "affection": 2,
                        "next": "comfort"
                    }
                ]
            },
            "comfort": {
                "text": "うん。無理に盛り上げなくても話せる人っていいよね。\nあたし、ずっと喋ってると思われがちだけど笑",
                "voice": null,
                "choices": [
                    {
                        "text": "静かにしてても気まずくないのがいいね",
                        "affection": 3,
                        "next": "hobby"
                    },
                    {
                        "text": "モカと話してると楽しいよ",
                        "affection": 2,
                        "next": "hobby"
                    }
                ]
            },
            "hobby": {
                "text": "そういえばカラオケって何歌う？\nあたしは気分で全然違うんだよね！",
                "voice": null,
                "choices": [
                    {
                        "text": "好きな曲を何回も歌うかな",
                        "affection": 2,
                        "next": "outing"
                    },
                    {
                        "text": "聴く方が好きかな",
                        "affection": 2,
                        "next": "outing"
                    },
                    {
                        "text": "いろんな曲に挑戦するよ",
                        "affection": 2,
                        "next": "outing"
                    }
                ]
            },
            "outing": {
                "text": "いいじゃん！\nいつか一緒に遊びに行けたら楽しそうだね。",
                "voice": null,
                "choices": [
                    {
                        "text": "行ってみたい！",
                        "affection": 3,
                        "next": "time"
                    },
                    {
                        "text": "もう少し仲良くなってからね",
                        "affection": 2,
                        "next": "time"
                    }
                ]
            },
            "time": {
                "text": "え、もうこんな時間！？\n話してると早いね〜。そろそろ切ろっか。",
                "voice": null,
                "choices": [
                    {
                        "text": "また話そうね",
                        "affection": 2,
                        "next": "end"
                    },
                    {
                        "text": "うん、お疲れさま！",
                        "affection": 1,
                        "next": "end"
                    }
                ]
            },
            "end": {
                "text": "うん！電話ありがとね。\nじゃあまたね〜！",
                "voice": null,
                "choices": [],
                "end": true
            }
        }
    }
};
[endscript]
[return]
