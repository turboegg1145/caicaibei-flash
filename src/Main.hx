package;

import flash.display.Sprite;
import flash.display.Shape;
import flash.events.Event;
import flash.events.MouseEvent;
import flash.filters.BlurFilter;
import flash.filters.DropShadowFilter;
import flash.media.Sound;
import flash.media.SoundChannel;
import flash.external.ExternalInterface;
import flash.Lib;

#if !no_audio
@:sound("audio.mp3")
class OriginalAudio extends Sound {}
#end

class Main extends Sprite {
    public static inline var STAGE_W:Int = 800;
    public static inline var STAGE_H:Int = 550;
    public static inline var DURATION:Float = 112.833;

    var viewport:Sprite;
    var viewportMask:Shape;
    var bgLayer:Sprite;
    var aerialLayer:Sprite;
    var worldLayer:Sprite;
    var fgLayer:Sprite;
    var overlayLayer:Sprite;
    var textLine1:Sprite;
    var textLine2:Sprite;
    var chrome:FrameChrome;

    var bgm:Sound;
    var channel:SoundChannel;
    var startTimeMs:Int = 0;
    var currentT:Float = 0.0;
    var manualSeek:Bool = false;
    var isFinished:Bool = false;
    var audioStarted:Bool = false;

    public function new() {
        super();
        VectorFont.init();

        viewport = new Sprite();
        addChild(viewport);

        viewportMask = new Shape();
        viewportMask.graphics.beginFill(0x000000);
        viewportMask.graphics.drawRect(0, 56, 800, 437);
        viewportMask.graphics.endFill();
        addChild(viewportMask);
        viewport.mask = viewportMask;

        bgLayer = new Sprite();
        aerialLayer = new Sprite();
        worldLayer = new Sprite();
        fgLayer = new Sprite();
        overlayLayer = new Sprite();
        textLine1 = new Sprite();
        textLine2 = new Sprite();

        viewport.addChild(bgLayer);
        viewport.addChild(aerialLayer);
        viewport.addChild(worldLayer);
        viewport.addChild(fgLayer);
        viewport.addChild(overlayLayer);
        viewport.addChild(textLine1);
        viewport.addChild(textLine2);

        // Pre-draw static aerial meadow & top-down Dad for buttery 30fps rotation
        aerialLayer.x = 400;
        aerialLayer.y = 275;
        aerialLayer.visible = false;
        Backgrounds.drawAerialMeadow(aerialLayer.graphics);
        Characters.drawDadTopDown(aerialLayer.graphics, -24, -64, 1.05);

        chrome = new FrameChrome();
        addChild(chrome);

        #if !no_audio
        bgm = new OriginalAudio();
        #else
        bgm = null;
        #end

        var seekParam:Dynamic = null;
        try {
            if (Lib.current.loaderInfo != null && Lib.current.loaderInfo.parameters != null) {
                seekParam = Reflect.field(Lib.current.loaderInfo.parameters, "seek");
            }
        } catch (e:Dynamic) {}

        if (seekParam != null) {
            manualSeek = true;
            currentT = Std.parseFloat(Std.string(seekParam));
            renderAt(currentT);
        } else {
            startPlayback();
        }

        try {
            if (ExternalInterface.available) {
                ExternalInterface.addCallback("seekTo", function(sec:Float):Void {
                    manualSeek = true;
                    if (channel != null) {
                        channel.stop();
                        channel = null;
                    }
                    currentT = DrawUtils.clamp(sec, 0.0, DURATION);
                    renderAt(currentT);
                });
                ExternalInterface.addCallback("getDuration", function():Float {
                    return DURATION;
                });
            }
        } catch (e:Dynamic) {}

        addEventListener(Event.ENTER_FRAME, onEnterFrame);
        if (stage != null) {
            stage.addEventListener(MouseEvent.CLICK, onStageClick);
        } else {
            addEventListener(MouseEvent.CLICK, onStageClick);
        }
    }

    function startPlayback():Void {
        manualSeek = false;
        isFinished = false;
        currentT = 0.0;
        startTimeMs = Lib.getTimer();
        if (channel != null) {
            channel.stop();
            channel = null;
        }
        if (bgm != null) {
            try {
                channel = bgm.play(0, 0);
                audioStarted = (channel != null);
            } catch (e:Dynamic) {
                audioStarted = false;
            }
        } else {
            audioStarted = false;
        }
        renderAt(0.0);
    }

    function onStageClick(e:MouseEvent):Void {
        if (manualSeek) return;
        if (isFinished) {
            startPlayback();
        } else if (!audioStarted && bgm != null) {
            try {
                channel = bgm.play(currentT * 1000.0, 0);
                audioStarted = (channel != null);
            } catch (err:Dynamic) {}
        }
    }

