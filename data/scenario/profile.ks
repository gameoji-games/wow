
; VVOVV! ユーザープロフィール

[clearfix]
[cm]
[layopt layer="message" visible=false]

[call storage="characters.ks"]

[html left="0" top="0"]

<style>

.wow-profile-page {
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

.wow-profile-header {
    position:absolute;
    top:20px;
    left:25px;
    width:670px;
    height:80px;
    display:flex;
    align-items:center;
    justify-content:center;
}

.wow-user-back {
    position:absolute;
    left:0;
    width:65px;
    height:65px;
    border:none;
    border-radius:16px;
    background:#202D40;
    color:#EEEEEE;
    display:flex;
    align-items:center;
    justify-content:center;
    cursor:pointer;
}

.wow-profile-scroll {
    position:absolute;
    top:115px;
    left:0;
    width:720px;
    height:1165px;
    overflow-y:auto;
    overflow-x:hidden;
    touch-action:pan-y;
}

.wow-profile-card {
    margin:0 25px 25px;
    background:#202D40;
    border-radius:26px;
    overflow:hidden;
}

.wow-profile-cover {
    position:relative;
    width:100%;
    height:200px;
    overflow:hidden;
}

.wow-user-icon {
    width:130px;
    height:130px;
    border-radius:50%;
    overflow:hidden;
    display:flex;
    align-items:center;
    justify-content:center;
    flex-shrink:0;
}

.wow-profile-action {
    flex:1;
    height:70px;
    padding:0;
    border:none;
    border-radius:16px;
    font-family:sans-serif;
    font-size:27px;
    font-weight:bold;
    cursor:pointer;
    display:flex;
    align-items:center;
    justify-content:center;
}

.wow-profile-tabs {
    display:flex;
    gap:12px;
    margin:0 25px 25px;
}

.wow-profile-tab {
    flex:1;
    height:65px;
    border-radius:16px;
    display:flex;
    align-items:center;
    justify-content:center;
    font-size:25px;
    color:#8D9BAE;
    cursor:pointer;
}

.wow-profile-post {
    margin:0 25px 20px;
    padding:25px;
    background:#202D40;
    border-radius:24px;
}

.wow-small-avatar {
    width:65px;
    height:65px;
    border-radius:50%;
    overflow:hidden;
    display:flex;
    align-items:center;
    justify-content:center;
    flex-shrink:0;
}

.wow-profile-like {
    font-size:35px;
    cursor:pointer;
}

</style>

<div class="wow-profile-page">

    <div class="wow-profile-header">

        <button class="wow-user-back">

            <svg width="38" height="38"
                viewBox="0 0 24 24"
                fill="none"
                stroke="currentColor"
                stroke-width="2"
                stroke-linecap="round"
                stroke-linejoin="round">

                <path d="M15 5L8 12L15 19"/>

            </svg>

        </button>

        <div style="font-size:32px;font-weight:bold;">

            プロフィール

        </div>

    </div>

    <div class="wow-profile-scroll">

        <div class="wow-profile-card">

            <div class="wow-profile-cover">

                <div style="
                    position:absolute;
                    right:-40px;
                    top:-100px;
                    width:300px;
                    height:300px;
                    border-radius:50%;
                    background:rgba(255,255,255,0.07);
                "></div>

                <div style="
                    position:absolute;
                    right:100px;
                    bottom:-130px;
                    width:270px;
                    height:270px;
                    border-radius:50%;
                    background:rgba(255,255,255,0.05);
                "></div>

            </div>

            <div style="padding:25px;">

                <div style="
                    display:flex;
                    align-items:center;
                    gap:25px;
                ">

                    <div class="wow-user-icon"></div>

                    <div style="flex:1;min-width:0;">

                        <div class="wow-user-name"
                            style="
                                font-size:35px;
                                font-weight:bold;
                                overflow-wrap:anywhere;
                            ">
                        </div>

                        <div class="wow-user-id"
                            style="
                                margin-top:8px;
                                font-size:23px;
                                color:#8D9BAE;
                            ">
                        </div>

                    </div>

                </div>

                <div class="wow-user-bio"
                    style="
                        margin-top:30px;
                        font-size:25px;
                        line-height:1.6;
                        overflow-wrap:anywhere;
                    ">
                </div>

                <div style="
                    display:flex;
                    margin-top:30px;
                    padding:25px 0;
                    border-top:2px solid #2C3B50;
                    border-bottom:2px solid #2C3B50;
                ">

                    <div style="flex:1;text-align:center;">

                        <div class="wow-following-count"
                            style="font-size:34px;font-weight:bold;">
                        </div>

                        <div style="
                            margin-top:8px;
                            font-size:22px;
                            color:#8D9BAE;
                        ">

                            フォロー

                        </div>

                    </div>

                    <div style="flex:1;text-align:center;">

                        <div class="wow-follower-count"
                            style="font-size:34px;font-weight:bold;">
                        </div>

                        <div style="
                            margin-top:8px;
                            font-size:22px;
                            color:#8D9BAE;
                        ">

                            フォロワー

                        </div>

                    </div>

                </div>

                <div style="
                    display:flex;
                    gap:15px;
                    margin-top:25px;
                ">

                    <button class="wow-profile-action wow-follow-button">

                        フォロー

                    </button>

                    <button class="wow-profile-action wow-dm-button"
                        style="
                            background:#2C3B50;
                            color:#78A9FF;
                            gap:12px;
                        ">

                        <svg width="30" height="30"
                            viewBox="0 0 24 24"
                            fill="none"
                            stroke="currentColor"
                            stroke-width="1.7"
                            stroke-linejoin="round">

                            <path d="M3 3h18v14H9l-6 4z"/>

                        </svg>

                        DM

                    </button>

                </div>

            </div>

        </div>

        <div class="wow-profile-tabs">

            <div class="wow-profile-tab" data-tab="posts">

                投稿

            </div>

            <div class="wow-profile-tab" data-tab="album">

                アルバム

            </div>

            <div class="wow-profile-tab" data-tab="about">

                自己紹介

            </div>

        </div>

        <div class="wow-user-posts"></div>

        <div class="wow-user-album"
            style="
                display:none;
                margin-top:65px;
                text-align:center;
                color:#8D9BAE;
                font-size:26px;
            ">

            まだ画像がありません

        </div>

        <div class="wow-user-about"
            style="
                display:none;
                margin:0 25px 25px;
                padding:30px;
                background:#202D40;
                border-radius:24px;
            ">

            <div class="wow-about-text"
                style="
                    font-size:26px;
                    line-height:1.7;
                    overflow-wrap:anywhere;
                ">
            </div>

        </div>

        <div style="height:30px;"></div>

    </div>

</div>

[endhtml]

[iscript]

(function() {

    var state = TYRANO.kag.stat.f;

    if (!state.likes) {

        state.likes = {};

    }

    var user = state.characters.find(function(c) {

        return c.id === state.selected_user;

    });

    if (!user) {

        user = state.characters[0];

    }

    var returnPage = state.current_page || "home";

    var allowedPages = [
        "home",
        "circle",
        "notification",
        "mypage",
        "chat"
    ];

    if (allowedPages.indexOf(returnPage) === -1) {

        returnPage = "home";

    }

    function setAvatar(element) {

        element.empty();

        element.css("background",user.color);

        if (user.icon) {

            element.append(

                $("<img>").attr("src",user.icon).css({
                    width:"100%",
                    height:"100%",
                    objectFit:"cover"
                })

            );

        } else {

            element.append(`

                <svg width="65%" height="65%"
                    viewBox="0 0 24 24"
                    fill="none"
                    stroke="#BBBBBB"
                    stroke-width="1.5"
                    stroke-linecap="round">

                    <circle cx="12" cy="8" r="4"/>

                    <path d="M4 21V19C4 12 20 12 20 19V21"/>

                </svg>

            `);

        }

    }

    $(".wow-user-name").text(user.name);

    $(".wow-user-id").text(
        String.fromCharCode(64) + user.id
    );

    $(".wow-user-bio").text(user.bio);

    $(".wow-about-text").text(user.bio);

    $(".wow-following-count").text(user.following);

    setAvatar($(".wow-user-icon"));

    $(".wow-profile-cover").css(
        "background",
        "linear-gradient(135deg,#344D75," +
        user.color + ")"
    );

    if (user.cover) {

        $(".wow-profile-cover").empty().css({
            backgroundImage:"url('" + user.cover + "')",
            backgroundSize:"cover",
            backgroundPosition:"center"
        });

    }

    // フォロー機能

    function updateFollowButton() {

        $(".wow-follow-button").text(
            user.followed ? "フォロー中" : "フォロー"
        ).css({
            background:user.followed
                ? "#2C3B50"
                : "#78A9FF",

            color:user.followed
                ? "#78A9FF"
                : "#141C29"
        });

        $(".wow-follower-count").text(
            user.followers + (user.followed ? 1 : 0)
        );

    }

    updateFollowButton();

    $(".wow-follow-button").on("click",function(e) {

        e.stopPropagation();

        user.followed = !user.followed;

        updateFollowButton();

    });

    // 攻略対象だけDMを表示

    if (!user.romance) {

        $(".wow-dm-button").hide();

    } else {

        $(".wow-dm-button").on("click",function(e) {

            e.stopPropagation();

            state.selected_user = user.id;

            TYRANO.kag.ftag.startTag("jump",{
                storage:"talk.ks"
            });

        });

    }

    // 投稿一覧

    var userPosts = state.posts.filter(function(post) {

        return post.user === user.id;

    });

    if (userPosts.length === 0) {

        $(".wow-user-posts").append(

            $("<div>").css({
                textAlign:"center",
                marginTop:"65px",
                fontSize:"26px",
                color:"#8D9BAE"
            }).text("まだ投稿がありません")

        );

    }

    userPosts.forEach(function(post) {

        var item = $(`

            <div class="wow-profile-post">

                <div style="
                    display:flex;
                    align-items:center;
                    gap:15px;
                ">

                    <div class="wow-small-avatar"></div>

                    <div style="flex:1;">

                        <div class="wow-post-name"
                            style="font-size:27px;font-weight:bold;">
                        </div>

                        <div class="wow-post-time"
                            style="
                                margin-top:5px;
                                font-size:20px;
                                color:#8D9BAE;
                            ">
                        </div>

                    </div>

                </div>

                <div class="wow-post-body"
                    style="
                        margin-top:22px;
                        font-size:27px;
                        line-height:1.6;
                        white-space:pre-wrap;
                        overflow-wrap:anywhere;
                    ">
                </div>

                <div style="margin-top:22px;">

                    <span class="wow-profile-like"></span>

                </div>

            </div>

        `);

        setAvatar(item.find(".wow-small-avatar"));

        item.find(".wow-post-name").text(user.name);

        item.find(".wow-post-time").text(post.time);

        item.find(".wow-post-body").text(post.body);

        var like = item.find(".wow-profile-like");

        function updateLike() {

            like.text(
                state.likes[post.id] ? "♥" : "♡"
            ).css(
                "color",
                state.likes[post.id]
                    ? "#EF6680"
                    : "#8D9BAE"
            );

        }

        updateLike();

        like.on("click",function(e) {

            e.stopPropagation();

            state.likes[post.id] =
                !state.likes[post.id];

            updateLike();

        });

        $(".wow-user-posts").append(item);

    });

    // タブ切り替え

    function showProfileTab(tab) {

        $(".wow-profile-tab").css({
            background:"transparent",
            color:"#8D9BAE",
            fontWeight:"normal"
        });

        $(".wow-profile-tab").filter(function() {

            return $(this).attr("data-tab") === tab;

        }).css({
            background:"#2C3B50",
            color:"#78A9FF",
            fontWeight:"bold"
        });

        $(".wow-user-posts").hide();

        $(".wow-user-album").hide();

        $(".wow-user-about").hide();

        if (tab === "posts") {

            $(".wow-user-posts").show();

        } else if (tab === "album") {

            $(".wow-user-album").show();

        } else {

            $(".wow-user-about").show();

        }

    }

    $(".wow-profile-tab").on("click",function(e) {

        e.stopPropagation();

        showProfileTab($(this).attr("data-tab"));

    });

    showProfileTab("posts");

    // 元の画面へ戻る

    $(".wow-user-back").on("click",function(e) {

        e.stopPropagation();

        TYRANO.kag.ftag.startTag("jump",{
            storage:returnPage + ".ks"
        });

    });

})();

[endscript]

[s]
