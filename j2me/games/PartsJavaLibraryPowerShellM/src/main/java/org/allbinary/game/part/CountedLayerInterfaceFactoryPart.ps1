# Generated Code Do Not Modify
# package org.allbinary.game.part

class CountedLayerInterfaceFactoryPart : JObject {
    static [string] $jinterfaces = ' PartInterface UpdateMyFontInterface '
    [object] $updateMyFontProcessor = $null
    [object] $myFontProcessor = $null
    [object] $animationInterface = $null
    [object] $total = 0
    [object] $totalString = $null
    [object] $xOffset = 0
    [object] $countedPickedUpLayerInterfaceFactory = $null
    [object] $primitiveLongUtil = $null
    static [object] $NULL_COUNTED_LAYER_INTERFACE_FACTORY = $null

    static CountedLayerInterfaceFactoryPart() {
        [CountedLayerInterfaceFactoryPart]::NULL_COUNTED_LAYER_INTERFACE_FACTORY = [CountedLayerInterfaceFactoryPart]::new().jinit_CountedLayerInterfaceFactoryPart_2(0, [CountedPickedUpLayerInterfaceFactory]::NULL_COUNTED_PICKUP_LAYER_FACTORY)
    }

    [void] initFields_CountedLayerInterfaceFactoryPart() {
        $this.updateMyFontProcessor = [UpdateMyFontProcessor]::new().jinit_UpdateMyFontProcessor_1($this)
        $this.myFontProcessor = $this.updateMyFontProcessor
        $this.animationInterface = [NullAnimationFactory]::getFactoryInstance_0().getInstance_1(0)
        $this.totalString = [NullUtil]::getInstance_0().NULL_CHAR_ARRAY
        $this.countedPickedUpLayerInterfaceFactory = [CountedPickedUpLayerInterfaceFactory]::NULL_COUNTED_PICKUP_LAYER_FACTORY
    }
    [object] jinit_CountedLayerInterfaceFactoryPart_2($total_l, $countedPickedUpLayerInterfaceFactory_l) {
        $this.jinit_JObject_0()
        $this.initFields_CountedLayerInterfaceFactoryPart()
        $this.primitiveLongUtil = [PrimitiveLongUtil]::createPowerOfTen_1(1000)
        $this.init_2($total_l, $countedPickedUpLayerInterfaceFactory_l)
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        $font = $graphics.getFont_0()
        $this.setXOffset_1([JR]::i32($font.charsWidth_3($this.totalString, 0, $this.primitiveLongUtil.getCurrentTotalDigits_0()) + (([int]$font.getSize_0() -shr 1))))
        $this.myFontProcessor = [MyFontProcessor]::getInstance_0()
    }
    [void] init_2($total_l, $countedPickedUpLayerInterfaceFactory_l) {
        $this.setCountedPickedUpLayerInterfaceFactory_1($countedPickedUpLayerInterfaceFactory_l)
        $this.total = $total_l
    }
    [object] getInstance_4($hashtable, $x, $y, $z) {
        if (($this.total -gt 0)) {
            $this.setTotal_1([JR]::i32($this.total - 1))
            return $this.getCountedPickedUpLayerInterfaceFactory_0().getNextInstance_4($hashtable, $x, $y, $z)
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('No more left. Could use a listener to automatically remove'))
        }
        return $null
    }
    [object] getTotal_0() {
        return $this.total
        return $null
    }
    [void] setTotal_1($total_l) {
        $this.total = $total_l
        $this.totalString = $this.primitiveLongUtil.getCharArray_1($total_l)
        $this.myFontProcessor = $this.updateMyFontProcessor
    }
    [void] paint_1($graphics) {
        $this.myFontProcessor.process_1($graphics)
    }
    [void] paintThreed_1($graphics) {
    }
    [object] getAnimationInterface_0() {
        return $this.animationInterface
        return $null
    }
    [void] setAnimationInterface_1($animationInterface_l) {
        $this.animationInterface = $animationInterface_l
    }
    [object] getXOffset_0() {
        return $this.xOffset
        return $null
    }
    [void] setXOffset_1($totalStringWidth) {
        $this.xOffset = $totalStringWidth
    }
    [object] getTotalString_0() {
        return $this.totalString
        return $null
    }
    [object] getCountedPickedUpLayerInterfaceFactory_0() {
        return $this.countedPickedUpLayerInterfaceFactory
        return $null
    }
    [void] setCountedPickedUpLayerInterfaceFactory_1($countedPickedUpLayerInterfaceFactory_l) {
        $this.countedPickedUpLayerInterfaceFactory = $countedPickedUpLayerInterfaceFactory_l
    }
}


