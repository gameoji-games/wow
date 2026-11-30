; VVOVV! エンディング記録画面・可変レイアウト・未達成情報非公開対応

[clearfix]
[cm]
[layopt layer="message" visible=false]

[call storage="characters.ks"]
[call storage="ending_data.ks"]

[html left="0" top="0"]

<style>

.wow-gallery-page {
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

.wow-gallery-header {
    position:absolute;
    top:25px;
    left:30px;
    width:660px;
    height:85px;
    display:flex;
    align-items:center;
    justify-content:center;
    font-size:36px;
    font-weight:bold;
}

.wow-gallery-back {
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

.wow-gallery-header-icon {
    position:absolute;
    right:10px;
    color:#78A9FF;
}

.wow-gallery-scroll {
    position:absolute;
    top:135px;
    left:0;
    width:720px;
    height:calc(1040px + var(--wow-extra-height,0px));
    overflow-y:auto;
    overflow-x:hidden;
    touch-action:pan-y;
    overscroll-behavior:contain;
}

.wow-gallery-summary {
    margin:0 30px 35px;
    padding:30px;
    border-radius:26px;
    background:#202D40;
}

.wow-gallery-summary-label {
    font-size:25px;
    color:#AAB6C9;
}

.wow-gallery-summary-values {
    display:flex;
    align-items:center;
    justify-content:space-between;
    margin-top:20px;
}

.wow-gallery-percent {
    font-size:58px;
    font-weight:bold;
    color:#78A9FF;
}

.wow-gallery-total {
    font-size:25px;
    color:#AAB6C9;
}

.wow-gallery-progress {
    height:14px;
    margin-top:25px;
    background:#141C29;
    border-radius:20px;
    overflow:hidden;
}

.wow-gallery-progress-fill {
    width:0%;
    height:100%;
    background:#78A9FF;
    border-radius:20px;
    transition:width 0.4s;
}

.wow-gallery-route {
    margin:0 30px 35px;
}

.wow-gallery-route-header {
    display:flex;
    align-items:center;
    gap:20px;
    margin-bottom:25px;
}

.wow-gallery-avatar {
    width:85px;
    height:85px;
    border-radius:50%;
    overflow:hidden;
    display:flex;
    align-items:center;
    justify-content:center;
    flex-shrink:0;
}

.wow-gallery-route-name {
    font-size:33px;
    font-weight:bold;
}

.wow-gallery-route-count {
    margin-top:8px;
    font-size:23px;
    color:#8D9BAE;
}

.wow-gallery-ending {
    display:flex;
    align-items:center;
    gap:20px;
    margin-bottom:18px;
    padding:25px;
    border-radius:22px;
    background:#202D40;
}

.wow-gallery-ending-icon {
    width:85px;
    height:85px;
    border-radius:18px;
    background:#141C29;
    display:flex;
    align-items:center;
    justify-content:center;
    font-size:48px;
    flex-shrink:0;
}

.wow-gallery-ending-info {
    flex:1;
    min-width:0;
}

.wow-gallery-ending-label {
    font-size:24px;
    font-weight:bold;
    letter-spacing:1px;
}

.wow-gallery-ending-title {
    margin-top:10px;
    font-size:27px;
    overflow-wrap:anywhere;
}

.wow-gallery-ending-status {
    font-size:21px;
    flex-shrink:0;
}

.wow-gallery-footer {
    position:absolute;
    bottom:25px;
    left:35px;
    width:650px;
    text-align:center;
    font-size:20px;
    line-height:1.5;
    color:#8D9BAE;
}

.wow-gallery-warning {
    display:none;
    margin:0 30px 25px;
    padding:20px;
    background:#202D40;
    color:#FF8888;
    border-radius:18px;
    font-size:23px;
    line-height:1.5;
}

</style>

<div class="wow-gallery-page" data-wow-responsive="ending_gallery">

    <div class="wow-gallery-header">

        <button class="wow-gallery-back">

            <svg width="38" height="38" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">

                <path d="M15 5L8 12L15 19"/>

            </svg>

        </button>

        エンディング記録

        <div class="wow-gallery-header-icon">

            <svg width="42" height="42" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">

                <path d="M8 3h8v7a4 4 0 0 1-8 0z"/>

                <path d="M8 5H4v3a4 4 0 0 0 4 4"/>

                <path d="M16 5h4v3a4 4 0 0 1-4 4"/>

                <path d="M12 14v6M8 21h8"/>

            </svg>

        </div>

    </div>

    <div class="wow-gallery-scroll">

        <div class="wow-gallery-warning"></div>

        <div class="wow-gallery-summary">

            <div class="wow-gallery-summary-label">

                全エンディング達成率

            </div>

            <div class="wow-gallery-summary-values">

                <div class="wow-gallery-percent">0%</div>

                <div class="wow-gallery-total">0 / 0 達成</div>

            </div>

            <div class="wow-gallery-progress">

                <div class="wow-gallery-progress-fill"></div>

            </div>

        </div>

        <div class="wow-gallery-list"></div>

        <div style="height:30px;"></div>

    </div>

    <div class="wow-gallery-footer">

        エンディング記録はニューゲーム後も引き継がれます。

    </div>

</div>

[endhtml]

[iscript]

(function() {

    var kag = TYRANO.kag;

    var state = kag.stat.f;

    var page = $(".wow-gallery-page");

    var active = true;

    var definitions = state.ending_data || {};

    var history = {};

    var totalCount = 0;

    var unlockedCount = 0;

    // 記録の統合

    function mergeHistory(source) {

        Object.keys(source || {}).forEach(function(userId) {

            if (!history[userId]) {

                history[userId] = {};

            }

            Object.keys(source[userId] || {}).forEach(function(endingId) {

                if (source[userId][endingId] === true) {

                    history[userId][endingId] = true;

                }

            });

        });

    }

    // ゲーム内記録

    mergeHistory(state.ending_history || {});

    // 永続保存された記録

    if (kag.wowSave) {

        try {

            var savedHistory =
                kag.wowSave.getEndingHistory();

            var readError =
                kag.wowSave.getLastError();

            if (readError) {

                page.find(".wow-gallery-warning")
                    .text("保存されたエンディング記録を読み込めませんでした。")
                    .show();

            } else {

                mergeHistory(savedHistory);

            }

        } catch(error) {

            page.find(".wow-gallery-warning")
                .text("エンディング記録の読み込みに失敗しました。")
                .show();

        }

    } else {

        page.find(".wow-gallery-warning")
            .text("セーブ管理システムを読み込めませんでした。")
            .show();

    }

    // 達成済みか確認

    function isUnlocked(userId,endingId) {

        return !!(

            history[userId] &&

            history[userId][endingId] === true

        );

    }

    // 未達成アイコン

    function createLockIcon() {

        return $(`

            <svg width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="#8D9BAE" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">

                <rect x="5" y="10" width="14" height="11" rx="2"/>

                <path d="M8 10V7a4 4 0 0 1 8 0v3"/>

                <path d="M12 14v3"/>

            </svg>

        `);

    }

    // 未達成エンディングの表示番号

    function formatEndingNumber(index) {

        return "ENDING " +
            String(index + 1).padStart(2,"0");

    }

    // エンディングカード

    function createEndingCard(userId,endingId,ending,index) {

        var unlocked =
            isUnlocked(userId,endingId);

        var card = $("<div>")
            .addClass("wow-gallery-ending");

        var icon = $("<div>")
            .addClass("wow-gallery-ending-icon");

        var info = $("<div>")
            .addClass("wow-gallery-ending-info");

        var label = $("<div>")
            .addClass("wow-gallery-ending-label");

        var title = $("<div>")
            .addClass("wow-gallery-ending-title");

        var status = $("<div>")
            .addClass("wow-gallery-ending-status");

        if (unlocked) {

            // 達成済みの場合のみ正式情報を表示

            icon.text(ending.symbol || "✓");

            icon.css(
                "color",
                ending.color || "#78A9FF"
            );

            label.text(ending.label || endingId);

            label.css(
                "color",
                ending.color || "#78A9FF"
            );

            title.text(ending.title || "");

            status.text("達成済み");

            status.css("color","#78A9FF");

        } else {

            // 未達成の場合は種類・タイトル・色を非公開

            icon.append(createLockIcon());

            label.text(formatEndingNumber(index));

            label.css("color","#8D9BAE");

            title.text("？？？");

            title.css("color","#8D9BAE");

            status.text("未達成");

            status.css("color","#8D9BAE");

        }

        info.append(label);

        info.append(title);

        card.append(icon);

        card.append(info);

        card.append(status);

        return card;

    }

    // 攻略対象ごとの表示

    function renderGallery() {

        var list =
            page.find(".wow-gallery-list");

        list.empty();

        totalCount = 0;

        unlockedCount = 0;

        Object.keys(definitions).forEach(function(userId) {

            var data = definitions[userId];

            if (!data || !data.endings) return;

            var endingIds =
                Object.keys(data.endings);

            if (endingIds.length === 0) return;

            var user = state.characters.find(function(c) {

                return c.id === userId;

            });

            var routeTotal = endingIds.length;

            var routeUnlocked = endingIds.filter(function(endingId) {

                return isUnlocked(userId,endingId);

            }).length;

            totalCount += routeTotal;

            unlockedCount += routeUnlocked;

            var route = $("<div>")
                .addClass("wow-gallery-route");

            var header = $(`

                <div class="wow-gallery-route-header">

                    <div class="wow-gallery-avatar">

                        <svg width="55" height="55" viewBox="0 0 24 24" fill="none" stroke="#BBBBBB" stroke-width="1.5" stroke-linecap="round">

                            <circle cx="12" cy="8" r="4"/>

                            <path d="M4 21V19C4 12 20 12 20 19V21"/>

                        </svg>

                    </div>

                    <div style="flex:1;min-width:0;">

                        <div class="wow-gallery-route-name"></div>

                        <div class="wow-gallery-route-count"></div>

                    </div>

                </div>

            `);

            header.find(".wow-gallery-route-name")
                .text(user ? user.name : userId);

            header.find(".wow-gallery-route-count")
                .text(
                    routeUnlocked + " / " +
                    routeTotal + " エンディング"
                );

            var avatar =
                header.find(".wow-gallery-avatar");

            avatar.css(
                "background",
                user ? user.color : "#344D75"
            );

            if (user && user.icon) {

                avatar.empty().append(

                    $("<img>").attr("src",user.icon).css({

                        width:"100%",
                        height:"100%",
                        objectFit:"cover"

                    })

                );

            }

            route.append(header);

            endingIds.forEach(function(endingId,index) {

                route.append(

                    createEndingCard(

                        userId,

                        endingId,

                        data.endings[endingId],

                        index

                    )

                );

            });

            list.append(route);

        });

        // 達成率

        var percent = totalCount > 0

            ? Math.floor(
                unlockedCount / totalCount * 100
            )

            : 0;

        page.find(".wow-gallery-percent")
            .text(percent + "%");

        page.find(".wow-gallery-total")
            .text(
                unlockedCount + " / " +
                totalCount + " 達成"
            );

        page.find(".wow-gallery-progress-fill")
            .css("width",percent + "%");

        if (totalCount === 0) {

            list.append(

                $("<div>").css({

                    textAlign:"center",
                    marginTop:"70px",
                    fontSize:"25px",
                    color:"#8D9BAE"

                }).text("エンディングがありません")

            );

        }

    }

    // 戻る

    page.find(".wow-gallery-back").on("click",function(e) {

        e.stopPropagation();

        if (!active) return;

        active = false;

        kag.ftag.startTag("jump",{

            storage:"mypage.ks"

        });

    });

    // 初期表示

    renderGallery();

})();

[endscript]

[s]