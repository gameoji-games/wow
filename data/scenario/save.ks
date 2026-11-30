; VVOVV! セーブ・ロード画面・可変レイアウト対応

[clearfix]
[cm]
[layopt layer="message" visible=false]

[html left="0" top="0"]

<style>

.wow-save-page {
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

.wow-save-header {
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

.wow-save-back {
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

.wow-save-tabs {
    position:absolute;
    top:135px;
    left:30px;
    width:660px;
    display:flex;
    gap:15px;
}

.wow-save-tab {
    flex:1;
    height:72px;
    border:none;
    border-radius:16px;
    background:#202D40;
    color:#8D9BAE;
    font-size:28px;
    font-weight:bold;
    cursor:pointer;
}

.wow-save-tab-active {
    background:#344D75;
    color:#78A9FF;
}

.wow-save-scroll {
    position:absolute;
    top:235px;
    bottom:110px;
    left:0;
    width:720px;
    overflow-y:auto;
    overflow-x:hidden;
    touch-action:pan-y;
    overscroll-behavior:contain;
}

.wow-save-card {
    margin:0 30px 22px;
    padding:25px;
    border-radius:24px;
    background:#202D40;
}

.wow-save-slot-name {
    font-size:24px;
    font-weight:bold;
    color:#78A9FF;
    letter-spacing:2px;
}

.wow-save-player {
    margin-top:15px;
    font-size:32px;
    font-weight:bold;
    overflow-wrap:anywhere;
}

.wow-save-game-time {
    margin-top:10px;
    font-size:25px;
    color:#AAB6C9;
}

.wow-save-date {
    margin-top:8px;
    font-size:20px;
    color:#8D9BAE;
}

.wow-save-empty {
    margin-top:20px;
    font-size:25px;
    color:#8D9BAE;
}

.wow-save-actions {
    display:flex;
    gap:15px;
    margin-top:22px;
}

.wow-save-action {
    flex:1;
    min-height:65px;
    padding:10px;
    border:none;
    border-radius:15px;
    background:#344D75;
    color:#78A9FF;
    font-size:25px;
    font-weight:bold;
    cursor:pointer;
}

.wow-save-action:disabled {
    opacity:0.4;
    cursor:default;
}

.wow-save-delete {
    width:75px;
    border:2px solid #526681;
    border-radius:15px;
    background:transparent;
    color:#8D9BAE;
    display:flex;
    align-items:center;
    justify-content:center;
    cursor:pointer;
}

.wow-save-footer {
    position:absolute;
    bottom:25px;
    left:35px;
    width:650px;
    text-align:center;
    font-size:20px;
    line-height:1.5;
    color:#8D9BAE;
}

.wow-save-notice {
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
    z-index:50;
}

.wow-save-overlay {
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

.wow-save-confirm-panel {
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

.wow-save-confirm-title {
    font-size:34px;
    font-weight:bold;
}

.wow-save-confirm-text {
    margin-top:25px;
    font-size:26px;
    line-height:1.7;
    color:#AAB6C9;
    white-space:pre-wrap;
}

.wow-save-confirm-buttons {
    display:flex;
    align-items:center;
    justify-content:space-between;
    margin-top:35px;
    width:570px;
}

.wow-save-dialog-cancel {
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

.wow-save-dialog-confirm {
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

<div class="wow-save-page" data-wow-responsive="save">

    <div class="wow-save-header">

        <button class="wow-save-back">

            <svg width="38" height="38" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">

                <path d="M15 5L8 12L15 19"/>

            </svg>

        </button>

        ゲームデータ

    </div>

    <div class="wow-save-tabs">

        <button class="wow-save-tab" data-mode="save">セーブ</button>

        <button class="wow-save-tab" data-mode="load">ロード</button>

    </div>

    <div class="wow-save-scroll">

        <div class="wow-save-list"></div>

    </div>

    <div class="wow-save-footer">

        セーブデータはこの端末のブラウザに保存されます。

    </div>

    <div class="wow-save-notice"></div>

    <div class="wow-save-overlay">

        <div class="wow-save-confirm-panel">

            <div class="wow-save-confirm-title"></div>

            <div class="wow-save-confirm-text"></div>

            <div class="wow-save-confirm-buttons">

                <div class="wow-save-dialog-cancel">キャンセル</div>

                <div class="wow-save-dialog-confirm">確定</div>

            </div>

        </div>

    </div>

</div>

[endhtml]

[iscript]

(function() {

    var kag = TYRANO.kag;

    var manager = kag.wowSave;

    var fromTitle =
        kag.wowSaveOrigin !== "mypage";

    var mode = fromTitle ? "load" : "save";

    var active = true;

    var noticeTimer = null;

    var confirmAction = null;

    var page = $(".wow-save-page");

    var overlay = page.find(".wow-save-overlay");

    var cancelButton =
        page.find(".wow-save-dialog-cancel");

    var confirmButton =
        page.find(".wow-save-dialog-confirm");

    // 画面移動

    function jump(storage) {

        if (!active) return;

        active = false;

        clearTimeout(noticeTimer);

        confirmAction = null;

        overlay.hide();

        kag.ftag.startTag("jump",{
            storage:storage
        });

    }

    // 通知表示

    function showNotice(message) {

        clearTimeout(noticeTimer);

        page.find(".wow-save-notice")
            .text(message)
            .show();

        noticeTimer = setTimeout(function() {

            if (
                active &&
                page.closest("body").length > 0
            ) {

                page.find(".wow-save-notice").hide();

            }

        },2500);

    }

    // 確認ダイアログ

    function ask(title,message,button,action) {

        if (!active) return;

        confirmAction = action;

        page.find(".wow-save-confirm-title")
            .text(title);

        page.find(".wow-save-confirm-text")
            .text(message);

        confirmButton.text(button);

        overlay.show();

    }

    function closeConfirm() {

        confirmAction = null;

        overlay.hide();

    }

    // ダイアログのクリック処理

    overlay.on("click",function(e) {

        e.stopPropagation();

    });

    cancelButton.on("click",function(e) {

        e.preventDefault();

        e.stopPropagation();

        closeConfirm();

    });

    confirmButton.on("click",function(e) {

        e.preventDefault();

        e.stopPropagation();

        if (!active || !confirmAction) return;

        var action = confirmAction;

        closeConfirm();

        action();

    });

    // ゲーム内日時

    function formatGameTime(time) {

        if (!time) return "日時不明";

        var weekdays = [
            "水曜日",
            "木曜日",
            "金曜日",
            "土曜日",
            "日曜日",
            "月曜日",
            "火曜日"
        ];

        var weekday =
            weekdays[(time.day - 1) % 7] || "";

        return time.day + "日目 " +
            weekday + " " +
            String(time.hour).padStart(2,"0") +
            ":" +
            String(time.minute).padStart(2,"0");

    }

    // 現実の保存日時

    function formatSavedAt(timestamp) {

        var date = new Date(timestamp);

        if (isNaN(date.getTime())) {

            return "日時不明";

        }

        return date.getFullYear() + "/" +

            String(date.getMonth() + 1)
                .padStart(2,"0") + "/" +

            String(date.getDate())
                .padStart(2,"0") + " " +

            String(date.getHours())
                .padStart(2,"0") + ":" +

            String(date.getMinutes())
                .padStart(2,"0");

    }

    // セーブ実行

    function executeSave(slot) {

        if (!active || fromTitle) return;

        if (manager.save(slot)) {

            renderSlots();

            showNotice("セーブしました");

        } else {

            showNotice("セーブに失敗しました");

        }

    }

    // ロード実行

    function executeLoad(slot) {

        if (!active) return;

        if (manager.load(slot)) {

            jump("home.ks");

        } else {

            showNotice("ロードに失敗しました");

        }

    }

    // 削除実行

    function executeDelete(slot) {

        if (!active) return;

        if (manager.removeSlot(slot)) {

            renderSlots();

            showNotice("データを削除しました");

        } else {

            showNotice("削除に失敗しました");

        }

    }

    // スロット表示

    function renderSlots() {

        var list = page.find(".wow-save-list");

        list.empty();

        var slots = ["auto"];

        for (
            var i = 1;
            i <= manager.manualSlots;
            i++
        ) {

            slots.push(i);

        }

        slots.forEach(function(slot) {

            var data = manager.getSlot(slot);

            var readError = manager.getLastError();

            var isAuto = slot === "auto";

            var label = isAuto
                ? "オートセーブ"
                : "SLOT " +
                    String(slot).padStart(2,"0");

            var card = $("<div>")
                .addClass("wow-save-card");

            card.append(

                $("<div>")
                    .addClass("wow-save-slot-name")
                    .text(label)

            );

            if (data) {

                card.append(

                    $("<div>")
                        .addClass("wow-save-player")
                        .text(data.playerName)

                );

                card.append(

                    $("<div>")
                        .addClass("wow-save-game-time")
                        .text(
                            formatGameTime(
                                data.gameTime
                            )
                        )

                );

                card.append(

                    $("<div>")
                        .addClass("wow-save-date")
                        .text(
                            "保存日時：" +
                            formatSavedAt(data.savedAt)
                        )

                );

            } else {

                card.append(

                    $("<div>")
                        .addClass("wow-save-empty")
                        .text(
                            readError
                                ? "データを読み込めません"
                                : "データがありません"
                        )

                );

            }

            var actions = $("<div>")
                .addClass("wow-save-actions");

            // セーブモード

            if (mode === "save" && !isAuto) {

                var saveButton = $("<button>")
                    .addClass("wow-save-action")
                    .text(
                        data || readError
                            ? "上書き保存"
                            : "保存する"
                    );

                saveButton.on("click",function(e) {

                    e.stopPropagation();

                    if (data || readError) {

                        ask(

                            "上書き保存",

                            label +
                            "のデータを上書きしますか？",

                            "保存する",

                            function() {

                                executeSave(slot);

                            }

                        );

                    } else {

                        executeSave(slot);

                    }

                });

                actions.append(saveButton);

            }

            // ロードモード

            if (mode === "load") {

                var loadButton = $("<button>")
                    .addClass("wow-save-action")
                    .text("ロードする")
                    .prop("disabled",!data);

                loadButton.on("click",function(e) {

                    e.stopPropagation();

                    if (!data) return;

                    ask(

                        "ロード",

                        fromTitle
                            ? label +
                              "からゲームを再開しますか？"
                            : "保存されていない現在の進行状況は失われます。ロードしますか？",

                        "ロードする",

                        function() {

                            executeLoad(slot);

                        }

                    );

                });

                actions.append(loadButton);

            }

            // オートセーブ枠

            if (mode === "save" && isAuto) {

                actions.append(

                    $("<div>").css({

                        color:"#8D9BAE",

                        fontSize:"21px"

                    }).text("自動保存専用スロット")

                );

            }

            // 削除ボタン

            if (data || readError) {

                var deleteButton = $(`

                    <button class="wow-save-delete">

                        <svg width="30" height="30" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">

                            <path d="M3 6h18"/>

                            <path d="M8 6V3h8v3"/>

                            <path d="M5 6l1 15h12l1-15"/>

                            <path d="M10 10v7M14 10v7"/>

                        </svg>

                    </button>

                `);

                deleteButton.on("click",function(e) {

                    e.stopPropagation();

                    ask(

                        "データ削除",

                        label +
                        "のデータを削除しますか？\n削除したデータは復元できません。",

                        "削除する",

                        function() {

                            executeDelete(slot);

                        }

                    );

                });

                actions.append(deleteButton);

            }

            card.append(actions);

            list.append(card);

        });

    }

    // モード切り替え

    function showMode(nextMode) {

        if (fromTitle && nextMode === "save") {

            return;

        }

        mode = nextMode;

        page.find(".wow-save-tab")
            .removeClass("wow-save-tab-active");

        page.find(".wow-save-tab").filter(function() {

            return $(this).attr("data-mode") === mode;

        }).addClass("wow-save-tab-active");

        renderSlots();

    }

    page.find(".wow-save-tab").on("click",function(e) {

        e.stopPropagation();

        showMode($(this).attr("data-mode"));

    });

    // 戻る

    page.find(".wow-save-back").on("click",function(e) {

        e.stopPropagation();

        jump(

            fromTitle
                ? "title.ks"
                : "mypage.ks"

        );

    });

    // システム確認

    if (!manager) {

        showNotice(
            "セーブ管理システムを読み込めません"
        );

        page.find(".wow-save-tabs").hide();

        return;

    }

    // タイトルからはロード専用

    if (fromTitle) {

        page.find(".wow-save-tab").filter(function() {

            return $(this).attr("data-mode") === "save";

        }).hide();

    }

    // 初期表示

    showMode(mode);

})();

[endscript]

[s]