# Generated Code Do Not Modify
# package org.allbinary.game.layer.hud.basic

class VelocityWidget : BasicHud {
    [object] $KILOMETERS_PER_HOUR_STR = $null
    [object] $totalChars = 0
    [object] $velocity = 0
    [object] $maxVelocity = 0
    [object] $string = $null
    [object] $totalDigits = 0
    [object] $powerOfTenVelocity = 0
    [object] $primitiveLongUtil = $null
    [object] $offset = 0
    [object] $offset2 = 0

    [void] initFields_VelocityWidget() {
        $this.KILOMETERS_PER_HOUR_STR = [int[]]@(32, 107, 109, 47, 104)
        $this.totalChars = $this.KILOMETERS_PER_HOUR_STR.Length
        $this.string = [PrimitiveLongSingleton]::getInstance_0().ZERO
        $this.totalDigits = 1
        $this.offset = 0
        $this.offset2 = 0
    }
    [object] jinit_VelocityWidget_4($powerOfTenVelocity_l, $location_l, $direction_l, $basicColor_l) {
        $this.jinit_BasicHud_4($location_l, $direction_l, 2, $basicColor_l)
        $this.initFields_VelocityWidget()
        $this.powerOfTenVelocity = $powerOfTenVelocity_l
        $this.maxVelocity = $powerOfTenVelocity_l
        $this.velocity = 0
        $this.primitiveLongUtil = [PrimitiveLongUtil]::createPowerOfTen_1($powerOfTenVelocity_l)
        $this.updateMaxHeight = 14
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        $font = $graphics.getFont_0()
        $this.updateMaxWidth = [JR]::imul($font.getSize_0(), ([JR]::i32([JR]::i32(5 + [MathUtil]::getInstance_0().getTotalDigits_1($this.powerOfTenVelocity)) + 1)))
        ([BasicHud]$this).updateMeasurement_1($graphics)
        $this.offset = [JR]::i32([MyFontProcessor]::defaultStringWidth_2($font, $this.primitiveLongUtil.getMaxDigits_0()) + [MyFontProcessor]::defaultStringWidth_2($font, 2))
        $this.offset2 = [JR]::i32([JR]::i32($this.offset - [MyFontProcessor]::defaultStringWidth_2($font, $this.totalDigits)) - [MyFontProcessor]::defaultStringWidth_2($font, 2))
    }
    [object] get_0() {
        return $this.velocity
        return $null
    }
    [void] add_1($value) {
        $this.set_1([JR]::i32($this.velocity + $value))
    }
    [void] set_1($value) {
        $lastVelocity = $this.velocity
        $this.velocity = $value
        if (($this.velocity -gt $this.maxVelocity)) {
            $this.velocity = 0
        }
        if (($lastVelocity -ne $this.velocity)) {
            $this.string = $this.primitiveLongUtil.getCharArray_1([JR]::imul($this.velocity, 18))
            if ([OpenGLFeatureUtil]::getInstance_0().isAnyThreed_0()) {
                $this.totalDigits = [JR]::i32($this.primitiveLongUtil.getCurrentTotalDigits_0() + 1)
            } else {
                $this.totalDigits = $this.primitiveLongUtil.getCurrentTotalDigits_0()
            }
            $this.myFontProcessor = $this.updateMyFontProcessor
        }
    }
    [void] reduce_1($value) {
        $this.set_1([JR]::i32($this.velocity - $value))
    }
    [void] paint_1($graphics) {
        ([BasicHud]$this).paintDXY_9($graphics, $this.string, 0, $this.totalDigits, $this.KILOMETERS_PER_HOUR_STR, 0, $this.totalChars, $this.offset2, $this.offset)
    }
}


