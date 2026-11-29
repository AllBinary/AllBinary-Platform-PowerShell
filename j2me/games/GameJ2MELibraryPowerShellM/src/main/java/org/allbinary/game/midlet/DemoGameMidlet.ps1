# Generated Code Do Not Modify
# package org.allbinary.game.midlet

class DemoGameMidlet : GameMidlet {

    [void] initFields_DemoGameMidlet() {
    }
    [object] jinit_DemoGameMidlet_1($clientInformationFactory) {
        $this.jinit_GameMidlet_1($clientInformationFactory)
        $this.initFields_DemoGameMidlet()
        return $this
    }
    [object] isContinue_0() {
        $hashtable_l = $this.getStartStateHashtable_0()
        if (((-not [JR]::isNull($hashtable_l)) -and ($hashtable_l.size_0() -gt 0))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] getHighestLevel_0() {
        return 1
        return $null
    }
    [object] createDemoGameCanvasRunnableInterface_0() {
        $this.logUtil.putF_3($this.commonStrings.NOT_IMPLEMENTED, $this, $this.commonStrings.CREATE)
        return [NullGameCanvasRunnable]::NULL_GAME_CANVAS_RUNNABLE
        return $null
    }
    [object] createGameCanvasRunnable_1($allBinaryGameLayerManager) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.commonStrings.NOT_IMPLEMENTED))
        return $null
    }
    [object] createGameCanvasRunnableInterface_0() {
        return $this.createGameCanvasRunnable_1($this.createGameLayerManager_0())
        return $null
    }
    [void] demoSetup_0() {
    }
    [void] postDemoSetup_0() {
    }
    [void] setDemo_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, 'setDemo')
        $progressCanvas = [ProgressCanvasFactory]::getInstance_0()
        $progressCanvas.start_0()
        [PrimaryThreadPool]::getInstance_0().runTask_1([DemoRunnable]::new().jinit_DemoRunnable_1($this))
    }
    [void] createGame_0() {
        $CREATE_GAME = 'createGame'
        $this.logUtil.putF_3($this.commonStrings.START, $this, $CREATE_GAME)
        $progressCanvas = [ProgressCanvasFactory]::getInstance_0()
        $progressCanvas.start_0()
        $hashtable_l = $this.getStartStateHashtable_0()
        $this.setStartStateHashtable_1([StdUtil]::getInstance_0().NULL_TABLE)
        [PrimaryThreadPool]::getInstance_0().runTask_1([CreateGameRunnable]::new().jinit_CreateGameRunnable_2($this, $hashtable_l))
        $this.logUtil.putF_3($this.commonStrings.END, $this, $CREATE_GAME)
    }
    [object] isReady_0() {
        return $true
        return $null
    }
}


