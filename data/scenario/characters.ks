
; VVOVV! 共通人物データ
; ノルテ・プロフィール・SNS投稿・アイコン設定
; 内部IDと表示用ユーザーIDの分離

[iscript]

var state = TYRANO.kag.stat.f;

if (!state.characters) {

    state.characters = [

        {
            id:"sora",
            username:"sora",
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
            id:"norte",
            username:"norte",
            name:"ノルテ",
            icon:"./data/fgimage/norte_icon.png",
            color:"#685875",
            bio:"",
            following:12,
            followers:15,
            followed:false,
            romance:true,
            affection:0,
            progress:0
        },

        {
            id:"shiro",
            username:"shiro",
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
            username:"yuu",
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
            username:"mizu",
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
            username:"kuro",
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

        user.romance = user.id === "norte";

    }

});

// 既存セーブへの表示用ユーザーID設定

state.characters.forEach(function(user) {

    if (
        typeof user.username !== "string" ||
        user.username.trim() === ""
    ) {

        user.username = user.id;

    }

});

// 既存セーブへの人物設定反映
// 内部ID・好感度・フォロー状態・進行度は維持する

state.characters.forEach(function(user) {

    if (user.id === "norte") {

        user.name = "ノルテ";
        user.username = "norte";
        user.bio = "";
        user.icon = "./data/fgimage/norte_icon.png";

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
            user:"norte",
            body:"この曲のイントロだけで一生満足できる",
            time:"15秒前"
        },

        {
            id:"post03",
            user:"shiro",
            body:"今日寒すぎる",
            time:"1分前"
        },

        {
            id:"post07",
            user:"norte",
            body:"話したいと話しかけたいは別",
            time:"2分前"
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
            id:"post08",
            user:"norte",
            body:"何もしてないのに一日が終わるのおかしいだろ！！！",
            time:"6分前"
        },

        {
            id:"post06",
            user:"kuro",
            body:"なんか面白いゲームないかな",
            time:"8分前"
        },

        {
            id:"post09",
            user:"norte",
            body:"語感だけで好きになる言葉がある",
            time:"12分前"
        },

        {
            id:"post10",
            user:"norte",
            body:"同じ曲を聴きすぎて次の曲が流れると違和感がある",
            time:"25分前"
        }

    ];

}

if (!state.conversations) {

    state.conversations = {};

}

[endscript]

[return]
