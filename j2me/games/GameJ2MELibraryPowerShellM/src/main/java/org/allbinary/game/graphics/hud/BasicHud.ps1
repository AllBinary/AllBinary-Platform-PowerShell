# Generated Code Do Not Modify
# package org.allbinary.game.graphics.hud

class BasicHud : JObject {
    static [string] $jinterfaces = ' UpdateMyFontInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $canvasStrings = $null
    [object] $basicSetColorUtil = $null
    [object] $displayInfo = $null
    [object] $updateMyFontProcessor = $null
    [object] $myFontProcessor = $null
    [object] $location = 0
    [object] $direction = 0
    [object] $bufferZone = 0
    [object] $bufferZoneY = 0
    [object] $hudGraphicsPosition = $null
    [object] $x = 0
    [object] $y = 0
    [object] $basicColor = $null
    [object] $color = 0
    [object] $updateMaxWidth = 0
    [object] $updateMaxHeight = 0
    [object] $offsetY = 0

    [void] initFields_BasicHud() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.canvasStrings = [CanvasStrings]::getInstance_0()
        $this.basicSetColorUtil = [BasicColorSetUtil]::getInstance_0()
        $this.displayInfo = [DisplayInfoSingleton]::getInstance_0()
        $this.updateMyFontProcessor = [UpdateMyFontProcessor]::new().jinit_UpdateMyFontProcessor_1($this)
        $this.myFontProcessor = $this.updateMyFontProcessor
        $this.hudGraphicsPosition = [HudGraphicsPosition]::NULL_HUD_GRAPHICS_POSITION
        $this.basicColor = [BasicColorFactory]::getInstance_0().BLACK
    }
    [object] jinit_BasicHud_4($location_l, $direction_l, $bufferZone_l, $basicColor_l) {
        $this.jinit_JObject_0()
        $this.initFields_BasicHud()
        $this.setLocation_1($location_l)
        $this.setDirection_1($direction_l)
        $this.setBufferZone_1($bufferZone_l)
        $this.onDisplayChangeEvent_1([DisplayInfoSingleton]::getInstance_0().displayChangeEvent)
        $this.setBasicColorP_1($basicColor_l)
        $this.color = $basicColor_l.intValue_0()
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        try {
            $this.hudGraphicsPosition = $this.getHudGraphicsPositionWH_4($this.displayInfo.getLastWidth_0(), $this.displayInfo.getLastHeight_0(), $this.updateMaxWidth, $this.updateMaxHeight)
            $this.x = $this.hudGraphicsPosition.getPoint_0().getX_0()
            $this.setY_1($this.hudGraphicsPosition.getPoint_0().getY_0())
        } catch {
            $jcaughtN70172 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70172, [Exception])) {
                $e = $jcaughtN70172
            $commonStrings_l = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings_l.EXCEPTION, $this, $this.canvasStrings.ON_DISPLAY_CHANGE_EVENT, $e)
            } else {
                throw $jcaughtN70172
            }
        }
        $this.myFontProcessor = [MyFontProcessor]::getInstance_0()
    }
    [object] getLocation_0() {
        return $this.location
        return $null
    }
    [object] getDirection_0() {
        return $this.direction
        return $null
    }
    [object] getHudGraphicsPositionWH_4($width, $height, $maxWidth, $maxHeight) {
        $x_l = 0
        $y_l = 0
        $anchor = 0
        $basicHudFactory = [BasicHudFactory]::getInstance_0()
        if (($basicHudFactory.BOTTOMLEFT -eq $this.getLocation_0())) {
            $x_l = [JR]::i32($this.bufferZone + 2)
            $y_l = [JR]::i32([JR]::i32($height - $maxHeight) - $this.bufferZone)
            $anchor = ([Graphics]::BOTTOM -band [Graphics]::LEFT)
        } elseif (($basicHudFactory.BOTTOMRIGHT -eq $this.getLocation_0())) {
            $x_l = [JR]::i32($width - $maxWidth)
            $y_l = [JR]::i32([JR]::i32($height - $maxHeight) - $this.bufferZone)
            $anchor = ([Graphics]::BOTTOM -band [Graphics]::RIGHT)
        } elseif (($basicHudFactory.TOPLEFT -eq $this.getLocation_0())) {
            $x_l = [JR]::i32($this.bufferZone + 2)
            $y_l = $this.bufferZoneY
            $anchor = [Anchor]::TOP_LEFT
        } elseif (($basicHudFactory.TOPRIGHT -eq $this.getLocation_0())) {
            $x_l = [JR]::i32($width - $maxWidth)
            $y_l = $this.bufferZoneY
            $anchor = ([Graphics]::TOP -band [Graphics]::RIGHT)
        } elseif (($basicHudFactory.TOPCENTER -eq $this.getLocation_0())) {
            $x_l = ([JR]::idiv(([JR]::i32($width - $maxWidth)), 2))
            $y_l = $this.bufferZoneY
            $anchor = ([Graphics]::TOP -band [Graphics]::HCENTER)
        } elseif (($basicHudFactory.BOTTOMCENTER -eq $this.getLocation_0())) {
            $x_l = ([JR]::idiv(([JR]::i32($width - $maxWidth)), 2))
            $y_l = [JR]::i32([JR]::i32($height - $maxHeight) - $this.bufferZone)
            $anchor = ([Graphics]::BOTTOM -band [Graphics]::HCENTER)
        } elseif (($basicHudFactory.ABSOLUTE -eq $this.getLocation_0())) {
            $x_l = $maxHeight
            $y_l = $maxWidth
            $anchor = 0
        }
        return [HudGraphicsPosition]::new().jinit_HudGraphicsPosition_2($this.getPoint_2($x_l, $y_l), $anchor)
        return $null
    }
    [void] onEvent_1($eventObject) {
        [ForcedLogUtil]::log_2([EventStrings]::getInstance_0().PERFORMANCE_MESSAGE, $this)
    }
    [void] onDisplayChangeEvent_1($displayChangeEvent) {
        $this.myFontProcessor = $this.updateMyFontProcessor
    }
    [object] getPoint_2($x_l, $y_l) {
        return [PointFactory]::getInstance_0().createXY_2($x_l, $y_l)
        return $null
    }
    [object] getBufferZone_0() {
        return $this.bufferZone
        return $null
    }
    [void] setBufferZone_1($bufferZone_l) {
        $this.bufferZone = $bufferZone_l
        if ([J2MEUtil]::isHTML_0()) {
            $this.bufferZoneY = $this.bufferZone
        } else {
            $this.bufferZoneY = [JR]::i32($this.bufferZone + 5)
        }
    }
    [void] setLocation_1($location_l) {
        $this.location = $location_l
    }
    [void] setDirection_1($direction_l) {
        $this.direction = $direction_l
    }
    [object] getHudGraphicsPosition_0() {
        return $this.hudGraphicsPosition
        return $null
    }
    [object] getColor_0() {
        return $this.color
        return $null
    }
    [object] getX_0() {
        return $this.x
        return $null
    }
    [void] setX_1($x_l) {
        $this.x = $x_l
    }
    [void] setBasicColorP_1($basicColor_l) {
        $this.basicColor = $basicColor_l
    }
    [object] getBasicColorP_0() {
        return $this.basicColor
        return $null
    }
    [void] setY_1($y_l) {
        $this.y = $y_l
    }
    [object] getY_0() {
        return $this.y
        return $null
    }
    [void] paintSSO_4($graphics, $string, $string2, $offset) {
        $this.myFontProcessor.process_1($graphics)
        $this.basicSetColorUtil.setBasicColorP_2($graphics, $this.getBasicColorP_0())
        $graphics.drawString_4($string, $this.x, $this.getY_0(), $this.hudGraphicsPosition.getAnchor_0())
        $graphics.drawString_4($string2, [JR]::i32($this.x + $offset), $this.getY_0(), $this.hudGraphicsPosition.getAnchor_0())
    }
    [void] paintSSOO_5($graphics, $string, $string2, $offset, $offset2) {
        $this.myFontProcessor.process_1($graphics)
        $graphics.setColor_1($this.getColor_0())
        $graphics.drawString_4($string, [JR]::i32($this.x + $offset), $this.getY_0(), $this.hudGraphicsPosition.getAnchor_0())
        $graphics.drawString_4($string2, [JR]::i32($this.x + $offset2), $this.getY_0(), $this.hudGraphicsPosition.getAnchor_0())
    }
    [void] paintDXY_9($graphics, $charArray, $offset, $len, $charArray2, $offset2, $len2, $xOffset, $xOffset2) {
        $this.myFontProcessor.process_1($graphics)
        $this.basicSetColorUtil.setBasicColorP_2($graphics, $this.getBasicColorP_0())
        $y_l = $this.getY_0()
        $graphics.drawChars_6($charArray, $offset, $len, [JR]::i32($this.x + $xOffset), $y_l, $this.hudGraphicsPosition.getAnchor_0())
        $graphics.drawChars_6($charArray2, $offset2, $len2, [JR]::i32($this.x + $xOffset2), $y_l, $this.hudGraphicsPosition.getAnchor_0())
    }
    [void] paintDX_8($graphics, $charArray, $offset, $len, $charArray2, $offset2, $len2, $xOffset) {
        $this.myFontProcessor.process_1($graphics)
        $this.basicSetColorUtil.setBasicColorP_2($graphics, $this.getBasicColorP_0())
        $y_l = $this.getY_0()
        $graphics.drawChars_6($charArray, $offset, $len, $this.x, $y_l, $this.hudGraphicsPosition.getAnchor_0())
        $graphics.drawChars_6($charArray2, $offset2, $len2, [JR]::i32($this.x + $xOffset), $y_l, $this.hudGraphicsPosition.getAnchor_0())
    }
    [void] paintOffsetAndLength_4($graphics, $charArray, $offset, $len) {
        $this.myFontProcessor.process_1($graphics)
        $this.basicSetColorUtil.setBasicColorP_2($graphics, $this.getBasicColorP_0())
        $y_l = $this.getY_0()
        $graphics.drawChars_6($charArray, $offset, $len, $this.x, $y_l, $this.hudGraphicsPosition.getAnchor_0())
    }
    [void] paintString_2($graphics, $string) {
        $this.myFontProcessor.process_1($graphics)
        $this.basicSetColorUtil.setBasicColorP_2($graphics, $this.getBasicColorP_0())
        $y_l = [JR]::i32($this.getY_0() + $this.offsetY)
        $graphics.drawString_4($string, $this.x, $y_l, $this.hudGraphicsPosition.getAnchor_0())
    }
}


