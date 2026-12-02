
; VVOVV! 共通ナビゲーション

[call storage="dm_system.ks"]

[html left="0" top="0"]

<div class="wow-navigation" style="
    position:absolute;
    left:0;
    top:1140px;
    width:720px;
    height:140px;
    background:#141C29;
    border-top:2px solid #2C3B50;
    box-sizing:border-box;
    display:flex;
    align-items:center;
    padding:12px 15px 18px;
    pointer-events:auto;
    z-index:100;
">

    <!-- ホーム -->

    <div class="wow-nav-item" data-page="home" style="
        flex:1;
        height:105px;
        display:flex;
        flex-direction:column;
        align-items:center;
        justify-content:center;
        gap:8px;
        color:#8D9BAE;
        cursor:pointer;
    ">

        <div class="wow-nav-icon" style="
            width:105px;
            height:60px;
            border-radius:16px;
            display:flex;
            align-items:center;
            justify-content:center;
        ">
            <svg width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                <path d="M3 10L12 3L21 10V21H15V14H9V21H3Z"/>
            </svg>
        </div>

        <div style="font-size:20px;">ホーム</div>

    </div>

    <!-- 探索 -->

    <div class="wow-nav-item" data-page="circle" style="
        flex:1;
        height:105px;
        display:flex;
        flex-direction:column;
        align-items:center;
        justify-content:center;
        gap:8px;
        color:#8D9BAE;
        cursor:pointer;
    ">

        <div class="wow-nav-icon" style="
            width:105px;
            height:60px;
            border-radius:16px;
            display:flex;
            align-items:center;
            justify-content:center;
        ">
            <svg width="42" height="42" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                <circle cx="12" cy="12" r="9"/>
                <path d="M16 8L14 14L8 16L10 10Z"/>
            </svg>
        </div>

        <div style="font-size:20px;">探索</div>

    </div>

    <!-- DM -->

    <div class="wow-nav-item" data-page="chat" style="
        flex:1;
        height:105px;
        display:flex;
        flex-direction:column;
        align-items:center;
        justify-content:center;
        gap:8px;
        color:#8D9BAE;
        cursor:pointer;
    ">

        <div class="wow-nav-icon" style="
            width:105px;
            height:60px;
            border-radius:16px;
            display:flex;
            align-items:center;
            justify-content:center;
        ">
            <svg width="42" height="42" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                <path d="M3 3H18V14H9L3 18Z"/>
                <path d="M21 8V19H16L12 22V17"/>
                <path d="M7 7H14 M7 10H12"/>
            </svg>
        </div>

        <div style="font-size:20px;">DM</div>

    </div>

    <!-- 通知 -->

    <div class="wow-nav-item" data-page="notification" style="
        flex:1;
        height:105px;
        display:flex;
        flex-direction:column;
        align-items:center;
        justify-content:center;
        gap:8px;
        color:#8D9BAE;
        cursor:pointer;
    ">

        <div class="wow-nav-icon" style="
            width:105px;
            height:60px;
            border-radius:16px;
            display:flex;
            align-items:center;
            justify-content:center;
        ">
            <svg width="42" height="42" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                <path d="M18 8A6 6 0 0 0 6 8C6 15 3 15 3 18H21C21 15 18 15 18 8Z"/>
                <path d="M10 21H14"/>
            </svg>
        </div>

        <div style="font-size:20px;">通知</div>

    </div>

    <!-- マイページ -->

    <div class="wow-nav-item" data-page="mypage" style="
        flex:1;
        height:105px;
        display:flex;
        flex-direction:column;
        align-items:center;
        justify-content:center;
        gap:8px;
        color:#8D9BAE;
        cursor:pointer;
    ">

        <div class="wow-nav-icon" style="
            width:105px;
            height:60px;
            border-radius:16px;
            display:flex;
            align-items:center;
            justify-content:center;
        ">
            <svg width="42" height="42" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                <circle cx="12" cy="12" r="10"/>
                <circle cx="12" cy="9" r="3"/>
                <path d="M5 19C5 12 19 12 19 19"/>
            </svg>
        </div>

        <div style="font-size:20px;">自分</div>

    </div>

</div>

[endhtml]

[iscript]

// 未読通知・受信待ちDMの件数（保存済みデータから算出）
(function() {
    var state = TYRANO.kag.stat.f;
    if (!Array.isArray(state.notifications)) {
        state.notifications = [{id:"welcome",user:"system",body:"VVOVV!へようこそ！新しいつながりを見つけましょう。",time:"たった今",read:false}];
    }
    TYRANO.kag.wowNotification.refresh();
})();

TYRANO.kag.wowDM.kick();

// 現在選択中の画面

$(".wow-nav-item").each(function() {

    var page = $(this).attr("data-page");

    if (page === TYRANO.kag.stat.f.current_page) {

        $(this).css({
            color:"#78A9FF",
            fontWeight:"bold"
        });

        $(this).find(".wow-nav-icon").css(
            "background",
            "#2C3B50"
        );

    }

});

// 画面の切り替え

$(".wow-nav-item").on("click", function(e) {

    e.stopPropagation();

    var page = $(this).attr("data-page");

    if (page === TYRANO.kag.stat.f.current_page) {
        return;
    }

    TYRANO.kag.ftag.startTag("jump", {
        storage:page + ".ks"
    });

});

[endscript]

[return]
