; VVOVV! タイトル画面

[clearfix]
[cm]
[layopt layer="message" visible=false]

[html left="0" top="0"]

<style>

.wow-title-page {
    position:absolute;
    left:0;
    top:0;
    width:720px;
    height:var(--wow-height,1280px);
    background:#141C29;
    color:#EEEEEE;
    font-family:sans-serif;
    pointer-events:none;
}

.wow-title-art {
    position:absolute;
    left:0;
    top:0;
    width:720px;
    height:100%;
    background-image:linear-gradient(to bottom,rgba(20,28,41,0.08) 0%,rgba(20,28,41,0.05) 35%,rgba(20,28,41,0.65) 60%,#141C29 80%),url('./data/bgimage/title.png');
    background-position:center center;
    background-size:cover;
    background-repeat:no-repeat;
}

.wow-title-logo {
    position:absolute;
    top:150px;
    left:0;
    width:720px;
    text-align:center;
    font-family:Arial,sans-serif;
    font-size:108px;
    font-weight:900;
    letter-spacing:4px;
    color:#FFFFFF;
    text-shadow:0 4px 25px rgba(0,0,0,0.35);
}

.wow-title-catchcopy {
    position:absolute;
    top:290px;
    left:0;
    width:720px;
    text-align:center;
    font-size:24px;
    font-weight:normal;
    letter-spacing:3px;
    color:#FFFFFF;
    text-shadow:0 2px 10px rgba(0,0,0,0.6);
}

.wow-title-message {
    position:absolute;
    bottom:500px;
    left:40px;
    width:640px;
    text-align:center;
    font-size:30px;
    font-weight:normal;
    letter-spacing:2px;
    color:#DCE5F5;
}

.wow-title-footer {
    position:absolute;
    top:calc(1165px + var(--wow-extra-height,0px));
    left:0;
    width:720px;
    text-align:center;
    font-size:19px;
    color:#8D9BAE;
}

.wow-title-version {
    position:absolute;
    top:calc(1205px + var(--wow-extra-height,0px));
    left:0;
    width:720px;
    text-align:center;
    font-size:17px;
    color:#8D9BAE;
}

.wow-title-register,
.wow-title-login {
    box-sizing:border-box !important;
    width:600px !important;
    height:82px !important;
    padding:0 !important;
    margin:0 !important;
    border-radius:20px !important;
    display:flex !important;
    align-items:center !important;
    justify-content:center !important;
    text-align:center !important;
    font-size:29px !important;
    font-weight:bold !important;
    font-family:sans-serif !important;
    box-shadow:none !important;
}

.wow-title-register {
    top:calc(875px + var(--wow-extra-height,0px)) !important;
    background:#78A9FF !important;
    color:#141C29 !important;
    border:2px solid #78A9FF !important;
}

.wow-title-login {
    top:calc(985px + var(--wow-extra-height,0px)) !important;
    background:#202D40 !important;
    color:#EEEEEE !important;
    border:2px solid #526681 !important;
}

</style>

<div class="wow-title-page">

    <div class="wow-title-art"></div>

    <div class="wow-title-logo">VVOVV!</div>

    <div class="wow-title-catchcopy">
        ここから、誰かとつながる。
    </div>

    <div class="wow-title-message" style="top:calc(780px + var(--wow-extra-height,0px));bottom:auto;">
        あなたの日常に、新しい出会いを。
    </div>

    <div class="wow-title-footer">
        VVOVV! — Fictional Social Network
    </div>

    <div class="wow-title-version">
        Version 1.0
    </div>

</div>

[endhtml]

[glink text="はじめる" x="60" y="875" width="600" height="82" size="29" color="white" name="wow-title-register" target="*register"]

[glink text="つづきから" x="60" y="985" width="600" height="82" size="29" color="transparent" name="wow-title-login" target="*login"]

[s]

*register

[clearfix]
[cm]

[jump storage="register.ks"]

*login

[clearfix]
[cm]

[iscript]

TYRANO.kag.wowSaveOrigin = "title";

[endscript]

[jump storage="save.ks"]