    function onEnterFrame(e:Event):Void {
        if (manualSeek) return;

        if (!isFinished) {
            if (channel != null && channel.position > 0) {
                currentT = channel.position / 1000.0;
            } else {
                currentT = (Lib.getTimer() - startTimeMs) / 1000.0;
            }
            if (currentT >= DURATION) {
                currentT = DURATION;
                isFinished = true;
            }
        }
        renderAt(currentT);
    }

    function resetLayers():Void {
        bgLayer.graphics.clear();
        bgLayer.filters = [];
        bgLayer.x = 0; bgLayer.y = 0; bgLayer.scaleX = 1; bgLayer.scaleY = 1;

        aerialLayer.visible = false;

        worldLayer.graphics.clear();
        worldLayer.filters = [];
        worldLayer.x = 0; worldLayer.y = 0; worldLayer.scaleX = 1; worldLayer.scaleY = 1; worldLayer.rotation = 0;

        fgLayer.graphics.clear();
        fgLayer.filters = [];
        fgLayer.x = 0; fgLayer.y = 0; fgLayer.scaleX = 1; fgLayer.scaleY = 1; fgLayer.rotation = 0;

        overlayLayer.graphics.clear();
        overlayLayer.filters = [];

        textLine1.graphics.clear();
        textLine1.filters = [];
        textLine1.x = 0; textLine1.y = 0; textLine1.alpha = 1;

        textLine2.graphics.clear();
        textLine2.filters = [];
        textLine2.x = 0; textLine2.y = 0; textLine2.alpha = 1;
    }

    public function renderAt(t:Float):Void {
        resetLayers();
        chrome.update(t);

        if (t < 7.10) {
            renderScene1Intro(t);
        } else if (t < 14.00) {
            renderScene2DadSleeping(t);
        } else if (t < 32.10) {
            renderScene3AerialCircling(t);
        } else if (t < 50.00) {
            renderScene4SideHeli(t);
        } else if (t < 52.55) {
            renderScene5PigPoop(t);
        } else if (t < 54.95) {
            renderScene6PigLaugh(t);
        } else if (t < 56.95) {
            renderScene7PoopFalling(t);
        } else if (t < 59.95) {
            renderScene8SplatWakeup(t);
        } else if (t < 68.70) {
            renderScene9DadSniffing(t);
        } else if (t < 70.10) {
            renderScene10HeliEscape(t);
        } else if (t < 77.40) {
            renderScene11DadAngryCallsWandou(t);
        } else if (t < 84.80) {
            renderScene12WandouBushes(t);
        } else if (t < 89.00) {
            renderScene13ElephantWalk(t);
        } else if (t < 96.50) {
            renderScene14StompClimax(t);
        } else {
            renderScene15EndingCredits(t);
        }

        if (isFinished && !manualSeek) {
            overlayLayer.graphics.lineStyle(1.5, 0xFFFFFF, 0.75);
            overlayLayer.graphics.beginFill(0x141828, 0.72);
            overlayLayer.graphics.drawRoundRect(666, 444, 118, 36, 12, 12);
            overlayLayer.graphics.endFill();
            overlayLayer.graphics.lineStyle();
            VectorFont.drawText(overlayLayer.graphics, "点击重播", 725, 452, 20, 0xFFF2A0, 1.0, "center");
        }
    }

    // =========================================================================
    // SCENE 1 (0.00 - 7.10s): Rich Royal-Blue Title Card & Meadow Reveal
    // =========================================================================
    function renderScene1Intro(t:Float):Void {
        Backgrounds.drawMeadow(bgLayer.graphics, 152.0, t, false);

        // Deep indigo-blue translucent veil matching original intro tint
        var veilAlpha = 0.80 * (1.0 - DrawUtils.norm(t, 6.20, 7.00));
        if (veilAlpha > 0.005) {
            overlayLayer.graphics.beginFill(0x222B9E, veilAlpha);
            overlayLayer.graphics.drawRect(0, 56, 800, 437);
            overlayLayer.graphics.endFill();
        }

        if (t < 4.70) {
            var enterU = DrawUtils.easeOutCubic(DrawUtils.norm(t, 0.0, 0.40));
            var exitU = DrawUtils.easeInCubic(DrawUtils.norm(t, 3.90, 4.65));
            var blurX = (1.0 - enterU) * 42.0 + exitU * 76.0;
            var alpha = enterU * (1.0 - exitU);
            if (alpha > 0.01) {
                VectorFont.drawText(textLine1.graphics, "豌豆笑传之踩踩背", 400, 174, 66, 0xFFFFFF, 1.0, "center", 2.0, 1.2, 0xFFFFFF);
                textLine1.alpha = alpha;
                var flt:Array<flash.filters.BitmapFilter> = [new DropShadowFilter(3, 45, 0x060E38, 0.85, 6, 6, 1.2)];
                if (blurX > 1.0) flt.push(new BlurFilter(blurX, 2, 2));
                textLine1.filters = flt;
            }
        }

        if (t >= 0.45 && t < 5.60) {
            var enterU = DrawUtils.easeOutCubic(DrawUtils.norm(t, 0.45, 0.95));
            var exitU = DrawUtils.easeInCubic(DrawUtils.norm(t, 4.85, 5.55));
            var blurX = (1.0 - enterU) * 40.0 + exitU * 76.0;
            var alpha = enterU * (1.0 - exitU);
            if (alpha > 0.01) {
                VectorFont.drawText(textLine2.graphics, "动画制作：栗瑞明   QQ：308086470", 400, 358, 29, 0xF8FAFF, 1.0, "center", 0.5, 0.5, 0xF8FAFF);
                textLine2.alpha = alpha;
                var flt:Array<flash.filters.BitmapFilter> = [new DropShadowFilter(2, 45, 0x060E38, 0.8, 4, 4, 1.0)];
                if (blurX > 1.0) flt.push(new BlurFilter(blurX, 2, 2));
                textLine2.filters = flt;
            }
        }
    }

