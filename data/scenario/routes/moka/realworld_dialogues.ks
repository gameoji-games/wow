[iscript]
TYRANO.kag.stat.f.realworld_dialogues.moka = {
  "first_meeting": {
    "start": "arrival",
    "startTime": {
      "day": 4,
      "hour": 13,
      "minute": 0
    },
    "endTime": {
      "day": 4,
      "hour": 17,
      "minute": 30
    },
    "returnTime": {
      "day": 4,
      "hour": 18,
      "minute": 30
    },
    "nodes": {
      "arrival": {
        "location": "駅前",
        "background": "station.png",
        "character": null,
        "speaker": "",
        "text": "約束の時間に駅へ向かった。",
        "next": "greeting"
      },
      "greeting": {
        "character": "moka_smile.png",
        "speaker": "moka",
        "text": "あっ、{player}！こっちこっち！",
        "choices": [
          {
            "text": "モカ、こんにちは！",
            "affection": 2,
            "next": "walk"
          },
          {
            "text": "ちょっと緊張するね",
            "affection": 2,
            "next": "walk"
          }
        ]
      },
      "walk": {
        "location": "街中",
        "background": "street.png",
        "character": "moka_normal.png",
        "speaker": "moka",
        "text": "なんか電話で話した人が目の前にいるの、不思議だね笑",
        "next": "cafe"
      },
      "cafe": {
        "location": "カフェ",
        "background": "cafe.png",
        "character": "moka_smile.png",
        "speaker": "moka",
        "text": "ここ気になってたんだ！何頼む？",
        "time": {
          "day": 4,
          "hour": 13,
          "minute": 30
        },
        "choices": [
          {
            "text": "モカのおすすめにする",
            "affection": 2,
            "next": "recommend"
          },
          {
            "text": "好きなものを頼もう",
            "affection": 1,
            "next": "recommend"
          }
        ]
      },
      "recommend": {
        "character": "moka_smile.png",
        "speaker": "moka",
        "text": "じゃあ一緒にメニュー見よ！",
        "next": "talk"
      },
      "talk": {
        "character": "moka_normal.png",
        "speaker": "moka",
        "text": "あたしさ、こうやって気楽に話せるの結構好きなんだよね。",
        "choices": [
          {
            "text": "自分も楽しいよ",
            "affection": 3,
            "next": "shy"
          },
          {
            "text": "時間が経つの早いね",
            "affection": 2,
            "next": "shy"
          }
        ]
      },
      "shy": {
        "character": "moka_shy.png",
        "speaker": "moka",
        "text": "えへへ、なんか直接言われると照れるね笑",
        "next": "evening"
      },
      "evening": {
        "location": "街中",
        "background": "street_evening.png",
        "character": "moka_normal.png",
        "speaker": "moka",
        "text": "もうこんな時間じゃん！駅まで一緒に行こ！",
        "time": {
          "day": 4,
          "hour": 16,
          "minute": 30
        },
        "next": "farewell"
      },
      "farewell": {
        "location": "駅前",
        "background": "station_evening.png",
        "character": "moka_smile.png",
        "speaker": "moka",
        "text": "今日はありがと！また遊ぼうね！",
        "choices": [
          {
            "text": "うん、またね！",
            "affection": 2,
            "next": "end"
          },
          {
            "text": "気をつけて帰ってね",
            "affection": 2,
            "next": "end"
          }
        ]
      },
      "end": {
        "character": null,
        "speaker": "",
        "text": "モカと別れ、帰路についた。",
        "end": true
      }
    }
  }
};
[endscript]
[return]
