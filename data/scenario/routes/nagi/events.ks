; VVOVV! nagi専用ストーリーイベント

[iscript]

var events = TYRANO.kag.stat.f.story_events;

// 初回通話終了後

events.push({

    id:"nagi_after_first_call",

    user:"nagi",

    conditions:{
        event:"call_completed",
        minStage:0
    },

    effects:{

        stage:3,

        notification:{
            body:"nagiからメッセージが届きました",
            time:"たった今"
        },

        messages:[
            "さっきはありがと",
            "思ってたより話しやすかった",
            "また暇なとき話そうな"
        ],

        post:{
            body:"久しぶりに人と話した。たまにはいいな。",
            time:"たった今"
        },

        nextDialogue:"after_call"

    }

});

// デート終了後・好感度が高い場合

events.push({

    id:"nagi_after_meeting_high",

    user:"nagi",

    conditions:{
        event:"meeting_completed",
        minStage:6,
        minAffection:30
    },

    effects:{

        stage:6,

        notification:{
            body:"nagiからメッセージが届きました",
            time:"たった今"
        },

        messages:[
            "今日はありがとな",
            "もう家着いた？",
            "なんか帰るの早かった気がする",
            "もう少し一緒にいたかったかも"
        ],

        post:{
            body:"今日は珍しく楽しかった。",
            time:"たった今"
        },

        nextDialogue:"after_meeting_high"

    }

});

// デート終了後・好感度が中程度の場合

events.push({

    id:"nagi_after_meeting_normal",

    user:"nagi",

    conditions:{
        event:"meeting_completed",
        minStage:6,
        minAffection:20
    },

    effects:{

        stage:6,

        notification:{
            body:"nagiからメッセージが届きました",
            time:"たった今"
        },

        messages:[
            "今日はお疲れ",
            "普通に楽しかった",
            "また時間合ったら遊ぼう"
        ],

        nextDialogue:"after_meeting_normal"

    }

});

// デート終了後・好感度が低い場合

events.push({

    id:"nagi_after_meeting_low",

    user:"nagi",

    conditions:{
        event:"meeting_completed",
        minStage:6
    },

    effects:{

        stage:6,

        notification:{
            body:"nagiからメッセージが届きました",
            time:"たった今"
        },

        messages:[
            "今日はお疲れさま",
            "気をつけて帰ってな"
        ],

        nextDialogue:"after_meeting_low"

    }

});

[endscript]

[return]