    // =========================================================================
    // SCENE 2 (7.10 - 14.00s): Dad Sleeping & Snoring on Mat (Full bold scale!)
    // =========================================================================
    function renderScene2DadSleeping(t:Float):Void {
        Backgrounds.drawMeadow(bgLayer.graphics, 152.0, t, false);
        var snoreAmp = AudioEnvelope.getLevel(t);
        var snorePhase = t * 2.8 + snoreAmp * 1.4;
        Characters.drawDadFull(
            worldLayer.graphics,
            445, 386, 1.56,
            "sleep",
            snorePhase,
            false, 0.0,
            "sleep", 0, 0,
            "smile", 0,
            false
        );
    }

    // =========================================================================
    // SCENE 3 (14.00 - 32.10s): Top-Down Aerial Camera — Pig Circling Dad!
    // =========================================================================
    function renderScene3AerialCircling(t:Float):Void {
        aerialLayer.visible = true;
        var lt = t - 14.00;

        if (lt < 7.8) {
            var u = DrawUtils.easeOutCubic(lt / 7.8);
            aerialLayer.rotation = DrawUtils.lerp(-11.0, -14.0, u);
            aerialLayer.scaleX = aerialLayer.scaleY = DrawUtils.lerp(1.06, 0.96, u);
            aerialLayer.x = 400;
            aerialLayer.y = 275;

            var pigX = DrawUtils.lerp(408, 428, u);
            var pigY = DrawUtils.lerp(665, 345, u);
            var pigScale = DrawUtils.lerp(2.15, 1.08, u);
            var pigRot = DrawUtils.lerp(0.0, -16.0, u);

            worldLayer.x = pigX;
            worldLayer.y = pigY;
            worldLayer.rotation = pigRot;
            Characters.drawPigTopDown(worldLayer.graphics, 0, 0, pigScale, t * 26.0, t * 14.0);
        } else {
            var u = (lt - 7.8) / (18.1 - 7.8);
            var worldDeg = -14.0 - u * 350.0;
            var worldZoom = 0.96 - 0.14 * Math.sin(u * Math.PI);
            aerialLayer.rotation = worldDeg;
            aerialLayer.scaleX = aerialLayer.scaleY = worldZoom;
            aerialLayer.x = 400;
            aerialLayer.y = 275;

            var orbitAngle = Math.PI * 0.52 + u * Math.PI * 1.95;
            var orbitRx = 142.0 * (1.0 - 0.18 * Math.sin(u * Math.PI));
            var orbitRy = 112.0 * (1.0 - 0.18 * Math.sin(u * Math.PI));
            var pigX = 400 + Math.cos(orbitAngle) * orbitRx;
            var pigY = 275 + Math.sin(orbitAngle) * orbitRy;
            var pigScale = DrawUtils.lerp(1.05, 0.80, Math.sin(u * Math.PI * 0.7));
            var headingDeg = (orbitAngle + Math.PI) * 180.0 / Math.PI;

            worldLayer.x = pigX;
            worldLayer.y = pigY;
            worldLayer.rotation = headingDeg;
            Characters.drawPigTopDown(worldLayer.graphics, 0, 0, pigScale, t * 28.0, t * 15.0);
        }
    }

