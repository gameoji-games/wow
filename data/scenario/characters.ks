
; VVOVV! 共通人物データ

[iscript]

var state = TYRANO.kag.stat.f;

if (!state.characters) {

    state.characters = [

        {
            id:"sora",
            name:"そら",
            icon:"",
            color:"#53627D",
            bio:"暇なときに浮上してます。気軽に絡んでください。",
            following:24,
            followers:18,
            followed:false,
            romance:false,
            affection:0,
            progress:0
        },

        {
            id:"nagi",
            name:"nagi",
            icon:"",
            color:"#685875",
            bio:"夜型。基本暇してます。",
            following:12,
            followers:15,
            followed:false,
            romance:true,
            affection:0,
            progress:0
        },

        {
            id:"shiro",
            name:"しろ",
            icon:"",
            color:"#496E69",
            bio:"雑談好きです。",
            following:36,
            followers:42,
            followed:false,
            romance:false,
            affection:0,
            progress:0
        },

        {
            id:"yuu",
            name:"ゆう",
            icon:"",
            color:"#7C6758",
            bio:"よろしくお願いします。",
            following:8,
            followers:11,
            followed:false,
            romance:false,
            affection:0,
            progress:0
        },

        {
            id:"mizu",
            name:"みず",
            icon:"",
            color:"#665D83",
            bio:"低浮上。",
            following:16,
            followers:20,
            followed:false,
            romance:false,
            affection:0,
            progress:0
        },

        {
            id:"kuro",
            name:"くろ",
            icon:"",
            color:"#526E70",
            bio:"ゲームと音楽が好き。",
            following:32,
            followers:28,
            followed:false,
            romance:false,
            affection:0,
            progress:0
        }

    ];

}

// 既存データへの攻略対象設定

state.characters.forEach(function(user) {

    if (typeof user.romance !== "boolean") {

        user.romance = user.id === "nagi";

    }

});

// 投稿データ

if (!state.posts) {

    state.posts = [

        {
            id:"post01",
            user:"sora",
            body:"誰か暇な人話しませんか？",
            time:"1秒前"
        },

        {
            id:"post02",
            user:"nagi",
            body:"生活リズム終わってる",
            time:"15秒前"
        },

        {
            id:"post03",
            user:"shiro",
            body:"今日寒すぎる",
            time:"1分前"
        },

        {
            id:"post04",
            user:"yuu",
            body:"寝るか迷う",
            time:"3分前"
        },

        {
            id:"post05",
            user:"mizu",
            body:"久しぶりにログインした",
            time:"5分前"
        },

        {
            id:"post06",
            user:"kuro",
            body:"なんか面白いゲームないかな",
            time:"8分前"
        }

    ];

}

if (!state.conversations) {

    state.conversations = {};

}

[endscript]

[return]
