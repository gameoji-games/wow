; VVOVV! 人物定義と保存状態の同期
[iscript]
(function() {
    var state = TYRANO.kag.stat.f;
    var definitions = [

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
            cover:"./data/fgimage/norte_header.png",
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
            id:"moka", username:"moka", name:"モカ",
            icon:"./data/fgimage/moka_icon.png", cover:"./data/fgimage/moka_header.png",
            color:"#A27C65", bio:"カラオケとカフェ巡りがすき！\nかわいいものと変な生き物もすき\n気軽に絡んで〜！",
            following:38, followers:45, followed:false, romance:true, affection:0, progress:0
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
    var initialPosts = [
        {id:"moka_post01",user:"moka",body:"カラオケ行きたすぎる〜\n誰か一緒に行こ笑",time:"30秒前"},
        {id:"moka_post02",user:"moka",body:"新しいネイルかわいすぎてずっと見てる",time:"3分前"},
        {id:"moka_post03",user:"moka",body:"ヤドクガエルってめっちゃかわいくない？\n友達に全然共感してもらえない笑",time:"10分前"},
        {id:"moka_post04",user:"moka",body:"おしゃれなカフェ見つけた！\n今度行ってみよ",time:"20分前"},
        {id:"moka_post05",user:"moka",body:"夜って急に誰かと話したくなるよね",time:"昨日"},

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
    var hadPosts = Array.isArray(state.posts);
    if (!Array.isArray(state.characters)) state.characters = [];
    if (!hadPosts) state.posts = [];
    var added = Object.create(null);
    definitions.forEach(function(def) {
        var user = state.characters.find(function(c) { return c.id === def.id; });
        if (!user) {
            user = Object.assign({}, def);
            state.characters.push(user);
            added[def.id] = true;
        } else {
            Object.keys(def).forEach(function(key) {
                if (["followed", "affection", "progress", "following", "followers"].indexOf(key) !== -1) {
                    if (typeof user[key] === "undefined") user[key] = def[key];
                } else {
                    user[key] = def[key];
                }
            });
        }
    });
    initialPosts.forEach(function(post) {
        if ((!hadPosts || added[post.user]) && !state.posts.some(function(p) { return p.id === post.id; })) {
            state.posts.push(Object.assign({}, post));
        }
    });
    if (!state.conversations) state.conversations = {};
})();
[endscript]
[return]
