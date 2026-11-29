# Generated Code Do Not Modify
# package org.allbinary.game.combat.destroy.event

class DestroyedEvent : AllBinaryEventObject {
    [object] $allBinaryGameCanvas = $null
    [object] $allBinaryLayerInterface = $null

    [void] initFields_DestroyedEvent() {
        $this.allBinaryGameCanvas = [NullGameCanvas]::getInstance_0()
        $this.allBinaryLayerInterface = [AllBinaryLayer]::NULL_ALLBINARY_LAYER
    }
    [object] jinit_DestroyedEvent_1($combatGameCanvas) {
        $this.jinit_AllBinaryEventObject_1([DestroyedEventHandler]::getInstance_0())
        $this.initFields_DestroyedEvent()
        $this.setAllBinaryGameCanvas_1($combatGameCanvas)
        return $this
    }
    [object] getAllBinaryGameCanvas_0() {
        return $this.allBinaryGameCanvas
        return $null
    }
    [object] getLayerInterface_0() {
        return $this.allBinaryLayerInterface
        return $null
    }
    [void] setAllBinaryGameCanvas_1($allBinaryGameCanvas_l) {
        $this.allBinaryGameCanvas = $allBinaryGameCanvas_l
    }
    [void] setLayerInterfaceForCircularStaticPool_1($allBinaryLayerInterface_l) {
        $this.allBinaryLayerInterface = $allBinaryLayerInterface_l
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1("DestroyedEvent: `n")
        $stringBuffer.append_1('AllBinaryLayerInterface: ')
        $stringBuffer.append_1($this.allBinaryLayerInterface.toString_0())
        $stringBuffer.append_1("`nAllBinaryGameCanvas: ")
        $stringBuffer.append_1([StringUtil]::getInstance_0().toString_1($this.getAllBinaryGameCanvas_0()))
        return $stringBuffer.toString_0()
        return $null
    }
}


