
; VVOVV! DM一覧画面

[clearfix]
[cm]
[layopt layer="message" visible=false]

[eval exp="f.current_page = 'chat'"]

[call storage="characters.ks"]

[html left="0" top="0"]

<style>

.wow-chat-page {
    position:absolute;
    left:0;
    top:0;
    width:720px;
    height:1280px;
    background:#141C29;
    color:#EEEEEE;
    font-family:sans-serif;
    pointer-events:auto;
}

.wow-chat-scroll {
    position:absolute;
    top:175px;
    left:0;
    width:720px;
    height:965px;
    overflow-y:auto;
    overflow-x:hidden;
    touch-action:pan-y;
}

.wow-chat-card {
    margin:0 25px 20px;
    padding:25px;
    background:#202D40;
    border-radius:24px;
    display:flex;
    align-items:center;
    gap:20px;
    cursor:pointer;
}

.wow-chat-avatar {
    width:95px;
    height:95px;
    border-radius:50%;
    overflow:hidden;
    display:flex;
    align-items:center;
    justify-content:center;
    flex-shrink:0;
    cursor:pointer;
}

.wow-chat-preview {
    margin-top:12px;
    font-size:24px;
    color:#8D9BAE;
    overflow:hidden;
    text-overflow:ellipsis;
    white-space:nowrap;
}

.wow-chat-explore {
    width:420px;
    height:72px;
    margin-top:35px;
    padding:0;
    border:none;
    border-radius:16px;
    background:#2C3B50;
    color:#78A9FF;
    font-family:sans-serif;
    font-size:26px;
    font-weight:bold;
    cursor:pointer;
}

</style>

<div class="wow-chat-page">

    <div style="
        position:absolute;
        top:40px;
        left:30px;
        font-size:43px;
        font-weight:bold;
    ">

        DM

    </div>

    <div style="
        position:absolute;
        top:45px;
        right:35px;
        color:#78A9FF;
    ">

        <svg width="48" height="48"
            viewBox="0 0 24 24"
            fill="none"
            stroke="currentColor"
            stroke-width="1.7"
            stroke-linecap="round"
            stroke-linejoin="round">

            <path d="M3 3h18v14H9l-6 4z"/>

            <path d="M7 8h10M7 12h7"/>

        </svg>

    </div>

    <div style="
        position:absolute;
        top:110px;
        left:30px;
        font-size:25px;
        color:#8D9BAE;
    ">

        メッセージ

    </div>

    <div class="wow-chat-scroll">

        <div class="wow-chat-list"></div>

        <div class="wow-chat-empty"
            style="
                display:none;
                margin-top:180px;
                text-align:center;
            ">

            <svg width="110" height="110"
                viewBox="0 0 24 24"
                fill="none"
                stroke="#526681"
                stroke-width="1.2"
                stroke-linecap="round"
                stroke-linejoin="round">

                <path d="M3 3h18v14H9l-6 4z"/>

                <path d="M7 8h10M7 12h7"/>

            </svg>

            <div style="
                margin-top:30px;
                font-size:30px;
                font-weight:bold;
            ">

                まだメッセージがありません

            </div>

            <div style="
                margin-top:20px;
                font-size:24px;
                color:#8D9BAE;
                line-height:1.7;
            ">

                気になる人に話しかけてみましょう。

            </div>

            <button class="wow-chat-explore">

                ユーザーを探す

            </button>

        </div>

    </div>

</div>

[endhtml]

[iscript]

(function() {

    var state = TYRANO.kag.stat.f;

    var users = state.characters.filter(function(user) {

        return user.romance &&
            state.conversations[user.id];

    });

    if (users.length === 0) {

        $(".wow-chat-empty").show();

    }

    users.forEach(function(user) {

        var conversation =
            state.conversations[user.id];

        var history = conversation.history || [];

        var lastMessage = history.length > 0
            ? history[history.length - 1]
            : null;

        var preview = lastMessage
            ? lastMessage.text
            : "会話を開始しました";

        if (lastMessage &&
            lastMessage.sender === "player") {

            preview = "自分：" + preview;

        }

        var item = $(`

            <div class="wow-chat-card">

                <div class="wow-chat-avatar">

                    <svg width="65%" height="65%"
                        viewBox="0 0 24 24"
                        fill="none"
                        stroke="#BBBBBB"
                        stroke-width="1.5"
                        stroke-linecap="round">

                        <circle cx="12" cy="8" r="4"/>

                        <path d="M4 21V19C4 12 20 12 20 19V21"/>

                    </svg>

                </div>

                <div style="flex:1;min-width:0;">

                    <div style="
                        display:flex;
                        align-items:center;
                        justify-content:space-between;
                        gap:15px;
                    ">

                        <div class="wow-chat-name"
                            style="
                                font-size:29px;
                                font-weight:bold;
                                overflow:hidden;
                                text-overflow:ellipsis;
                                white-space:nowrap;
                            ">
                        </div>

                        <div style="
                            font-size:20px;
                            color:#8D9BAE;
                            flex-shrink:0;
                        ">

                            今日

                        </div>

                    </div>

                    <div class="wow-chat-preview"></div>

                </div>

                <div style="
                    font-size:36px;
                    color:#8D9BAE;
                ">›</div>

            </div>

        `);

        item.find(".wow-chat-name").text(user.name);

        item.find(".wow-chat-preview").text(preview);

        var avatar = item.find(".wow-chat-avatar");

        avatar.css("background",user.color);

        if (user.icon) {

            avatar.empty().append(

                $("<img>").attr("src",user.icon).css({
                    width:"100%",
                    height:"100%",
                    objectFit:"cover"
                })

            );

        }

        // アイコンからプロフィールを開く

        avatar.on("click",function(e) {

            e.stopPropagation();

            state.selected_user = user.id;

            state.current_page = "chat";

            TYRANO.kag.ftag.startTag("jump",{

                storage:"profile.ks"

            });

        });

        // カードからDMを開く

        item.on("click",function(e) {

            e.stopPropagation();

            state.selected_user = user.id;

            TYRANO.kag.ftag.startTag("jump",{

                storage:"talk.ks"

            });

        });

        $(".wow-chat-list").append(item);

    });

    $(".wow-chat-explore").on("click",function(e) {

        e.stopPropagation();

        TYRANO.kag.ftag.startTag("jump",{
            storage:"circle.ks"
        });

    });

})();

[endscript]

[call storage="navigation.ks"]

[s]
