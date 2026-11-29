# Generated Code Do Not Modify
# package org.allbinary.media

class AllBinaryVisualDebugVibration : AllBinaryVibrationME {
    static [string] $jinterfaces = ' UpdateMyFontInterface '
    [object] $displayInfoSingleton = $null
    [object] $timeDelayHelper = $null
    [object] $VIBRATING = $null
    [object] $myFontProcessor = $null
    [object] $anchor = 0
    [object] $width = 0

    [void] initFields_AllBinaryVisualDebugVibration() {
        $this.displayInfoSingleton = [DisplayInfoSingleton]::getInstance_0()
        $this.timeDelayHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1([JInteger]::MAX_VALUE)
        $this.VIBRATING = 'Vibrating'
        $this.myFontProcessor = [UpdateMyFontProcessor]::new().jinit_UpdateMyFontProcessor_1($this)
        $this.anchor = [Anchor]::TOP_LEFT
    }

    [object] jinit_AllBinaryVisualDebugVibration_0() {
        $this.jinit_AllBinaryVibrationME_0()
        $this.initFields_AllBinaryVisualDebugVibration()
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        $font = $graphics.getFont_0()
        $this.width = $font.stringWidth_1($this.VIBRATING)
        $this.myFontProcessor = [MyFontProcessor]::getInstance_0()
    }
    [void] vibrate_3($duration, $type, $volume) {
        $this.timeDelayHelper.delay = $duration
    }
    [void] paint_1($graphics) {
        if ($this.timeDelayHelper.isTimeTNT_0()) {
            $this.timeDelayHelper.delay = [JInteger]::MAX_VALUE
            $this.myFontProcessor.process_1($graphics)
            $graphics.drawString_4($this.VIBRATING, [JR]::i32($this.displayInfoSingleton.getLastHalfWidth_0() - (([int]$this.width -shr 1))), 0, $this.anchor)
        }
    }
}


