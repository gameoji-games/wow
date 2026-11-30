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

    // 共通時間管理機能

    kag.wowTime = {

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