    // =========================================================================
    // SCENE 4 (32.10 - 50.00s): Wide Side View — Pig Helicopter Over Dad
    // =========================================================================
    function renderScene4SideHeli(t:Float):Void {
        Backgrounds.drawMeadow(bgLayer.graphics, 272.0, t, true);

        var snorePhase = t * 2.6;
        Characters.drawDadFull(
            worldLayer.graphics,
            408, 424, 0.72,
            "sleep",
            snorePhase,
            false, 0.0,
            "sleep", 0, 0,
            "smile", 0,
            false
        );

        if (t >= 33.2) {
            var hx:Float = 860;
            var hy:Float = 95;
            var hs:Float = 0.28;
            var facingRight:Bool = false;
            var tiltDeg:Float = 0.0;

            if (t < 39.2) {
                // Swoop diagonally from top-right through blue sky down near Dad
                var u = DrawUtils.easeInOutQuad(DrawUtils.norm(t, 33.2, 39.2));
                hx = DrawUtils.lerp(855, 505, u);
                hy = DrawUtils.lerp(92, 232, u * u);
                hs = DrawUtils.lerp(0.26, 0.30, u);
                tiltDeg = -14.0 * (1.0 - u);
            } else if (t < 41.2) {
                // Dip & hover inspecting Dad closely
                var u = DrawUtils.norm(t, 39.2, 41.2);
                hx = 505 - u * 18;
                hy = DrawUtils.lerp(232, 274, Math.sin(u * Math.PI * 0.85)) + Math.sin(u * Math.PI * 3.0) * 5.0;
                hs = 0.30;
                tiltDeg = 4.0 * Math.sin(u * Math.PI * 2.0);
            } else if (t < 44.8) {
                // Climb diagonally up-left
                var u = DrawUtils.easeInOutQuad(DrawUtils.norm(t, 41.2, 44.8));
                hx = DrawUtils.lerp(487, 275, u);
                hy = DrawUtils.lerp(255, 140, u);
                hs = 0.29;
                tiltDeg = -12.0 * Math.sin(u * Math.PI);
            } else if (t < 45.6) {
                var u = DrawUtils.norm(t, 44.8, 45.6);
                hx = 275;
                hy = 140 + Math.sin(u * Math.PI) * 5.0;
                facingRight = (u >= 0.5);
                hs = 0.29;
            } else if (t < 47.4) {
                var u = DrawUtils.easeInOutQuad(DrawUtils.norm(t, 45.6, 47.4));
                hx = DrawUtils.lerp(275, 468, u);
                hy = 140 + Math.sin(u * Math.PI) * 8.0;
                facingRight = true;
                hs = 0.29;
                tiltDeg = 8.0 * Math.sin(u * Math.PI);
            } else {
                var u = DrawUtils.easeOutCubic(DrawUtils.norm(t, 47.4, 48.8));
                hx = DrawUtils.lerp(468, 374, u);
                hy = 140 + Math.sin((t - 47.4) * 5.0) * 3.5;
                facingRight = false;
                hs = 0.29;
            }

            fgLayer.x = hx;
            fgLayer.y = hy;
            fgLayer.rotation = tiltDeg;
            Characters.drawPigSide(fgLayer.graphics, 0, 0, hs, facingRight, t * 28.0, t * 14.0, 0.0);
        }
    }

    // =========================================================================
    // SCENE 5 (50.00 - 52.55s): Close-Up Side View — Pig Pooping!
    // =========================================================================
    function renderScene5PigPoop(t:Float):Void {
        Backgrounds.drawSkyClose(bgLayer.graphics, t);
        var lt = t - 50.00;
        var bobY = Math.sin(lt * 5.5) * 6.0;
        var poopProg = DrawUtils.norm(lt, 0.15, 1.35) + DrawUtils.norm(lt, 1.35, 2.05) * 1.25;
        Characters.drawPigSide(
            worldLayer.graphics,
            318, 286 + bobY, 1.56,
            false,
            t * 26.0,
            t * 14.0,
            poopProg
        );
    }

    // =========================================================================
    // SCENE 6 (52.55 - 54.95s): Close-Up Front View — Pig Laughing Hysterically!
    // =========================================================================
    function renderScene6PigLaugh(t:Float):Void {
        Backgrounds.drawSkyClose(bgLayer.graphics, t * 1.4);
        var lt = t - 52.55;
        Characters.drawPigFrontLaugh(worldLayer.graphics, 400, 298, 1.22, t * 28.0, lt);
    }

    // =========================================================================
    // SCENE 7 (54.95 - 56.95s): Poop Plummeting Against Soft-Blurred Speed Lines
    // =========================================================================
    function renderScene7PoopFalling(t:Float):Void {
        Backgrounds.drawVerticalSpeedLines(bgLayer.graphics, t);
        // Authentic horizontal Flash motion blur softening vertical streak bands!
        bgLayer.filters = [new BlurFilter(14, 2, 2)];

        var u = DrawUtils.norm(t, 54.95, 56.95);
        var px = 355 + Math.sin(u * 9.0) * 26.0 + u * 65.0;
        var py = DrawUtils.lerp(130, 535, DrawUtils.easeInCubic(u * 0.85) + u * 0.25);
        Characters.drawFallingTurd(worldLayer.graphics, px, py, 1.62, Math.sin(t * 22.0));
    }

