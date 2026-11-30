/* VVOVV! Responsive Layout */
(function () {
    "use strict";

    const BASE_WIDTH = 720;
    const BASE_HEIGHT = 1280;

    const SNS_PAGES = {
        home: {
            selector: ".wow-home",
            scrollSelector: ".wow-feed-scroll",
            scrollTop: 215
        },
        circle: {
            selector: ".wow-explore",
            scrollSelector: ".wow-explore-scroll",
            scrollTop: 175
        },
        chat: {
            selector: ".wow-chat-page",
            scrollSelector: ".wow-chat-scroll",
            scrollTop: 175
        },
        notification: {
            selector: ".wow-notification-page",
            scrollSelector: ".wow-notification-scroll",
            scrollTop: 275
        },
        mypage: {
            selector: ".wow-mypage",
            scrollSelector: ".wow-mypage-scroll",
            scrollTop: 125
        }
    };

    const layout = {
        width:720,
        height:1280,
        scale:1,
        extraHeight:0,
        viewportWidth:0,
        viewportHeight:0,
        left:0,
        top:0
    };

    let active = false;
    let scheduled = false;
    let originalStyles = null;

    // 文字入力時の画面サイズ保持

    let inputViewport = null;
    let inputReleaseTimer = null;
    let inputReleaseStarted = 0;

    function isTextInput(element) {

        if (!element || element.nodeType !== 1) {
            return false;
        }

        if (element.isContentEditable) {
            return true;
        }

        if (element.tagName === "TEXTAREA") {
            return true;
        }

        if (element.tagName !== "INPUT") {
            return false;
        }

        const type = (element.type || "text").toLowerCase();

        return [
            "text",
            "search",
            "email",
            "url",
            "tel",
            "password",
            "number"
        ].includes(type);
    }

    function readViewport() {

        return {
            width:window.innerWidth,
            height:window.innerHeight
        };
    }

    function getViewport() {

        if (inputViewport) {
            return inputViewport;
        }

        return readViewport();
    }

    function clearInputTimer() {

        if (inputReleaseTimer !== null) {

            window.clearTimeout(inputReleaseTimer);

            inputReleaseTimer = null;
        }
    }

    function lockInputViewport() {

        clearInputTimer();

        if (!inputViewport) {

            if (
                active &&
                layout.viewportWidth > 0 &&
                layout.viewportHeight > 0
            ) {

                inputViewport = {
                    width:layout.viewportWidth,
                    height:layout.viewportHeight
                };

            } else {

                inputViewport = readViewport();

            }
        }

        schedule();
    }

    function releaseInputViewport() {

        clearInputTimer();

        if (!inputViewport) {
            schedule();
            return;
        }

        inputReleaseStarted = Date.now();

        function checkViewport() {

            inputReleaseTimer = null;

            if (isTextInput(document.activeElement)) {
                return;
            }

            const viewport = readViewport();

            const visual = window.visualViewport;

            const widthRecovered =
                Math.abs(
                    viewport.width - inputViewport.width
                ) < 8;

            const heightRecovered =
                viewport.height >= inputViewport.height - 30;

            const visualRecovered =
                !visual ||
                visual.height >= inputViewport.height - 60;

            const timedOut =
                Date.now() - inputReleaseStarted >= 1500;

            if (
                (widthRecovered &&
                heightRecovered &&
                visualRecovered) ||
                timedOut
            ) {

                inputViewport = null;

                schedule();

                return;
            }

            inputReleaseTimer =
                window.setTimeout(checkViewport,100);
        }

        inputReleaseTimer =
            window.setTimeout(checkViewport,150);
    }

    function calculate(viewWidth, viewHeight) {

        viewWidth = Number(viewWidth);
        viewHeight = Number(viewHeight);

        if (
            !Number.isFinite(viewWidth) ||
            !Number.isFinite(viewHeight) ||
            viewWidth <= 0 ||
            viewHeight <= 0
        ) return null;

        const scale = Math.min(
            viewWidth / BASE_WIDTH,
            viewHeight / BASE_HEIGHT
        );

        const height = Math.max(
            BASE_HEIGHT,
            Math.floor(viewHeight / scale)
        );

        return {
            width:BASE_WIDTH,
            height:height,
            scale:scale,
            extraHeight:height-BASE_HEIGHT,
            viewportWidth:viewWidth,
            viewportHeight:viewHeight,
            left:Math.max(
                0,
                (viewWidth-BASE_WIDTH*scale)/2
            ),
            top:Math.max(
                0,
                (viewHeight-height*scale)/2
            )
        };
    }

    function update(viewWidth, viewHeight) {

        const result = calculate(viewWidth, viewHeight);

        if (!result) return null;

        Object.assign(layout, result);

        const root = document.documentElement;

        root.style.setProperty(
            "--wow-width",
            layout.width + "px"
        );

        root.style.setProperty(
            "--wow-height",
            layout.height + "px"
        );

        root.style.setProperty(
            "--wow-extra-height",
            layout.extraHeight + "px"
        );

        return Object.assign({}, layout);
    }

    function setStyle(element, property, value) {

        if (
            element &&
            element.style[property] !== value
        ) {

            element.style[property] = value;

        }
    }

    function getEngine() {

        return window.TYRANO && window.TYRANO.kag
            ? window.TYRANO.kag
            : null;
    }

    function updateScreenInfo(result) {

        const kag = getEngine();

        if (
            !kag ||
            !kag.tmp ||
            !kag.tmp.screen_info
        ) return;

        kag.tmp.base_scale = result.scale;

        Object.assign(kag.tmp.screen_info, {
            scale_x:result.scale,
            scale_y:result.scale,
            top:result.top,
            left:result.left,
            original_width:BASE_WIDTH,
            original_height:result.height,
            viewport_width:result.viewportWidth,
            viewport_height:result.viewportHeight,
            width:BASE_WIDTH*result.scale,
            height:result.height*result.scale,
            right:result.left+BASE_WIDTH*result.scale,
            bottom:result.top+result.height*result.scale
        });
    }

    function saveOriginalStyles(base, layer) {

        originalStyles = {
            base:base,
            layer:layer,
            height:base.style.height,
            transform:base.style.transform,
            transformOrigin:base.style.transformOrigin,
            marginLeft:base.style.marginLeft,
            marginTop:base.style.marginTop,
            layerHeight:layer.style.height
        };
    }

    function restore() {

        if (!active) return;

        active = false;

        if (originalStyles) {

            const saved = originalStyles;

            setStyle(
                saved.base,
                "height",
                saved.height
            );

            setStyle(
                saved.base,
                "transform",
                saved.transform
            );

            setStyle(
                saved.base,
                "transformOrigin",
                saved.transformOrigin
            );

            setStyle(
                saved.base,
                "marginLeft",
                saved.marginLeft
            );

            setStyle(
                saved.base,
                "marginTop",
                saved.marginTop
            );

            setStyle(
                saved.layer,
                "height",
                saved.layerHeight
            );

            const currentLayer =
                document.querySelector(".layer_free");

            if (
                currentLayer &&
                currentLayer !== saved.layer
            ) {

                setStyle(
                    currentLayer,
                    "height",
                    BASE_HEIGHT+"px"
                );

            }
        }

        originalStyles = null;

        const root = document.documentElement;

        root.style.setProperty(
            "--wow-height",
            BASE_HEIGHT+"px"
        );

        root.style.setProperty(
            "--wow-extra-height",
            "0px"
        );

        const kag = getEngine();

        if (
            kag &&
            kag.base &&
            typeof kag.base._fitBaseSize === "function"
        ) {

            kag.base._fitBaseSize(
                BASE_WIDTH,
                BASE_HEIGHT,
                0
            );

        }

        const viewport = getViewport();

        const fixed = calculate(
            viewport.width,
            viewport.height
        );

        if (fixed) {

            fixed.height = BASE_HEIGHT;

            fixed.extraHeight = 0;

            fixed.top = Math.max(
                0,
                (
                    fixed.viewportHeight -
                    BASE_HEIGHT*fixed.scale
                )/2
            );

            Object.assign(layout,fixed);
        }
    }

    function detectPage(layer,kag) {

        if (!layer) return null;

        // 汎用レスポンシブ画面

        const responsive =
            layer.querySelector("[data-wow-responsive]");

        if (responsive) {

            return {
                type:responsive.getAttribute(
                    "data-wow-responsive"
                ),
                element:responsive
            };
        }

        // タイトル画面

        const title =
            layer.querySelector(".wow-title-page");

        if (title) {

            return {
                type:"title",
                element:title
            };
        }

        // 登録画面

        const register =
            layer.querySelector(".wow-register-page");

        if (register) {

            return {
                type:"register",
                element:register
            };
        }

        // 下部ナビゲーションを持つSNS画面

        const currentPage =
            kag && kag.stat && kag.stat.f
                ? kag.stat.f.current_page
                : "";

        const config = SNS_PAGES[currentPage];

        if (config) {

            const element =
                layer.querySelector(config.selector);

            if (element) {

                return {
                    type:currentPage,
                    element:element,
                    scrollSelector:config.scrollSelector,
                    scrollTop:config.scrollTop,
                    navigation:true
                };
            }
        }

        return null;
    }

    function apply() {

        const base =
            document.querySelector("#tyrano_base");

        const layer =
            document.querySelector(".layer_free");

        const kag = getEngine();

        if (!base || !layer || !kag) {

            restore();

            return;
        }

        const page = detectPage(layer,kag);

        if (!page) {

            restore();

            return;
        }

        let scroll = null;
        let navigation = null;

        if (page.scrollSelector) {

            scroll = page.element.querySelector(
                page.scrollSelector
            );

            if (!scroll) return;
        }

        if (page.navigation) {

            navigation =
                layer.querySelector(".wow-navigation");

            if (!navigation) return;
        }

        const viewport = getViewport();

        const result = update(
            viewport.width,
            viewport.height
        );

        if (!result) return;

        if (!active) {

            saveOriginalStyles(base,layer);

            active = true;
        }

        setStyle(
            base,
            "height",
            result.height+"px"
        );

        setStyle(
            base,
            "transformOrigin",
            "0px 0px"
        );

        setStyle(
            base,
            "transform",
            "scale("+result.scale+")"
        );

        setStyle(
            base,
            "marginLeft",
            result.left+"px"
        );

        setStyle(
            base,
            "marginTop",
            result.top+"px"
        );

        setStyle(
            layer,
            "height",
            result.height+"px"
        );

        setStyle(
            page.element,
            "height",
            result.height+"px"
        );

        if (scroll) {

            const bottomSpace =
                page.navigation ? 140 : 0;

            const scrollHeight =
                result.height -
                page.scrollTop -
                bottomSpace;

            setStyle(
                scroll,
                "height",
                scrollHeight+"px"
            );
        }

        if (navigation) {

            setStyle(
                navigation,
                "top",
                (result.height-140)+"px"
            );
        }

        updateScreenInfo(result);
    }

    function schedule() {

        if (scheduled) return;

        scheduled = true;

        window.requestAnimationFrame(function () {

            scheduled = false;

            apply();

        });
    }

    function initialize() {

        const base =
            document.querySelector("#tyrano_base");

        if (!base) return;

        const observer = new MutationObserver(schedule);

        observer.observe(base,{
            childList:true,
            subtree:true
        });

        const baseObserver =
            new MutationObserver(schedule);

        baseObserver.observe(base,{
            attributes:true,
            attributeFilter:["style"]
        });

        // 文字入力開始

        document.addEventListener(
            "focusin",
            function(event) {

                if (isTextInput(event.target)) {

                    lockInputViewport();

                }
            },
            true
        );

        // 文字入力終了

        document.addEventListener(
            "focusout",
            function(event) {

                if (isTextInput(event.target)) {

                    releaseInputViewport();

                }
            },
            true
        );

        // 通常の画面サイズ変更

        window.addEventListener(
            "resize",
            schedule
        );

        // 画面回転

        window.addEventListener(
            "orientationchange",
            function() {

                clearInputTimer();

                inputViewport = null;

                schedule();
            }
        );

        // Safariの表示領域変更

        if (window.visualViewport) {

            window.visualViewport.addEventListener(
                "resize",
                schedule
            );

        }

        // ページ復帰時

        window.addEventListener(
            "pageshow",
            schedule
        );

        schedule();

        console.log(
            "[VVOVV!] Responsive observer started."
        );
    }

    window.WowLayout = {

        BASE_WIDTH:BASE_WIDTH,

        BASE_HEIGHT:BASE_HEIGHT,

        calculate:calculate,

        update:update,

        refresh:schedule,

        isActive:function () {
            return active;
        },

        getInfo:function () {
            return Object.assign({},layout);
        },

        getWidth:function () {
            return layout.width;
        },

        getHeight:function () {
            return layout.height;
        },

        getScale:function () {
            return layout.scale;
        },

        getExtraHeight:function () {
            return layout.extraHeight;
        }
    };

    if (document.readyState === "loading") {

        document.addEventListener(
            "DOMContentLoaded",
            initialize,
            {once:true}
        );

    } else {

        initialize();

    }

    console.log(
        "[VVOVV!] Layout manager loaded."
    );

})();