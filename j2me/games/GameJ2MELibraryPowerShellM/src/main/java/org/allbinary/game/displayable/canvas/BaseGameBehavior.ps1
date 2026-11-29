# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class BaseGameBehavior : DemoGameBehavior {
    static [object] $instanceC = $null

    static BaseGameBehavior() {
        [BaseGameBehavior]::instanceC = [BaseGameBehavior]::new().jinit_BaseGameBehavior_0()
    }

    [void] initFields_BaseGameBehavior() {
    }

    [object] jinit_BaseGameBehavior_0() {
        $this.jinit_DemoGameBehavior_0()
        $this.initFields_BaseGameBehavior()
        return $this
    }
    static [object] getInstance_0() {
        return [BaseGameBehavior]::instanceC
        return $null
    }
    [void] init_0() {
        $gameAdState = [GameAdStateFactory]::getInstance_0().getCurrentInstance_0()
        $gameAdState.playingAdState_0()
    }
    [void] pause_1($allBinaryGameCanvas) {
        $features = [Features]::getInstance_0()
        if ($features.isDefault_1([OpenGLFeatureFactory]::getInstance_0().OPENGL_AS_GAME_THREAD)) {
            $currentDisplayableFactory = [CurrentDisplayableFactory]::getInstance_0()
            $currentDisplayableFactory.setRunnable_1($allBinaryGameCanvas.gamePauseRunnable)
        }
    }
    [void] unPause_1($allBinaryGameCanvas) {
        if ([Features]::getInstance_0().isDefault_1([OpenGLFeatureFactory]::getInstance_0().OPENGL_AS_GAME_THREAD)) {
            $currentDisplayableFactory = [CurrentDisplayableFactory]::getInstance_0()
            $currentDisplayableFactory.setRunnable_1($allBinaryGameCanvas.gameRunnable)
            $currentDisplayableFactory.setDisplayable_1($allBinaryGameCanvas)
        }
    }
    [void] updateTouch_1($allBinaryGameCanvas) {
        $allBinaryGameCanvas.updateTouch2_0()
    }
    [void] updateScreenButtonPaintable_1($allBinaryGameCanvas) {
        $allBinaryGameCanvas.updateScreenButtonPaintable2_0()
    }
    [void] setGameState_1($allBinaryGameCanvas) {
        $allBinaryGameCanvas.updateGameState_0()
    }
    [void] removeAllGameKeyInputListeners_1($allBinaryGameCanvas) {
        $allBinaryGameCanvas.removeAllGameKeyInputListeners2_0()
    }
    [void] updateEndGameProcessor_1($allBinaryGameCanvas) {
        $allBinaryGameCanvas.updateEndGameProcessor2_0()
    }
    [void] buildGame_1($allBinaryGameCanvas) {
        $allBinaryGameCanvas.buildGame2_0()
    }
    [void] run_1($allBinaryGameCanvas) {
        $allBinaryGameCanvas.run2_0()
    }
    [void] setHighScore_6($abeClientInformation, $allBinaryGameCanvas, $name, $score, $autoSubmit, $isLast) {
        $allBinaryGameCanvas.setHighScore2_5($abeClientInformation, $name, $score, $autoSubmit, $isLast)
    }
}