    // =========================================================================
    // SCENE 8 (56.95 - 59.95s): Close-Up Dad's Head — SPLAT & Confused Blinking!
    // =========================================================================
    function renderScene8SplatWakeup(t:Float):Void {
        Backgrounds.drawMeadow(bgLayer.graphics, 152.0, t, false);
        var lt = t - 56.95;

        if (lt < 0.14) {
            Characters.drawDadCloseup(worldLayer.graphics, 375, 422, 1.24, "sleep", 0, 0, "smile", false);
            var dropY = DrawUtils.lerp(80, 265, lt / 0.14);
            Characters.drawFallingTurd(fgLayer.graphics, 365, dropY, 1.35, 0.0);
        } else if (lt < 0.36) {
            Characters.drawDadCloseup(worldLayer.graphics, 375, 422, 1.24, "sleep", 0, 0, "smile", false);
            var burstS = 0.88 + 0.35 * Math.sin(((lt - 0.14) / 0.22) * Math.PI);
            DrawUtils.drawStarburst(fgLayer.graphics, 368, 286, 270 * burstS, 155 * burstS, 125 * burstS, 68 * burstS, 11, 0xF6F6F6, 0x1A1A1A, 2.2, 0.2);
            Characters.drawFallingTurd(fgLayer.graphics, 365, 175 + (lt - 0.14) * 320, 1.28, 0.0);
        } else {
            var isBlink = (t >= 58.32 && t <= 58.50) || (t >= 58.92 && t <= 59.10) || (t >= 59.52 && t <= 59.66);
            var eyeMode = isBlink ? "blink" : "wide";
            var px = (t > 58.95) ? 0.35 : -0.15;
            var py = -0.72;
            Characters.drawDadCloseup(worldLayer.graphics, 375, 422, 1.24, eyeMode, px, py, "frown", true);
        }
    }

    // =========================================================================
    // SCENE 9 (59.95 - 68.70s): Dad Props Up, Sniffs, Calls "臭皮？", Looks Up!
    // =========================================================================
    function renderScene9DadSniffing(t:Float):Void {
        Backgrounds.drawMeadow(bgLayer.graphics, 265.0, t, false);
        var lvl = AudioEnvelope.getLevel(t);

        if (t < 60.45) {
            Characters.drawDadFull(worldLayer.graphics, 442, 396, 1.12, "sleep", 0, false, 0, "wide", 0, -0.5, "frown", 0, true);
        } else if (t < 60.72) {
            var u = DrawUtils.norm(t, 60.45, 60.72);
            Characters.drawDadFull(worldLayer.graphics, 442, 396, 1.12, "propped", 0, false, 0, "wide", 0, 0, "frown", 0, true);
            worldLayer.filters = [new BlurFilter(0, (1.0 - u) * 24.0, 2)];
        } else if (t < 63.75) {
            var talkOpen = (t >= 61.3 && t <= 63.4) ? DrawUtils.clamp(lvl * 1.8, 0.0, 1.0) : 0.0;
            Characters.drawDadFull(worldLayer.graphics, 442, 396, 1.12, "propped", 0, false, 0, "wide", -0.2, -0.2, talkOpen > 0.18 ? "talk" : "frown", talkOpen, true);
            if (t >= 60.95 && t <= 63.65) {
                DrawUtils.drawSpeechBubble(fgLayer.graphics, 255, 162, 114, 36, 338, 232, "怎么有股臭味啊？", 19, 1.05, 0.22);
            }
        } else if (t < 65.45) {
            var talkOpen = (t >= 64.1 && t <= 65.1) ? DrawUtils.clamp(lvl * 1.6, 0.0, 1.0) : 0.0;
            Characters.drawDadFull(worldLayer.graphics, 442, 396, 1.12, "propped", 0, true, 0, "wide", -0.1, -0.1, talkOpen > 0.18 ? "talk" : "frown", talkOpen, true);
            if (t >= 64.0 && t <= 65.35) {
                DrawUtils.drawSpeechBubble(fgLayer.graphics, 610, 206, 68, 30, 520, 252, "臭皮？", 19, 2.35, 0.24);
            }
        } else if (t < 67.25) {
            var talkOpen = (t >= 65.7 && t <= 66.6) ? DrawUtils.clamp(lvl * 1.6, 0.0, 1.0) : 0.0;
            Characters.drawDadFull(worldLayer.graphics, 442, 396, 1.12, "propped", 0, false, 0, "wide", -0.2, 0.0, talkOpen > 0.18 ? "talk" : "frown", talkOpen, true);
            if (t >= 65.6 && t <= 66.85) {
                DrawUtils.drawSpeechBubble(fgLayer.graphics, 350, 166, 68, 30, 368, 235, "臭皮？", 19, 1.45, 0.24);
            }
        } else {
            var u = DrawUtils.easeOutCubic(DrawUtils.norm(t, 67.55, 68.15));
            var tilt = u * 0.72;
            Characters.drawDadFull(worldLayer.graphics, 442, 396, 1.12, "propped", 0, false, tilt, "wide", 0.0, -0.5, "frown", 0, true);
        }
    }

