# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class DemoGameBehavior : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static DemoGameBehavior() {
        [DemoGameBehavior]::instance = [DemoGameBehavior]::new().jinit_DemoGameBehavior_0()
    }

    [void] initFields_DemoGameBehavior() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }

    [object] jinit_DemoGameBehavior_0() {
        $this.jinit_JObject_0()
        $this.initFields_DemoGameBehavior()
        return $this
    }
    static [object] getInstance_0() {
        return [DemoGameBehavior]::instance
        return $null
    }
    [void] init_0() {
    }
    [void] pause_1($allBinaryGameCanvas) {
    }
    [void] unPause_1($allBinaryGameCanvas) {
    }
    [void] updateTouch_1($allBinaryGameCanvas) {
    }
    [void] updateScreenButtonPaintable_1($allBinaryGameCanvas) {
        $allBinaryGameCanvas.setTouchPaintableP_1([NullPaintable]::getInstance_0())
    }
    [void] setGameState_1($allBinaryGameCanvas) {
    }
    [void] removeAllGameKeyInputListeners_1($allBinaryGameCanvas) {
    }
    [void] updateEndGameProcessor_1($allBinaryGameCanvas) {
    }
    [void] buildGame_1($allBinaryGameCanvas) {
    }
    [void] run_1($allBinaryGameCanvas) {
        $commonStrings = [CommonStrings]::getInstance_0()
        $this.logUtil.putF_3([GameTypeFactory]::getInstance_0().BOT.toString_0(), $this, $commonStrings.RUN)
    }
    [void] setHighScore_6($abeClientInformation, $allBinaryGameCanvas, $name, $score, $autoSubmit, $isLast) {
    }
}


