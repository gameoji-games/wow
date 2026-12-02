; モカ 通話後イベント
[iscript]
TYRANO.kag.stat.f.story_events.push({id:"moka_after_first_call",user:"moka",conditions:{event:"call_completed"},effects:{stage:3,messages:["電話ありがと〜！","なんか思ったよりいっぱい話しちゃった笑"],nextDialogue:"after_call"}});
TYRANO.kag.stat.f.story_events.push({id:"moka_after_first_meeting",user:"moka",conditions:{event:"meeting_completed",minStage:6},effects:{stage:6,messages:["今日はありがと〜！","無事帰れた？"],nextDialogue:"after_meeting"}});
[endscript]
[return]
