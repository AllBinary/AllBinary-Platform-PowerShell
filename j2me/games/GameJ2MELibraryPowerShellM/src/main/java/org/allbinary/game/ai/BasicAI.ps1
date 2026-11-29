# Generated Code Do Not Modify
# package org.allbinary.game.ai

class BasicAI : ArtificialIntelligence {
    static [string] $jinterfaces = ' GameKeyEventSourceInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $gameKeyEventFactory = $null
    [object] $ownerLayerInterface = $null
    [object] $gameInput = $null
    [object] $lastKey = 0
    static [object] $AI_VISITOR = $null
    static [object] $ID = $null

    static BasicAI() {
        [BasicAI]::AI_VISITOR = [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(2)
        [BasicAI]::ID = [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(1)
    }

    [void] initFields_BasicAI() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.gameKeyEventFactory = [GameKeyEventFactory]::getInstance_0()
        $this.lastKey = [JR]::i32(-1)
    }
    [object] jinit_BasicAI_2($ownerLayerInterface_l, $gameInput_l) {
        $this.jinit_ArtificialIntelligence_0()
        $this.initFields_BasicAI()
        $this.ownerLayerInterface = $ownerLayerInterface_l
        $this.gameInput = $gameInput_l
        return $this
    }
    [void] processAI_1($allBinaryLayerManager) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.commonStrings.NOT_IMPLEMENTED))
    }
    [void] processKeyAI_1($key) {
        if (($key -ne [JR]::i32(-1))) {
            $this.gameInput.add_1($this.gameKeyEventFactory.getInstanceForKey_2($this, $key))
        }
    }
    [void] setLastKey_1($lastKey_l) {
        $this.lastKey = $lastKey_l
    }
    [object] getLastKey_0() {
        return $this.lastKey
        return $null
    }
    [object] getOwnerLayerInterface_0() {
        return $this.ownerLayerInterface
        return $null
    }
    [object] getGameInput_0() {
        return $this.gameInput
        return $null
    }
    [object] getName_0() {
        return [JR]::getClass($this).getName_0()
        return $null
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1([CommonSeps]::getInstance_0().NEW_LINE)
        $stringBuffer.append_1($this.getName_0())
        $stringBuffer.append_1(' LastKey: ')
        $stringBuffer.append_1([CanvasUtil]::getKeyName_1($this.getLastKey_0()))
        return $stringBuffer.toString_0()
        return $null
    }
    [object] getSourceId_0() {
        return 1
        return $null
    }
}


