
; VVOVV! 探索画面

[clearfix]
[cm]
[layopt layer="message" visible=false]

[eval exp="f.current_page = 'circle'"]

[call storage="characters.ks"]

[html left="0" top="0"]

<style>

.wow-explore {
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

.wow-explore-scroll {
    position:absolute;
    top:175px;
    left:0;
    width:720px;
    height:965px;
    overflow-y:auto;
    overflow-x:hidden;
    touch-action:pan-y;
}

.wow-explore-heading {
    margin:15px 30px 22px;
    font-size:29px;
    font-weight:bold;
}

.wow-community-card {
    margin:0 25px 20px;
    padding:25px;
    background:#202D40;
    border-radius:24px;
    display:flex;
    align-items:center;
    gap:22px;
    cursor:pointer;
}

.wow-community-icon {
    width:100px;
    height:100px;
    border-radius:20px;
    flex-shrink:0;
    display:flex;
    align-items:center;
    justify-content:center;
    font-size:48px;
}

.wow-explore-user {
    margin:0 25px 20px;
    padding:25px;
    background:#202D40;
    border-radius:24px;
    display:flex;
    align-items:center;
    gap:22px;
    cursor:pointer;
}

.wow-explore-avatar {
    position:relative;
    width:85px;
    height:85px;
    border-radius:50%;
    overflow:hidden;
    flex-shrink:0;
}

</style>

<div class="wow-explore">

    <div style="
        position:absolute;
        top:40px;
        left:30px;
        font-size:43px;
        font-weight:bold;
    ">

        探索

    </div>

    <div style="
        position:absolute;
        top:110px;
        left:30px;
        font-size:25px;
        color:#8D9BAE;
    ">

        新しいつながりを見つけよう

    </div>

    <div class="wow-explore-scroll">

        <div class="wow-explore-heading">

            コミュニティ

        </div>

        <div class="wow-community-list"></div>

        <div class="wow-community-notice"
            style="
                display:none;
                margin:0 25px 25px;
                padding:20px;
                border-radius:16px;
                background:#2C3B50;
                color:#8D9BAE;
                font-size:24px;
                text-align:center;
            ">
        </div>

        <div class="wow-explore-heading"
            style="margin-top:35px;">

            おすすめのユーザー

        </div>

        <div class="wow-explore-users"></div>

        <div style="height:30px;"></div>

    </div>

</div>

[endhtml]

[iscript]

var state = TYRANO.kag.stat.f;

// コミュニティデータ

var communities = [

    {
        id:"mbti",
        name:"MBTI",
        description:"性格タイプについて語ろう",
        icon:"🧠",
        color:"#685875",
        members:128
    },

    {
        id:"night",
        name:"深夜の雑談",
        description:"眠れない人たちの集まり",
        icon:"☾",
        color:"#344D75",
        members:86
    },

    {
        id:"game",
        name:"ゲーム好き",
        description:"好きなゲームについて話そう",
        icon:"🎮",
        color:"#496E69",
        members:214
    }

];

// コミュニティ一覧

communities.forEach(function(community) {

    var item = $(`

        <div class="wow-community-card"
            data-community="${community.id}">

            <div class="wow-community-icon"
                style="background:${community.color};">

                ${community.icon}

            </div>

            <div style="flex:1;min-width:0;">

                <div style="
                    font-size:29px;
                    font-weight:bold;
                ">

                    ${community.name}

                </div>

                <div style="
                    margin-top:10px;
                    font-size:23px;
                    color:#AAB6C9;
                    line-height:1.5;
                ">

                    ${community.description}

                </div>

                <div style="
                    margin-top:10px;
                    font-size:20px;
                    color:#8D9BAE;
                ">

                    ${community.members}人参加中

                </div>

            </div>

            <div style="
                font-size:38px;
                color:#8D9BAE;
            ">›</div>

        </div>

    `);

    $(".wow-community-list").append(item);

});

// コミュニティ選択

$(".wow-community-card").on("click", function(e) {

    e.stopPropagation();

    $(".wow-community-notice")
        .text("コミュニティ機能は準備中です")
        .show();

});

// おすすめユーザー一覧

state.characters.forEach(function(user) {

    var item = $(`

        <div class="wow-explore-user"
            data-user="${user.id}">

            <div class="wow-explore-avatar"
                style="background:${user.color};">

                <div style="
                    position:absolute;
                    top:12px;
                    left:28px;
                    width:29px;
                    height:29px;
                    background:#BBBBBB;
                    border-radius:50%;
                "></div>

                <div style="
                    position:absolute;
                    top:48px;
                    left:12px;
                    width:61px;
                    height:48px;
                    background:#BBBBBB;
                    border-radius:35px 35px 0 0;
                "></div>

            </div>

            <div style="flex:1;min-width:0;">

                <div class="wow-explore-name"
                    style="
                        font-size:28px;
                        font-weight:bold;
                    ">
                </div>

                <div class="wow-explore-bio"
                    style="
                        margin-top:8px;
                        font-size:23px;
                        color:#8D9BAE;
                        line-height:1.5;
                        overflow-wrap:anywhere;
                    ">
                </div>

            </div>

            <div style="
                font-size:38px;
                color:#8D9BAE;
            ">›</div>

        </div>

    `);

    item.find(".wow-explore-name").text(user.name);

    item.find(".wow-explore-bio").text(user.bio);

    if (user.icon) {

        item.find(".wow-explore-avatar")
            .empty()
            .append(

                $("<img>").attr("src",user.icon).css({
                    width:"100%",
                    height:"100%",
                    objectFit:"cover"
                })

            );

    }

    $(".wow-explore-users").append(item);

});

// プロフィールへ移動

$(".wow-explore-user").on("click", function(e) {

    e.stopPropagation();

    state.selected_user = $(this).attr("data-user");

    TYRANO.kag.ftag.startTag("jump", {
        storage:"profile.ks"
    });

});

[endscript]

[call storage="navigation.ks"]

[s]
