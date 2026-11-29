# Generated Code Do Not Modify
# package org.allbinary.game.combat.canvas

class CombatGameCanvas : AllBinaryGameCanvas {
    static [object] $basicLayerProcessor = $null

    static CombatGameCanvas() {
        [CombatGameCanvas]::basicLayerProcessor = [object[]]::new(0)
    }

    [void] initFields_CombatGameCanvas() {
    }
    [object] jinit_CombatGameCanvas_5($cmdListener, $gameLayerManager_l, $highScoresFactoryInterface_l, $gameInitializationInterfaceFactoryInterface_l, $buffered) {
        $this.jinit_AllBinaryGameCanvas_5($cmdListener, $gameLayerManager_l, $highScoresFactoryInterface_l, $gameInitializationInterfaceFactoryInterface_l, $buffered)
        $this.initFields_CombatGameCanvas()
        return $this
    }
    [void] CombatGameCanvas_init_0() {
        [DestroyEventCircularStaticPool]::getInstance_0().init_1($this)
        [ProgressCanvasFactory]::getInstance_0().addNormalPortion_2(50, 'Destroy Events')
    }
    [void] initApp_1($abeClientInformation) {
        $this.CombatGameCanvas_init_0()
        ([AllBinaryGameCanvas]$this).initApp_1($abeClientInformation)
    }
    [void] initConfigurablePortion_1($portion) {
        [DestroyedLayerProcessor]::init_0()
        [ProgressCanvasFactory]::getInstance_0().addNormalPortion_2($portion, 'Basic Processors')
        $features = [Features]::getInstance_0()
        $gameFeatureFactory = [GameFeatureFactory]::getInstance_0()
        if (($features.isFeature_1($gameFeatureFactory.DROPPED_ITEMS) -and $features.isFeature_1($gameFeatureFactory.DROPPED_ITEMS_FROM_DEATH))) {
            [CombatGameCanvas]::basicLayerProcessor = [object[]]::new(2)
            [CombatGameCanvas]::basicLayerProcessor[0] = [DestroyedLayerProcessor]::getInstance_0()
            [CombatGameCanvas]::basicLayerProcessor[1] = [DropLayerProcessor]::getInstance_0()
        } else {
            [CombatGameCanvas]::basicLayerProcessor = [object[]]::new(1)
            [CombatGameCanvas]::basicLayerProcessor[0] = [DestroyedLayerProcessor]::getInstance_0()
        }
    }
    [void] processPlayingGame_0() {
        ([AllBinaryGameCanvas]$this).processPlayingGame_0()
        $index = [CombatGameCanvas]::basicLayerProcessor.Length
        for (; ((--$index) -ge 0); ) {
            [CombatGameCanvas]::basicLayerProcessor[$index].process_1($this.gameLayerManager)
        }
    }
    [void] cleanupGame_0() {
        ([AllBinaryGameCanvas]$this).cleanupGame_0()
        $index = [CombatGameCanvas]::basicLayerProcessor.Length
        for (; ((--$index) -ge 0); ) {
            [CombatGameCanvas]::basicLayerProcessor[$index].getList_0().clear_0()
        }
        [GroupLayerManagerListener]::getInstance_0().clear_0()
        [GroupLayerManagerListener]::getInstance_0().log_0()
        [DestroyedEventHandler]::getInstance_0().removeAllListeners_0()
        $this.cleanupManager_0()
    }
    [void] cleanupManager_0() {
        $this.gameLayerManager.cleanup_0()
    }
}


