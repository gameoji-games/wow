
; VVOVV! 個別DM・通話・現実世界・エンディング・時間管理・プレイヤー名連携
; デモ版終了イベント対応

[clearfix]
[cm]
[layopt layer="message" visible=false]

[call storage="characters.ks"]
[call storage="time.ks"]
[call storage="dialogues.ks"]
[call storage="story.ks"]
[call storage="ending_data.ks"]

[html left="0" top="0"]

<style>

.wow-talk-page {
    position:absolute;
    left:0;
    top:0;
    width:720px;
    height:var(--wow-height,1280px);
    background:#141C29;
    color:#EEEEEE;
    font-family:sans-serif;
    pointer-events:auto;
    --wow-talk-panel-height:450px;
}

.wow-talk-header {
    position:absolute;
    left:0;
    top:0;
    width:720px;
    height:110px;
    padding:20px 25px;
    box-sizing:border-box;
    display:flex;
    align-items:center;
    gap:20px;
    background:#202D40;
    border-bottom:2px solid #2C3B50;
}

.wow-talk-back,
.wow-talk-call {
    width:65px;
    height:65px;
    padding:0;
    border:none;
    border-radius:16px;
    background:transparent;
    color:#78A9FF;
    display:flex;
    align-items:center;
    justify-content:center;
    cursor:pointer;
    flex-shrink:0;
}

.wow-talk-avatar {
    width:65px;
    height:65px;
    border-radius:50%;
    overflow:hidden;
    display:flex;
    align-items:center;
    justify-content:center;
    flex-shrink:0;
}

.wow-talk-scroll {
    position:absolute;
    left:0;
    top:110px;
    bottom:var(--wow-talk-panel-height,450px);
    width:720px;
    padding:25px;
    box-sizing:border-box;
    overflow-y:auto;
    overflow-x:hidden;
    touch-action:pan-y;
}

.wow-talk-date {
    display:flex;
    align-items:center;
    justify-content:center;
    margin:20px 0 35px;
}

.wow-talk-date span {
    padding:9px 22px;
    border-radius:30px;
    background:#202D40;
    color:#8D9BAE;
    font-size:21px;
}

.wow-talk-message {
    display:flex;
    align-items:flex-end;
    gap:12px;
    margin-bottom:22px;
}

.wow-talk-bubble {
    max-width:460px;
    min-width:0;
    padding:20px 24px;
    border-radius:22px;
    box-sizing:border-box;
    font-size:28px;
    line-height:1.55;
    white-space:pre-wrap;
    overflow-wrap:anywhere;
}

.wow-talk-time {
    flex-shrink:0;
    color:#8D9BAE;
    font-size:18px;
    padding-bottom:3px;
    white-space:nowrap;
}

.wow-talk-incoming {
    justify-content:flex-start;
}

.wow-talk-incoming .wow-talk-bubble {
    background:#2C3B50;
    color:#EEEEEE;
    border-bottom-left-radius:5px;
}

.wow-talk-outgoing {
    justify-content:flex-end;
}

.wow-talk-outgoing .wow-talk-bubble {
    background:#4283ED;
    color:#FFFFFF;
    border-bottom-right-radius:5px;
}

.wow-talk-small-avatar {
    width:48px;
    height:48px;
    border-radius:50%;
    overflow:hidden;
    flex-shrink:0;
    display:flex;
    align-items:center;
    justify-content:center;
}

.wow-talk-call-record {
    display:flex;
    align-items:center;
    gap:20px;
    margin:20px 35px 30px;
    padding:22px;
    border:2px solid #2C3B50;
    border-radius:22px;
    background:#202D40;
}

.wow-talk-record-icon {
    width:65px;
    height:65px;
    border-radius:50%;
    background:#2C3B50;
    color:#78A9FF;
    display:flex;
    align-items:center;
    justify-content:center;
    flex-shrink:0;
}

.wow-talk-reply-panel {
    position:absolute;
    left:0;
    bottom:0;
    width:720px;
    height:var(--wow-talk-panel-height,450px);
    padding:25px 25px;
    box-sizing:border-box;
    background:#202D40;
    border-top:2px solid #2C3B50;
    overflow-y:auto;
    overflow-x:hidden;
    touch-action:pan-y;
}