    // =========================================================================
    // SCENE 10 (68.70 - 70.10s): Sky Cutaway — Pig Helicopter Escaping!
    // =========================================================================
    function renderScene10HeliEscape(t:Float):Void {
        Backgrounds.drawSkyClose(bgLayer.graphics, t * 1.5);
        var u = DrawUtils.norm(t, 68.70, 70.10);
        // Matches original: pig faces LEFT while zooming diagonally up-right away from Dad!
        var hx = DrawUtils.lerp(290, 650, u);
        var hy = DrawUtils.lerp(310, 145, u);
        var hs = DrawUtils.lerp(0.52, 0.40, u);
        worldLayer.x = hx;
        worldLayer.y = hy;
        worldLayer.rotation = -14.0;
        Characters.drawPigSide(worldLayer.graphics, 0, 0, hs, false, t * 30.0, t * 16.0, 0.0);
    }

    // =========================================================================
    // SCENE 11 (70.10 - 77.40s): Dad Angry at Sky, Then Calls Wandou!
    // =========================================================================
    function renderScene11DadAngryCallsWandou(t:Float):Void {
        Backgrounds.drawMeadow(bgLayer.graphics, 265.0, t, false);
        var lvl = AudioEnvelope.getLevel(t);

        if (t < 73.35) {
            var talkOpen = (t >= 70.2 && t <= 72.7) ? DrawUtils.clamp(lvl * 2.2, 0.0, 1.0) : 0.0;
            Characters.drawDadFull(worldLayer.graphics, 442, 396, 1.12, "propped", 0, false, 0.72, "wide", 0.0, -0.45, talkOpen > 0.16 ? "talk" : "frown", talkOpen, true);
            if (t >= 70.20 && t <= 73.15) {
                DrawUtils.drawSpeechBubble(fgLayer.graphics, 212, 188, 176, 36, 344, 248, "哼！我就知道是他放的臭屁！", 19, 0.58, 0.18);
            }
        } else {
            var dropU = DrawUtils.easeOutCubic(DrawUtils.norm(t, 73.35, 73.65));
            var tilt = (1.0 - dropU) * 0.72;
            var talkOpen = (t >= 73.9 && t <= 76.3) ? DrawUtils.clamp(lvl * 1.8, 0.0, 1.0) : 0.0;
            Characters.drawDadFull(worldLayer.graphics, 442, 396, 1.12, "propped", 0, false, tilt, "wide", -0.25, 0.0, talkOpen > 0.18 ? "talk" : "frown", talkOpen, true);
            if (t >= 73.75 && t <= 77.25) {
                DrawUtils.drawSpeechBubble(fgLayer.graphics, 212, 174, 180, 36, 342, 244, "豌豆！过来给老爸我踩踩背！", 19, 0.65, 0.18);
            }
        }
    }

    // =========================================================================
    // SCENE 12 (77.40 - 84.80s): Wandou Pops Up From Lush Green Bushes!
    // =========================================================================
    function renderScene12WandouBushes(t:Float):Void {
        Backgrounds.drawMeadow(bgLayer.graphics, 174.0, t, false);
        var lt = t - 77.40;
        var lvl = AudioEnvelope.getLevel(t);

        var popU = DrawUtils.easeOutCubic(DrawUtils.norm(lt, 0.0, 0.45));
        var wy = DrawUtils.lerp(450, 206, popU);
        var talkOpen = (t >= 78.0 && t <= 83.85) ? DrawUtils.clamp(lvl * 1.9, 0.0, 1.0) : 0.0;
        var blink = (t >= 80.15 && t <= 80.28) || (t >= 84.15 && t <= 84.30);

        Characters.drawWandou(worldLayer.graphics, 376, wy, 1.18, talkOpen, blink);
        if (popU < 0.98) {
            worldLayer.filters = [new BlurFilter(0, (1.0 - popU) * 44.0, 2)];
        }

        Backgrounds.drawWandouBushesFront(fgLayer.graphics, t);

        if (t >= 78.00 && t <= 83.90) {
            DrawUtils.drawSpeechBubble(
                fgLayer.graphics,
                465, 412, 305, 34,
                464, 314,
                "我现在有事呢，我给你介绍个新朋友，让他给你踩踩背吧。",
                18, -1.55, 0.12
            );
        }
    }

