; VVOVV! 通知画面

[clearfix]
[cm]
[layopt layer="message" visible=false]

[eval exp="f.current_page = 'notification'"]

[call storage="characters.ks"]
[call storage="notification_system.ks"]

[html left="0" top="0"]

<style>

.wow-notification-page {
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

.wow-notification-tabs {
    position:absolute;
    top:175px;
    left:30px;
    width:660px;
    height:70px;
    display:flex;
    gap:15px;
}

.wow-notification-tab {
    flex:1;
    display:flex;
    align-items:center;
    justify-content:center;
    border-radius:16px;
    font-size:27px;
    color:#8D9BAE;
    cursor:pointer;
}

.wow-notification-scroll {
    position:absolute;
    top:275px;
    left:0;
    width:720px;
    height:calc(865px + var(--wow-extra-height,0px));
    overflow-y:auto;
    overflow-x:hidden;
    touch-action:pan-y;
}

.wow-notification-card {
    position:relative;
    display:flex;
    align-items:flex-start;
    gap:22px;
    margin:0 25px 20px;
    padding:25px;
    background:#202D40;
    border-radius:24px;
    cursor:pointer;
}

.wow-notification-avatar {
    width:85px;
    height:85px;
    border-radius:50%;
    overflow:hidden;
    flex-shrink:0;
    display:flex;
    align-items:center;
    justify-content:center;
}

.wow-notification-dot {
    width:15px;
    height:15px;
    margin-top:12px;
    border-radius:50%;
    background:#78A9FF;
    flex-shrink:0;
}

.wow-notification-empty {
    text-align:center;
    color:#8D9BAE;
    font-size:27px;
    margin-top:calc(180px + var(--wow-extra-height,0px) / 2);
}

</style>

<div class="wow-notification-page">

    <!-- ヘッダー -->

    <div style="position:absolute;top:40px;left:30px;font-size:43px;font-weight:bold;">
        通知
    </div>

    <div style="position:absolute;top:45px;right:35px;color:#78A9FF;">

        <svg width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">

            <path d="M18 8a6 6 0 0 0-12 0c0 7-3 7-3 9h18c0-2-3-2-3-9"/>

            <path d="M10 21h4"/>

        </svg>

    </div>

    <div style="position:absolute;top:110px;left:30px;font-size:25px;color:#8D9BAE;">
        あなたへのお知らせ
    </div>

    <div class="wow-notification-read-all" style="position:absolute;top:110px;right:30px;font-size:24px;color:#78A9FF;cursor:pointer;">すべて既読にする</div>

    <!-- タブ -->

    <div class="wow-notification-tabs">

        <div class="wow-notification-tab" data-filter="all">
            すべて
        </div>

        <div class="wow-notification-tab" data-filter="unread">
            未読
        </div>

    </div>

    <!-- 通知一覧 -->

    <div class="wow-notification-scroll">

        <div class="wow-notification-list"></div>

    </div>

</div>

[endhtml]

[iscript]

var state = TYRANO.kag.stat.f;

// 初期通知データ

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

// 初期タブ

var currentFilter = "all";


function isSocialNotification(n) { return TYRANO.kag.wowNotification.isSocial(n); }
function updateNotificationBadge() {
    TYRANO.kag.wowNotification.refresh();
    var count = state.notifications.filter(function(n) { return isSocialNotification(n) && !n.read; }).length;
    $(".wow-notification-read-all").css({opacity:count ? 1 : 0.4,cursor:count ? "pointer" : "default"});
}
$(".wow-notification-page").last().data("wowRefreshNotifications",function() { updateNotificationBadge(); renderNotifications(); });

$(".wow-notification-read-all").on("click", function(e) {
    e.stopPropagation();
    state.notifications.forEach(function(n) { if (isSocialNotification(n)) n.read = true; });
    updateNotificationBadge();
    renderNotifications();
});

// 通知一覧の表示

function renderNotifications() {

    var list = $(".wow-notification-list");

    list.empty();

    var notifications = state.notifications.filter(
        function(notification) {

            return isSocialNotification(notification) && (currentFilter === "all"
                || !notification.read);

        }
    );

    if (notifications.length === 0) {

        var message = currentFilter === "unread"
            ? "未読の通知はありません"
            : "まだ通知はありません";

        list.append(

            $("<div>")
                .addClass("wow-notification-empty")
                .text(message)

        );

        return;

    }

    list.append(

        $("<div>").css({
            margin:"0 30px 25px",
            fontSize:"24px",
            color:"#8D9BAE"
        }).text("最近の通知")

    );

    notifications.slice().reverse().forEach(
        function(notification) {

            var user = state.characters.find(
                function(character) {

                    return character.id === notification.user;

                }
            );

            var item = $(`
                <div class="wow-notification-card" data-notification="${notification.id}">

                    <div class="wow-notification-avatar">

                        <svg width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="#A8C5F5" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">

                            <path d="M18 8a6 6 0 0 0-12 0c0 7-3 7-3 9h18c0-2-3-2-3-9"/>

                            <path d="M10 21h4"/>

                        </svg>

                    </div>

                    <div style="flex:1;min-width:0;">

                        <div class="wow-notification-name" style="font-size:28px;font-weight:bold;"></div>

                        <div class="wow-notification-body" style="margin-top:10px;font-size:25px;line-height:1.6;overflow-wrap:anywhere;"></div>

                        <div class="wow-notification-time" style="margin-top:12px;font-size:21px;color:#8D9BAE;"></div>

                    </div>

                    <div class="wow-notification-dot"></div>

                </div>
            `);

            item.find(".wow-notification-name")
                .text(user ? user.name : "VVOVV! 運営");

            item.find(".wow-notification-body")
                .text(notification.body);

            item.find(".wow-notification-time")
                .text(notification.time);

            var avatar = item.find(
                ".wow-notification-avatar"
            );

            avatar.css(
                "background",
                user ? user.color : "#344D75"
            );

            if (user) {

                avatar.empty();

                if (user.icon) {

                    avatar.append(

                        $("<img>").attr("src",user.icon).css({
                            width:"100%",
                            height:"100%",
                            objectFit:"cover"
                        })

                    );

                } else {

                    avatar.append(`

                        <svg width="58" height="58" viewBox="0 0 24 24" fill="none" stroke="#BBBBBB" stroke-width="1.7" stroke-linecap="round">

                            <circle cx="12" cy="8" r="4"/>

                            <path d="M4 21V19C4 12 20 12 20 19V21"/>

                        </svg>

                    `);

                }

            }

            if (notification.read) {

                item.find(".wow-notification-dot")
                    .css("visibility","hidden");

            }

            item.on("click", function(e) {

                e.stopPropagation();

                notification.read = true;
                updateNotificationBadge();

                if (user) {

                    state.selected_user = user.id;

                    TYRANO.kag.ftag.startTag("jump", {
                        storage:"profile.ks"
                    });

                    return;

                }

                renderNotifications();

            });

            list.append(item);

        }
    );

}

// タブの切り替え

function showNotificationFilter(filter) {

    currentFilter = filter;

    $(".wow-notification-tab").css({
        background:"transparent",
        color:"#8D9BAE",
        fontWeight:"normal"
    });

    $(".wow-notification-tab").filter(
        function() {

            return $(this).attr("data-filter") === filter;

        }
    ).css({
        background:"#2C3B50",
        color:"#78A9FF",
        fontWeight:"bold"
    });

    renderNotifications();

    $(".wow-notification-scroll").scrollTop(0);

}

$(".wow-notification-tab").on("click", function(e) {

    e.stopPropagation();

    showNotificationFilter(
        $(this).attr("data-filter")
    );

});

// 初期表示

showNotificationFilter("all");
updateNotificationBadge();

[endscript]

[call storage="navigation.ks"]

[s]