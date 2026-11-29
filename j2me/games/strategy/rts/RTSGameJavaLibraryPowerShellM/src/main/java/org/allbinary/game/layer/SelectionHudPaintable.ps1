# Generated Code Do Not Modify
# package org.allbinary.game.layer

class SelectionHudPaintable : InitUpdatePaintable {
    static [string] $jinterfaces = ' UpdateMyFontInterface '
    [object] $y = 0
    [object] $primitiveLongUtil = $null
    [object] $updateMyFontProcessor = $null
    [object] $myFontProcessor = $null
    [object] $x = 0
    [object] $textX = 0
    [object] $imageX = 0
    [object] $basicColor = $null
    [object] $color = 0
    [object] $width = 0
    [object] $height = 0
    [object] $name = $null
    [object] $animationInterface = $null
    [object] $backgroundColor = 0

    [void] initFields_SelectionHudPaintable() {
        $this.y = [JR]::i32([CommonButtons]::getInstance_0().STANDARD_BUTTON_SIZE + 17)
        $this.updateMyFontProcessor = [UpdateMyFontProcessor]::new().jinit_UpdateMyFontProcessor_1($this)
        $this.myFontProcessor = $this.updateMyFontProcessor
        $this.basicColor = [BasicColorFactory]::getInstance_0().BLACK
        $this.name = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.animationInterface = [NullAnimationFactory]::getFactoryInstance_0().getInstance_1(0)
        $this.backgroundColor = [BasicColorFactory]::getInstance_0().GREY.intValue_0()
    }
    [object] jinit_SelectionHudPaintable_0() {
        $this.jinit_InitUpdatePaintable_0()
        $this.initFields_SelectionHudPaintable()
        $this.update_0()
        $this.primitiveLongUtil = [PrimitiveLongUtil]::createPowerOfTen_1(10000)
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        $commonButtons = [CommonButtons]::getInstance_0()
        $font = $graphics.getFont_0()
        $this.setHeight_1(($commonButtons.STANDARD_BUTTON_SIZE + $font.getHeight_0()))
        $this.myFontProcessor = [MyFontProcessor]::getInstance_0()
    }
    [void] update_0() {
        $commonButtons = [CommonButtons]::getInstance_0()
        $touchButtonLocationHelper = [TouchButtonLocationHelper]::new().jinit_TouchButtonLocationHelper_0()
        $displayInfoSingleton = [DisplayInfoSingleton]::getInstance_0()
        $this.x = [JR]::i32($commonButtons.STANDARD_BUTTON_SIZE + $touchButtonLocationHelper.getColumnsRemainderHalf_0())
        $this.textX = [JR]::i32($this.getX_0() + 4)
        $this.width = [JR]::i32($displayInfoSingleton.getLastWidth_0() - [JR]::imul($this.getX_0(), 2))
        $this.imageX = [JR]::i32([JR]::i32($this.getWidth_0() + $touchButtonLocationHelper.getColumnsRemainderHalf_0()) - 10)
        $this.myFontProcessor = $this.updateMyFontProcessor
    }
    [void] updateSelectionInfo_0() {
    }
    [void] updateInfo_0() {
    }
    [object] getPrimitiveLongUtil_0() {
        return $this.primitiveLongUtil
        return $null
    }
    [void] setAnimationInterface_1($animationInterface_l) {
        $this.animationInterface = $animationInterface_l
    }
    [object] getAnimationInterface_0() {
        return $this.animationInterface
        return $null
    }
    [void] setName_1($name_l) {
        $this.name = $name_l
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [void] setBasicColorP_1($basicColor_l) {
        $this.basicColor = $basicColor_l
        $this.setColor_1($basicColor_l.intValue_0())
    }
    [object] getBasicColorP_0() {
        return $this.basicColor
        return $null
    }
    [void] setColor_1($color_l) {
        $this.color = $color_l
    }
    [object] getColor_0() {
        return $this.color
        return $null
    }
    [object] getWidth_0() {
        return $this.width
        return $null
    }
    [void] setHeight_1($height_l) {
        $this.height = $height_l
    }
    [object] getHeight_0() {
        return $this.height
        return $null
    }
    [object] getX_0() {
        return $this.x
        return $null
    }
    [void] paint_1($graphics) {
        $this.myFontProcessor.process_1($graphics)
        $graphics.setColor_1($this.backgroundColor)
        $graphics.drawRect_4($this.getX_0(), $this.y, $this.getWidth_0(), $this.getHeight_0())
        $graphics.setColor_1($this.getColor_0())
        $graphics.drawString_4($this.getName_0(), $this.textX, $this.y, 0)
    }
}


