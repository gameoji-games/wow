
; VVOVV! ユーザープロフィール
; プロフィールアイコン拡大表示対応

[clearfix]
[cm]
[layopt layer="message" visible=false]

[call storage="characters.ks"]
[call storage="time.ks"]
[call storage="notification_system.ks"]

[html left="0" top="0"]

<style>

.wow-profile-page {
    position:absolute;
    left:0;
    top:0;
    width:720px;
    height:var(--wow-height,1280px);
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
    height:calc(1165px + var(--wow-extra-height,0px));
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
    height:224px;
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

.wow-profile-cover.wow-cover-expandable {
    cursor:pointer;
}

.wow-profile-card .wow-profile-details {
    position:relative;
    pointer-events:none;
}

.wow-profile-card .wow-profile-details > * {
    pointer-events:auto;
}

.wow-profile-card .wow-user-icon {
    position:relative;
    margin-top:-65px;
    border:5px solid #202D40;
    box-sizing:border-box;
}

.wow-user-icon.wow-icon-expandable {
    cursor:pointer;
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

/* アイコン拡大表示 */

.wow-profile-image-viewer {
    display:none;
    position:absolute;
    inset:0;
    z-index:200;
    background:rgba(0,0,0,0.94);
    align-items:center;
    justify-content:center;
    overflow:hidden;
    pointer-events:auto;
    touch-action:none;
}

.wow-profile-expanded-image {
    display:block;
    width:auto;
    height:auto;
    max-width:660px;
    max-height:calc(100% - 200px);
    object-fit:contain;
    user-select:none;
    -webkit-user-select:none;
    -webkit-user-drag:none;
}

.wow-profile-image-close {
    position:absolute;
    top:35px;
    right:30px;
    width:70px;
    height:70px;
    padding:0;
    border:none;
    border-radius:50%;
    background:rgba(255,255,255,0.12);
    color:#EEEEEE;
    display:flex;
    align-items:center;
    justify-content:center;
    cursor:pointer;
    z-index:201;
}

.wow-profile-image-close:active {
    background:rgba(255,255,255,0.25);
}

</style>

<div class="wow-profile-page" data-wow-responsive="profile">

    <div class="wow-profile-header">

        <button class="wow-user-back">

            <svg width="38" height="38" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">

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

                <div style="position:absolute;right:-40px;top:-100px;width:300px;height:300px;border-radius:50%;background:rgba(255,255,255,0.07);"></div>

                <div style="position:absolute;right:100px;bottom:-130px;width:270px;height:270px;border-radius:50%;background:rgba(255,255,255,0.05);"></div>

            </div>

            <div class="wow-profile-details" style="padding:25px;">

                <div style="display:flex;align-items:center;gap:25px;">

                    <div class="wow-user-icon"></div>

                    <div style="flex:1;min-width:0;">

                        <div class="wow-user-name" style="font-size:35px;font-weight:bold;overflow-wrap:anywhere;"></div>

                        <div class="wow-user-id" style="margin-top:8px;font-size:23px;color:#8D9BAE;"></div>

                    </div>

                </div>

                <div class="wow-user-bio" style="margin-top:30px;font-size:25px;line-height:1.6;overflow-wrap:anywhere;"></div>

                <div style="display:flex;margin-top:30px;padding:25px 0;border-top:2px solid #2C3B50;border-bottom:2px solid #2C3B50;">

                    <div style="flex:1;text-align:center;">

                        <div class="wow-following-count" style="font-size:34px;font-weight:bold;"></div>

                        <div style="margin-top:8px;font-size:22px;color:#8D9BAE;">
                            フォロー
                        </div>

                    </div>

                    <div style="flex:1;text-align:center;">

                        <div class="wow-follower-count" style="font-size:34px;font-weight:bold;"></div>

                        <div style="margin-top:8px;font-size:22px;color:#8D9BAE;">
                            フォロワー
                        </div>

                    </div>

                </div>

                <div style="display:flex;gap:15px;margin-top:25px;">

                    <button class="wow-profile-action wow-follow-button">
                        フォロー
                    </button>

                    <button class="wow-profile-action wow-dm-button" style="background:#2C3B50;color:#78A9FF;gap:12px;">

                        <svg width="30" height="30" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round">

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

        <div class="wow-user-album" style="display:none;margin-top:65px;text-align:center;color:#8D9BAE;font-size:26px;">

            まだ画像がありません

        </div>

        <div class="wow-user-about" style="display:none;margin:0 25px 25px;padding:30px;background:#202D40;border-radius:24px;">

            <div class="wow-about-text" style="font-size:26px;line-height:1.7;overflow-wrap:anywhere;"></div>

        </div>

        <div style="height:30px;"></div>

    </div>

    <div class="wow-profile-image-viewer" role="dialog" aria-modal="true" aria-label="プロフィール画像" aria-hidden="true">

        <button class="wow-profile-image-close" aria-label="画像を閉じる">

            <svg width="36" height="36" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round">

                <path d="M6 6L18 18M18 6L6 18"/>

            </svg>

        </button>

        <img class="wow-profile-expanded-image" alt="プロフィール画像" draggable="false">

    </div>

</div>

[endhtml]

[iscript]

(function() {

    var state = TYRANO.kag.stat.f;

    var page = $(".wow-profile-page").last();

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

                <svg width="65%" height="65%" viewBox="0 0 24 24" fill="none" stroke="#BBBBBB" stroke-width="1.5" stroke-linecap="round">

                    <circle cx="12" cy="8" r="4"/>

                    <path d="M4 21V19C4 12 20 12 20 19V21"/>

                </svg>

            `);

        }

    }

    page.find(".wow-user-name").text(user.name);

    page.find(".wow-user-id").text(
        String.fromCharCode(64) + user.id
    );

    page.find(".wow-user-bio").text(user.bio);

    page.find(".wow-about-text").text(user.bio);

    page.find(".wow-following-count").text(user.following);

    setAvatar(page.find(".wow-user-icon"));

    page.find(".wow-profile-cover").css(
        "background",
        "linear-gradient(135deg,#344D75," +
        user.color + ")"
    );

    if (user.cover) {

        page.find(".wow-profile-cover").empty().css({
            backgroundImage:"url('" + user.cover + "')",
            backgroundSize:"cover",
            backgroundPosition:"center"
        });

    }

    // アイコン拡大表示

    var imageViewer =
        page.find(".wow-profile-image-viewer");

    var expandedImage =
        page.find(".wow-profile-expanded-image");

    var profileIcon =
        page.find(".wow-user-icon");

    var profileScroll =
        page.find(".wow-profile-scroll");

    var viewerOpen = false;

    var previousOverflow = "";
    var viewerTrigger = profileIcon;
    var profileCover = page.find(".wow-profile-cover");

    function openImageViewer(src, label, trigger) {

        if (!src || viewerOpen) {
            return;
        }

        viewerOpen = true;
        viewerTrigger = trigger;

        previousOverflow =
            profileScroll[0].style.overflowY;

        profileScroll.css("overflow-y","hidden");

        expandedImage.attr({
            src:src,
            alt:user.name + "の" + label
        });

        imageViewer
            .attr("aria-hidden","false")
            .css("display","flex");

        page.find(".wow-profile-image-close").focus();

    }

    function closeImageViewer() {

        if (!viewerOpen) {
            return;
        }

        viewerOpen = false;

        imageViewer
            .hide()
            .attr("aria-hidden","true");

        expandedImage.removeAttr("src");

        profileScroll[0].style.overflowY =
            previousOverflow;

        viewerTrigger.focus();

    }

    if (user.icon) {

        profileIcon
            .addClass("wow-icon-expandable")
            .attr({
                role:"button",
                tabindex:"0",
                "aria-label":user.name + "のアイコンを拡大"
            })
            .on("click",function(e) {

                e.stopPropagation();

                openImageViewer(user.icon, "アイコン", profileIcon);

            })
            .on("keydown",function(e) {

                if (e.key === "Enter" || e.key === " ") {

                    e.preventDefault();
                    e.stopPropagation();

                    openImageViewer(user.icon, "アイコン", profileIcon);

                }

            });

    }

    if (user.cover) {
        profileCover.addClass("wow-cover-expandable").attr({
            role:"button", tabindex:"0", "aria-label":user.name + "のヘッダー画像を拡大"
        }).on("click",function(e) {
            e.stopPropagation();
            openImageViewer(user.cover, "ヘッダー画像", profileCover);
        }).on("keydown",function(e) {
            if (e.key === "Enter" || e.key === " ") {
                e.preventDefault();
                e.stopPropagation();
                openImageViewer(user.cover, "ヘッダー画像", profileCover);
            }
        });
    }

    // 背景をタップすると閉じる

    imageViewer.on("click",function(e) {

        e.stopPropagation();

        if (e.target === this) {

            closeImageViewer();

        }

    });

    // 画像自体のタップでは閉じない

    expandedImage.on("click",function(e) {

        e.stopPropagation();

    });

    // 閉じるボタン

    page.find(".wow-profile-image-close")
        .on("click",function(e) {

            e.stopPropagation();

            closeImageViewer();

        });

    // MacのEscapeキーにも対応

    imageViewer.on("keydown",function(e) {

        if (e.key === "Escape") {

            e.preventDefault();
            e.stopPropagation();

            closeImageViewer();

        }

        if (e.key === "Tab") {

            e.preventDefault();

            page.find(".wow-profile-image-close").focus();

        }

    });

    // フォロー機能

    function updateFollowButton() {

        page.find(".wow-follow-button").text(
            user.followed ? "フォロー中" : "フォロー"
        ).css({
            background:user.followed
                ? "#2C3B50"
                : "#78A9FF",

            color:user.followed
                ? "#78A9FF"
                : "#141C29"
        });

        page.find(".wow-follower-count").text(
            user.followers + (user.followed ? 1 : 0)
        );

    }

    updateFollowButton();

    page.find(".wow-follow-button").on("click",function(e) {

        e.stopPropagation();

        user.followed = !user.followed;
        if (user.id === "moka" && user.followed && !user.followback) {
            user.followback = true;
            user.following = (user.following || 0) + 1;
            page.find(".wow-following-count").text(user.following);
            TYRANO.kag.wowNotification.add({id:"moka_followback",user:"moka",body:"モカがあなたをフォローしました",type:"social",time:"たった今"});
        }

        updateFollowButton();

    });

    // 攻略対象だけDMを表示

    if (!user.romance) {

        page.find(".wow-dm-button").hide();

    } else {

        page.find(".wow-dm-button").on("click",function(e) {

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

        page.find(".wow-user-posts").append(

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

                <div style="display:flex;align-items:center;gap:15px;">

                    <div class="wow-small-avatar"></div>

                    <div style="flex:1;">

                        <div class="wow-post-name" style="font-size:27px;font-weight:bold;"></div>

                        <div class="wow-post-time" style="margin-top:5px;font-size:20px;color:#8D9BAE;"></div>

                    </div>

                </div>

                <div class="wow-post-body" style="margin-top:22px;font-size:27px;line-height:1.6;white-space:pre-wrap;overflow-wrap:anywhere;"></div>

                <div style="margin-top:22px;">

                    <span class="wow-profile-like"></span>

                </div>

            </div>
        `);

        setAvatar(item.find(".wow-small-avatar"));

        item.find(".wow-post-name").text(user.name);

        item.find(".wow-post-time").text(TYRANO.kag.wowTime.postLabel(post));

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

        page.find(".wow-user-posts").append(item);

    });

    // タブ切り替え

    function showProfileTab(tab) {

        page.find(".wow-profile-tab").css({
            background:"transparent",
            color:"#8D9BAE",
            fontWeight:"normal"
        });

        page.find(".wow-profile-tab").filter(function() {

            return $(this).attr("data-tab") === tab;

        }).css({
            background:"#2C3B50",
            color:"#78A9FF",
            fontWeight:"bold"
        });

        page.find(".wow-user-posts").hide();

        page.find(".wow-user-album").hide();

        page.find(".wow-user-about").hide();

        if (tab === "posts") {

            page.find(".wow-user-posts").show();

        } else if (tab === "album") {

            page.find(".wow-user-album").show();

        } else {

            page.find(".wow-user-about").show();

        }

    }

    page.find(".wow-profile-tab").on("click",function(e) {

        e.stopPropagation();

        showProfileTab($(this).attr("data-tab"));

    });

    showProfileTab("posts");

    // 元の画面へ戻る

    page.find(".wow-user-back").on("click",function(e) {

        e.stopPropagation();

        if (viewerOpen) {

            closeImageViewer();

            return;

        }

        TYRANO.kag.ftag.startTag("jump",{
            storage:returnPage + ".ks"
        });

    });

})();

[endscript]

[s]
