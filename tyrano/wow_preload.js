/* VVOVV! Scenario Cache Manager */

(function () {

    "use strict";

    const files = [

        "talk.ks",
        "characters.ks",
        "time.ks",
        "dialogues.ks",
        "story.ks",
        "events.ks",
        "ending_data.ks",

        "routes/norte/dialogues.ks",
        "routes/norte/events.ks",
        "routes/norte/ending.ks",

        "register.ks",
        "home.ks",
        "navigation.ks",
        "chat.ks",
        "circle.ks",
        "notification.ks",
        "mypage.ks",
        "profile.ks",
        "save.ks",

        "call.ks",
        "call_dialogues.ks",
       

        "realworld.ks",
        "realworld_dialogues.ks",
    

        "ending.ks",
        "ending_gallery.ks"

    ];

    const MAX_CONCURRENT = 3;

    let started = false;
    let nextIndex = 0;

    const status = {

        running: false,
        completed: false,
        loaded: 0,
        cached: 0,
        failed: 0,
        total: files.length

    };

    function getEngine() {

        if (!window.TYRANO) {
            return null;
        }

        return window.TYRANO.kag || null;

    }

    function isEngineReady(kag) {

        return Boolean(

            kag &&
            kag.stat &&
            kag.config &&
            kag.parser &&
            kag.cache_scenario &&
            typeof kag.parser.parseScenario === "function" &&
            typeof kag.setCacheScenario === "function"

        );

    }

    function isCached(kag, filename) {

        const url = "./data/scenario/" + filename;

        return Object.prototype.hasOwnProperty.call(
            kag.cache_scenario,
            url
        );

    }

    function registerCache(kag, filename, text) {

        if (isCached(kag, filename)) {
            return false;
        }

        if (kag.lang) {
            return false;
        }

        /*
         * Create an isolated parser.
         * Do not modify the active parser.
         */

        const isolatedParser = Object.create(kag.parser);

        isolatedParser.flag_script = false;
        isolatedParser.deep_if = 0;

        /*
         * Use an isolated engine context.
         * Do not change the active scenario.
         */

        const isolatedEngine = Object.create(kag);

        isolatedEngine.stat = Object.create(kag.stat);
        isolatedEngine.stat.current_scenario = filename;

        isolatedEngine.parser = isolatedParser;

        isolatedParser.kag = isolatedEngine;

        const result = isolatedParser.parseScenario(text);

        if (

            !result ||
            !Array.isArray(result.array_s) ||
            !result.map_label

        ) {

            throw new Error("Invalid scenario data");

        }

        if (isolatedParser.flag_script) {

            throw new Error("Unclosed script block");

        }

        if (isCached(kag, filename)) {
            return false;
        }

        const url = "./data/scenario/" + filename;

        kag.cache_scenario[url] = result;

        return true;

    }

    function yieldToBrowser() {

        return new Promise(function (resolve) {

            window.setTimeout(resolve, 20);

        });

    }

    async function worker(kag) {

        while (nextIndex < files.length) {

            const filename = files[nextIndex++];

            const url = "./data/scenario/" + filename;

            try {

                if (isCached(kag, filename)) {

                    status.cached++;

                    continue;

                }

                const response = await fetch(url, {

                    cache: "default",
                    credentials: "same-origin"

                });

                if (!response.ok) {

                    throw new Error(
                        "HTTP " + response.status
                    );

                }

                const text = await response.text();

                await yieldToBrowser();

                if (registerCache(kag, filename, text)) {

                    status.loaded++;

                } else {

                    status.cached++;

                }

            } catch (error) {

                status.failed++;

                console.warn(

                    "[VVOVV!] Scenario preload skipped:",
                    filename,
                    error

                );

            }

        }

    }

    async function startPreload() {

        if (started) {
            return;
        }

        const kag = getEngine();

        if (!isEngineReady(kag)) {
            return;
        }

        if (kag.lang) {
            return;
        }

        started = true;

        status.running = true;

        console.log(

            "[VVOVV!] Internal scenario preload started."

        );

        const workers = [];

        for (let i = 0; i < MAX_CONCURRENT; i++) {

            workers.push(worker(kag));

        }

        await Promise.all(workers);

        status.running = false;
        status.completed = true;

        console.log(

            "[VVOVV!] Internal scenario preload completed.",
            Object.assign({}, status)

        );

    }

    function waitForTitle(attempt) {

        if (started) {
            return;
        }

        const kag = getEngine();

        const title = document.querySelector(
            ".wow-title-page"
        );

        if (isEngineReady(kag) && title) {

            startPreload();

            return;

        }

        if (attempt >= 300) {

            console.warn(

                "[VVOVV!] Scenario preload not started."

            );

            return;

        }

        window.setTimeout(function () {

            waitForTitle(attempt + 1);

        }, 100);

    }

    function initialize() {

        if (

            window.location.protocol !== "http:" &&
            window.location.protocol !== "https:"

        ) {

            return;

        }

        if (typeof window.fetch !== "function") {
            return;
        }

        window.setTimeout(function () {

            waitForTitle(0);

        }, 100);

    }

    window.WowPreload = {

        getStatus: function () {

            return Object.assign({}, status);

        },

        getFiles: function () {

            return files.slice();

        }

    };

    if (document.readyState === "complete") {

        initialize();

    } else {

        window.addEventListener(

            "load",
            initialize,
            { once: true }

        );

    }

})();