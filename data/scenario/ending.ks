; VVOVV! 共通エンディングシステム・可変レイアウト対応

[clearfix]
[cm]
[layopt layer="message" visible=false]

[call storage="characters.ks"]
[call storage="ending_data.ks"]

[html left="0" top="0"]

<style>

.wow-ending-page {
    position:absolute;
    left:0;
    top:0;
    width:720px;
    height:var(--wow-height,1280px);
    overflow:hidden;
    background:#141C29;
    color:#EEEEEE;
    font-family:sans-serif;
    pointer-events:auto;
}

.wow-ending-background {
    position:absolute;
    inset:0;
    background-position:center;
    background-size:cover;
    background-repeat:no-repeat;
}

.wow-ending-shade {
    position:absolute;
    inset:0;
    background:linear-gradient(180deg,rgba(20,28,41,0.3),rgba(20,28,41,0.95));
}

.wow-ending-logo {
    position:absolute;
    top:80px;
    left:0;
    width:720px;
    text-align:center;
    font-size:42px;
    font-weight:bold;
    color:#8D9BAE;
}

.wow-ending-symbol {
    position:absolute;
    top:210px;
    left:0;
    width:720px;
    text-align:center;
    font-size:100px;
}

.wow-ending-label {
    position:absolute;
    top:365px;
    left:0;
    width:720px;
    text-align:center;
    font-size:58px;
    font-weight:bold;
    letter-spacing:4px;
}

.wow-ending-title {
    position:absolute;
    top:460px;
    left:30px;
    width:660px;
    text-align:center;
    font-size:36px;
    font-weight:bold;
}

.wow-ending-route {
    position:absolute;
    top:530px;
    left:0;
    width:720px;
    text-align:center;
    font-size:24px;
    color:#8D9BAE;
}

.wow-ending-line {
    position:absolute;
    top:600px;
    left:100px;
    width:520px;
    height:2px;
    background:#526681;
}

.wow-ending-text {
    position:absolute;
    top:650px;
    left:55px;
    width:610px;
    height:calc(300px + var(--wow-extra-height,0px));
    overflow-y:auto;
    overflow-x:hidden;
    touch-action:pan-y;
    overscroll-behavior:contain;
    overflow-wrap:anywhere;
    text-align:center;
    font-size:28px;
    line-height:1.9;
}

.wow-ending-paragraph {
    margin-bottom:30px;
}

.wow-ending-return {
    position:absolute;
    left:60px;
    top:calc(1010px + var(--wow-extra-height,0px));
    width:600px;
    height:90px;
    border:2px solid #526681;
    border-radius:20px;
    background:#344D75;
    color:#EEEEEE;
    font-size:28px;
    font-weight:bold;
    cursor:pointer;
}

.wow-ending-record-status {
    position:absolute;
    top:calc(1125px + var(--wow-extra-height,0px));
    left:35px;
    width:650px;
    text-align:center;
    font-size:22px;
    color:#78A9FF;
}

.wow-ending-footer {
    position:absolute;
    top:calc(1190px + var(--wow-extra-height,0px));
    left:0;
    width:720px;
    text-align:center;
    color:#8D9BAE;
    font-size:22px;
}

</style>

<div class="wow-ending-page" data-wow-responsive="ending">

    <div class="wow-ending-background"></div>

    <div class="wow-ending-shade"></div>

    <div class="wow-ending-logo">VVOVV!</div>

    <div class="wow-ending-symbol"></div>

    <div class="wow-ending-label"></div>

    <div class="wow-ending-title"></div>

    <div class="wow-ending-route"></div>

    <div class="wow-ending-line"></div>

    <div class="wow-ending-text"></div>

    <button class="wow-ending-return">タイトルへ戻る</button>

    <div class="wow-ending-record-status"></div>

    <div class="wow-ending-footer">

        Thank you for playing.

    </div>

</div>

[endhtml]

[iscript]

