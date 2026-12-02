; VVOVV! 共通DM受信管理
[call storage="notification_system.ks"]
[iscript]
(function() {
    var kag = TYRANO.kag;
    if (kag.wowDM) return;

    var jobs = Object.create(null);
    var view = null;
    var interval = 850;
    function state() { return kag.stat.f; }
    function conversations() { return state().conversations || {}; }
    function count(c) {
        return c && Number.isSafeInteger(c.unread) && c.unread > 0 ? c.unread : 0;
    }
    function pending(c) { return c && Array.isArray(c.pending) && c.pending.length > 0; }
    function currentView(id,c) {
        return view && view.id === id && view.conversation === c && view.active() ? view : null;
    }
    function canReceive() {
        return !!(state().game_started && ($(".wow-navigation,.wow-talk-page,.wow-profile-page").length > 0));
    }
    function resolve(text) {
        var f = state();
        return String(text == null ? "" : text).replace(/\{player\}|\{pronoun\}/g,function(token) {
            var value = token === "{player}" ? f.player_name : f.player_pronoun;
            if (typeof value === "string" && value.trim() && (token !== "{pronoun}" || value.trim().length <= 10)) return value.trim();
            return token === "{player}" ? "ゲスト" : "私";
        });
    }
    function refresh() {
        var all = conversations();
        var total = Object.keys(all).reduce(function(sum,id) { return sum + count(all[id]); },0);
        var icon = $(".wow-navigation").last().find(".wow-nav-item[data-page='chat'] .wow-nav-icon");
        icon.find(".wow-unread-badge").remove();
        if (total) {
            icon.css("position","relative").append($("<span>").addClass("wow-unread-badge").css({
                position:"absolute",top:"-4px",right:"8px",minWidth:"28px",height:"28px",padding:"0 6px",
                boxSizing:"border-box",borderRadius:"16px",background:"#D94747",color:"#FFFFFF",
                fontSize:"19px",fontWeight:"bold",lineHeight:"28px",textAlign:"center",pointerEvents:"none"
            }).text(total > 99 ? "99+" : String(total)));
        }
        $(".wow-chat-page").last().find(".wow-chat-card[data-dm-user]").each(function() {
            var item = $(this);
            var c = all[item.attr("data-dm-user")];
            if (!c) return;
            var h = c.history || [];
            var last = h[h.length-1];
            item.find(".wow-chat-preview").text(last ? (last.sender === "player" ? "自分：" : "") + last.text : "会話を開始しました");
            var n = count(c);
            item.find(".wow-chat-unread").remove();
            if (n) item.find(".wow-chat-name").after($("<span>").addClass("wow-chat-unread").css({
                background:"#D94747",color:"#FFFFFF",borderRadius:"18px",minWidth:"32px",padding:"4px 8px",
                fontSize:"20px",fontWeight:"bold",textAlign:"center",flexShrink:0
            }).text(n > 99 ? "99+" : String(n)));
        });
    }
    function schedule(id) {
        var c = conversations()[id];
        var old = jobs[id];
        if (old && old.conversation === c && old.queue === c.pending) return;
        if (old) { clearTimeout(old.timer); delete jobs[id]; }
        if (!pending(c) || !canReceive()) return;
        var job = {conversation:c,queue:c.pending,timer:null};
        jobs[id] = job;
        job.timer = setTimeout(function() {
            if (jobs[id] !== job) return;
            delete jobs[id];
            if (conversations()[id] !== c || c.pending !== job.queue || !pending(c) || !canReceive()) return;
            var f = state();
            var t = f.game_time;
            if (!t) return;
            var message = {sender:id,text:resolve(c.pending.shift()),time:{day:t.day,hour:t.hour,minute:t.minute}};
            if (!Array.isArray(c.history)) c.history = [];
            c.history.push(message);
            kag.wowNotification.play();
            var target = currentView(id,c);
            c.unread = target ? 0 : count(c)+1;
            if (target) {
                try { target.receive(message); } catch(error) { console.error("VVOVV! DM render:",error); }
            }
            if (!target) {
                try { kag.wowNotification.showDM(id,message); } catch(error) { console.error("VVOVV! DM banner:",error); }
            }
            refresh();
            if (pending(c)) schedule(id);
            else {
                if (target && currentView(id,c) === target) target.drained();
                if (id === "moka" && c.node === "incoming" && f.current_page === "home" && $(".wow-home").length && kag.wowSave) kag.wowSave.autosave("post");
            }
        },interval);
    }
    function kick() {
        var all = conversations();
        Object.keys(jobs).forEach(function(id) {
            var j = jobs[id];
            if (all[id] !== j.conversation || !pending(all[id]) || j.queue !== all[id].pending) {
                clearTimeout(j.timer); delete jobs[id];
            }
        });
        Object.keys(all).forEach(schedule);
        refresh();
    }
    kag.wowDM = {
        playNotification:kag.wowNotification.play,
        unlockSound:kag.wowNotification.unlock,
        leaveForNotification:function() { return !(view && view.active() && view.leave) || view.leave(); },
        count:count,
        refresh:refresh,
        kick:kick,
        attach:function(id,c,active,receive,drained,leave) {
            kag.wowNotification.clear();
            view = {id:id,conversation:c,active:active,receive:receive,drained:drained,leave:leave};
            c.unread = 0;
            kick();
        },
        detach:function(c) { if (view && view.conversation === c) view = null; },
        enqueue:function(id,messages) {
            var c = conversations()[id];
            if (!c || !Array.isArray(messages) || !messages.length) return false;
            if (!Array.isArray(c.pending)) c.pending = [];
            messages.forEach(function(message) { c.pending.push(message); });
            kick();
            return true;
        }
    };
})();
[endscript]
[return]
