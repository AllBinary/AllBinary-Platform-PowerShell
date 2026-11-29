# Generated Code Do Not Modify
# package org.allbinary.android.input.motion

class AnalogControllerHelper : JObject {
    [object] $reduceTimeFactor = 0
    [object] $SCALE_VALUE = 0
    [object] $rightTimeElapsedHelper = $null
    [object] $leftTimeElapsedHelper = $null
    [object] $downTimeElapsedHelper = $null
    [object] $upTimeElapsedHelper = $null

    [void] initFields_AnalogControllerHelper() {
        $this.SCALE_VALUE = [AnalogControllerConfigurationFactory]::getInstance_0().SCALE_VALUE
        $this.rightTimeElapsedHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(0)
        $this.leftTimeElapsedHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(0)
        $this.downTimeElapsedHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(0)
        $this.upTimeElapsedHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(0)
    }
    [object] jinit_AnalogControllerHelper_1($reduceTimeFactor_l) {
        $this.jinit_JObject_0()
        $this.initFields_AnalogControllerHelper()
        $this.reduceTimeFactor = $reduceTimeFactor_l
        return $this
    }
    [void] right_2($collidableDestroyableDamageableLayer, $xAnalogValue) {
        $this.rightTimeElapsedHelper.delay = (([int]([JR]::i32($this.SCALE_VALUE - $xAnalogValue)) -shr $this.reduceTimeFactor))
        if ($this.rightTimeElapsedHelper.isTimeTNT_0()) {
            $collidableDestroyableDamageableLayer.right_0()
        }
    }
    [void] left_2($collidableDestroyableDamageableLayer, $xAnalogValue) {
        $this.leftTimeElapsedHelper.delay = (([int]([JR]::i32($this.SCALE_VALUE + $xAnalogValue)) -shr $this.reduceTimeFactor))
        if ($this.leftTimeElapsedHelper.isTimeTNT_0()) {
            $collidableDestroyableDamageableLayer.left_0()
        }
    }
    [void] up_2($collidableDestroyableDamageableLayer, $xAnalogValue) {
        $this.upTimeElapsedHelper.delay = (([int]([JR]::i32($this.SCALE_VALUE - $xAnalogValue)) -shr $this.reduceTimeFactor))
        if ($this.upTimeElapsedHelper.isTimeTNT_0()) {
            $collidableDestroyableDamageableLayer.up_0()
        }
    }
    [void] down_2($collidableDestroyableDamageableLayer, $xAnalogValue) {
        $this.downTimeElapsedHelper.delay = (([int]([JR]::i32($this.SCALE_VALUE + $xAnalogValue)) -shr $this.reduceTimeFactor))
        if ($this.downTimeElapsedHelper.isTimeTNT_0()) {
            $collidableDestroyableDamageableLayer.down_0()
        }
    }
}