.wow-talk-choice {
    display:block;
    width:100%;
    min-height:85px;
    margin-bottom:18px;
    padding:14px 18px;
    box-sizing:border-box;
    border:2px solid #526681;
    border-radius:16px;
    background:#141C29;
    color:#EEEEEE;
    font-family:sans-serif;
    font-size:28px;
    text-align:center;
    cursor:pointer;
}

.wow-talk-choice:active {
    background:#2C3B50;
    border-color:#78A9FF;
}

.wow-talk-meeting,
.wow-talk-ending,
.wow-talk-advance,
.wow-talk-demo-end {
    display:block;
    width:100%;
    min-height:90px;
    margin-top:25px;
    padding:20px;
    box-sizing:border-box;
    border:2px solid #78A9FF;
    border-radius:20px;
    background:#344D75;
    color:#EEEEEE;
    font-size:28px;
    font-weight:bold;
    cursor:pointer;
}

.wow-talk-notice {
    display:none;
    position:absolute;
    top:130px;
    left:60px;
    width:600px;
    padding:20px;
    box-sizing:border-box;
    border-radius:18px;
    background:#344D75;
    color:#EEEEEE;
    text-align:center;
    font-size:24px;
    z-index:20;
}

.wow-talk-transition {
    display:none;
    position:absolute;
    left:0;
    top:0;
    width:720px;
    height:100%;
    background:#101010;
    color:#EEEEEE;
    font-size:36px;
    letter-spacing:5px;
    align-items:center;
    justify-content:center;
    z-index:200;
    pointer-events:auto;
}

</style>

<div class="wow-talk-page" data-wow-responsive="talk">

    <div class="wow-talk-header">

        <button class="wow-talk-back">

            <svg width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">

                <path d="M15 5L8 12L15 19"/>

            </svg>

        </button>

        <div class="wow-talk-avatar"></div>

        <div style="flex:1;min-width:0;">

            <div class="wow-talk-name" style="font-size:30px;font-weight:bold;"></div>

            <div style="margin-top:5px;font-size:20px;color:#8D9BAE;">
                オンライン
            </div>

        </div>

        <button class="wow-talk-call">

            <svg width="38" height="38" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">

                <path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72c.13.96.36 1.9.69 2.81a2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.26a2 2 0 0 1 2.11-.45c.91.33 1.85.56 2.81.69A2 2 0 0 1 22 16.92z"/>

            </svg>

        </button>

    </div>

    <div class="wow-talk-scroll">

        <div class="wow-talk-history"></div>

        <div class="wow-talk-typing" style="display:none;color:#8D9BAE;font-size:22px;padding:10px;">
            入力中…
        </div>

    </div>

    <div class="wow-talk-reply-panel">

        <div class="wow-talk-status" style="text-align:center;font-size:21px;color:#8D9BAE;margin-bottom:15px;"></div>

        <div class="wow-talk-choices"></div>

    </div>

    <div class="wow-talk-notice"></div>

    <div class="wow-talk-transition"></div>

</div>

[endhtml]

[iscript]