    // =========================================================================
    // SCENE 13 (84.80 - 89.00s): Blue Elephant Walking In Over Green Speed Lines!
    // =========================================================================
    function renderScene13ElephantWalk(t:Float):Void {
        Backgrounds.drawGreenSpeedLines(bgLayer.graphics, t);
        var lt = t - 84.80;
        var lvl = AudioEnvelope.getLevel(t);

        if (lt < 3.92) {
            var ex = DrawUtils.lerp(272, 326, lt / 3.92);
            var talkOpen = DrawUtils.clamp(lvl * 1.8, 0.0, 1.0);
            Characters.drawElephant(worldLayer.graphics, ex, 318, 1.24, lt * 9.5, talkOpen, false);

            if (lt >= 0.18) {
                DrawUtils.drawSpeechBubble(
                    fgLayer.graphics,
                    575, 148, 174, 34,
                    456, 206,
                    "老爷爷！我给你踩背来啦！",
                    19, 2.52, 0.18
                );
            }
        } else {
            var u = DrawUtils.norm(lt, 3.92, 4.20);
            var ey = DrawUtils.lerp(318, -90, u);
            Characters.drawElephant(worldLayer.graphics, 326, ey, 1.24, 0.5, 0.4, false);
            worldLayer.filters = [new BlurFilter(4, 48.0, 2)];
        }
    }

    // =========================================================================
    // SCENE 14 (89.00 - 96.50s): Massive Close-Up Elephant Stomp + Smooth Zoom Out!
    // =========================================================================
    function renderScene14StompClimax(t:Float):Void {
        var zoomU = DrawUtils.easeInOutQuad(DrawUtils.norm(t, 93.75, 95.60));
        var camScale = DrawUtils.lerp(1.0, 0.44, zoomU);

        var isDrop = (t < 89.20);
        var isJumpAir = (t >= 90.85 && t < 91.50);
        var isImpactFlash = (t >= 89.20 && t < 89.29) || (t >= 91.50 && t < 91.62);
        var isStomped = (!isDrop && !isJumpAir);

        var shakeX:Float = 0.0;
        var shakeY:Float = 0.0;
        if (isStomped && t < 95.55) {
            var screamLvl = AudioEnvelope.getLevel(t);
            var amp = (isImpactFlash ? 14.0 : 6.0) * (0.4 + screamLvl * 1.2) * camScale;
            shakeX = Math.sin(t * 95.0) * amp;
            shakeY = Math.cos(t * 112.0) * amp * 0.8;
        }

        var horizonY = DrawUtils.lerp(195.0, 328.0, zoomU);
        Backgrounds.drawMeadow(bgLayer.graphics, horizonY, t, false);
        bgLayer.x = shakeX * 0.4;
        bgLayer.y = shakeY * 0.4;

        // Big bold close-up framing matching original 14a/14b/14c/14d!
        var pivotX = DrawUtils.lerp(348, 432, zoomU);
        var pivotY = DrawUtils.lerp(424, 432, zoomU);
        worldLayer.x = pivotX + shakeX;
        worldLayer.y = pivotY + shakeY;
        worldLayer.scaleX = worldLayer.scaleY = camScale;

        var dadScale = 1.78;
        var eleScale = 2.08;
        // Elephant feet sit at eleY + 150*eleScale; align soles cleanly atop Dad's squashed back (y = +8)!
        var eleX = 76.0;
        var eleStandY = 8.0 - 150.0 * eleScale; // = -304!

        if (isStomped) {
            Characters.drawDadFull(
                worldLayer.graphics,
                0, 0, dadScale,
                "squashed",
                0, false, 0,
                "squashed", 0, 0,
                "scream", 1.0,
                true
            );
        } else {
            Characters.drawDadFull(
                worldLayer.graphics,
                0, 0, dadScale,
                isDrop ? "propped" : "sleep",
                0, false, 0,
                "wide", 0.0, -0.4,
                "frown", 0,
                true
            );
        }

        if (isDrop) {
            var u = DrawUtils.easeInCubic(DrawUtils.norm(t, 89.00, 89.20));
            var ey = DrawUtils.lerp(-580, eleStandY, u);
            fgLayer.x = pivotX;
            fgLayer.y = pivotY;
            fgLayer.scaleX = fgLayer.scaleY = camScale;
            Characters.drawElephant(fgLayer.graphics, eleX, ey, eleScale, 0.3, 0.2, true);
            fgLayer.filters = [new BlurFilter(4, 42.0, 2)];
        } else if (isJumpAir) {
            var u = DrawUtils.norm(t, 90.85, 91.50);
            var jumpH = Math.sin(u * Math.PI) * 215.0;
            Characters.drawElephant(worldLayer.graphics, eleX, eleStandY - jumpH, eleScale, 0.4, 0.2, true);
        } else {
            var bounce = isImpactFlash ? 8.0 : Math.sin(t * 24.0) * 2.5;
            Characters.drawElephant(worldLayer.graphics, eleX, eleStandY + bounce, eleScale, 0.0, 0.25, true);
        }

        if (isImpactFlash) {
            DrawUtils.drawStarburst(worldLayer.graphics, 48, 8, 340, 110, 150, 44, 12, 0xF8F8F8, 0x1A1A1A, 2.4, 0.15);
        }

        if (isStomped) {
            DrawUtils.drawSpeechBubble(
                worldLayer.graphics,
                -175, -280, 92, 46,
                -152, -162,
                "啊！！！！",
                32, 1.52, 0.22
            );
        }

        if (t >= 95.85) {
            var fadeU = DrawUtils.norm(t, 95.85, 96.50);
            overlayLayer.graphics.beginFill(0x142AC0, fadeU * 0.78);
            overlayLayer.graphics.drawRect(0, 56, 800, 437);
            overlayLayer.graphics.endFill();
        }
    }

