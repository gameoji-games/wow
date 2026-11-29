; WoW! 通話システム・時間管理・オートセーブ対応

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
    height:1280px;
    background:linear-gradient(180deg,#253751,#141C29 65%);
    color:#EEEEEE;
    font-family:sans-serif;
    pointer-events:auto;
}

.wow-call-avatar {
    width:200px;
    height:200px;
    margin:0 auto;
    border-radius:50%;
    overflow:hidden;
    display:flex;
    align-items:center;
    justify-content:center;
    border:5px solid rgba(255,255,255,0.12);
    box-sizing:border-box;
}

.wow-call-wave {
    height:70px;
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
    display:none;
    width:180px;
    height:58px;
    margin:15px auto;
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
    top:600px;
    left:30px;
    width:660px;
    padding:25px;
    box-sizing:border-box;
    border-radius:24px;
    background:#202D40;
}

.wow-call-text {
    margin-top:15px;
    font-size:28px;
    line-height:1.65;
    white-space:pre-wrap;
    overflow-wrap:anywhere;
}

.wow-call-choices {
    position:absolute;
    top:825px;
    left:30px;
    width:660px;
}

.wow-call-choice {
    display:block;
    width:100%;
    min-height:70px;
    margin-bottom:12px;
    padding:12px 20px;
    box-sizing:border-box;
    border:2px solid #526681;
    border-radius:16px;
    background:#202D40;
    color:#EEEEEE;
    font-family:sans-serif;
    font-size:25px;
    cursor:pointer;
}

.wow-call-choice:active {
    background:#344D75;
}

.wow-call-controls {
    position:absolute;
    left:0;
    bottom:45px;
    width:720px;
    display:flex;
    align-items:center;
    justify-content:center;
    gap:100px;
}

.wow-call-control {
    display:flex;
    flex-direction:column;
    align-items:center;
    gap:15px;
    font-size:24px;
    color:#EEEEEE;
}

