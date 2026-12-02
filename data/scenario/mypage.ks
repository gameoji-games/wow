; VVOVV! マイページ

[clearfix]
[cm]
[layopt layer="message" visible=false]

[eval exp="f.current_page = 'mypage'"]

[call storage="characters.ks"]
[call storage="time.ks"]

[html left="0" top="0"]

<style>

.wow-mypage {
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

.wow-mypage-scroll {
    position:absolute;
    top:125px;
    left:0;
    width:720px;
    height:calc(1015px + var(--wow-extra-height,0px));
    overflow-y:auto;
    overflow-x:hidden;
    touch-action:pan-y;
}

.wow-my-card {
    margin:0 25px 25px;
    background:#202D40;
    border-radius:26px;
    overflow:hidden;
}

.wow-my-cover {
    position:relative;
    height:190px;
    overflow:hidden;
    background:linear-gradient(135deg,#344D75,#202D40);
}

.wow-my-avatar {
    width:135px;
    height:135px;
    border-radius:50%;
    background:#344D75;
    display:flex;
    align-items:center;
    justify-content:center;
    flex-shrink:0;
}

.wow-my-stat {
    flex:1;
    text-align:center;
}

.wow-my-edit-button {
    width:100%;
    height:65px;
    margin-top:25px;
    padding:0;
    border:none;
    border-radius:16px;
    background:#2C3B50;
    color:#78A9FF;
    font-size:25px;
    font-weight:bold;
    cursor:pointer;
}

.wow-my-tabs {
    display:flex;
    gap:15px;
    margin:0 25px 25px;
}

.wow-my-tab {
    flex:1;
    height:65px;
    border-radius:16px;
    display:flex;
    align-items:center;
    justify-content:center;
    font-size:26px;
    color:#8D9BAE;
    cursor:pointer;
}

.wow-my-follow-user {
    margin:0 25px 20px;
    padding:25px;
    border-radius:24px;
    background:#202D40;
    display:flex;
    align-items:center;
    gap:20px;
    cursor:pointer;
}

.wow-my-small-avatar {
    width:80px;
    height:80px;
    border-radius:50%;
    overflow:hidden;
    display:flex;
    align-items:center;
    justify-content:center;
    flex-shrink:0;
}

.wow-my-edit-overlay {
    display:none;
    position:absolute;
    left:0;
    top:0;
    width:720px;
    height:calc(1140px + var(--wow-extra-height,0px));
    background:rgba(0,0,0,0.65);
    z-index:90;
}

.wow-my-edit-panel {
    position:absolute;
    top:calc(140px + var(--wow-extra-height,0px) / 2);
    max-height:calc(100% - 160px);
    overflow-y:auto;
    -webkit-overflow-scrolling:touch;
    left:30px;
    width:660px;
    padding:35px;
    box-sizing:border-box;
    border-radius:26px;
    background:#202D40;
}

.wow-my-edit-input,
.wow-my-edit-bio {
    width:100%;
    padding:18px;
    box-sizing:border-box;
    background:#141C29;
    color:#EEEEEE;
    border:2px solid #526681;
    border-radius:14px;
    font-family:sans-serif;
    font-size:26px;
    outline:none;
}

.wow-my-edit-input {
    height:75px;
}

.wow-my-edit-bio {
    height:180px;
    resize:none;
}

.wow-my-edit-action {
    flex:1;
    height:70px;
    border:none;
    border-radius:16px;
    font-size:25px;
    font-weight:bold;
    cursor:pointer;
}

.wow-my-game-card {
    margin:0 25px 25px;
    padding:25px;
    border-radius:26px;
    background:#202D40;
}

.wow-my-game-heading {
    margin-bottom:15px;
    font-size:23px;
    color:#8D9BAE;
    font-weight:bold;
}

.wow-my-game-menu {
    width:100%;
    min-height:85px;
    padding:15px 0;
    box-sizing:border-box;
    display:flex;
    align-items:center;
    gap:20px;
    border:none;
    border-bottom:2px solid #2C3B50;
    background:transparent;
    color:#EEEEEE;
    font-family:sans-serif;
    font-size:26px;
    text-align:left;
    cursor:pointer;
}

.wow-my-game-menu:last-child {
    border-bottom:none;
}

.wow-my-game-icon {
    width:48px;
    height:48px;
    display:flex;
    align-items:center;
    justify-content:center;
    color:#78A9FF;
    flex-shrink:0;
}

.wow-my-game-arrow {
    margin-left:auto;
    color:#8D9BAE;
    font-size:36px;
}

.wow-my-notice {
    display:none;
    position:absolute;
    top:110px;
    left:60px;
    width:600px;
    padding:20px;
    box-sizing:border-box;
    border-radius:18px;
    background:#344D75;
    color:#EEEEEE;
    text-align:center;
    font-size:25px;
    z-index:95;
}

.wow-my-title-overlay {
    display:none;
    position:absolute;
    left:0;
    top:0;
    width:720px;
    height:100%;
    background:rgba(0,0,0,0.7);
    z-index:1000;
    pointer-events:auto;
}

.wow-my-title-panel {
    position:absolute;
    top:50%;
    left:40px;
    width:640px;
    transform:translateY(-50%);
    padding:35px;
    box-sizing:border-box;
    border-radius:26px;
    background:#202D40;
    pointer-events:auto;
}

.wow-my-title-buttons {
    display:flex;
    align-items:center;
    justify-content:space-between;
    margin-top:35px;
    width:570px;
}

.wow-my-title-cancel {
    width:275px;
    height:76px;
    box-sizing:border-box;
    border-radius:16px;
    background:#2C3B50;
    color:#EEEEEE;
    font-size:25px;
    font-weight:bold;
    display:flex;
    align-items:center;
    justify-content:center;
    cursor:pointer;
    pointer-events:auto;
}

.wow-my-title-confirm {
    width:275px;
    height:76px;
    box-sizing:border-box;
    border-radius:16px;
    background:#78A9FF;
    color:#141C29;
    font-size:25px;
    font-weight:bold;
    display:flex;
    align-items:center;
    justify-content:center;
    cursor:pointer;
    pointer-events:auto;
}

</style>

<div class="wow-mypage">

    <div style="position:absolute;top:40px;left:30px;font-size:43px;font-weight:bold;">
        マイページ
    </div>

    <div style="position:absolute;top:45px;right:35px;color:#78A9FF;">

        <svg width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round">
            <circle cx="12" cy="8" r="4"/>
            <path d="M4 21V19C4 12 20 12 20 19V21"/>
        </svg>

    </div>

    <div class="wow-mypage-scroll">

        <!-- プロフィールカード -->

        <div class="wow-my-card">

            <div class="wow-my-cover">

                <div style="position:absolute;right:-40px;top:-100px;width:300px;height:300px;border-radius:50%;background:rgba(120,169,255,0.08);"></div>

                <div style="position:absolute;right:100px;bottom:-130px;width:270px;height:270px;border-radius:50%;background:rgba(120,169,255,0.06);"></div>

            </div>

            <div style="padding:25px;">

                <div style="display:flex;align-items:center;gap:25px;">

                    <div class="wow-my-avatar">

                        <svg width="85" height="85" viewBox="0 0 24 24" fill="none" stroke="#A8C5F5" stroke-width="1.5" stroke-linecap="round">
                            <circle cx="12" cy="8" r="4"/>
                            <path d="M4 21V19C4 12 20 12 20 19V21"/>
                        </svg>

                    </div>

                    <div style="flex:1;min-width:0;">

                        <div class="wow-player-name" style="font-size:35px;font-weight:bold;overflow-wrap:anywhere;"></div>

                        <div style="margin-top:8px;font-size:23px;color:#8D9BAE;">
                            &#64;player
                        </div>

                    </div>

                </div>

                <div class="wow-my-bio" style="margin-top:30px;font-size:25px;line-height:1.6;color:#AAB6C9;white-space:pre-wrap;overflow-wrap:anywhere;"></div>

                <div style="display:flex;margin-top:30px;padding:25px 0;border-top:2px solid #2C3B50;border-bottom:2px solid #2C3B50;">

                    <div class="wow-my-stat">
                        <div class="wow-my-following-count" style="font-size:34px;font-weight:bold;">0</div>
                        <div style="margin-top:8px;font-size:21px;color:#8D9BAE;">フォロー</div>
                    </div>

                    <div class="wow-my-stat">
                        <div class="wow-my-follower-count" style="font-size:34px;font-weight:bold;">0</div>
                        <div style="margin-top:8px;font-size:21px;color:#8D9BAE;">フォロワー</div>
                    </div>

                    <div class="wow-my-stat">
                        <div class="wow-my-post-count" style="font-size:34px;font-weight:bold;">0</div>
                        <div style="margin-top:8px;font-size:21px;color:#8D9BAE;">投稿</div>
                    </div>

                </div>

                <button class="wow-my-edit-button">プロフィール編集</button>

            </div>

        </div>

        <!-- ゲームデータ管理 -->

        <div class="wow-my-game-card">

            <div class="wow-my-game-heading">ゲームデータ</div>

            <button class="wow-my-game-menu wow-my-open-save">

                <div class="wow-my-game-icon">

                    <svg width="38" height="38" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M4 3h13l4 4v14H3V3z"/>
                        <path d="M7 3v7h10V3"/>
                        <path d="M7 21v-7h10v7"/>
                    </svg>

                </div>

                <span>セーブ・ロード</span>
                <span class="wow-my-game-arrow">›</span>

            </button>

            <button class="wow-my-game-menu wow-my-open-gallery">

                <div class="wow-my-game-icon">

                    <svg width="38" height="38" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M8 3h8v7a4 4 0 0 1-8 0z"/>
                        <path d="M8 5H4v3a4 4 0 0 0 4 4"/>
                        <path d="M16 5h4v3a4 4 0 0 1-4 4"/>
                        <path d="M12 14v6M8 21h8"/>
                    </svg>

                </div>

                <span>エンディング記録</span>
                <span class="wow-my-game-arrow">›</span>

            </button>

            <button class="wow-my-game-menu wow-my-sound-toggle" type="button" aria-pressed="true">
                <div class="wow-my-game-icon">
                    <svg width="38" height="38" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M18 8a6 6 0 0 0-12 0c0 7-3 7-3 9h18c0-2-3-2-3-9M10 21h4"/>
                    </svg>
                </div>
                <span>通知音</span>
                <span class="wow-my-game-arrow wow-my-sound-value" style="font-size:24px;">ON</span>
            </button>

            <button class="wow-my-game-menu wow-my-open-title">

                <div class="wow-my-game-icon">

                    <svg width="38" height="38" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M10 4H4v16h6"/>
                        <path d="M9 12h12M16 7l5 5-5 5"/>
                    </svg>

                </div>

                <span>タイトルへ戻る</span>
                <span class="wow-my-game-arrow">›</span>

            </button>

        </div>

        <!-- タブ -->

        <div class="wow-my-tabs">
            <div class="wow-my-tab" data-tab="posts">投稿</div>
            <div class="wow-my-tab" data-tab="following">フォロー中</div>
        </div>

        <div class="wow-my-posts"></div>

        <div class="wow-my-following-list" style="display:none;"></div>

        <div style="height:30px;"></div>

    </div>

    <!-- プロフィール編集画面 -->

    <div class="wow-my-edit-overlay">

        <div class="wow-my-edit-panel">

            <div style="font-size:34px;font-weight:bold;margin-bottom:30px;">
                プロフィール編集
            </div>

            <div style="font-size:25px;margin-bottom:15px;">
                ニックネーム
            </div>

            <input class="wow-my-edit-input wow-my-edit-name" type="text" maxlength="20" autocomplete="off">

            <div style="font-size:25px;margin-top:25px;margin-bottom:12px;">一人称</div>
            <input class="wow-my-edit-input wow-my-edit-pronoun" type="text" maxlength="10" placeholder="私、僕、俺など" autocomplete="off">
            <div style="font-size:20px;color:#8D9BAE;margin-top:8px;">10文字以内・未入力の場合は「私」</div>

            <div style="font-size:25px;margin-top:30px;margin-bottom:15px;">
                自己紹介
            </div>

            <textarea class="wow-my-edit-bio" maxlength="100" placeholder="100文字以内"></textarea>

            <div class="wow-my-edit-error" style="min-height:32px;margin-top:15px;font-size:23px;color:#FF8888;"></div>

            <div style="display:flex;gap:15px;margin-top:25px;">

                <button class="wow-my-edit-action wow-my-cancel" style="background:#2C3B50;color:#EEEEEE;">キャンセル</button>

                <button class="wow-my-edit-action wow-my-save" style="background:#78A9FF;color:#141C29;">保存</button>

            </div>

        </div>

    </div>

    <div class="wow-my-notice"></div>

    <!-- タイトルへ戻る確認画面 -->

    <div class="wow-my-title-overlay">

        <div class="wow-my-title-panel">

            <div style="font-size:34px;font-weight:bold;">
                タイトルへ戻る
            </div>

            <div style="margin-top:25px;font-size:26px;line-height:1.7;color:#AAB6C9;">
                保存していない進行状況は失われる可能性があります。タイトルへ戻りますか？
            </div>

            <div class="wow-my-title-buttons">
                <div class="wow-my-title-cancel">キャンセル</div>
                <div class="wow-my-title-confirm">戻る</div>
            </div>

        </div>

    </div>

</div>

[endhtml]

[iscript]

(function() {

    var kag = TYRANO.kag;
    var state = kag.stat.f;
    var active = true;
    var noticeTimer = null;
    var page = $(".wow-mypage");
    var titleOverlay = page.find(".wow-my-title-overlay");

    // 初期データ

    if (typeof state.player_bio !== "string") {
        state.player_bio = "";
    }

    if (typeof state.player_followers !== "number") {
        state.player_followers = 0;
    }

    if (!state.player_posts) {
        state.player_posts = [];
    }

    // 画面移動

    function jump(storage) {

        if (!active) return;

        active = false;

        clearTimeout(noticeTimer);

        titleOverlay.hide();

        kag.ftag.startTag("jump",{
            storage:storage
        });

    }

    // 通知表示

    function showNotice(message) {

        clearTimeout(noticeTimer);

        page.find(".wow-my-notice")
            .text(message)
            .show();

        noticeTimer = setTimeout(function() {

            if (active && page.closest("body").length > 0) {
                page.find(".wow-my-notice").hide();
            }

        },2500);

    }

    // プロフィール表示

    function renderMyProfile() {

        page.find(".wow-player-name").text(
            state.player_name || "ゲスト"
        );

        page.find(".wow-my-bio").text(
            state.player_bio || "自己紹介はまだありません。"
        );

        var following = state.characters.filter(function(user) {
            return user.followed;
        });

        page.find(".wow-my-following-count").text(
            following.length
        );

        page.find(".wow-my-follower-count").text(
            state.player_followers
        );

        page.find(".wow-my-post-count").text(
            state.player_posts.length
        );

    }

    // 投稿一覧

    function renderMyPosts() {

        var list = page.find(".wow-my-posts");

        list.empty();

        if (state.player_posts.length === 0) {

            list.append(

                $("<div>").css({
                    textAlign:"center",
                    marginTop:"65px",
                    color:"#8D9BAE",
                    fontSize:"26px"
                }).text("まだ投稿がありません")

            );

            return;

        }

        state.player_posts.slice().reverse().forEach(function(post) {

            var item = $("<div>").css({
                margin:"0 25px 20px",
                padding:"25px",
                background:"#202D40",
                borderRadius:"24px"
            });

            item.append(

                $("<div>").css({
                    fontSize:"28px",
                    fontWeight:"bold"
                }).text(state.player_name || "ゲスト")

            );

            item.append(

                $("<div>").css({
                    marginTop:"15px",
                    fontSize:"26px",
                    lineHeight:"1.6",
                    whiteSpace:"pre-wrap",
                    overflowWrap:"anywhere"
                }).text(post.body)

            );

            item.append(

                $("<div>").css({
                    marginTop:"15px",
                    fontSize:"21px",
                    color:"#8D9BAE"
                }).text(TYRANO.kag.wowTime.postLabel(post))

            );

            list.append(item);

        });

    }

    // フォロー中のユーザー一覧

    function renderMyFollowing() {

        var list = page.find(".wow-my-following-list");

        list.empty();

        var following = state.characters.filter(function(user) {
            return user.followed;
        });

        if (following.length === 0) {

            list.append(

                $("<div>").css({
                    textAlign:"center",
                    marginTop:"65px",
                    color:"#8D9BAE",
                    fontSize:"26px"
                }).text("まだ誰もフォローしていません")

            );

            return;

        }

        following.forEach(function(user) {

            var item = $(`
                <div class="wow-my-follow-user">

                    <div class="wow-my-small-avatar">

                        <svg width="55" height="55" viewBox="0 0 24 24" fill="none" stroke="#BBBBBB" stroke-width="1.5" stroke-linecap="round">
                            <circle cx="12" cy="8" r="4"/>
                            <path d="M4 21V19C4 12 20 12 20 19V21"/>
                        </svg>

                    </div>

                    <div style="flex:1;min-width:0;">

                        <div class="wow-my-follow-name" style="font-size:28px;font-weight:bold;"></div>

                        <div class="wow-my-follow-bio" style="margin-top:8px;font-size:23px;color:#8D9BAE;overflow-wrap:anywhere;"></div>

                    </div>

                    <div style="font-size:38px;color:#8D9BAE;">›</div>

                </div>
            `);

            item.find(".wow-my-follow-name").text(user.name);

            item.find(".wow-my-follow-bio").text(user.bio);

            var avatar = item.find(".wow-my-small-avatar");

            avatar.css("background",user.color);

            if (user.icon) {

                avatar.empty().append(

                    $("<img>").attr("src",user.icon).css({
                        width:"100%",
                        height:"100%",
                        objectFit:"cover"
                    })

                );

            }

            item.on("click",function(e) {

                e.stopPropagation();

                if (!active) return;

                state.selected_user = user.id;

                jump("profile.ks");

            });

            list.append(item);

        });

    }

    // タブ切り替え

    function showMyTab(tab) {

        page.find(".wow-my-tab").css({
            background:"transparent",
            color:"#8D9BAE",
            fontWeight:"normal"
        });

        page.find(".wow-my-tab").filter(function() {

            return $(this).attr("data-tab") === tab;

        }).css({
            background:"#2C3B50",
            color:"#78A9FF",
            fontWeight:"bold"
        });

        page.find(".wow-my-posts").hide();

        page.find(".wow-my-following-list").hide();

        if (tab === "posts") {

            page.find(".wow-my-posts").show();

        } else {

            renderMyFollowing();

            page.find(".wow-my-following-list").show();

        }

    }

    page.find(".wow-my-tab").on("click",function(e) {

        e.stopPropagation();

        showMyTab($(this).attr("data-tab"));

    });

    // プロフィール編集

    page.find(".wow-my-edit-button").on("click",function(e) {

        e.stopPropagation();

        page.find(".wow-my-edit-name").val(
            state.player_name || ""
        );

        page.find(".wow-my-edit-pronoun").val(state.player_pronoun || "私");

        page.find(".wow-my-edit-bio").val(
            state.player_bio
        );

        page.find(".wow-my-edit-error").text("");

        page.find(".wow-my-edit-overlay").show();

    });

    // 編集キャンセル

    page.find(".wow-my-cancel").on("click",function(e) {

        e.stopPropagation();

        page.find(".wow-my-edit-input,.wow-my-edit-bio").blur();

        page.find(".wow-my-edit-overlay").hide();

    });

    // 編集内容を保存

    page.find(".wow-my-save").on("click",function(e) {

        e.stopPropagation();

        var nickname = page.find(".wow-my-edit-name").val().trim();

        var bio = page.find(".wow-my-edit-bio").val().trim();

        if (nickname === "") {

            page.find(".wow-my-edit-error").text(
                "ニックネームを入力してください"
            );

            return;

        }

        var pronoun = page.find(".wow-my-edit-pronoun").val().trim() || "私";
        if (pronoun.length > 10) {
            page.find(".wow-my-edit-error").text("一人称は10文字以内で入力してください");
            return;
        }
        state.player_pronoun = pronoun;
        state.player_name = nickname;

        state.player_bio = bio;

        page.find(".wow-my-edit-input,.wow-my-edit-bio").blur();

        page.find(".wow-my-edit-overlay").hide();

        renderMyProfile();

        renderMyPosts();

    });

    // セーブ・ロード画面

    page.find(".wow-my-open-save").on("click",function(e) {

        e.stopPropagation();

        if (!active) return;

        if (!kag.wowSave) {

            showNotice("セーブ管理システムを読み込めません");

            return;

        }

        kag.wowSaveOrigin = "mypage";

        jump("save.ks");

    });

    // エンディング記録画面

    page.find(".wow-my-open-gallery").on("click",function(e) {

        e.stopPropagation();

        if (!active) return;

        jump("ending_gallery.ks");

    });

    // タイトル移動確認画面

    page.find(".wow-my-open-title").on("click",function(e) {

        e.stopPropagation();

        if (!active) return;

        titleOverlay.show();

    });

    // 背景へのクリック伝播を防止

    titleOverlay.on("click",function(e) {

        e.stopPropagation();

    });

    // タイトル移動キャンセル

    page.find(".wow-my-title-cancel").on("click",function(e) {

        e.preventDefault();

        e.stopPropagation();

        titleOverlay.hide();

    });

    // タイトルへ移動

    page.find(".wow-my-title-confirm").on("click",function(e) {

        e.preventDefault();

        e.stopPropagation();

        if (!active) return;

        titleOverlay.hide();

        jump("title.ks");

    });

    function renderSoundSetting() {
        var enabled = state.notification_sound_enabled !== false;
        page.find(".wow-my-sound-toggle").attr("aria-pressed",String(enabled));
        page.find(".wow-my-sound-value").text(enabled ? "ON" : "OFF");
    }
    page.find(".wow-my-sound-toggle").on("click",function(e) {
        e.stopPropagation();
        if (!active) return;
        state.notification_sound_enabled = state.notification_sound_enabled === false;
        renderSoundSetting();
        if (state.notification_sound_enabled && kag.wowDM) kag.wowDM.unlockSound();
    });
    renderSoundSetting();

    // 初期表示

    renderMyProfile();

    renderMyPosts();

    showMyTab("posts");

})();

[endscript]

[call storage="navigation.ks"]

[s]