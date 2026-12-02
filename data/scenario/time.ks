; VVOVV! 共通時間管理システム

[iscript]

(function() {

    var kag = TYRANO.kag;

    var state = kag.stat.f;

    // 初期日時

    if (!state.game_time) {

        state.game_time = {

            day:1,

            hour:21,

            minute:0

        };

    }

    // 保存済みDMより時計が過去にある場合のみ補正する。
    Object.keys(state.conversations || {}).forEach(function(id) {
        ((state.conversations[id] || {}).history || []).forEach(function(m) {
            var t=m.time, c=state.game_time;
            if(t && Number.isInteger(t.day) && t.day*1440+t.hour*60+t.minute > c.day*1440+c.hour*60+c.minute) state.game_time={day:t.day,hour:t.hour,minute:t.minute};
        });
    });
    // 共通時間管理機能

    kag.wowTime = {

        postStamp:function(post) {
            if (Number.isFinite(post.postStamp)) return post.postStamp;
            var text=String(post.time || ""), m=text.match(/^(\d+)日目.*?(\d{1,2}):(\d{2})/);
            var age=text.match(/(\d+)(秒|分|時間|日)前/);
            post.postStamp=m ? Number(m[1])*86400+Number(m[2])*3600+Number(m[3])*60 : 86400+21*3600-(age ? Number(age[1])*({秒:1,分:60,時間:3600,日:86400}[age[2]]) : text==="昨日" ? 86400 : 0);
            return post.postStamp;
        },
        postNow:function(){var t=this.now();return t.day*86400+t.hour*3600+t.minute*60;},
        postLabel:function(post){
            var stamp=this.postStamp(post), age=Math.max(0,this.postNow()-stamp);
            if(age===0)return "たった今";
            if(age<60)return age+"秒前";
            if(age<3600)return Math.floor(age/60)+"分前";
            if(age<86400)return Math.floor(age/3600)+"時間前";
            var days=Math.floor(age/86400);return days===1?"昨日":days+"日前";
        },
        // 共通の初回デート日程（会話ごとに保存）
        nextSaturday:function(day) {
            var d = day + 2;
            while (this.weekday(d) !== "土曜日") d++;
            return d;
        },
        meetingLabel:function(day) {
            var now = this.now().day;
            var offset = day - now;
            if (offset === 0) return "今日";
            if (offset === 1) return "明日";
            var week = Math.floor((day + 1) / 7) - Math.floor((now + 1) / 7);
            return (week === 0 ? "今週の" : week === 1 ? "来週の" : week === 2 ? "再来週の" : offset + "日後の") + this.weekday(day);
        },
        meetingConflicts:function(id,day) {
            var f = kag.stat.f;
            return (f.characters || []).filter(function(c) {
                var v = (f.conversations || {})[c.id];
                var p = (f.realworld_progress || {})[c.id + "_first_meeting"];
                return c.id !== id && ((p && p.startedTime && p.startedTime.day === day) || (v && v.meetingDay === day && v.event !== "meeting_declined"));
            });
        },
        // 現在の日時を取得

        now:function() {

            var time = kag.stat.f.game_time;

            return {

                day:time.day,

                hour:time.hour,

                minute:time.minute

            };

        },

        // 曜日を取得

        weekday:function(day) {

            var weekdays = [

                "水曜日",

                "木曜日",

                "金曜日",

                "土曜日",

                "日曜日",

                "月曜日",

                "火曜日"

            ];

            return weekdays[(day - 1) % 7];

        },

        // 時刻を文字列に変換

        formatTime:function(time) {

            return String(time.hour)
                .padStart(2,"0") +

                ":" +

                String(time.minute)
                .padStart(2,"0");

        },

        // 日付を文字列に変換

        formatDate:function(time) {

            return time.day + "日目 " +

                this.weekday(time.day);

        },

        // 日時を文字列に変換

        formatDateTime:function(time) {

            return this.formatDate(time) +

                " " +

                this.formatTime(time);

        },

        // 指定した分だけ時間を進める

        advance:function(minutes) {

            if (!Number.isInteger(minutes) ||
                minutes < 0) {

                return false;

            }

            var time = kag.stat.f.game_time;

            var total =

                time.hour * 60 +

                time.minute +

                minutes;

            time.day += Math.floor(total / 1440);

            total = total % 1440;

            time.hour = Math.floor(total / 60);

            time.minute = total % 60;

            return this.now();

        },

        // 指定日時まで進める

        moveTo:function(day,hour,minute) {

            if (
                !Number.isInteger(day) ||
                !Number.isInteger(hour) ||
                !Number.isInteger(minute) ||
                day < 1 ||
                hour < 0 ||
                hour > 23 ||
                minute < 0 ||
                minute > 59
            ) {

                return false;

            }

            var time = kag.stat.f.game_time;

            var current =

                (time.day - 1) * 1440 +

                time.hour * 60 +

                time.minute;

            var target =

                (day - 1) * 1440 +

                hour * 60 +

                minute;

            if (target < current) {

                return false;

            }

            time.day = day;

            time.hour = hour;

            time.minute = minute;

            return this.now();

        },

        // 翌日の指定時刻へ進める

        nextDay:function(hour,minute) {

            var time = kag.stat.f.game_time;

            return this.moveTo(

                time.day + 1,

                hour,

                minute

            );

        }

    };

})();

[endscript]

[return]