(function() {

    var state = TYRANO.kag.stat.f;
    var gameTime = TYRANO.kag.wowTime;

    // プレイヤー名の取得

    function getPlayerName() {

        if (
            typeof state.player_name === "string" &&
            state.player_name.trim() !== ""
        ) {

            return state.player_name;

        }

        return "ゲスト";

    }

    // シナリオ内のプレイヤー名を変換

    function resolveText(text) {

        if (text === null || typeof text === "undefined") {

            return "";

        }

        return String(text).replace(
            /\{player\}/g,
            function() {

                return getPlayerName();

            }
        );

    }

    var user = state.characters.find(function(c) {
        return c.id === state.selected_user;
    });

    if (!user ||
        !user.romance ||
        !state.dialogues[user.id]) {

        TYRANO.kag.ftag.startTag("jump",{
            storage:"chat.ks"
        });

        return;

    }

    var dialogue = state.dialogues[user.id];

    if (!state.conversations) {
        state.conversations = {};
    }

    if (!state.conversations[user.id]) {

        state.conversations[user.id] = {
            history:[],
            node:"start",
            introduced:false,
            finished:false,
            pending:[],
            event:null
        };

    }

    var conversation = state.conversations[user.id];

    var route = state.story.routes[user.id];

    if (route) {
        route.stage = Math.max(route.stage,1);
    }

    var active = true;
    var busy = false;
    var transitioning = false;
    var timer = null;
    var incomingTimer = null;
    var noticeTimer = null;
    var page = $(".wow-talk-page").last();
    var lastRenderedDay = null;

    function isActive() {

        return active &&
            page.closest("body").length > 0;

    }

    // アバター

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

    page.find(".wow-talk-name").text(user.name);

    setAvatar(page.find(".wow-talk-avatar"));

    // スクロール

    function scrollBottom() {

        var scroll = page.find(".wow-talk-scroll");

        if (scroll.length) {

            scroll.scrollTop(
                scroll[0].scrollHeight
            );

        }

    }

    // ステータス・通知

    function setStatus(text) {

        page.find(".wow-talk-status").text(text);

    }

    function showNotice(text) {

        clearTimeout(noticeTimer);

        page.find(".wow-talk-notice").text(text).show();

        noticeTimer = setTimeout(function() {

            if (isActive()) {
                page.find(".wow-talk-notice").hide();
            }

        },2200);

    }

    // シナリオ日時の適用

    function applyNodeTime(node) {

        if (!node || !node.time) {
            return true;
        }

        var time = node.time;

        var result = gameTime.moveTo(
            time.day,
            time.hour,
            time.minute
        );

        if (result === false) {

            console.warn(
                "VVOVV! 指定日時に移動できません",
                time
            );

            return false;

        }

        return true;

    }

    // 日付区切り

    function renderDate(message) {

        var time = message.time;

        var day = time
            ? time.day
            : "unknown";

        if (lastRenderedDay === day) {
            return;
        }

        lastRenderedDay = day;

        var dateText = time
            ? gameTime.formatDate(time)
            : "日時不明";

        var divider = $("<div>")
            .addClass("wow-talk-date");

        divider.append(
            $("<span>").text(dateText)
        );

        page.find(".wow-talk-history").append(divider);

    }

    // 時刻表示

    function createTimeLabel(message) {

        return $("<span>")
            .addClass("wow-talk-time")
            .text(
                message.time
                    ? gameTime.formatTime(message.time)
                    : "--:--"
            );

    }

    // 通話履歴

    function renderCallRecord(message) {

        var item = $(`
            <div class="wow-talk-call-record">

                <div class="wow-talk-record-icon">

                    <svg width="35" height="35" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">

                        <path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72c.13.96.36 1.9.69 2.81a2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.26a2 2 0 0 1 2.11-.45c.91.33 1.85.56 2.81.69A2 2 0 0 1 22 16.92z"/>

                    </svg>

                </div>

                <div style="flex:1;min-width:0;">

                    <div class="wow-talk-record-title" style="font-size:27px;font-weight:bold;"></div>

                    <div class="wow-talk-record-detail" style="margin-top:8px;color:#8D9BAE;font-size:23px;"></div>

                </div>

            </div>
        `);

        var text = message.text || "";

        if (text.indexOf("音声通話 ") === 0) {

            item.find(".wow-talk-record-title")
                .text("音声通話");

            item.find(".wow-talk-record-detail")
                .text(text.replace("音声通話 ",""));

        } else {

            item.find(".wow-talk-record-title")
                .text(text);

            item.find(".wow-talk-record-detail")
                .text("音声通話");

            item.find(".wow-talk-record-icon")
                .css("color","#EF6680");

        }

        item.append(createTimeLabel(message));

        page.find(".wow-talk-history").append(item);

        scrollBottom();

    }

    // メッセージ表示

    function renderMessage(message) {

        renderDate(message);

        if (message.type === "call") {

            renderCallRecord(message);

            return;

        }

        var outgoing = message.sender === "player";

        var row = $("<div>").addClass(
            "wow-talk-message " +
            (outgoing
                ? "wow-talk-outgoing"
                : "wow-talk-incoming")
        );

        var bubble = $("<div>")
            .addClass("wow-talk-bubble")
            .text(message.text);

        var timeLabel = createTimeLabel(message);

        if (outgoing) {

            row.append(timeLabel);
            row.append(bubble);

        } else {

            var avatar = $("<div>")
                .addClass("wow-talk-small-avatar");

            setAvatar(avatar);

            row.append(avatar);
            row.append(bubble);
            row.append(timeLabel);

        }

        page.find(".wow-talk-history").append(row);

        scrollBottom();

    }

    // メッセージ保存
    // プレイヤー名を変換してから履歴に保存する

    function addMessage(sender,text) {

        if (sender === "player") {
            gameTime.advance(1);
        }

        var message = {
            sender:sender,
            text:resolveText(text),
            time:gameTime.now()
        };

        conversation.history.push(message);

        renderMessage(message);

    }

    conversation.history.forEach(renderMessage);

    // 画面移動

    function leavePage() {

        active = false;

        clearTimeout(timer);
        clearTimeout(incomingTimer);
        clearTimeout(noticeTimer);

    }

    function transitionTo(storage,text,duration) {

        if (!isActive() || transitioning) {
            return;
        }

        transitioning = true;
        busy = true;

        clearTimeout(incomingTimer);

        updateCallButton();

        page.find(".wow-talk-choices")
            .find("button")
            .prop("disabled",true);

        page.find(".wow-talk-transition")
            .text(text)
            .css("display","flex")
            .hide()
            .fadeIn(500);

        timer = setTimeout(function() {

            if (!isActive()) return;

            leavePage();

            TYRANO.kag.ftag.startTag("jump",{
                storage:storage
            });

        },duration);

    }

    // 時間経過ボタン

    function advanceStory(choice) {

        if (!isActive() ||
            busy ||
            transitioning) {

            return;

        }

        var nextNode = dialogue[choice.next];

        if (!nextNode) {

            showNotice(
                "次のシナリオが見つかりません"
            );

            return;

        }

        busy = true;
        transitioning = true;

        updateCallButton();

        page.find(".wow-talk-choices")
            .find("button")
            .prop("disabled",true);

        var transitionText = "";

        if (nextNode.time) {

            transitionText =
                gameTime.formatDateTime(
                    nextNode.time
                );

        }

        page.find(".wow-talk-transition")
            .text(transitionText)
            .css("display","flex")
            .hide()
            .fadeIn(400);

        timer = setTimeout(function() {

            if (!isActive()) return;

            conversation.node = choice.next;
            conversation.introduced = false;
            conversation.finished = false;
            conversation.pending = [];

            page.find(".wow-talk-transition").fadeOut(
                400,
                function() {

                    if (!isActive()) return;

                    transitioning = false;

                    startNode();

                }
            );

        },1200);

    }

    // 通話

    function openCall(mode) {

        if (!isActive() || transitioning) {
            return;
        }

        state.selected_user = user.id;
        state.call_mode = mode;
        state.call_id = "first_call";

        leavePage();

        TYRANO.kag.ftag.startTag("jump",{
            storage:"call.ks"
        });

    }

    function canCall() {

        if (user.call_completed) {
            return false;
        }

        if (route && route.ending) {
            return false;
        }

        var event = conversation.event;

        return event === "call_accepted" ||
            event === "call_postponed" ||
            event === "call_declined" ||
            event === "call_missed" ||
            event === "call_interrupted";

    }

    function updateCallButton() {

        var enabled =
            canCall() &&
            !busy &&
            !transitioning;

        page.find(".wow-talk-call").css(
            "color",
            enabled
                ? "#78A9FF"
                : "#526681"
        );

    }

    // 自動着信

    function scheduleIncomingCall() {

        if (user.call_completed ||
            transitioning ||
            (route && route.ending)) {

            return;

        }

        if (conversation.event !== "call_accepted") {
            return;
        }

        if (conversation.incoming_triggered) {
            return;
        }

        setStatus("相手からの返信を待っています");

        clearTimeout(incomingTimer);

        incomingTimer = setTimeout(function() {

            if (!isActive() || transitioning) {
                return;
            }

            if (conversation.event !== "call_accepted") {
                return;
            }

            conversation.incoming_triggered = true;

            openCall("incoming");

        },2200);

    }

    // ストーリー進行度

    function updateStoryStage() {

        if (!route) return;

        if (
            conversation.node === "relationship" ||
            conversation.node === "meeting"
        ) {

            route.stage = Math.max(
                route.stage,4
            );

        }

        if (
            conversation.finished &&
            conversation.event === "meeting_accepted"
        ) {

            route.stage = Math.max(
                route.stage,5
            );

        }

        if (
            conversation.event === "meeting_completed"
        ) {

            route.stage = Math.max(
                route.stage,6
            );

        }

    }

    // 現実世界イベントの確認

    function canMeet() {

        if (!conversation.finished) {
            return false;
        }

        if (route && route.ending) {
            return false;
        }

        if (
            conversation.event !== "meeting_accepted"
        ) {
            return false;
        }

        if (
            conversation.pending &&
            conversation.pending.length > 0
        ) {
            return false;
        }

        var key = user.id + "_first_meeting";

        var progress =
            state.realworld_progress
                ? state.realworld_progress[key]
                : null;

        return !progress ||
            !progress.completed;

    }

    // 現実世界への移行

    function openMeeting() {

        if (!isActive() ||
            busy ||
            transitioning ||
            !canMeet()) {

            return;

        }

        state.selected_user = user.id;
        state.realworld_id = "first_meeting";

        transitionTo(
            "realworld.ks",
            "待ち合わせ",
            1600
        );

    }

    function showMeetingButton() {

        var button = $("<button>")
            .addClass("wow-talk-meeting")
            .text("待ち合わせ場所へ向かう");

        button.on("click",function(e) {

            e.stopPropagation();

            openMeeting();

        });

        page.find(".wow-talk-choices").append(button);

    }

    // デモ版終了判定

    function canFinishDemo() {

        if (!conversation.finished) {
            return false;
        }

        if (
            conversation.pending &&
            conversation.pending.length > 0
        ) {
            return false;
        }

        if (route && route.ending) {
            return false;
        }

        return conversation.event === "demo_completed";

    }

    // デモ版終了画面への移行

    function openDemoEnd() {

        if (!isActive() ||
            busy ||
            transitioning ||
            !canFinishDemo()) {

            return;

        }

        transitionTo(
            "demo_end.ks",
            "",
            1600
        );

    }

    // デモ版終了ボタン

    function showDemoEndButton() {

        var button = $("<button>")
            .addClass("wow-talk-demo-end")
            .text("体験版を終了する");

        button.on("click",function(e) {

            e.stopPropagation();

            openDemoEnd();

        });

        page.find(".wow-talk-choices").append(button);

    }

    // エンディング判定

    function getEndingRule() {

        if (!conversation.finished) {
            return null;
        }

        if (
            conversation.pending &&
            conversation.pending.length > 0
        ) {
            return null;
        }

        if (route && route.ending) {
            return null;
        }

        // デモ版終了と正式版エンディングを分離する

        if (conversation.event === "demo_completed") {
            return null;
        }

        var data = state.ending_data
            ? state.ending_data[user.id]
            : null;

        if (!data || !data.rules || !data.endings) {
            return null;
        }

        var affection = user.affection || 0;

        var rule = data.rules.find(function(rule) {

            if (
                rule.event !== conversation.event
            ) {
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

            return !!data.endings[rule.ending];

        });

        return rule || null;

    }

    // エンディングへの移行

    function openEnding() {

        if (!isActive() ||
            busy ||
            transitioning ||
            !getEndingRule()) {

            return;

        }

        state.selected_user = user.id;

        transitionTo(
            "ending.ks",
            "",
            1200
        );

    }

    function showEndingButton() {

        var button = $("<button>")
            .addClass("wow-talk-ending")
            .text("エンディングへ進む");

        button.on("click",function(e) {

            e.stopPropagation();

            openEnding();

        });

        page.find(".wow-talk-choices").append(button);

    }

    // 会話終了

    function showFinishedState() {

        busy = false;

        page.find(".wow-talk-choices").empty();

        page.find(".wow-talk-typing").hide();

        updateStoryStage();

        if (route && route.ending) {

            setStatus(
                "この物語は終了しました"
            );

        } else if (canFinishDemo()) {

            setStatus(
                "体験版のストーリーはここまでです"
            );

            showDemoEndButton();

        } else if (canMeet()) {

            setStatus(
                "待ち合わせの時間です"
            );

            showMeetingButton();

        } else if (getEndingRule()) {

            setStatus(
                "物語の結末へ"
            );

            showEndingButton();

        } else if (canCall()) {

            setStatus(
                "電話アイコンから通話できます"
            );

        } else {

            setStatus(
                "現在返信できるメッセージはありません"
            );

        }

        updateCallButton();

        scheduleIncomingCall();

    }

    // 選択肢

    function showChoices() {

        if (!isActive()) return;

        busy = false;

        page.find(".wow-talk-choices").empty();

        updateStoryStage();

        if (conversation.finished) {

            showFinishedState();

            return;

        }

        var node = dialogue[conversation.node];

        if (!node) {

            conversation.finished = true;

            showFinishedState();

            return;

        }

        var choices = node.choices || [];

        var onlyAdvance =
            choices.length > 0 &&
            choices.every(function(choice) {

                return choice.advanceOnly === true;

            });

        setStatus(
            onlyAdvance
                ? "次の会話へ進む"
                : "返信を選択してください"
        );

        updateCallButton();

        choices.forEach(function(choice) {

            var button = $("<button>")
                .addClass(
                    choice.advanceOnly
                        ? "wow-talk-advance"
                        : "wow-talk-choice"
                )
                .text(resolveText(choice.text));

            button.on("click",function(e) {

                e.stopPropagation();

                if (busy ||
                    transitioning ||
                    !isActive()) {

                    return;

                }

                // 時間経過ボタンはDMに記録しない

                if (choice.advanceOnly === true) {

                    advanceStory(choice);

                    return;

                }

                busy = true;

                page.find(".wow-talk-choices").empty();

                addMessage("player",choice.text);

                user.affection =
                    (user.affection || 0) +
                    (choice.affection || 0);

                user.progress =
                    (user.progress || 0) + 1;

                conversation.pending =
                    (choice.replies || []).slice();

                conversation.node = choice.next;

                conversation.introduced = false;

                if (choice.event) {

                    conversation.event =
                        choice.event;

                }

                if (choice.next === null) {

                    conversation.finished = true;

                }

                updateCallButton();

                deliverPending();

            });

            page.find(".wow-talk-choices").append(button);

        });

    }

    // 時間差メッセージ

    function deliverPending() {

        if (!isActive()) return;

        if (conversation.pending.length === 0) {

            page.find(".wow-talk-typing").hide();

            if (conversation.finished) {

                showFinishedState();

            } else if (!conversation.introduced) {

                startNode();

            } else {

                showChoices();

            }

            return;

        }

        busy = true;

        updateCallButton();

        setStatus("返信を待っています");

        page.find(".wow-talk-typing").show();

        scrollBottom();

        timer = setTimeout(function() {

            if (!isActive()) return;

            var text = conversation.pending.shift();

            addMessage(user.id,text);

            deliverPending();

        },850);

    }

    // 次の会話

    function startNode() {

        var node = dialogue[conversation.node];

        if (!node) {

            conversation.finished = true;

            showFinishedState();

            return;

        }

        // 初回のみシナリオ日時を適用

        if (!conversation.introduced) {

            applyNodeTime(node);

            conversation.introduced = true;

            conversation.pending =
                (node.messages || []).slice();

        }

        deliverPending();

    }

    // DM一覧へ戻る

    page.find(".wow-talk-back").on("click",function(e) {

        e.stopPropagation();

        if (!isActive() || transitioning) {
            return;
        }

        leavePage();

        TYRANO.kag.ftag.startTag("jump",{
            storage:"chat.ks"
        });

    });

    // 電話アイコン

    page.find(".wow-talk-call").on("click",function(e) {

        e.stopPropagation();

        if (!isActive() || transitioning) {
            return;
        }

        if (route && route.ending) {

            showNotice(
                "この物語は終了しました"
            );

            return;

        }

        if (busy) {

            showNotice(
                "相手の返信を待っています"
            );

            return;

        }

        if (canFinishDemo()) {

            showNotice(
                "体験版のストーリーはここまでです"
            );

            return;

        }

        if (user.call_completed) {

            showNotice(
                "次の通話はまだできません"
            );

            return;

        }

        if (!canCall()) {

            showNotice(
                "まだ通話できません"
            );

            return;

        }

        conversation.incoming_triggered = true;

        openCall("outgoing");

    });

    // 初期表示

    if (conversation.pending.length > 0) {

        deliverPending();

    } else if (conversation.finished) {

        showFinishedState();

    } else if (!conversation.introduced) {

        startNode();

    } else {

        showChoices();

    }

    scrollBottom();

    // 可変レイアウト適用後のスクロール位置調整

    window.requestAnimationFrame(function() {

        window.requestAnimationFrame(function() {

            if (isActive()) {

                scrollBottom();

            }

        });

    });

})();

[endscript]

[s]
