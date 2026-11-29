# Generated Code Do Not Modify
# package org.allbinary.game.layer.item

class RTSLayerCostAnimation : Animation {
    static [string] $jinterfaces = ' TechEventListenerInterface UpdateMyFontInterface '
    [object] $logUtil = $null
    [object] $primitiveLongUtil = $null
    [object] $DOLLAR = $null
    [object] $image = $null
    [object] $layerInterfaceFactoryInterface = $null
    [object] $myFontProcessor = $null
    [object] $costString = $null
    [object] $len = 0
    [object] $adjustedCostX = 0
    [object] $fontHeight = 0

    [void] initFields_RTSLayerCostAnimation() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.primitiveLongUtil = [PrimitiveLongUtil]::createPowerOfTen_1(10000)
        $this.DOLLAR = '$'
        $this.myFontProcessor = [UpdateMyFontProcessor]::new().jinit_UpdateMyFontProcessor_1($this)
        $this.costString = [NullUtil]::getInstance_0().NULL_CHAR_ARRAY
        $this.fontHeight = 0
    }
    [object] jinit_RTSLayerCostAnimation_2($image_l, $layerInterfaceFactoryInterface_l) {
        $this.jinit_Animation_0()
        $this.initFields_RTSLayerCostAnimation()
        $this.image = $image_l
        $this.layerInterfaceFactoryInterface = $layerInterfaceFactoryInterface_l
        $this.update_0()
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        $font = $graphics.getFont_0()
        $this.fontHeight = $font.getHeight_0()
        $this.adjustedCostX = $font.stringWidth_1($this.DOLLAR)
        $this.myFontProcessor = [MyFontProcessor]::getInstance_0()
    }
    [void] onEvent_1($event_) {
        [ForcedLogUtil]::log_2([EventStrings]::getInstance_0().PERFORMANCE_MESSAGE, $this)
    }
    [void] onTechEvent_1($event_) {
        try {
            $this.update_0()
        } catch {
            $jcaughtN75015 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75015, [Exception])) {
                $e = $jcaughtN75015
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'onTechEvent', $e)
            } else {
                throw $jcaughtN75015
            }
        }
    }
    [void] update_0() {
        $this.len = 0
        $this.costString = $this.primitiveLongUtil.getCharArray_1($this.layerInterfaceFactoryInterface.getCost_0())
        $this.len = $this.primitiveLongUtil.getCurrentTotalDigits_0()
    }
    [void] paintXY_3($graphics, $x, $y) {
        $this.myFontProcessor.process_1($graphics)
        ([Animation]$this).paintXY_3($graphics, $x, $y)
        $adjustedCostY = [JR]::i32($this.image.getHeight_0() - $this.fontHeight)
        $xa = [JR]::i32($x + 2)
        $graphics.drawString_4($this.DOLLAR, $xa, [JR]::i32($y + $adjustedCostY), 0)
        $graphics.drawChars_6($this.costString, 0, $this.len, [JR]::i32($x + $this.adjustedCostX), [JR]::i32($y + $adjustedCostY), 0)
    }
}


