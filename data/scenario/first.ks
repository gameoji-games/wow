; VVOVV! 起動処理

[title name="VVOVV!"]

[stop_keyconfig]

@call storage="tyrano.ks"

@layopt layer="message" visible=false

[hidemenubutton]

; 共通セーブ管理システム

[call storage="save_system.ks"]

@jump storage="title.ks"

[s]