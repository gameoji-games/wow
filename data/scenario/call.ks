
; VVOVV! 通話システム・可変レイアウト・オートセーブ対応
; 通話中断・再開・累計時間・中断DM対応

[clearfix]
[cm]
[layopt layer="message" visible=false]

[call storage="characters.ks"]
[call storage="time.ks"]
[call storage="call_dialogues.ks"]

[html left="0" top="0"]

<style>

.wow-call-page {
    position:absolute;
    left:0;
    top:0;
    width:720px;
    height:var(--wow-height,1280px);
    background:linear-gradient(180deg,#253751,#141C29 65%);
    color:#EEEEEE;
    font-family:sans-serif;
    pointer-events:auto;
    overflow:hidden;
}

.wow-call-title {
    position:absolute;
    top:35px;
    left:0;
    width:720px;
    text-align:center;
    font-size:26px;
    color:#8D9BAE;
}

.wow-call-identity {
    position:absolute;
    top:110px;
    left:0;
    width:720px;
    text-align:center;
}

.wow-call-avatar {
    width:170px;
    height:170px;
    margin:0 auto;
    border-radius:50%;
    overflow:hidden;
    display:flex;
    align-items:center;
    justify-content:center;
    border:5px solid rgba(255,255,255,0.12);
    box-sizing:border-box;
}

.wow-call-name {
    margin:18px 30px 0;
    font-size:42px;
    line-height:52px;
    font-weight:bold;
    white-space:nowrap;
    overflow:hidden;
    text-overflow:ellipsis;
}

.wow-call-status {
    margin-top:8px;
    font-size:27px;
    line-height:36px;
    color:#8D9BAE;
}

.wow-call-wave {
    position:absolute;
    top:405px;
    left:0;
    width:720px;
    height:65px;
    display:none;
    align-items:center;
    justify-content:center;
    gap:9px;
}

.wow-call-wave span {
    display:block;
    width:9px;
    height:45px;
    border-radius:10px;
    background:#78A9FF;
    animation:wow-wave 1s ease-in-out infinite alternate;
}

/* wave */ @keyframes wow-wave {
    from {transform:scaleY(0.2);}
    to {transform:scaleY(1);}
}

.wow-call-audio {
    position:absolute;
    top:485px;
    left:270px;
    display:none;
    width:180px;
    height:58px;
    margin:0;
    padding:0;
    box-sizing:border-box;
    border:none;
    border-radius:16px;
    background:#2C3B50;
    color:#78A9FF;
    font-size:23px;
    cursor:pointer;
}

.wow-call-dialogue {
    display:none;
    position:absolute;
    top:575px;
    left:30px;
    width:660px;
    height:calc(180px + var(--wow-extra-height,0px) / 2);
    padding:25px;
    box-sizing:border-box;
    border-radius:24px;
    background:#202D40;
    overflow:hidden;
}

.wow-call-speaker {
    color:#78A9FF;
    font-size:24px;
    line-height:32px;
    font-weight:bold;
}

.wow-call-text {
    margin-top:12px;
    height:calc(86px + var(--wow-extra-height,0px) / 2);
    font-size:28px;
    line-height:1.5;
    white-space:pre-wrap;
    overflow-wrap:anywhere;
    overflow-y:auto;
    overflow-x:hidden;
    touch-action:pan-y;
    overscroll-behavior:contain;
}

.wow-call-choices {
    position:absolute;
    top:calc(775px + var(--wow-extra-height,0px) / 2);
    left:30px;
    width:660px;
    height:calc(250px + var(--wow-extra-height,0px) / 2);
    margin:0;
    padding:0;
    box-sizing:border-box;
    overflow-y:auto;
    overflow-x:hidden;
    touch-action:pan-y;
    overscroll-behavior:contain;
    text-align:center;
}

.wow-call-choice {
    display:block;
    width:100%;
    min-height:70px;
    margin:0 auto 12px;
    padding:12px 20px;
    box-sizing:border-box;
    border:2px solid #526681;
    border-radius:16px;
    background:#202D40;
    color:#EEEEEE;
    font-family:sans-serif;
    font-size:25px;
    line-height:1.4;
    text-align:center;
    white-space:normal;
    overflow-wrap:anywhere;
    cursor:pointer;
}

.wow-call-choice:last-child {
    margin-bottom:0;
}

.wow-call-choice:active {
    background:#344D75;
}

.wow-call-controls {
    position:absolute;
    left:0;
    right:0;
    bottom:75px;
    width:720px;
    margin:0 auto;
    padding:0;
    box-sizing:border-box;
    display:flex;
    align-items:center;
    justify-content:center;
    gap:100px;
}

.wow-call-control {
    display:flex;
    flex-direction:column;
    align-items:center;
    justify-content:center;
    flex-shrink:0;
    gap:12px;
    margin:0;
    padding:0;
    font-size:24px;
    line-height:30px;
    text-align:center;
    color:#EEEEEE;
}

.wow-call-button {
    width:105px;
    height:105px;
    margin:0;
    padding:0;
    box-sizing:border-box;
    border:none;
    border-radius:50%;
    display:flex;
    align-items:center;
    justify-content:center;
    flex-shrink:0;
    color:#FFFFFF;
    cursor:pointer;
}

.wow-call-hangup {
    background:#D94F59;
}

.wow-call-answer {
    background:#36A66C;
}

</style>

<div class="wow-call-page" data-wow-responsive="call">

    <div class="wow-call-title">
        VVOVV! 音声通話
    </div>

    <div class="wow-call-identity">

        <div class="wow-call-avatar"></div>

        <div class="wow-call-name"></div>

        <div class="wow-call-status">
            接続中…
        </div>

    </div>

    <div class="wow-call-wave">

        <span style="animation-delay:0s;"></span>
        <span style="animation-delay:0.2s;"></span>
        <span style="animation-delay:0.4s;"></span>
        <span style="animation-delay:0.1s;"></span>
        <span style="animation-delay:0.5s;"></span>
        <span style="animation-delay:0.3s;"></span>
        <span style="animation-delay:0.6s;"></span>
        <span style="animation-delay:0.2s;"></span>
        <span style="animation-delay:0.4s;"></span>

    </div>

    <button class="wow-call-audio">
        音声 ON
    </button>

    <div class="wow-call-dialogue">

        <div class="wow-call-speaker"></div>

        <div class="wow-call-text"></div>

    </div>

    <div class="wow-call-choices"></div>

    <div class="wow-call-controls">

        <div class="wow-call-control">

            <button class="wow-call-button wow-call-hangup">

                <svg width="55" height="55" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">

                    <path d="M3 15v-3a16 16 0 0 1 18 0v3l-5 1-1-4H9l-1 4z"/>

                </svg>

            </button>

            <span class="wow-call-hangup-label">
                通話終了
            </span>

        </div>

        <div class="wow-call-control wow-call-answer-area" style="display:none;">

            <button class="wow-call-button wow-call-answer">

                <svg width="55" height="55" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">

                    <path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 2.12 4.18 2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72c.13.96.36 1.9.69 2.81a2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.26a2 2 0 0 1 2.11-.45 19.79 19.79 0 0 0 2.81.69A2 2 0 0 1 22 16.92z"/>

                </svg>

            </button>

            応答

        </div>

    </div>

</div>

[endhtml]

[iscript]

(function() {

    var kag = TYRANO.kag;
    var state = kag.stat.f;
    var gameTime = kag.wowTime;

    var user = state.characters.find(function(c) {
        return c.id === state.selected_user;
    });

    var conversation = user && state.conversations
        ? state.conversations[user.id]
        : null;

    var callId = state.call_id || "first_call";

    var userCalls = user
        ? state.call_dialogues[user.id]
        : null;

    var scenario = userCalls
        ? userCalls[callId]
        : null;

    if (!user || !user.romance ||
        !conversation || !scenario) {

        kag.ftag.startTag("jump",{
            storage:"chat.ks"
        });

        return;

    }

    if (typeof state.voice_enabled !== "boolean") {
        state.voice_enabled = true;
    }

    if (!Array.isArray(conversation.pending)) {
        conversation.pending = [];
    }

    // 通話進行データ
    // キャラクター・通話シナリオごとに保存

    if (!state.call_progress) {
        state.call_progress = {};
    }

    var progressKey = user.id + "_" + callId;

    if (!state.call_progress[progressKey]) {

        state.call_progress[progressKey] = {
            resumeNode:null,
            interruptions:0,
            totalStorySeconds:0,
            totalRealSeconds:0,
            advancedMinutes:0,
            answeredNodes:{}
        };

    }

    var progress = state.call_progress[progressKey];

    // 保存データの補完

    function safeNumber(value) {

        return typeof value === "number" &&
            isFinite(value) &&
            value >= 0
                ? Math.floor(value)
                : 0;

    }

    progress.interruptions =
        safeNumber(progress.interruptions);

    progress.totalStorySeconds =
        safeNumber(progress.totalStorySeconds);

    progress.totalRealSeconds =
        safeNumber(progress.totalRealSeconds);

    progress.advancedMinutes =
        safeNumber(progress.advancedMinutes);

    if (!progress.answeredNodes) {
        progress.answeredNodes = {};
    }

    if (
        progress.resumeNode &&
        !scenario.nodes[progress.resumeNode]
    ) {

        progress.resumeNode = null;

    }

    var page = $(".wow-call-page");

    var active = true;

    var phase = state.call_mode === "outgoing"
        ? "outgoing"
        : "incoming";

    // 今回の接続時間

    var seconds = 0;

    var storySeconds = 0;

    var startedAt = 0;
    var callStartedTime = null;
    var callAttemptTime = gameTime.now();

    var clock = null;
    var connectTimer = null;
    var audio = null;

    var currentNode = null;
    var currentNodeId = null;

    var completed = false;
    var choiceLocked = false;
    var resuming = false;

    function isActive() {

        return active &&
            page.closest("body").length > 0;

    }

    // プレイヤー名

    function resolveText(text) {

        if (text === null ||
            typeof text === "undefined") {

            return "";

        }

        var name =
            typeof state.player_name === "string" &&
            state.player_name.trim() !== ""
                ? state.player_name
                : "ゲスト";

        return String(text).replace(
            /\{player\}/g,
            function() {
                return name;
            }
        );

    }

    // アイコン

    page.find(".wow-call-name").text(user.name);

    page.find(".wow-call-speaker").text(user.name);

    page.find(".wow-call-avatar").css(
        "background",user.color
    );

    if (user.icon) {

        page.find(".wow-call-avatar").append(

            $("<img>").attr("src",user.icon).css({
                width:"100%",
                height:"100%",
                objectFit:"cover"
            })

        );

    } else {

        page.find(".wow-call-avatar").append(`

            <svg width="65%" height="65%" viewBox="0 0 24 24" fill="none" stroke="#BBBBBB" stroke-width="1.5" stroke-linecap="round">

                <circle cx="12" cy="8" r="4"/>

                <path d="M4 21V19C4 12 20 12 20 19V21"/>

            </svg>

        `);

    }

    // 音声再生

    function stopAudio() {

        if (audio) {

            audio.pause();
            audio.currentTime = 0;
            audio = null;

        }

    }

    function playAudio(file,loop,force) {

        stopAudio();

        if (!file) return;

        if (!force && !state.voice_enabled) {
            return;
        }

        try {

            audio = new Audio(
                "./data/sound/" + file
            );

            audio.loop = !!loop;

            var result = audio.play();

            if (result && result.catch) {

                result.catch(function() {

                    // 再生できなくても続行

                });

            }

        } catch (error) {

            // 音声素材がなくても続行

        }

    }

    function updateAudioButton() {

        page.find(".wow-call-audio").text(
            state.voice_enabled
                ? "音声 ON"
                : "音声 OFF"
        );

    }

    updateAudioButton();

    page.find(".wow-call-audio").on("click",function(e) {

        e.stopPropagation();

        if (!isActive()) return;

        state.voice_enabled =
            !state.voice_enabled;

        updateAudioButton();

        if (!state.voice_enabled) {

            stopAudio();

        } else if (currentNode && !resuming) {

            playAudio(
                currentNode.voice,
                false,
                false
            );

        }

    });

    // 通話時間の表示形式

    function formatTime(value) {

        value = Math.max(
            0,
            Math.floor(value)
        );

        var hours = Math.floor(value / 3600);

        var minutes = Math.floor(
            (value % 3600) / 60
        );

        var secs = value % 60;

        if (hours > 0) {

            return String(hours).padStart(2,"0") +
                ":" +
                String(minutes).padStart(2,"0") +
                ":" +
                String(secs).padStart(2,"0");

        }

        return String(minutes).padStart(2,"0") +
            ":" +
            String(secs).padStart(2,"0");

    }

    // シナリオ上の通話時間

    function getStoryDuration(success) {

        if (phase !== "connected") {
            return 0;
        }

        if (
            success &&
            typeof scenario.duration === "number" &&
            isFinite(scenario.duration) &&
            scenario.duration > 0
        ) {

            // 中断前に経過した時間を差し引く

            return Math.max(

                seconds,

                Math.floor(scenario.duration) -
                    progress.totalStorySeconds

            );

        }

        return seconds;

    }

    // 通話終了時のオートセーブ

    function saveCompletedCall() {

        if (
            !kag.wowSave ||
            typeof kag.wowSave.autosave !== "function"
        ) {

            console.warn(
                "VVOVV! Call Autosave: 保存システムがありません"
            );

            return;

        }

        try {

            var result = kag.wowSave.autosave(
                "call_completed"
            );

            if (result.success) {

                console.log(
                    "VVOVV! Call Autosave: 保存完了"
                );

            } else if (result.skipped) {

                console.log(
                    "VVOVV! Call Autosave: 保存を省略",
                    result.reason
                );

            } else {

                console.warn(
                    "VVOVV! Call Autosave: 保存失敗",
                    kag.wowSave.getLastError()
                );

            }

        } catch(error) {

            console.warn(
                "VVOVV! Call Autosave:",error
            );

        }

    }

    // 実時間タイマー

    function updateClock() {

        if (!isActive()) {

            clearInterval(clock);

            stopAudio();

            return;

        }

        seconds = Math.max(
            0,
            Math.floor(
                (Date.now() - startedAt) / 1000
            )
        );

        page.find(".wow-call-status").text(
            formatTime(seconds)
        );

    }

    // 通話中断時の反応

    function getInterruptionReaction(count) {

        if (user.id === "norte") {

            if (count === 1) {

                return {
                    message:"あれ、切れましたけど",
                    affection:0
                };

            }

            if (count === 2) {

                return {
                    message:"また切れましたけど",
                    affection:0
                };

            }

            if (count === 3) {

                return {
                    message:"何してるんですか？",
                    affection:-2
                };

            }

            return {
                message:"何回切るんですか。",
                affection:-3
            };

        }

        // 他キャラクター用の共通処理

        return {
            message:"通話が切れましたね",
            affection:0
        };

    }

    // 中断時のDM

    function queueInterruptionMessage() {

        var reaction = getInterruptionReaction(
            progress.interruptions
        );

        conversation.pending.push(
            reaction.message
        );

        user.affection =
            (user.affection || 0) +
            reaction.affection;

    }

    // 通話シナリオ

    function showNode(nodeId) {

        if (!isActive()) return;

        var node = scenario.nodes[nodeId];

        if (!node) {

            console.warn(
                "VVOVV! Call: 会話ノードがありません",
                nodeId
            );

            finishCall(false);

            return;

        }

        currentNodeId = nodeId;
        currentNode = node;

        // 現在の会話位置を記録

        progress.resumeNode = nodeId;

        resuming = false;
        choiceLocked = false;

        page.find(".wow-call-text").text(
            resolveText(currentNode.text)
        ).scrollTop(0);

        page.find(".wow-call-choices")
            .empty()
            .scrollTop(0);

        playAudio(
            currentNode.voice,
            false,
            false
        );

        if (currentNode.end) {

            var endButton = $("<button>")
                .addClass("wow-call-choice")
                .text("またね");

            endButton.on("click",function(e) {

                e.stopPropagation();

                finishCall(true);

            });

            page.find(".wow-call-choices").append(
                endButton
            );

            return;

        }

        var choices = currentNode.choices || [];

        choices.forEach(function(choice) {

            var sourceNodeId = nodeId;

            var button = $("<button>")
                .addClass("wow-call-choice")
                .text(resolveText(choice.text));

            button.on("click",function(e) {

                e.stopPropagation();

                if (!isActive() ||
                    choiceLocked ||
                    resuming ||
                    currentNodeId !== sourceNodeId) {

                    return;

                }

                if (!scenario.nodes[choice.next]) {

                    console.warn(
                        "VVOVV! Call: 次の会話がありません",
                        choice.next
                    );

                    return;

                }

                choiceLocked = true;

                // 同じ会話ノードでの
                // 好感度の重複加算を防止

                if (!progress.answeredNodes[sourceNodeId]) {

                    user.affection =
                        (user.affection || 0) +
                        (choice.affection || 0);

                    progress.answeredNodes[sourceNodeId] = true;

                }

                progress.resumeNode = choice.next;

                showNode(choice.next);

            });

            page.find(".wow-call-choices").append(button);

        });

    }

    // 再接続時の会話

    function showResumeIntro() {

        var resumeNodeId =
            progress.resumeNode || scenario.start;

        if (!scenario.nodes[resumeNodeId]) {

            resumeNodeId = scenario.start;

        }

        resuming = true;

        currentNodeId = resumeNodeId;
        currentNode = null;

        choiceLocked = false;

        var text = "聞こえますか？";

        if (user.id === "norte") {

            if (progress.interruptions === 1) {

                text =
                    "あ、今度は聞こえます？\n何の話してましたっけ。";

            } else if (progress.interruptions === 2) {

                text =
                    "今度は大丈夫なんですか？";

            } else {

                text =
                    "今度は切らないでくださいよ。";

            }

        }

        page.find(".wow-call-text")
            .text(text)
            .scrollTop(0);

        page.find(".wow-call-choices")
            .empty()
            .scrollTop(0);

        var button = $("<button>")
            .addClass("wow-call-choice")
            .text("うん、聞こえてるよ");

        button.on("click",function(e) {

            e.stopPropagation();

            if (!isActive() ||
                choiceLocked ||
                !resuming) {

                return;

            }

            choiceLocked = true;

            // 再接続の挨拶では好感度を変動させない

            showNode(resumeNodeId);

        });

        page.find(".wow-call-choices").append(button);

    }

    // 通話開始

    function startCall() {

        if (!isActive() ||
            phase === "connected") {

            return;

        }

        clearTimeout(connectTimer);

        stopAudio();

        phase = "connected";

        seconds = 0;
        storySeconds = 0;

        startedAt = Date.now();

        callStartedTime = gameTime.now();

        page.find(".wow-call-status").text("00:00");

        page.find(".wow-call-answer-area").hide();

        page.find(".wow-call-hangup-label").text(
            "通話終了"
        );

        page.find(".wow-call-wave").css(
            "display","flex"
        );

        page.find(".wow-call-audio").show();

        page.find(".wow-call-dialogue").show();

        clock = setInterval(updateClock,1000);

        // 中断済みなら再接続専用会話へ

        if (
            progress.interruptions > 0 &&
            progress.resumeNode &&
            scenario.nodes[progress.resumeNode]
        ) {

            showResumeIntro();

        } else {

            showNode(scenario.start);

        }

    }

    // 通話終了

    function finishCall(success) {

        if (!active) return;

        active = false;

        completed =
            success === true &&
            phase === "connected";

        clearInterval(clock);
        clearTimeout(connectTimer);

        stopAudio();

        // 実際の通話時間を確定

        if (phase === "connected") {

            seconds = Math.max(
                0,
                Math.floor(
                    (Date.now() - startedAt) / 1000
                )
            );

        }

        // 今回のシナリオ上の通話時間

        storySeconds = getStoryDuration(
            completed
        );

        // 通話履歴の文章

        var historyText = "";

        if (phase === "connected") {

            historyText =
                "音声通話 " +
                formatTime(storySeconds);

        } else if (phase === "incoming") {

            historyText = "不在着信";

        } else {

            historyText =
                "発信をキャンセルしました";

        }

        // 累計通話時間

        var elapsedMinutes = 0;

        if (phase === "connected") {

            progress.totalStorySeconds +=
                storySeconds;

            progress.totalRealSeconds +=
                seconds;

            // 累計時間から既に進めた分を引く
            // 中断ごとの分単位の切り上げ重複を防ぐ

            var targetMinutes = Math.ceil(
                progress.totalStorySeconds / 60
            );

            elapsedMinutes = Math.max(

                0,

                targetMinutes -
                    progress.advancedMinutes

            );

        }

        // ゲーム内時間の経過

        if (elapsedMinutes > 0) {

            gameTime.advance(
                elapsedMinutes
            );

            progress.advancedMinutes +=
                elapsedMinutes;

        }

        var callEndedTime = gameTime.now();

        // 日時付き通話履歴

        conversation.history.push({

            sender:"system",
            type:"call",
            text:historyText,
            time:callEndedTime,
            startedTime:callStartedTime,
            attemptTime:callAttemptTime,
            endedTime:callEndedTime,
            duration:storySeconds,
            realDuration:seconds,
            completed:completed,
            interrupted:
                phase === "connected" &&
                !completed

        });

        // ストーリー進行

        if (completed) {

            conversation.event = "call_completed";

            user.call_completed = true;

            user.progress =
                (user.progress || 0) + 1;

            // 正常終了したので再開データを消去

            delete state.call_progress[progressKey];

        } else if (phase === "connected") {

            conversation.event = "call_interrupted";

            progress.interruptions += 1;

            if (
                currentNodeId &&
                scenario.nodes[currentNodeId]
            ) {

                progress.resumeNode = currentNodeId;

            }

            // 中断後のDMを受信待ちに追加

            queueInterruptionMessage();

        } else {

            // 接続前のキャンセルは
            // 中断回数に含めない

            conversation.event =
                progress.interruptions > 0
                    ? "call_interrupted"
                    : "call_missed";

        }

        // 正常終了時のみオートセーブ

        if (completed) {

            saveCompletedCall();

        }

        // 通話終了画面

        page.find(".wow-call-status").text(
            "通話終了"
        );

        page.find(".wow-call-wave").hide();

        page.find(".wow-call-dialogue").hide();

        page.find(".wow-call-choices").empty();

        page.find(".wow-call-controls").hide();

        page.find(".wow-call-audio").hide();

        playAudio(
            scenario.endSound,
            false,
            true
        );

        setTimeout(function() {

            stopAudio();

            if (!page.closest("body").length) {
                return;
            }

            kag.ftag.startTag("jump",{
                storage:"talk.ks"
            });

        },900);

    }

    // ボタン操作

    page.find(".wow-call-answer").on("click",function(e) {

        e.stopPropagation();

        startCall();

    });

    page.find(".wow-call-hangup").on("click",function(e) {

        e.stopPropagation();

        finishCall(

            phase === "connected" &&
            !resuming &&
            currentNode &&
            currentNode.end === true

        );

    });

    // 着信・発信の切り替え

    if (phase === "incoming") {

        page.find(".wow-call-status").text("着信中…");

        page.find(".wow-call-answer-area").css(
            "display","flex"
        );

        page.find(".wow-call-hangup-label").text("拒否");

        playAudio(
            scenario.ringtone,
            true,
            true
        );

    } else {

        page.find(".wow-call-status").text("発信中…");

        page.find(".wow-call-hangup-label").text(
            "キャンセル"
        );

        playAudio(
            scenario.ringtone,
            true,
            true
        );

        connectTimer = setTimeout(function() {

            if (isActive()) {

                startCall();

            }

        },1800);

    }

})();

[endscript]

[s]
