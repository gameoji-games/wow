; VVOVV! ホーム画面・オートセーブ対応

[clearfix]
[cm]
[layopt layer="message" visible=false]

[eval exp="f.current_page = 'home'"]

[call storage="characters.ks"]
[call storage="time.ks"]
[call storage="dm_system.ks"]

[html left="0" top="0"]

<style>

.wow-home {
    position:absolute;
    left:0;
    top:0;
    width:720px;
    height:1280px;
    background:#141C29;
    color:#EEEEEE;
    font-family:sans-serif;
    pointer-events:auto;
}

.wow-home-header {
    position:absolute;
    top:25px;
    left:30px;
    width:660px;
    height:80px;
    display:flex;
    align-items:center;
    gap:25px;
}

.wow-logo {
    font-size:54px;
    font-weight:800;
    letter-spacing:2px;
    color:#78A9FF;
    margin-right:auto;
}

.wow-header-button {
    width:65px;
    height:65px;
    display:flex;
    align-items:center;
    justify-content:center;
    border-radius:18px;
    cursor:pointer;
}

.wow-feed-tabs {
    position:absolute;
    top:125px;
    left:30px;
    width:660px;
    height:70px;
    display:flex;
    gap:12px;
}

.wow-feed-tab {
    flex:1;
    display:flex;
    align-items:center;
    justify-content:center;
    border-radius:18px;
    font-size:27px;
    color:#8D9BAE;
    cursor:pointer;
}

.wow-feed-scroll {
    position:absolute;
    top:215px;
    left:0;
    width:720px;
    height:925px;
    overflow-y:auto;
    overflow-x:hidden;
    touch-action:pan-y;
}

.wow-room-panel {
    margin:0 25px 25px;
    padding:25px;
    border-radius:24px;
    background:#202D40;
}

.wow-room-item {
    display:flex;
    align-items:center;
    gap:20px;
    padding:14px 0;
}

.wow-room-icon {
    width:60px;
    height:60px;
    border-radius:16px;
    background:#2C3B50;
    display:flex;
    align-items:center;
    justify-content:center;
}

.wow-post-card {
    margin:0 25px 20px;
    padding:25px;
    background:#202D40;
    border-radius:24px;
}

.wow-post-header {
    display:flex;
    align-items:center;
    gap:18px;
}

.wow-post-avatar {
    position:relative;
    width:70px;
    height:70px;
    border-radius:50%;
    overflow:hidden;
    flex-shrink:0;
    cursor:pointer;
}

.wow-post-name {
    font-size:27px;
    font-weight:bold;
    cursor:pointer;
}

.wow-post-time {
    margin-left:auto;
    font-size:20px;
    color:#8D9BAE;
}

.wow-post-body {
    margin-top:20px;
    font-size:27px;
    line-height:1.65;
    white-space:pre-wrap;
    overflow-wrap:anywhere;
}

.wow-post-actions {
    margin-top:22px;
    display:flex;
    align-items:center;
    gap:35px;
    color:#8D9BAE;
}

.wow-like {
    font-size:38px;
    line-height:40px;
    cursor:pointer;
}

</style>

<div class="wow-home">

    <!-- ヘッダー -->

    <div class="wow-home-header">

        <div class="wow-logo">VVOVV!</div>

        <div class="wow-header-button">

            <svg width="38" height="38" viewBox="0 0 24 24" fill="none" stroke="#8D9BAE" stroke-width="1.8" stroke-linecap="round">

                <circle cx="10" cy="10" r="6.5"/>

                <path d="M15 15L21 21"/>

            </svg>

        </div>

        <div class="wow-header-button wow-compose-open" role="button" aria-label="投稿を作成" style="background:#2C3B50;">

            <svg width="38" height="38" viewBox="0 0 24 24" fill="none" stroke="#78A9FF" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">

                <path d="M12 4H4V20H20V12"/>

                <path d="M10 14L12 9L19 2L22 5L15 12Z"/>

            </svg>

        </div>

    </div>

    <!-- フィード切り替え -->

    <div class="wow-feed-tabs">

        <div class="wow-feed-tab" data-feed="open">

            みんな

        </div>

        <div class="wow-feed-tab" data-feed="following">

            フォロー

        </div>

    </div>

    <!-- タイムライン -->

    <div class="wow-feed-scroll">

        <div class="wow-open-feed">

            <div class="wow-room-panel">

                <div style="display:flex;align-items:center;gap:15px;margin-bottom:15px;font-size:28px;font-weight:bold;">

                    <svg width="38" height="38" viewBox="0 0 24 24" fill="none" stroke="#78A9FF" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">

                        <path d="M3 14V11A9 9 0 0 1 21 11V14"/>

                        <rect x="3" y="12" width="5" height="8" rx="2"/>

                        <rect x="16" y="12" width="5" height="8" rx="2"/>

                    </svg>

                    ボイスラウンジ

                </div>

                <div class="wow-room-list"></div>

            </div>

            <div style="margin:0 30px 20px;font-size:27px;font-weight:bold;">

                最新の投稿

            </div>

            <div class="wow-post-list"></div>

        </div>

        <div class="wow-following-feed" style="display:none;"></div>

    </div>

