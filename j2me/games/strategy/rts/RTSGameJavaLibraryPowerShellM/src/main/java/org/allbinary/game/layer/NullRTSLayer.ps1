# Generated Code Do Not Modify
# package org.allbinary.game.layer

class NullRTSLayer : NullPathFindingLayer {
    static [string] $jinterfaces = ' RTSPlayerLayerInterface '
    static [object] $NULL_RTS_LAYER = $null

    static NullRTSLayer() {
        [NullRTSLayer]::NULL_RTS_LAYER = [NullRTSLayer]::new().jinit_NullRTSLayer_0()
    }

    [void] initFields_NullRTSLayer() {
    }

    [object] jinit_NullRTSLayer_0() {
        $this.jinit_NullPathFindingLayer_0()
        $this.initFields_NullRTSLayer()
        return $this
    }
    [object] getName_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [void] processInput_1($layerManager) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
    }
    [void] initInputProcessors_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
    }
    [object] getGameNotificationHud_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getCurrentScrollSelectionForm_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [void] setCurrentScrollSelectionForm_1($currentScrollSelectionForm) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
    }
    [object] getBuildingScrollSelectionForm_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getPlayerGameInput_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [void] onEvent_1($eventObject) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
    }
    [void] onDestroyed_1($destroyedEvent) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
    }
    [void] processTick_1($allBinaryLayerManager) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
    }
    [object] getCapital_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getRTSFormInput_0() {
        return [NullRTSFormInputFactory]::getInstance_0()
        return $null
    }
    [void] add_1($sound) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
    }
    [object] getPlayerOwnedRTSLayers_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] implmentsArtificialIntelligenceCompositeInterface_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
}


