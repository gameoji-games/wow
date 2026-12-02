
; VVOVV! 現実世界イベントシステム・可変レイアウト・オートセーブ対応
; キャラクター表示名・プレイヤー名変換対応
; 仮人物シルエット廃止・背景のみの表示対応
; 画像差分更新・DOM参照キャッシュによる描画軽量化

[clearfix]
[cm]
[layopt layer="message" visible=false]

[call storage="characters.ks"]
[call storage="time.ks"]
[call storage="realworld_dialogues.ks"]

[html left="0" top="0"]

<style>

.wow-real-page {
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

.wow-real-background {
    position:absolute;
    inset:0;
    background:linear-gradient(180deg,#536681,#141C29);
    background-position:center;
    background-size:cover;
    background-repeat:no-repeat;
}

.wow-real-character {
    position:absolute;
    left:0;
    top:270px;
    width:720px;
    height:calc(900px + var(--wow-extra-height,0px));
    background-position:center bottom;
    background-repeat:no-repeat;
    background-size:contain;
    pointer-events:none;
}

.wow-real-location {
    position:absolute;
    top:35px;
    left:30px;
    padding:18px 28px;
    border-radius:16px;
    background:rgba(20,28,41,0.85);
    font-size:26px;
}

.wow-real-location-name {
    font-size:26px;
    font-weight:bold;
}

.wow-real-datetime {
    margin-top:8px;
    font-size:20px;
    color:#B5C2D5;
}

.wow-real-panel {
    position:absolute;
    left:25px;
    bottom:25px;
    width:670px;
    min-height:300px;
    max-height:calc(100% - 200px);
    padding:30px;
    box-sizing:border-box;
    border:2px solid #526681;
    border-radius:24px;
    background:rgba(20,28,41,0.95);
    overflow-y:auto;
    overflow-x:hidden;
    touch-action:pan-y;
    overscroll-behavior:contain;
}

.wow-real-speaker {
    margin-bottom:20px;
    color:#78A9FF;
    font-size:30px;
    font-weight:bold;
}

.wow-real-text {
    min-height:100px;
    font-size:30px;
    line-height:1.7;
    white-space:pre-wrap;
    overflow-wrap:anywhere;
}

.wow-real-choices {
    margin-top:20px;
}

.wow-real-choice {
    display:block;
    width:100%;
    min-height:75px;
    margin-top:12px;
    padding:15px 20px;
    box-sizing:border-box;
    border:2px solid #526681;
    border-radius:16px;
    background:#202D40;
    color:#EEEEEE;
    font-size:26px;
    cursor:pointer;
}

.wow-real-choice:active {
    background:#344D75;
    border-color:#78A9FF;
}

.wow-real-next {
    display:block;
    width:100%;
    min-height:70px;
    margin-top:20px;
    border:none;
    border-radius:16px;
    background:#344D75;
    color:#EEEEEE;
    font-size:26px;
    cursor:pointer;
}

.wow-real-transition {
    display:none;
    position:absolute;
    left:0;
    top:0;
    width:720px;
    height:100%;
    background:#101010;
    color:#EEEEEE;
    font-size:36px;
    letter-spacing:3px;
    align-items:center;
    justify-content:center;
    z-index:200;
    pointer-events:auto;
}

</style>

<div class="wow-real-page" data-wow-responsive="realworld">

    <div class="wow-real-background"></div>

    <div class="wow-real-character"></div>

    <div class="wow-real-location">

        <div class="wow-real-location-name"></div>

        <div class="wow-real-datetime"></div>

    </div>

    <div class="wow-real-panel">

        <div class="wow-real-speaker"></div>

        <div class="wow-real-text"></div>

        <div class="wow-real-choices"></div>

        <button class="wow-real-next">

            次へ ▾

        </button>

    </div>

    <div class="wow-real-transition"></div>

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

    var conversation =
        user ? state.conversations[user.id] : null;

    var userScenes =
        user ? state.realworld_dialogues[user.id] : null;

    var sceneId =
        state.realworld_id || "first_meeting";

    var scenario =
        userScenes ? userScenes[sceneId] : null;

    if (!user || !user.romance ||
        !conversation || !scenario) {

        kag.ftag.startTag("jump",{
            storage:"chat.ks"
        });

        return;

    }

    if (!state.realworld_progress) {
        state.realworld_progress = {};
    }

    var progressKey =
        user.id + "_" + sceneId;

    if (!state.realworld_progress[progressKey]) {

        state.realworld_progress[progressKey] = {
            node:scenario.start,
            completed:false,
            started:false,
            startedTime:null,
            endedTime:null,
            returnedTime:null,
            location:"",
            background:null,
            character:null
        };

    }

    var progress =
        state.realworld_progress[progressKey];

    // 現在の画面だけを操作する

    var page = $(".wow-real-page").last();

    // DOM参照を保持する

    var ui = {

        background:
            page.find(".wow-real-background"),

        character:
            page.find(".wow-real-character"),

        location:
            page.find(".wow-real-location-name"),

        datetime:
            page.find(".wow-real-datetime"),

        panel:
            page.find(".wow-real-panel"),

        speaker:
            page.find(".wow-real-speaker"),

        text:
            page.find(".wow-real-text"),

        choices:
            page.find(".wow-real-choices"),

        next:
            page.find(".wow-real-next"),

        transition:
            page.find(".wow-real-transition")

    };

    // 現在表示している内容を保持する
    // セーブデータには保存しない

    var rendered = {

        background:undefined,

        character:undefined,

        location:undefined,

        datetime:undefined

    };

    var active = true;
    var locked = false;
    var currentNode = null;
    var audio = null;

    function isActive() {

        return active &&
            page.closest("body").length > 0;

    }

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

    // テキスト内のプレイヤー名を変換

    function resolveText(text) {

        if (
            text === null ||
            typeof text === "undefined"
        ) {

            return "";

        }

        return String(text).replace(
            /\{player\}|\{pronoun\}/g,
            function(token) {
                if (token === "{pronoun}") {
                    var value = state.player_pronoun;
                    return typeof value === "string" && value.trim() && value.trim().length <= 10
                        ? value.trim()
                        : "私";
                }

                return getPlayerName();

            }
        );

    }

    // 内部識別子から話者の表示名を取得

    function resolveSpeaker(speaker) {

        if (!speaker) {

            return "";

        }

        if (speaker === "player") {

            return getPlayerName();

        }

        var character = state.characters.find(
            function(c) {

                return c.id === speaker;

            }
        );

        if (character && character.name) {

            return character.name;

        }

        return resolveText(speaker);

    }

    // 日時の適用

    function applyTime(time) {

        if (!time) {
            return true;
        }

        var result = gameTime.moveTo(
            conversation.meetingDay || time.day,
            time.hour,
            time.minute
        );

        if (result === false) {

            console.warn(
                "VVOVV! 現実世界の指定日時に移動できません",
                time
            );

            return false;

        }

        return true;

    }

    // イベント開始時刻

    function initializeSceneTime() {

        if (progress.started) {
            return;
        }

        applyTime(scenario.startTime);

        progress.started = true;

        progress.startedTime = gameTime.now();

    }

    // 日時表示
    // 変化した場合のみ更新

    function renderDateTime() {

        var datetime =
            gameTime.formatDateTime(
                gameTime.now()
            );

        if (rendered.datetime !== datetime) {

            ui.datetime.text(datetime);

            rendered.datetime = datetime;

        }

    }

    // 音声処理

    function stopAudio() {

        if (audio) {

            audio.pause();
            audio.currentTime = 0;
            audio = null;

        }

    }

    function playVoice(file) {

        stopAudio();

        if (!file ||
            state.voice_enabled === false) {

            return;

        }

        try {

            audio = new Audio(
                "./data/sound/" + file
            );

            var result = audio.play();

            if (result && result.catch) {

                result.catch(function(){});

            }

        } catch(error) {}

    }

    // デート完了時のオートセーブ

    function saveCompletedMeeting() {

        if (
            !kag.wowSave ||
            typeof kag.wowSave.autosave !== "function"
        ) {

            console.warn(
                "VVOVV! Meeting Autosave: 保存システムがありません"
            );

            return;

        }

        try {

            var result = kag.wowSave.autosave(
                "meeting_completed"
            );

            if (result.success) {

                console.log(
                    "VVOVV! Meeting Autosave: 保存完了"
                );

            } else if (result.skipped) {

                console.log(
                    "VVOVV! Meeting Autosave: 保存を省略",
                    result.reason
                );

            } else {

                console.warn(
                    "VVOVV! Meeting Autosave: 保存失敗",
                    kag.wowSave.getLastError()
                );

            }

        } catch(error) {

            console.warn(
                "VVOVV! Meeting Autosave:",error
            );

        }

    }

    // 背景・立ち絵・場所・日時
    // 変更された項目だけを更新する

    // Scene-local image cache. Never stored in save data.
    var imageCache = Object.create(null);
    var visualVersion = {background:0, character:0};
    var requested = {background:undefined, character:undefined};

    function loadVisual(url) {
        if (imageCache[url]) return imageCache[url];
        var image = new Image();
        var entry = {image:image, ready:false, promise:null};
        imageCache[url] = entry;
        entry.promise = new Promise(function(resolve) {
            function finish(ok) {
                entry.ready = ok;
                if (!ok) delete imageCache[url];
                resolve(ok);
            }
            image.onload = function() {
                if (typeof image.decode === "function") {
                    image.decode().then(function(){finish(true);},function(){finish(true);});
                } else {
                    finish(true);
                }
            };
            image.onerror = function(){finish(false);};
            image.src = url;
        });
        return entry;
    }

    function updateVisual(kind, filename) {
        if (requested[kind] === filename) return;
        requested[kind] = filename;
        var version = ++visualVersion[kind];
        var target = ui[kind];
        if (!filename) {
            if (kind === "background") {
                target.css("background-image","linear-gradient(180deg,#536681,#141C29)");
            } else {
                target.css("background-image","none").hide();
            }
            rendered[kind] = null;
            return;
        }
        var url = "./data/" + (kind === "background" ? "bgimage/" : "fgimage/") + filename;
        var entry = loadVisual(url);
        function apply(ok) {
            if (!isActive() || visualVersion[kind] !== version) return;
            if (!ok) {
                requested[kind] = undefined;
                console.warn("VVOVV image load failed:",url);
                return;
            }
            target.css("background-image","url('" + url + "')");
            if (kind === "character") target.show();
            rendered[kind] = filename;
        }
        if (entry.ready) apply(true);
        else entry.promise.then(apply);
    }

    function preloadSceneVisuals() {
        var urls = [];
        Object.keys(scenario.nodes).forEach(function(id) {
            var node = scenario.nodes[id];
            [["bgimage",node.background],["fgimage",node.character]].forEach(function(pair) {
                if (!pair[1]) return;
                var url = "./data/" + pair[0] + "/" + pair[1];
                if (urls.indexOf(url) === -1) urls.push(url);
            });
        });
        var index = 0;
        function worker() {
            if (!isActive() || index >= urls.length) return;
            loadVisual(urls[index++]).promise.then(worker);
        }
        worker();
        worker();
    }

    function renderVisuals() {
        var location = progress.location || "";
        if (rendered.location !== location) {
            ui.location.text(location);
            rendered.location = location;
        }
        renderDateTime();
        updateVisual("background",progress.background || null);
        updateVisual("character",progress.character || null);
    }

    // SNSへ戻る処理

    function returnToSNS() {

        if (!isActive()) return;

        // 二重終了処理を防止

        if (progress.completed) {

            active = false;

            stopAudio();

            kag.ftag.startTag("jump",{
                storage:"talk.ks"
            });

            return;

        }

        // 帰宅後の日時まで進める

        applyTime(scenario.returnTime);

        progress.returnedTime = gameTime.now();

        // イベント完了

        progress.completed = true;

        conversation.event =
            "meeting_completed";

        conversation.finished = true;

        user.progress =
            (user.progress || 0) + 1;

        if (
            state.story &&
            state.story.routes &&
            state.story.routes[user.id]
        ) {

            state.story.routes[user.id].stage =
                Math.max(
                    state.story.routes[user.id].stage,
                    6
                );

        }

        active = false;

        stopAudio();

        // デート完了後にオートセーブ

        saveCompletedMeeting();

        // DM画面へ戻る

        kag.ftag.startTag("jump",{
            storage:"talk.ks"
        });

    }

    // イベント終了

    function finishScene() {

        if (!isActive()) return;

        locked = true;

        stopAudio();

        // デート終了時刻

        applyTime(scenario.endTime);

        progress.endedTime = gameTime.now();

        renderDateTime();

        ui.next.prop("disabled",true);

        ui.choices
            .find("button")
            .prop("disabled",true);

        // 帰宅までの時間経過演出

        var returnDateTime = "";

        if (scenario.returnTime) {

            returnDateTime =
                gameTime.formatDateTime(
                    scenario.returnTime
                );

        }

        ui.transition
            .text(returnDateTime)
            .css("display","flex")
            .hide()
            .fadeIn(500);

        setTimeout(function() {

            if (!isActive()) return;

            returnToSNS();

        },1600);

    }

    // シナリオ表示

    function showNode(nodeId) {

        if (!isActive()) return;

        var node = scenario.nodes[nodeId];

        if (!node) {

            ui.text.text(
                "シナリオデータが見つかりません。"
            );

            ui.choices.empty();

            ui.next
                .text("SNSへ戻る")
                .show()
                .off("click")
                .on("click",function(e) {

                    e.stopPropagation();

                    active = false;

                    stopAudio();

                    kag.ftag.startTag("jump",{
                        storage:"talk.ks"
                    });

                });

            ui.panel.scrollTop(0);

            return;

        }

        locked = false;

        currentNode = node;

        progress.node = nodeId;

        // 場面ごとの日時を適用

        if (node.time) {

            applyTime(node.time);

        }

        if (typeof node.location !== "undefined") {

            progress.location = node.location;

        }

        if (typeof node.background !== "undefined") {

            progress.background = node.background;

        }

        if (typeof node.character !== "undefined") {

            progress.character = node.character;

        }

        // 変更された画像のみ更新

        renderVisuals();

        // 内部識別子を表示名へ変換

        var speaker = resolveSpeaker(
            node.speaker
        );

        ui.speaker
            .text(speaker)
            .toggle(speaker !== "");

        // プレイヤー名を変換して表示

        ui.text.text(
            resolveText(node.text)
        );

        ui.choices.empty();

        ui.next.hide();

        // 新しい会話の先頭へ戻す

        ui.panel.scrollTop(0);

        playVoice(node.voice);

        // 選択肢

        if (node.choices && node.choices.length) {

            var fragment =
                document.createDocumentFragment();

            node.choices.forEach(function(choice) {

                var button = $("<button>")
                    .addClass("wow-real-choice")
                    .text(resolveText(choice.text));

                button.on("click",function(e) {

                    e.stopPropagation();

                    if (!isActive() || locked) {

                        return;

                    }

                    locked = true;

                    user.affection =
                        (user.affection || 0) +
                        (choice.affection || 0);

                    showNode(choice.next);

                });

                fragment.appendChild(button[0]);

            });

            // 選択肢をまとめて追加する

            ui.choices.append(fragment);

            return;

        }

        // 次へ・終了ボタン

        ui.next
            .text(
                node.end
                    ? "SNSへ戻る"
                    : "次へ ▾"
            )
            .show()
            .off("click")
            .on("click",function(e) {

                e.stopPropagation();

                if (!isActive() || locked) {

                    return;

                }

                locked = true;

                if (node.end) {

                    finishScene();

                } else {

                    showNode(node.next);

                }

            });

    }

    // 完了済みイベントの再実行を防止

    if (progress.completed) {

        kag.ftag.startTag("jump",{
            storage:"talk.ks"
        });

        return;

    }

    // デート開始日時を適用

    initializeSceneTime();

    // シナリオ開始

    showNode(progress.node);

    preloadSceneVisuals();

})();

[endscript]

[s]