.wow-call-button {
    width:105px;
    height:105px;
    padding:0;
    border:none;
    border-radius:50%;
    display:flex;
    align-items:center;
    justify-content:center;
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

<div class="wow-call-page">

    <div style="position:absolute;top:55px;left:0;width:720px;text-align:center;font-size:26px;color:#8D9BAE;">

        WoW! 音声通話

    </div>

    <div style="position:absolute;top:155px;left:0;width:720px;text-align:center;">

        <div class="wow-call-avatar"></div>

        <div class="wow-call-name" style="margin-top:30px;font-size:45px;font-weight:bold;"></div>

        <div class="wow-call-status" style="margin-top:18px;font-size:27px;color:#8D9BAE;">

            接続中…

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

    </div>

    <div class="wow-call-dialogue">

        <div class="wow-call-speaker" style="color:#78A9FF;font-size:24px;font-weight:bold;"></div>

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

                    <path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6A19.79 19.79 0 0 1 2.12 4.18 2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72c.13.96.36 1.9.69 2.81a2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45c.91.33 1.85.56 2.81.69A2 2 0 0 1 22 16.92z"/>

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

    var conversation = user
        ? state.conversations[user.id]
        : null;

    var userCalls = user
        ? state.call_dialogues[user.id]
        : null;

    var scenario = userCalls
        ? userCalls[state.call_id || "first_call"]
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

    var page = $(".wow-call-page");

    var active = true;

    var phase = state.call_mode === "outgoing"
        ? "outgoing"
        : "incoming";

    // 実際の通話時間

    var seconds = 0;

    // シナリオ上の通話時間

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

    // アイコン

    $(".wow-call-name").text(user.name);

    $(".wow-call-speaker").text(user.name);

    $(".wow-call-avatar").css(
        "background",user.color
    );

    if (user.icon) {

        $(".wow-call-avatar").append(

            $("<img>").attr("src",user.icon).css({
                width:"100%",
                height:"100%",
                objectFit:"cover"
            })

        );

    } else {

        $(".wow-call-avatar").append(`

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

                    // 再生できなくてもゲームは続行

                });

            }

        } catch (error) {

            // 音声素材がなくても続行

        }

    }

    function updateAudioButton() {

        $(".wow-call-audio").text(
            state.voice_enabled
                ? "音声 ON"
                : "音声 OFF"
        );

    }

    updateAudioButton();

    $(".wow-call-audio").on("click",function(e) {

        e.stopPropagation();

        state.voice_enabled =
            !state.voice_enabled;

        updateAudioButton();

        if (!state.voice_enabled) {

            stopAudio();

        } else if (currentNode) {

            playAudio(currentNode.voice,false,false);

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

    // シナリオ上の通話時間を取得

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

            return Math.floor(
                scenario.duration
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
                "WoW! Call Autosave: 保存システムがありません"
            );

            return;

        }

        try {

            var result = kag.wowSave.autosave(
                "call_completed"
            );

            if (result.success) {

                console.log(
                    "WoW! Call Autosave: 保存完了"
                );

            } else if (result.skipped) {

                console.log(
                    "WoW! Call Autosave: 保存を省略",
                    result.reason
                );

            } else {

                console.warn(
                    "WoW! Call Autosave: 保存失敗",
                    kag.wowSave.getLastError()
                );

            }

        } catch(error) {

            console.warn(
                "WoW! Call Autosave:",error
            );

        }

    }

    // 実時間タイマー

    function updateClock() {

        if (!active ||
            !page.closest("body").length) {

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

        $(".wow-call-status").text(
            formatTime(seconds)
        );

    }

    // 通話シナリオ

    function showNode(nodeId) {

        if (!active) return;

        currentNodeId = nodeId;

        currentNode = scenario.nodes[nodeId];

        if (!currentNode) {

            finishCall(false);

            return;

        }

        choiceLocked = false;

        $(".wow-call-text").text(
            currentNode.text
        );

        $(".wow-call-choices").empty();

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

            $(".wow-call-choices").append(
                endButton
            );

            return;

        }

        currentNode.choices.forEach(function(choice) {

            var button = $("<button>")
                .addClass("wow-call-choice")
                .text(choice.text);

            button.on("click",function(e) {

                e.stopPropagation();

                if (!active || choiceLocked) {

                    return;

                }

                choiceLocked = true;

                user.affection =
                    (user.affection || 0) +
                    (choice.affection || 0);

                showNode(choice.next);

            });

            $(".wow-call-choices").append(button);

        });

    }

    // 通話開始

    function startCall() {

        if (!active || phase === "connected") {

            return;

        }

        clearTimeout(connectTimer);

        stopAudio();

        phase = "connected";

        seconds = 0;

        storySeconds = 0;

        startedAt = Date.now();

        callStartedTime = gameTime.now();

        $(".wow-call-status").text("00:00");

        $(".wow-call-answer-area").hide();

        $(".wow-call-hangup-label").text(
            "通話終了"
        );

        $(".wow-call-wave").css(
            "display","flex"
        );

        $(".wow-call-audio").show();

        $(".wow-call-dialogue").show();

        clock = setInterval(updateClock,1000);

        showNode(scenario.start);

    }

    // 通話終了

    function finishCall(success) {

        if (!active) return;

        active = false;

        completed = success;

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

        // シナリオ上の通話時間を確定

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

        // ゲーム内時間の経過

        var elapsedMinutes = 0;

        if (phase === "connected") {

            elapsedMinutes = Math.ceil(
                storySeconds / 60
            );

        }

        if (elapsedMinutes > 0) {

            gameTime.advance(
                elapsedMinutes
            );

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

            completed:completed

        });

        // ストーリー進行

        if (completed) {

            conversation.event = "call_completed";

            user.call_completed = true;

            user.progress =
                (user.progress || 0) + 1;

        } else if (phase === "connected") {

            conversation.event = "call_interrupted";

        } else {

            conversation.event = "call_missed";

        }

        // 正常終了時のみオートセーブ
        // 履歴・時刻・進行状況の確定後に保存

        if (completed) {

            saveCompletedCall();

        }

        // 通話終了画面

        $(".wow-call-status").text(
            "通話終了"
        );

        $(".wow-call-wave").hide();

        $(".wow-call-dialogue").hide();

        $(".wow-call-choices").empty();

        $(".wow-call-controls").hide();

        $(".wow-call-audio").hide();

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

    $(".wow-call-answer").on("click",function(e) {

        e.stopPropagation();

        startCall();

    });

    $(".wow-call-hangup").on("click",function(e) {

        e.stopPropagation();

        finishCall(
            phase === "connected" &&
            currentNode &&
            currentNode.end === true
        );

    });

    // 着信・発信の切り替え

    if (phase === "incoming") {

        $(".wow-call-status").text("着信中…");

        $(".wow-call-answer-area").css(
            "display","flex"
        );

        $(".wow-call-hangup-label").text("拒否");

        playAudio(
            scenario.ringtone,
            true,
            true
        );

    } else {

        $(".wow-call-status").text("発信中…");

        $(".wow-call-hangup-label").text(
            "キャンセル"
        );

        playAudio(
            scenario.ringtone,
            true,
            true
        );

        connectTimer = setTimeout(function() {

            if (active &&
                page.closest("body").length) {

                startCall();

            }

        },1800);

    }

})();

[endscript]

[s]