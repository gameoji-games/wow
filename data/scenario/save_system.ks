
; VVOVV! 共通セーブ管理システム・オートセーブ対応
; 旧キャラクター識別子の移行対応

[iscript]

(function() {

    var kag = TYRANO.kag;

    var PREFIX = "wow_game_v1_";

    var VERSION = 1;

    var MANUAL_SLOTS = 3;

    var OLD_ID = "nagi";

    var NEW_ID = "norte";

    var lastError = "";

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

    // オブジェクトの確認

    function isObject(value) {

        return value !== null &&
            typeof value === "object" &&
            !Array.isArray(value);

    }

    function hasOwn(object,key) {

        return Object.prototype.hasOwnProperty.call(
            object,key
        );

    }

    // 旧内部識別子の変換

    function migrateUserId(value) {

        return value === OLD_ID
            ? NEW_ID
            : value;

    }

    // 管理用識別子の変換

    function migrateIdentifier(value) {

        if (typeof value !== "string") {

            return value;

        }

        if (value === OLD_ID) {

            return NEW_ID;

        }

        if (value.indexOf(OLD_ID + "_") === 0) {

            return NEW_ID +
                value.slice(OLD_ID.length);

        }

        return value;

    }

    // 素材ファイル名・パスの変換

    function migrateAsset(value) {

        if (typeof value !== "string") {

            return value;

        }

        return value
            .split("/")
            .map(function(part) {

                return migrateIdentifier(part);

            })
            .join("/");

    }

    // 管理用オブジェクトのキーを移行

    function migrateKeys(object) {

        if (!isObject(object)) {

            return object;

        }

        Object.keys(object).forEach(
            function(oldKey) {

                var newKey =
                    migrateIdentifier(oldKey);

                if (oldKey === newKey) {

                    return;

                }

                // 新旧データの衝突時は
                // データを破棄せずロードを中止する

                if (hasOwn(object,newKey)) {

                    throw new Error(
                        "移行データが重複しています: " +
                        oldKey + " / " + newKey
                    );

                }

                object[newKey] = object[oldKey];

                delete object[oldKey];

            }
        );

        return object;

    }

    // エンディング記録の移行

    function migrateEndingHistory(history) {

        if (!isObject(history)) {

            return {};

        }

        var migrated = {};

        Object.keys(history).forEach(
            function(oldUserId) {

                var userId =
                    migrateUserId(oldUserId);

                if (!migrated[userId]) {

                    migrated[userId] = {};

                }

                var records = history[oldUserId];

                if (!isObject(records)) {

                    return;

                }

                Object.keys(records).forEach(
                    function(oldEndingId) {

                        var endingId =
                            migrateIdentifier(
                                oldEndingId
                            );

                        if (records[oldEndingId]) {

                            migrated[userId][endingId] =
                                true;

                        }

                    }
                );

            }
        );

        return migrated;

    }

    // 投稿・通知データの移行

    function migrateEntries(entries) {

        if (!Array.isArray(entries)) {

            return;

        }

        entries.forEach(function(entry) {

            if (!isObject(entry)) {

                return;

            }

            if (hasOwn(entry,"id")) {

                entry.id =
                    migrateIdentifier(entry.id);

            }

            if (hasOwn(entry,"user")) {

                entry.user =
                    migrateUserId(entry.user);

            }

        });

    }

    function normalizePronoun(value) {
        return typeof value === "string" && value.trim() && value.trim().length <= 10 ? value.trim() : "私";
    }

    // セーブデータの移行

    function migrateState(state) {

        if (!isObject(state)) {

            throw new Error(
                "無効なゲームデータです"
            );

        }

        // 選択中のキャラクター

        if (hasOwn(state,"selected_user")) {

            state.selected_user =
                migrateUserId(
                    state.selected_user
                );

        }

        // キャラクターデータ

        if (Array.isArray(state.characters)) {

            var characterIds = {};

            state.characters.forEach(
                function(user) {

                    if (!isObject(user)) {

                        return;

                    }

                    user.id =
                        migrateUserId(user.id);

                    if (hasOwn(user,"username")) {

                        user.username =
                            migrateUserId(
                                user.username
                            );

                    }

                    if (user.id === NEW_ID) {

                        user.username = NEW_ID;

                    }

                    if (hasOwn(user,"icon")) {

                        user.icon =
                            migrateAsset(user.icon);

                    }

                    if (
                        hasOwn(
                            characterIds,
                            user.id
                        )
                    ) {

                        throw new Error(
                            "キャラクターIDが重複しています"
                        );

                    }

                    characterIds[user.id] = true;

                }
            );

        }

        // SNS投稿

        migrateEntries(state.posts);

        // 通知

        migrateEntries(state.notifications);

        // いいね記録

        migrateKeys(state.likes);

        // DM履歴・会話進捗

        if (isObject(state.conversations)) {

            migrateKeys(state.conversations);

            Object.keys(
                state.conversations
            ).forEach(function(userId) {

                var conversation =
                    state.conversations[userId];

                if (!isObject(conversation)) {

                    return;

                }

                if (hasOwn(conversation,"event")) {

                    conversation.event =
                        migrateIdentifier(
                            conversation.event
                        );

                }

                if (hasOwn(conversation,"node")) {

                    conversation.node =
                        migrateIdentifier(
                            conversation.node
                        );

                }

                if (
                    Array.isArray(
                        conversation.history
                    )
                ) {

                    conversation.history.forEach(
                        function(message) {

                            if (
                                isObject(message) &&
                                hasOwn(message,"sender")
                            ) {

                                message.sender =
                                    migrateUserId(
                                        message.sender
                                    );

                            }

                        }
                    );

                }

            });

        }

        // ストーリー進行状況

        if (isObject(state.story)) {

            migrateKeys(
                state.story.completedEvents
            );

            migrateKeys(state.story.routes);

            if (isObject(state.story.routes)) {

                Object.keys(
                    state.story.routes
                ).forEach(function(userId) {

                    var route =
                        state.story.routes[userId];

                    if (
                        isObject(route) &&
                        hasOwn(route,"ending")
                    ) {

                        route.ending =
                            migrateIdentifier(
                                route.ending
                            );

                    }

                });

            }

        }

        // 通話進捗

        if (isObject(state.call_progress)) {

            migrateKeys(state.call_progress);

            Object.keys(
                state.call_progress
            ).forEach(function(key) {

                var progress =
                    state.call_progress[key];

                if (!isObject(progress)) {

                    return;

                }

                if (
                    hasOwn(progress,"resumeNode")
                ) {

                    progress.resumeNode =
                        migrateIdentifier(
                            progress.resumeNode
                        );

                }

                migrateKeys(
                    progress.answeredNodes
                );

            });

        }

        // 現実世界イベント進捗

        if (isObject(state.realworld_progress)) {

            migrateKeys(
                state.realworld_progress
            );

            Object.keys(
                state.realworld_progress
            ).forEach(function(key) {

                var progress =
                    state.realworld_progress[key];

                if (!isObject(progress)) {

                    return;

                }

                if (hasOwn(progress,"node")) {

                    progress.node =
                        migrateIdentifier(
                            progress.node
                        );

                }

                if (
                    hasOwn(progress,"background")
                ) {

                    progress.background =
                        migrateAsset(
                            progress.background
                        );

                }

                if (
                    hasOwn(progress,"character")
                ) {

                    progress.character =
                        migrateAsset(
                            progress.character
                        );

                }

            });

        }

        // 通話・現実世界シナリオID

        if (hasOwn(state,"call_id")) {

            state.call_id =
                migrateIdentifier(state.call_id);

        }

        if (hasOwn(state,"realworld_id")) {

            state.realworld_id =
                migrateIdentifier(
                    state.realworld_id
                );

        }

        // エンディング記録

        if (isObject(state.ending_history)) {

            state.ending_history =
                migrateEndingHistory(
                    state.ending_history
                );

        }

        // シナリオ定義はロード後に再生成

        delete state.dialogues;

        delete state.call_dialogues;

        delete state.realworld_dialogues;

        delete state.story_events;

        delete state.ending_data;

        state.player_pronoun = normalizePronoun(state.player_pronoun);

        return state;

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

        if (isObject(history)) {

            return migrateEndingHistory(history);

        }

        return {};

    }

    // エンディング記録の統合

    function mergeHistory(target,source) {

        source = migrateEndingHistory(source);

        Object.keys(source).forEach(
            function(userId) {

                if (!target[userId]) {

                    target[userId] = {};

                }

                Object.keys(
                    source[userId] || {}
                ).forEach(function(endingId) {

                    if (source[userId][endingId]) {

                        target[userId][endingId] =
                            true;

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

    function newGame(nickname,pronoun) {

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
        state.player_pronoun = normalizePronoun(pronoun);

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

                playerName:
                    state.player_name || "ゲスト",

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

            setError(
                "対応していないセーブデータです"
            );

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

            // 元の保存データを変更せず
            // 複製したデータを移行する

            var restored = migrateState(
                clone(data.state)
            );

            var history = getEndingHistory();

            if (lastError) {

                return false;

            }

            mergeHistory(
                history,
                kag.stat.f.ending_history || {}
            );

            // 移行成功後にゲーム変数を置き換える

            Object.keys(kag.stat.f).forEach(
                function(key) {

                    delete kag.stat.f[key];

                }
            );

            Object.keys(restored).forEach(
                function(key) {

                    kag.stat.f[key] =
                        restored[key];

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

            "post",

            "call_completed",

            "meeting_completed"

        ];

        if (allowedReasons.indexOf(reason) === -1) {

            setError(
                "無効なオートセーブ理由です"
            );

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
                reason === "like" ||
                reason === "post"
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
