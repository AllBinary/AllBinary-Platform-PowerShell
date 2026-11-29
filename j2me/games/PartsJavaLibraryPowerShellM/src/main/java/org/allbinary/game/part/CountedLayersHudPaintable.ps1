# Generated Code Do Not Modify
# package org.allbinary.game.part

class CountedLayersHudPaintable : JObject {
    static [string] $jinterfaces = ' PaintableInterface UpdateMyFontInterface '
    [object] $displayInfoSingleton = $null
    [object] $partInterfaceArray = $null
    [object] $countedTotalStringColor = 0
    [object] $countedPartsBorder = 0
    [object] $startIndex = 0
    [object] $dropSize = 0
    [object] $myFontProcessor = $null
    [object] $height = 0
    static [object] $XXStringWidth = 0

    [void] initFields_CountedLayersHudPaintable() {
        $this.displayInfoSingleton = [DisplayInfoSingleton]::getInstance_0()
        $this.myFontProcessor = [UpdateMyFontProcessor]::new().jinit_UpdateMyFontProcessor_1($this)
    }
    [object] jinit_CountedLayersHudPaintable_5($partInterfaceArray_l, $dropSize_l, $startIndex_l, $countedTotalStringColor_l, $countedPartsBorder_l) {
        $this.jinit_JObject_0()
        $this.initFields_CountedLayersHudPaintable()
        $this.partInterfaceArray = $partInterfaceArray_l
        $this.startIndex = $startIndex_l
        $this.countedTotalStringColor = $countedTotalStringColor_l
        $this.countedPartsBorder = $countedPartsBorder_l
        $this.dropSize = $dropSize_l
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        $font = $graphics.getFont_0()
        $this.height = $font.getHeight_0()
        if (($this.dropSize -gt $font.getHeight_0())) {
            $this.height = $this.dropSize
        }
        if (([CountedLayersHudPaintable]::XXStringWidth -eq 0)) {
            $XXString = 'XX'
            [CountedLayersHudPaintable]::XXStringWidth = $font.stringWidth_1($XXString)
        }
        $this.myFontProcessor = [MyFontProcessor]::getInstance_0()
    }
    [void] paint_1($graphics) {
        $this.myFontProcessor.process_1($graphics)
        $lastWidth = $this.displayInfoSingleton.getLastWidth_0()
        $widthEdge = [JR]::i32($lastWidth - $this.dropSize)
        $size = $this.partInterfaceArray.Length
        $count = 0
        $y = 0
        $countedLayerInterfaceFactory = $null
        $pickedUpLayerInterfaceFactoryInterface = $null
        $layerInterface = $null
        $charArray = $null
        $index = $this.startIndex
        for (; ($index -lt $size); $index++) {
            $countedLayerInterfaceFactory = $this.partInterfaceArray[$index]
            if (($countedLayerInterfaceFactory.getTotal_0() -gt 0)) {
                $pickedUpLayerInterfaceFactoryInterface = $countedLayerInterfaceFactory.getCountedPickedUpLayerInterfaceFactory_0()
                $layerInterface = $pickedUpLayerInterfaceFactoryInterface.getIconLayer_0()
                $y = [JR]::i32(40 + ([JR]::imul($count, $this.height)))
                $layerInterface.setPosition_3($widthEdge, $y, $layerInterface.getZP_0())
                $layerInterface.paint_1($graphics)
                $graphics.setColor_1($this.countedTotalStringColor)
                $countedLayerInterfaceFactory.paint_1($graphics)
                $charArray = $countedLayerInterfaceFactory.getTotalString_0()
                $graphics.drawChars_6($charArray, 0, $charArray.Length, [JR]::i32($widthEdge - $countedLayerInterfaceFactory.getXOffset_0()), $y, 0)
                $count++
            }
        }
        if (($count -gt 0)) {
            $graphics.setColor_1($this.countedPartsBorder)
            $graphics.drawRect_4([JR]::i32($lastWidth - ([JR]::i32([CountedLayersHudPaintable]::XXStringWidth + $this.dropSize))), 40, [JR]::i32([CountedLayersHudPaintable]::XXStringWidth + $this.dropSize), [JR]::i32(([JR]::imul($count, $this.height)) + 3))
        }
    }
    [void] paintThreed_1($graphics) {
    }
}


