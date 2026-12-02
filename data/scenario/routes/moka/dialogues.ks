; モカ 初回DM
[iscript]
TYRANO.kag.stat.f.dialogues.moka = {
    start:{messages:[],choices:[
        {text:"はじめまして！",replies:["お！はじめまして〜！","絡んでくれるのうれしい笑"],affection:1,next:"name"},
        {text:"カラオケの投稿見ました！",replies:["え、見てくれたの！","カラオケ好きな人と仲良くなりたい笑"],affection:1,next:"name"},
        {text:"仲良くなりたいです！",replies:["いいじゃん！","あたしも仲良くしたい〜"],affection:1,next:"name"}
    ]},
    incoming:{messages:[],choices:[
        {text:"好きですよ！",replies:["やった！","趣味合う人見つけるとうれしいんだよね"],affection:1,next:"name"},
        {text:"話しかけてくれてありがとうございます！",replies:["全然！","気になったらすぐ話しかけちゃう笑"],affection:1,next:"name"},
        {text:"はじめまして！",replies:["はじめまして〜！","急にDMしてごめんね笑"],affection:1,next:"name"}
    ]},
    name:{messages:["そういえばなんて呼べばいい？"],choices:[
        {text:"{player}って呼んでください！",replies:["おっけー！{player}ね！","あたしはモカでいいよ〜"],affection:1,next:"hobby"},
        {text:"好きなように呼んでください笑",replies:["じゃあ{player}って呼ぶね笑","あたしのこともモカでいいよ！"],affection:1,next:"hobby"}
    ]},
    hobby:{messages:["普段何してることが多いの？"],choices:[
        {text:"音楽を聴いてます",replies:["いいね！","今度おすすめ教えてよ〜"],affection:2,next:"pause"},
        {text:"カフェに行ったりします",replies:["え、あたしも！","かわいいお店探すの好きなんだよね"],affection:2,next:"pause"},
        {text:"家でのんびりしてます",replies:["そういう日もいいよね〜","あたしも家でだらだらするよ笑"],affection:1,next:"pause"}
    ]},
    pause:{messages:["あ、ごめん！ちょっと用事あるからまた話そ！"],choices:[
        {text:"また話しましょう！",replies:["うん！またね〜！"],affection:1,next:null,event:"moka_intro_complete"},
        {text:"了解です！",replies:["ありがと！またね！"],affection:1,next:null,event:"moka_intro_complete"}
    ]}
};
Object.assign(TYRANO.kag.stat.f.dialogues.moka, {
    "day2": {
        "messages": [
            "おつかれ〜！",
            "今日何してた？"
        ],
        "choices": [
            {
                "text": "音楽聴いてました",
                "replies": [
                    "いいね〜！",
                    "あたし今日ずっと同じ曲聴いてた笑"
                ],
                "affection": 2,
                "next": "daily"
            },
            {
                "text": "家でゆっくりしてました",
                "replies": [
                    "お休み大事！",
                    "あたしも今日は家にいたよ"
                ],
                "affection": 2,
                "next": "daily"
            },
            {
                "text": "ちょっと忙しかったです",
                "replies": [
                    "お疲れじゃん！",
                    "無理しないでね"
                ],
                "affection": 2,
                "next": "daily"
            }
        ],
        "time": {
            "day": 2,
            "hour": 20,
            "minute": 0
        }
    },
    "daily": {
        "messages": [
            "そういえばさ、文字だけだとどんな人か想像しちゃう笑"
        ],
        "choices": [
            {
                "text": "モカはどんな人だと思います？",
                "replies": [
                    "落ち着いてそう！",
                    "実際どうなんだろ笑"
                ],
                "affection": 2,
                "next": "invite"
            },
            {
                "text": "通話してみます？",
                "replies": [
                    "え、いいじゃん！",
                    "あたしもちょうど誘おうと思ってた！"
                ],
                "affection": 2,
                "next": "invite"
            },
            {
                "text": "まだちょっと緊張します",
                "replies": [
                    "わかる笑",
                    "ゆっくり仲良くなろ〜"
                ],
                "affection": 2,
                "next": "invite"
            }
        ]
    },
    "invite": {
        "messages": [
            "今ちょっと電話できる？",
            "無理ならまた今度でもいいよ！"
        ],
        "choices": [
            {
                "text": "今なら大丈夫です！",
                "replies": [
                    "やった！",
                    "じゃあかけるね〜"
                ],
                "affection": 2,
                "next": null,
                "event": "call_accepted"
            },
            {
                "text": "あとでなら大丈夫です",
                "replies": [
                    "おっけー！",
                    "できるときにかけて〜"
                ],
                "affection": 2,
                "next": null,
                "event": "call_postponed"
            },
            {
                "text": "今日はちょっと難しいです",
                "replies": [
                    "そっか！",
                    "また話せるときにね"
                ],
                "affection": 1,
                "next": null,
                "event": "call_declined"
            }
        ]
    },
    "after_call": {
        "messages": [],
        "choices": [
            {
                "text": "楽しかったです！",
                "replies": [
                    "あたしも！",
                    "また話そ〜"
                ],
                "affection": 2,
                "next": "after_call_end"
            },
            {
                "text": "結構話しましたね",
                "replies": [
                    "ね！時間経つの早すぎ笑"
                ],
                "affection": 2,
                "next": "after_call_end"
            }
        ]
    },
    "after_call_end": {
        "messages": [
            "じゃあ今日はそろそろ寝よっかな",
            "おやすみ〜！"
        ],
        "choices": [
            {
                "text": "おやすみ！",
                "replies": [
                    "おやすみ！"
                ],
                "affection": 1,
                "next": null,
                "event": "moka_call_followup_complete"
            }
        ]
    }
});
Object.assign(TYRANO.kag.stat.f.dialogues.moka, {
  "date_invite": {
    "time": {
      "relativeNext": true,
      "hour": 20,
      "minute": 0
    },
    "messages": [
      "おつかれ〜！",
      "今度さ、一緒にカフェ行かない？"
    ],
    "choices": [
      {
        "text": "行きたい！",
        "replies": [
          "やった！",
          "土曜日の13時とかどう？"
        ],
        "next": "meeting_schedule",
        "affection": 2
      },
      {
        "text": "いいですね！",
        "replies": [
          "よかった！",
          "土曜日の13時とかどう？"
        ],
        "next": "meeting_schedule",
        "affection": 2
      },
      {
        "text": "今回はやめておきます",
        "replies": [
          "そっか、また今度ね！"
        ],
        "next": null,
        "affection": 0,
        "event": "meeting_declined"
      }
    ]
  },
  "meeting_schedule": {
    "messages": [],
    "choices": [
      {
        "text": "土曜日なら大丈夫！",
        "replies": [
          "じゃあ{meetingDate}の13時ね！",
          "駅の中央改札前で待ち合わせよ〜"
        ],
        "next": "meeting_place",
        "affection": 2
      }
    ]
  },
  "meeting_place": {
    "messages": [],
    "choices": [
      {
        "text": "了解！楽しみ！",
        "replies": [
          "あたしも！また連絡するね！"
        ],
        "next": "meeting_wait_confirmation",
        "affection": 1
      }
    ]
  },
  "meeting_wait_confirmation": {
    "messages": [],
    "choices": [
      {
        "text": "デート前日へ進む",
        "next": "meeting_confirmation",
        "advanceOnly": true
      }
    ]
  },
  "meeting_confirmation": {
    "time": {
      "meetingOffset": -1,
      "hour": 21,
      "minute": 0
    },
    "messages": [
      "明日楽しみだね〜！",
      "13時に駅ね！"
    ],
    "choices": [
      {
        "text": "楽しみにしてる！",
        "replies": [
          "寝坊しないようにしよ笑"
        ],
        "next": "meeting_wait_day",
        "affection": 1
      }
    ]
  },
  "meeting_wait_day": {
    "messages": [],
    "choices": [
      {
        "text": "待ち合わせ当日へ進む",
        "next": "meeting_day",
        "advanceOnly": true
      }
    ]
  },
  "meeting_day": {
    "time": {
      "meetingOffset": 0,
      "hour": 12,
      "minute": 45
    },
    "messages": [
      "もうすぐ駅着くよ！",
      "黒いジャケット着てる！"
    ],
    "choices": [
      {
        "text": "もうすぐ着くよ！",
        "replies": [
          "おっけー！待ってるね！"
        ],
        "next": null,
        "affection": 1,
        "event": "meeting_accepted"
      }
    ]
  },
  "after_meeting": {
    "messages": [],
    "choices": [
      {
        "text": "今日は楽しかった！",
        "replies": [
          "あたしも！また遊ぼうね！"
        ],
        "next": null,
        "affection": 2,
        "event": "moka_date_complete"
      }
    ]
  }
});
[endscript]
[return]
