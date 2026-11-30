
; VVOVV! ノルテ専用ストーリーイベント
; 内部識別子：norte

[iscript]

var events = TYRANO.kag.stat.f.story_events;

// 初回通話終了後

events.push({

    id:"norte_after_first_call",

    user:"norte",

    conditions:{
        event:"call_completed",
        minStage:0
    },

    effects:{

        stage:3,

        notification:{
            body:"ノルテからメッセージが届きました",
            time:"たった今"
        },

        messages:[
            "お疲れ様です",
            "思ったより長く話してましたね"
        ],

        post:{
            body:"気づいたら1時間以上経ってた",
            time:"たった今"
        },

        nextDialogue:"after_call"

    }

});

// デート終了後・好感度が高い場合

events.push({

    id:"norte_after_meeting_high",

    user:"norte",

    conditions:{
        event:"meeting_completed",
        minStage:6,
        minAffection:30
    },

    effects:{

        stage:6,

        notification:{
            body:"ノルテからメッセージが届きました",
            time:"たった今"
        },

        messages:[
            "今日はお疲れ様です",
            "もう家着きました？",
            "ワッフル美味しかったですね",
            "またあの店行ってもいいですね"
        ],

        post:{
            body:"外出るまでが面倒なだけで出たら案外悪くない",
            time:"たった今"
        },

        nextDialogue:"after_meeting_high"

    }

});

// デート終了後・好感度が中程度の場合

events.push({

    id:"norte_after_meeting_normal",

    user:"norte",

    conditions:{
        event:"meeting_completed",
        minStage:6,
        minAffection:20
    },

    effects:{

        stage:6,

        notification:{
            body:"ノルテからメッセージが届きました",
            time:"たった今"
        },

        messages:[
            "今日はお疲れ様です",
            "ワッフル美味しかったですね"
        ],

        nextDialogue:"after_meeting_normal"

    }

});

// デート終了後・好感度が低い場合

events.push({

    id:"norte_after_meeting_low",

    user:"norte",

    conditions:{
        event:"meeting_completed",
        minStage:6
    },

    effects:{

        stage:6,

        notification:{
            body:"ノルテからメッセージが届きました",
            time:"たった今"
        },

        messages:[
            "今日はお疲れ様です"
        ],

        nextDialogue:"after_meeting_low"

    }

});

[endscript]

[return]
