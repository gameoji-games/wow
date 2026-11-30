
; VVOVV! 共通セーブ管理システム・オートセーブ対応

[iscript]

(function() {

    var kag = TYRANO.kag;

    var PREFIX = "wow_game_v1_";

    var VERSION = 1;

    var MANUAL_SLOTS = 3;

    var lastError = "";

    // オートセーブ管理

    var skipNextHomeAutosave = false;

    // エラー管理

    function setError(error) {

        lastError = String(error);

        console.warn("VVOVV! Save System:",error);

    }

    // データの複製

    function clone(data) {

        return JSON.parse(JSON.stringify(data));

    }

    // ブラウザへの保存

    function writeData(key,data) {

        lastError = "";

        try {

            localStorage.setItem(
                PREFIX + key,
                JSON.stringify(data)
            );

            return true;

        } catch(error) {

            setError(error);

            return false;

        }

    }

    // ブラウザからの読み込み

    function readData(key) {

        lastError = "";

        try {

            var raw = localStorage.getItem(
                PREFIX + key
            );

            if (raw === null) {

                return null;

            }

            return JSON.parse(raw);

        } catch(error) {

            setError(error);

            return null;

        }

    }

    // 保存スロットの確認

    function validSlot(slot) {

        return slot === "auto" ||
            (
                Number.isInteger(slot) &&
                slot >= 1 &&
                slot <= MANUAL_SLOTS
            );

    }

    // エンディング記録の読み込み

    function getEndingHistory() {

        var history = readData("ending_history");

        if (
            history &&
            typeof history === "object" &&
            !Array.isArray(history)
        ) {

            return history;

        }

        return {};

    }

    // エンディング記録の統合

    function mergeHistory(target,source) {

        Object.keys(source || {}).forEach(
            function(userId) {

                if (!target[userId]) {

                    target[userId] = {};

                }

                Object.keys(
                    source[userId] || {}
                ).forEach(function(endingId) {

                    if (source[userId][endingId]) {

                        target[userId][endingId] = true;

                    }

                });

            }
        );

        return target;

    }

    // エンディング記録の保存

    function saveEndingHistory() {

        var state = kag.stat.f;

        var history = getEndingHistory();

        if (lastError) {

            return false;

        }

        mergeHistory(
            history,
            state.ending_history || {}
        );

        state.ending_history = history;

        return writeData(
            "ending_history",
            history
        );

    }

    // ニューゲーム

    function newGame(nickname) {

        var history = getEndingHistory();

        if (lastError) {

            return false;

        }

        mergeHistory(
            history,
            kag.stat.f.ending_history || {}
        );

        var voiceEnabled =
            kag.stat.f.voice_enabled !== false;

        // ゲーム変数の初期化

        Object.keys(kag.stat.f).forEach(
            function(key) {

                delete kag.stat.f[key];

            }
        );

        var state = kag.stat.f;

        state.player_name = nickname;

        state.player_bio = "";

        state.player_followers = 0;

        state.player_posts = [];

        state.current_page = "home";

        state.conversations = {};

        state.game_time = {

            day:1,

            hour:21,

            minute:0

        };

        state.ending_history = history;

        state.voice_enabled = voiceEnabled;

        state.game_started = true;

        state.game_started_at = Date.now();

        // ニューゲームでは自動保存を許可

        skipNextHomeAutosave = false;

        return true;

    }

    // 保存対象データの生成

    function createSnapshot() {

        var snapshot = clone(kag.stat.f);

        // シナリオ定義はロード後に再生成

        delete snapshot.dialogues;

        delete snapshot.call_dialogues;

        delete snapshot.realworld_dialogues;

        delete snapshot.story_events;

        delete snapshot.ending_data;

        // エンディング記録は別管理

        delete snapshot.ending_history;

        return snapshot;

    }

    // セーブ

    function save(slot) {

        lastError = "";

        if (!validSlot(slot)) {

            setError("無効なスロットです");

            return false;

        }

        var state = kag.stat.f;

        if (!state.game_started) {

            setError("ゲームが開始されていません");

            return false;

        }

        try {

            var data = {

                version:VERSION,

                savedAt:Date.now(),

                playerName:state.player_name || "ゲスト",

                gameTime:clone(
                    state.game_time || {
                        day:1,
                        hour:21,
                        minute:0
                    }
                ),

                resumePage:"home.ks",

                state:createSnapshot()

            };

            return writeData(
                "slot_" + slot,
                data
            );

        } catch(error) {

            setError(error);

            return false;

        }

    }

    // セーブデータの取得

    function getSlot(slot) {

        lastError = "";

        if (!validSlot(slot)) {

            return null;

        }

        var data = readData(
            "slot_" + slot
        );

        if (!data) {

            return null;

        }

        if (
            data.version !== VERSION ||
            !data.state ||
            typeof data.state !== "object" ||
            Array.isArray(data.state)
        ) {

            setError("対応していないセーブデータです");

            return null;

        }

        return data;

    }

    // オートセーブの存在確認

    function hasAutosave() {

        lastError = "";

        try {

            return localStorage.getItem(
                PREFIX + "slot_auto"
            ) !== null;

        } catch(error) {

            setError(error);

            return false;

        }

    }

    // ロード

    function load(slot) {

        var data = getSlot(slot);

        if (!data) {

            return false;

        }

        try {

            var restored = clone(data.state);

            var history = getEndingHistory();

            if (lastError) {

                return false;

            }

            mergeHistory(
                history,
                kag.stat.f.ending_history || {}
            );

            Object.keys(kag.stat.f).forEach(
                function(key) {

                    delete kag.stat.f[key];

                }
            );

            Object.keys(restored).forEach(
                function(key) {

                    kag.stat.f[key] = restored[key];

                }
            );

            kag.stat.f.ending_history = history;

            kag.stat.f.current_page = "home";

            kag.stat.f.game_started = true;

            // ロード直後のホームでは保存しない

            skipNextHomeAutosave = true;

            return true;

        } catch(error) {

            setError(error);

            return false;

        }

    }

    // オートセーブの実行

    function autosave(reason) {

        lastError = "";

        var state = kag.stat.f;

        // ゲーム開始前は保存しない

        if (!state.game_started) {

            return {

                success:false,

                skipped:true,

                reason:"not_started"

            };

        }

        // 許可された保存タイミング

        var allowedReasons = [

            "home",

            "like",

            "call_completed",

            "meeting_completed"

        ];

        if (allowedReasons.indexOf(reason) === -1) {

            setError("無効なオートセーブ理由です");

            return {

                success:false,

                skipped:false,

                reason:"invalid_reason"

            };

        }

        // ロード直後のホームは一度だけ保存を省略

        if (
            reason === "home" &&
            skipNextHomeAutosave
        ) {

            skipNextHomeAutosave = false;

            return {

                success:false,

                skipped:true,

                reason:"after_load"

            };

        }

        // ホーム画面以外からの誤実行防止

        if (
            (
                reason === "home" ||
                reason === "like"
            ) &&
            state.current_page !== "home"
        ) {

            return {

                success:false,

                skipped:true,

                reason:"not_home"

            };

        }

        // 未処理のDMがある場合は保存を延期

        var conversations =
            state.conversations || {};

        var hasPending =
            Object.keys(conversations).some(
                function(userId) {

                    var conversation =
                        conversations[userId];

                    return !!(

                        conversation &&

                        conversation.pending &&

                        conversation.pending.length > 0

                    );

                }
            );

        if (hasPending) {

            return {

                success:false,

                skipped:true,

                reason:"pending_messages"

            };

        }

        // オートセーブ専用スロットに保存

        var success = save("auto");

        if (!success) {

            console.warn(
                "VVOVV! Autosave Failed:",
                lastError
            );

        }

        return {

            success:success,

            skipped:false,

            reason:reason

        };

    }

    // セーブデータの削除

    function removeSlot(slot) {

        lastError = "";

        if (!validSlot(slot)) {

            return false;

        }

        try {

            localStorage.removeItem(
                PREFIX + "slot_" + slot
            );

            return true;

        } catch(error) {

            setError(error);

            return false;

        }

    }

    // 共通機能の公開

    kag.wowSave = {

        version:VERSION,

        manualSlots:MANUAL_SLOTS,

        newGame:newGame,

        save:save,

        load:load,

        getSlot:getSlot,

        removeSlot:removeSlot,

        autosave:autosave,

        hasAutosave:hasAutosave,

        getEndingHistory:getEndingHistory,

        saveEndingHistory:saveEndingHistory,

        getLastError:function() {

            return lastError;

        }

    };

    // 起動時にエンディング記録を復元

    var history = getEndingHistory();

    mergeHistory(
        history,
        kag.stat.f.ending_history || {}
    );

    kag.stat.f.ending_history = history;

})();

[endscript]

[return]
