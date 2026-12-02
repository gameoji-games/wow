; VVOVV! ストーリー進行管理

[call storage="characters.ks"]
[call storage="events.ks"]
[call storage="time.ks"]
[call storage="notification_system.ks"]

[iscript]

(function() {

    var state = TYRANO.kag.stat.f;

    if (!state.conversations) {
        state.conversations = {};
    }

    if (!state.story) {
        state.story = {
            completedEvents:{},
            routes:{}
        };
    }

    if (!state.story.completedEvents) {
        state.story.completedEvents = {};
    }

    if (!state.story.routes) {
        state.story.routes = {};
    }

    // 通知データの初期化

    if (!state.notifications) {

        state.notifications = [

            {
                id:"welcome",
                user:"system",
                body:"VVOVV!へようこそ！新しいつながりを見つけましょう。",
                time:"たった今",
                read:false
            }

        ];

    }

    // 攻略対象ごとの進行状況

    state.characters.forEach(function(user) {

        if (!user.romance) return;

        if (!state.story.routes[user.id]) {

            state.story.routes[user.id] = {
                stage:0,
                ending:null
            };

        }

        var route =
            state.story.routes[user.id];

        var conversation =
            state.conversations[user.id];

        if (conversation) {

            route.stage = Math.max(
                route.stage,1
            );

        }

        if (user.call_completed) {

            route.stage = Math.max(
                route.stage,2
            );

        }

    });

    // イベント発生条件

    function checkConditions(event) {

        if (state.story.completedEvents[event.id]) {
            return false;
        }

        var user = state.characters.find(
            function(c) {
                return c.id === event.user;
            }
        );

        if (!user || !user.romance) {
            return false;
        }

        var route =
            state.story.routes[user.id];

        var conversation =
            state.conversations[user.id];

        var conditions =
            event.conditions || {};

        if (!route) return false;

        if (
            typeof conditions.minStage === "number" &&
            route.stage < conditions.minStage
        ) {
            return false;
        }

        if (
            typeof conditions.minAffection === "number" &&
            (user.affection || 0) < conditions.minAffection
        ) {
            return false;
        }

        if (
            typeof conditions.followed === "boolean" &&
            user.followed !== conditions.followed
        ) {
            return false;
        }

        if (conditions.event) {

            if (!conversation) {
                return false;
            }

            if (
                conversation.event !== conditions.event
            ) {
                return false;
            }

        }

        return true;

    }

    // イベント実行

    function executeEvent(event) {

        var user = state.characters.find(
            function(c) {
                return c.id === event.user;
            }
        );

        var route =
            state.story.routes[user.id];

        var conversation =
            state.conversations[user.id];

        var effects =
            event.effects || {};

        // 次の会話データの確認

        if (effects.nextDialogue) {

            if (
                !conversation ||
                !state.dialogues ||
                !state.dialogues[user.id] ||
                !state.dialogues[user.id][effects.nextDialogue]
            ) {
                return false;
            }

        }

        // イベントの重複防止

        state.story.completedEvents[event.id] = true;

        // 進行度の更新

        if (typeof effects.stage === "number") {

            route.stage = Math.max(
                route.stage,
                effects.stage
            );

        }

        // 好感度の更新

        if (typeof effects.affection === "number") {

            user.affection =
                (user.affection || 0) +
                effects.affection;

        }

        // 通知の追加

        if (effects.notification && effects.notification.type !== "dm" && !(Array.isArray(effects.messages) && /メッセージが届きました$/.test(String(effects.notification.body || "")))) {

            TYRANO.kag.wowNotification.add({

                id:event.id + "_notification",
                user:user.id,
                body:effects.notification.body,
                type:effects.notification.type || "social",
                time:effects.notification.time ||
                    "たった今",
                read:false

            });

        }

        // 投稿の追加

        if (effects.post) {

            state.posts.unshift({

                id:event.id + "_post",
                user:user.id,
                body:effects.post.body,
                postStamp:TYRANO.kag.wowTime.postNow(),
                time:effects.post.time ||
                    "たった今"

            });

        }

        // 次の会話を解放

        if (conversation && effects.nextDialogue) {

            conversation.node =
                effects.nextDialogue;

            conversation.introduced = false;

            conversation.finished = false;

            conversation.pending = [];

            conversation.event = null;

        }

        // DMを受信待ちに追加

        if (conversation && effects.messages) {

            if (!conversation.pending) {
                conversation.pending = [];
            }

            effects.messages.forEach(
                function(message) {

                    conversation.pending.push(
                        message
                    );

                }
            );

        }

        // エンディングの記録

        if (effects.ending) {

            route.ending = effects.ending;

        }

        return true;

    }

    // イベント発生の確認

    state.story_events.forEach(function(event) {

        if (checkConditions(event)) {

            executeEvent(event);

        }

    });

})();

[endscript]

[return]