    // =========================================================================
    // SCENE 15 (96.50 - 112.83s): Royal-Blue Ending Credits Over Frozen Finale
    // =========================================================================
    function renderScene15EndingCredits(t:Float):Void {
        Backgrounds.drawMeadow(bgLayer.graphics, 328.0, 96.5, false);
        worldLayer.x = 432;
        worldLayer.y = 432;
        worldLayer.scaleX = worldLayer.scaleY = 0.44;
        var dadScale = 1.78;
        var eleScale = 2.08;
        var eleStandY = 8.0 - 150.0 * eleScale;
        Characters.drawDadFull(worldLayer.graphics, 0, 0, dadScale, "squashed", 0, false, 0, "squashed", 0, 0, "scream", 1.0, true);
        Characters.drawElephant(worldLayer.graphics, 76.0, eleStandY, eleScale, 0.0, 0.25, true);
        DrawUtils.drawSpeechBubble(worldLayer.graphics, -175, -280, 92, 46, -152, -162, "啊！！！！", 32, 1.52, 0.22);

        overlayLayer.graphics.beginFill(0x142AC0, 0.78);
        overlayLayer.graphics.drawRect(0, 56, 800, 437);
        overlayLayer.graphics.endFill();

        // Bold large white credits matching original typography & staging
        drawCreditSlide(t, 96.60, 97.25, 99.10, 99.65,
            "动画制作：", 265, 152, 54,
            "栗瑞明", 518, 250, 56
        );
        drawCreditSlide(t, 99.95, 100.60, 102.35, 102.95,
            "动画配音：", 240, 156, 52,
            "奚文欣   栗瑞明", 495, 252, 52
        );
        drawCreditSlide(t, 103.80, 104.45, 106.70, 107.30,
            "欢迎登录我的空间", 375, 158, 54,
            "敬请欣赏更多精采动画", 420, 252, 54
        );
        drawCreditSlide(t, 108.10, 108.75, 111.15, 111.75,
            "河北怀来职教中心", 375, 162, 54,
            "2011年4月20日", 460, 254, 54
        );
    }

    function drawCreditSlide(
        t:Float,
        tIn0:Float, tIn1:Float, tOut0:Float, tOut1:Float,
        s1:String, x1:Float, y1:Float, sz1:Float,
        s2:String, x2:Float, y2:Float, sz2:Float
    ):Void {
        if (t < tIn0 || t > tOut1) return;

        var inU = DrawUtils.easeOutCubic(DrawUtils.norm(t, tIn0, tIn1));
        var outU = DrawUtils.easeInCubic(DrawUtils.norm(t, tOut0, tOut1));

        var off1 = (1.0 - inU) * -520.0 + outU * 560.0;
        var off2 = (1.0 - inU) * 520.0 + outU * -560.0;

        var blur = (1.0 - inU) * 58.0 + outU * 64.0;
        var alpha = inU * (1.0 - outU);
        if (alpha <= 0.01) return;

        VectorFont.drawText(textLine1.graphics, s1, x1 + off1, y1, sz1, 0xFFFFFF, 1.0, "center", 1.5, 1.0, 0xFFFFFF);
        textLine1.alpha = alpha;

        VectorFont.drawText(textLine2.graphics, s2, x2 + off2, y2, sz2, 0xFFFFFF, 1.0, "center", 1.5, 1.0, 0xFFFFFF);
        textLine2.alpha = alpha;

        var flt1:Array<flash.filters.BitmapFilter> = [new DropShadowFilter(3, 45, 0x050C40, 0.85, 5, 5, 1.2)];
        var flt2:Array<flash.filters.BitmapFilter> = [new DropShadowFilter(3, 45, 0x050C40, 0.85, 5, 5, 1.2)];
        if (blur > 1.0) {
            flt1.push(new BlurFilter(blur, 2, 2));
            flt2.push(new BlurFilter(blur, 2, 2));
        }
        textLine1.filters = flt1;
        textLine2.filters = flt2;
    }

    public static function main():Void {
        Lib.current.addChild(new Main());
    }
}