</div>

[endhtml]

[iscript]

(function() {

    var kag = TYRANO.kag;

    var state = kag.stat.f;

    var page = $(".wow-home");

    // 初期化

    if (!state.likes) {

        state.likes = {};

    }

    if (!state.home_feed) {

        state.home_feed = "open";

    }

    // オートセーブ処理

    function runAutosave(reason) {

        if (
            !kag.wowSave ||
            typeof kag.wowSave.autosave !== "function"
        ) {

            console.warn(
                "VVOVV! Autosave: 保存システムがありません"
            );

            return;

        }

        try {

            var result = kag.wowSave.autosave(reason);

            if (result.success) {

                console.log(
                    "VVOVV! Autosave: 保存完了",
                    reason
                );

            } else if (result.skipped) {

                console.log(
                    "VVOVV! Autosave: 保存を省略",
                    result.reason
                );

            } else {

                console.warn(
                    "VVOVV! Autosave: 保存失敗",
                    kag.wowSave.getLastError()
                );

            }

        } catch(error) {

            console.warn(
                "VVOVV! Autosave:",error
            );

        }

    }

    // ボイスラウンジ

    var rooms = [

        {name:"雑談",count:2},

        {name:"暇電",count:4},

        {name:"MBTI",count:3},

        {name:"ゲーム",count:1}

    ];

    rooms.forEach(function(room) {

        page.find(".wow-room-list").append(`

            <div class="wow-room-item">

                <div class="wow-room-icon">

                    <svg width="36" height="36" viewBox="0 0 24 24" fill="none" stroke="#78A9FF" stroke-width="2" stroke-linecap="round">

                        <path d="M3 10V14 M7 6V18 M12 3V21 M17 7V17 M21 10V14"/>

                    </svg>

                </div>

                <div style="font-size:26px;">

                    ${room.name}

                </div>

                <div style="margin-left:auto;font-size:21px;color:#8D9BAE;">

                    ${room.count}人参加中

                </div>

                <svg width="25" height="25" viewBox="0 0 24 24" fill="none" stroke="#8D9BAE" stroke-width="2">

                    <path d="M9 5L16 12L9 19"/>

                </svg>

            </div>

        `);

    });

    // 投稿カード生成

    function createPost(post,user) {

        var liked = state.likes[post.id];

        var item = $(`

            <div class="wow-post-card">

                <div class="wow-post-header">

                    <div class="wow-open-profile wow-post-avatar" data-user="${user.id}" style="background:${user.color};">

                        <div style="position:absolute;top:10px;left:23px;width:24px;height:24px;background:#BBBBBB;border-radius:50%;"></div>

                        <div style="position:absolute;top:40px;left:10px;width:50px;height:40px;background:#BBBBBB;border-radius:30px 30px 0 0;"></div>

                    </div>

                    <div class="wow-open-profile wow-post-name" data-user="${user.id}"></div>

                    <div class="wow-post-time"></div>

                </div>

                <div class="wow-post-body"></div>

                <div class="wow-post-actions">

                    <div class="wow-like" data-post="${post.id}" style="color:${liked ? "#EF6680" : "#8D9BAE"};">

                        ${liked ? "♥" : "♡"}

                    </div>

                    <svg width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="#8D9BAE" stroke-width="1.8" stroke-linejoin="round">

                        <path d="M21 11C21 5 17 2 12 2C6 2 2 6 2 11C2 14 3 16 5 18L3 22L10 20C17 21 21 17 21 11Z"/>

                    </svg>

                    <div style="margin-left:auto;font-size:32px;">⋯</div>

                </div>

            </div>

        `);

        item.find(".wow-post-name").text(
            user.name
        );

        item.find(".wow-post-time").text(
            kag.wowTime.postLabel(post)
        );

        item.find(".wow-post-body").text(
            post.body
        );

        if (user.icon) {

            item.find(".wow-post-avatar").empty().append(

                $("<img>").attr(
                    "src",user.icon
                ).css({

                    width:"100%",

                    height:"100%",

                    objectFit:"cover"

                })

            );

        }

        return item;

    }

    // タイムライン生成

    var followingCount = 0;

    function postStamp(post) { return kag.wowTime.postStamp(post); }
    state.posts.slice().sort(function(a,b){return postStamp(b)-postStamp(a);}).forEach(function(post) {

        var user = state.characters.find(function(c) {

            return c.id === post.user;

        });

        if (!user) return;

        page.find(".wow-post-list").append(

            createPost(post,user).attr("data-post-stamp",postStamp(post))

        );

        if (user.followed) {

            page.find(".wow-following-feed").append(

                createPost(post,user).attr("data-post-stamp",postStamp(post))

            );

            followingCount++;

        }

    });

    // フォロー中の投稿がない場合

    if (followingCount === 0) {

        page.find(".wow-following-feed").append(`

            <div style="margin:30px 25px;padding:70px 25px;border-radius:24px;background:#202D40;text-align:center;color:#8D9BAE;font-size:26px;line-height:1.8;">

                まだ投稿がありません。

                <br>

                気になるユーザーをフォローしてみましょう。

            </div>

        `);

    }

    // フィード切り替え

    function showFeed(feed) {

        state.home_feed = feed;

        page.find(".wow-feed-tab").css({

            background:"transparent",

            color:"#8D9BAE",

            fontWeight:"normal"

        });

        page.find(".wow-feed-tab").filter(function() {

            return $(this).attr("data-feed") === feed;

        }).css({

            background:"#2C3B50",

            color:"#78A9FF",

            fontWeight:"bold"

        });

        if (feed === "following") {

            page.find(".wow-open-feed").hide();

            page.find(".wow-following-feed").show();

        } else {

            page.find(".wow-following-feed").hide();

            page.find(".wow-open-feed").show();

        }

        page.find(".wow-feed-scroll").scrollTop(0);

    }

    page.find(".wow-feed-tab").on("click",function(e) {

        e.stopPropagation();

        showFeed(
            $(this).attr("data-feed")
        );

    });

    // プレイヤー投稿（保存順は古い順）
    if (!Array.isArray(state.player_posts)) state.player_posts = [];
    function renderPlayerPosts() {
        page.find(".wow-player-post-card").remove();
        state.player_posts.forEach(function(post) {
            var card = $("<div>").addClass("wow-post-card wow-player-post-card");
            var header = $("<div>").addClass("wow-post-header");
            var avatar = $("<div>").addClass("wow-post-avatar").css({background:"#344D75",display:"flex",alignItems:"center",justifyContent:"center",cursor:"default"});
            avatar.append('<svg width="44" height="44" viewBox="0 0 24 24" fill="none" stroke="#A8C5F5" stroke-width="1.5" stroke-linecap="round"><circle cx="12" cy="8" r="4"/><path d="M4 21V19C4 12 20 12 20 19V21"/></svg>');
            var identity = $("<div>").css({flex:"1",minWidth:0});
            identity.append($("<div>").addClass("wow-post-name").css({cursor:"default",overflowWrap:"anywhere"}).text(state.player_name || "ゲスト"));
            header.append(avatar,identity,$("<div>").addClass("wow-post-time").text(kag.wowTime.postLabel(post)));
            card.append(header);
            card.append($("<div>").addClass("wow-post-body").text(post.body || ""));
            page.find(".wow-post-list").append(card.attr("data-post-stamp",postStamp(post)));
        });
        var list=page.find(".wow-post-list");
        list.children("[data-post-stamp]").sort(function(a,b){return Number($(b).attr("data-post-stamp"))-Number($(a).attr("data-post-stamp"));}).appendTo(list);
    }
    renderPlayerPosts();
    var groups = [
        [{text:"今日は、"},{text:"最近は、"},{text:"休日は、"}],
        [{text:"音楽を聴くこと",tag:"music"},{text:"カラオケに行くこと",tag:"karaoke"},{text:"カフェで過ごすこと",tag:"cafe"},{text:"一人でのんびりすること",tag:"solitude"}],
        [{text:"が好き。"},{text:"を楽しみたい。"},{text:"で気分転換してる。"}]
    ];
    page.find(".wow-compose-open").on("click",function(e) {
        e.stopPropagation();
        if (page.find(".wow-compose-overlay").length) return;
        var selected = [0,0,0];
        var overlay = $("<div>").addClass("wow-compose-overlay").css({position:"absolute",inset:0,zIndex:150,background:"rgba(0,0,0,.65)",display:"flex",alignItems:"center",justifyContent:"center"});
        var panel = $("<div>").css({width:"640px",maxHeight:"85%",overflowY:"auto",touchAction:"pan-y",boxSizing:"border-box",padding:"28px",background:"#202D40",borderRadius:"24px",fontSize:"26px"});
        var preview = $("<div>").css({padding:"20px",background:"#141C29",borderRadius:"15px",margin:"20px 0",overflowWrap:"anywhere"});
        function body() { return groups.map(function(g,i){return g[selected[i]].text;}).join(""); }
        function refresh() { preview.text(body()); }
        panel.append($("<div>").css({fontSize:"32px",fontWeight:"bold",marginBottom:"20px"}).text("投稿を作成"));
        groups.forEach(function(group,i) {
            var row = $("<div>").css({display:"flex",flexWrap:"wrap",gap:"10px",marginBottom:"18px"});
            panel.append($("<div>").css({marginBottom:"10px",color:"#AAB8CB"}).text(["書き出し","話題","気持ち"][i]));
            group.forEach(function(option,j) {
                var b = $("<button type='button'>").css({fontSize:"25px",padding:"12px",border:0,borderRadius:"12px",color:"#EEEEEE",background:j===0?"#35679C":"#34445A"}).text(option.text);
                b.on("click",function(ev){ev.stopPropagation();selected[i]=j;row.children().css("background","#34445A");b.css("background","#35679C");refresh();});
                row.append(b);
            });
            panel.append(row);
        });
        panel.append(preview);
        var actions = $("<div>").css({display:"flex",justifyContent:"space-between",gap:"20px"});
        function action(label,color,fn) { return $("<button type='button'>").css({flex:1,padding:"16px",fontSize:"27px",border:0,borderRadius:"14px",background:color,color:"#EEEEEE"}).text(label).on("click",function(ev){ev.stopPropagation();fn();}); }
        actions.append(action("キャンセル","#34445A",function(){overlay.remove();}));
        var submitted = false;
        actions.append(action("投稿","#35679C",function(){
            if(submitted) return;
            submitted = true;
            var time = kag.wowTime ? kag.wowTime.formatDateTime(kag.wowTime.now()) : "たった今";
            state.player_posts.push({id:"player_"+Date.now()+"_"+state.player_posts.length,user:"player",body:body(),time:time,postStamp:kag.wowTime.postNow(),tags:[groups[1][selected[1]].tag]});
            overlay.remove();
            renderPlayerPosts();
            showFeed("open");
            var tag = groups[1][selected[1]].tag;
            var openings = {
                music:["投稿見たんだけど！","音楽好きなの？","あたしもよく聴くんだよね笑"],
                karaoke:["投稿見たんだけど！","カラオケ好きなの？","あたしもめっちゃ行くんだよね笑"],
                cafe:["投稿見たんだけど！","カフェ好きなの？","あたしもカフェ巡り好きなんだよね！"]
            };
            if (openings[tag] && !state.conversations.moka) {
                state.conversations.moka = {history:[],node:"incoming",introduced:true,finished:false,pending:[],event:null,unread:0};
                // 保存可能な状態で投稿と初回DMの予約を一緒に保持する。
                state.conversations.moka.pending = openings[tag].slice();
                kag.wowDM.kick();
            }
            runAutosave("post");
        }));
        panel.append(actions);overlay.append(panel);page.append(overlay);refresh();
    });

    // 保存されたフィードを表示

    showFeed(state.home_feed);

    // プロフィール画面への移動

    page.find(".wow-open-profile").on("click",function(e) {

        e.stopPropagation();

        state.selected_user =
            $(this).attr("data-user");

        kag.ftag.startTag("jump",{

            storage:"profile.ks"

        });

    });

    // いいね・取り消し

    page.find(".wow-like").on("click",function(e) {

        e.stopPropagation();

        var id = $(this).attr("data-post");

        state.likes[id] = !state.likes[id];

        page.find(".wow-like").filter(function() {

            return $(this).attr("data-post") === id;

        }).text(

            state.likes[id] ? "♥" : "♡"

        ).css(

            "color",

            state.likes[id] ? "#EF6680" : "#8D9BAE"

        );

        // いいね変更時にオートセーブ

        runAutosave("like");

    });

    if (!Array.isArray(state.notifications)) {
        state.notifications = [{id:"welcome",user:"system",body:"VVOVV!へようこそ！新しいつながりを見つけましょう。",time:"たった今",read:false}];
    }

    // ホーム画面の初期化完了後にオートセーブ

    runAutosave("home");

})();

[endscript]

[call storage="navigation.ks"]

[s]