(function() {

    var kag = TYRANO.kag;

    var state = kag.stat.f;

    var page = $(".wow-ending-page");

    var user = state.characters.find(function(c) {

        return c.id === state.selected_user;

    });

    var conversation =
        user ? state.conversations[user.id] : null;

    var data =
        user ? state.ending_data[user.id] : null;

    var active = true;

    var audio = null;

    function returnToTalk() {

        kag.ftag.startTag("jump",{
            storage:"talk.ks"
        });

    }

    if (!user || !conversation || !data) {

        returnToTalk();

        return;

    }

    if (!conversation.finished ||
        (conversation.pending &&
        conversation.pending.length > 0)) {

        returnToTalk();

        return;

    }

    // エンディング判定

    var affection = user.affection || 0;

    var matchedRule = data.rules.find(function(rule) {

        if (rule.event !== conversation.event) {

            return false;

        }

        if (
            typeof rule.minAffection === "number" &&
            affection < rule.minAffection
        ) {

            return false;

        }

        if (
            typeof rule.maxAffection === "number" &&
            affection > rule.maxAffection
        ) {

            return false;

        }

        return true;

    });

    if (!matchedRule) {

        returnToTalk();

        return;

    }

    var endingId = matchedRule.ending;

    var ending = data.endings[endingId];

    if (!ending) {

        returnToTalk();

        return;

    }

    // エンディング記録

    if (!state.ending_history) {

        state.ending_history = {};

    }

    if (!state.ending_history[user.id]) {

        state.ending_history[user.id] = {};

    }

    var alreadyUnlocked =
        state.ending_history[user.id][endingId] === true;

    state.ending_history[user.id][endingId] = true;

    // ストーリー進行状況の更新

    if (
        state.story &&
        state.story.routes &&
        state.story.routes[user.id]
    ) {

        state.story.routes[user.id].ending =
            endingId;

        state.story.routes[user.id].stage =
            Math.max(
                state.story.routes[user.id].stage,
                7
            );

    }

    // エンディング記録の永続保存

    function persistEnding() {

        try {

            if (
                kag.wowSave &&
                typeof kag.wowSave.saveEndingHistory === "function"
            ) {

                return kag.wowSave.saveEndingHistory();

            }

        } catch(error) {

            console.warn("VVOVV! Ending Save:",error);

        }

        return false;

    }

    var recordSaved = persistEnding();

    var status =
        page.find(".wow-ending-record-status");

    if (recordSaved) {

        status.text(

            alreadyUnlocked

                ? "エンディング記録済み"

                : "新しいエンディングを記録しました"

        );

    } else {

        status.css("color","#FF8888");

        status.text("エンディング記録の保存に失敗しました");

    }

    // 画面表示

    page.find(".wow-ending-symbol")
        .text(ending.symbol || "")
        .css("color",ending.color);

    page.find(".wow-ending-label")
        .text(ending.label)
        .css("color",ending.color);

    page.find(".wow-ending-title")
        .text(ending.title);

    page.find(".wow-ending-route")
        .text(user.name + " route");

    page.find(".wow-ending-text").empty();

    (ending.paragraphs || []).forEach(function(text) {

        page.find(".wow-ending-text").append(

            $("<div>")
                .addClass("wow-ending-paragraph")
                .text(text)

        );

    });

    // 背景画像

    if (ending.background) {

        page.find(".wow-ending-background").css(
            "background-image",
            "url('./data/bgimage/" +
            ending.background + "')"
        );

    }

    // BGM

    if (ending.bgm) {

        try {

            audio = new Audio(
                "./data/bgm/" + ending.bgm
            );

            audio.loop = true;

            audio.volume = 0.5;

            var result = audio.play();

            if (result && result.catch) {

                result.catch(function(){});

            }

        } catch(error) {}

    }

    // フェードイン

    page.hide().fadeIn(1000);

    // タイトルへ戻る

    page.find(".wow-ending-return").on("click",function(e) {

        e.stopPropagation();

        if (!active) return;

        // 保存失敗時はもう一度保存を試みる

        if (!recordSaved) {

            recordSaved = persistEnding();

            if (!recordSaved) {

                var leave = window.confirm(
                    "エンディング記録を保存できませんでした。タイトルへ戻りますか？"
                );

                if (!leave) return;

            }

        }

        active = false;

        if (audio) {

            audio.pause();

            audio.currentTime = 0;

            audio = null;

        }

        kag.ftag.startTag("jump",{

            storage:"title.ks"

        });

    });

})();

[endscript]

[s]