# Generated Code Do Not Modify
# package org.allbinary.canvas

class AndroidGameStatistics : BaseGameStatistics {
    [object] $view = $null
    [object] $totalOnDraws = 0L
    [object] $ANDROID_STRING_ARRAY = $null
    [object] $TOTAL_ONDRAWS = $null
    [object] $ONDRAWS_RATE = $null

    [void] initFields_AndroidGameStatistics() {
        $this.view = [BaseViewWrapper]::NULL_VIEW_WRAPPER
        $this.ANDROID_STRING_ARRAY = [object[]]::new(14)
        $this.TOTAL_ONDRAWS = ' Total onDraws: '
        $this.ONDRAWS_RATE = ' onDraws(/10) Sec: '
    }
    [object] jinit_AndroidGameStatistics_0() {
        $this.jinit_BaseGameStatistics_0()
        $this.initFields_AndroidGameStatistics()
        $stringUtil = [StringUtil]::getInstance_0()
        $index = 0
        for (; ($index -lt $this.ANDROID_STRING_ARRAY.Length); $index++) {
            $this.ANDROID_STRING_ARRAY[$index] = $stringUtil.EMPTY_STRING
        }
        return $this
    }
    [void] initView_1($view_l) {
        ([BaseGameStatistics]$this).init_0()
        $this.view = [ViewWrapper]::new().jinit_ViewWrapper_1($view_l)
        $this.totalOnDraws = 0L
    }
    [void] process_0() {
        $this.view.postInvalidate_0()
    }
    [void] nextOnDraw_0() {
        $this.totalOnDraws++
    }
    [object] toStringArray_0() {
        $stringArray = ([BaseGameStatistics]$this).toStringArray_0()
        $index = 0
        for (; ($index -lt $stringArray.Length); $index++) {
            $this.ANDROID_STRING_ARRAY[$index] = $stringArray[$index]
        }
        $totalTime = $this.getTimeDelayHelper_0().getElapsed_1($this.gameTickTimeDelayHelper.startTime)
        $totalTime = ([JR]::ldiv($totalTime, 10000L))
        $this.ANDROID_STRING_ARRAY[10] = $this.TOTAL_ONDRAWS
        $this.ANDROID_STRING_ARRAY[11] = [JLong]::toString_1($this.totalOnDraws)
        $this.ANDROID_STRING_ARRAY[12] = $this.ONDRAWS_RATE
        $this.ANDROID_STRING_ARRAY[13] = [JLong]::toString_1([JR]::ldiv($this.totalOnDraws, $totalTime))
        return $this.ANDROID_STRING_ARRAY
        return $null
    }
    [object] toString_0() {
        $totalTime = $this.getTimeDelayHelper_0().getElapsed_1($this.gameTickTimeDelayHelper.startTime)
        $totalTime = ([JR]::ldiv($totalTime, 1000L))
        if (($totalTime -gt 0L)) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1(([BaseGameStatistics]$this).toStringAt_1($totalTime))
            if (($this.totalOnDraws -gt 0L)) {
                $stringBuffer.append_1($this.TOTAL_ONDRAWS)
                $stringBuffer.append_1([JLong]::toString_1($this.totalOnDraws))
                $stringBuffer.append_1($this.ONDRAWS_RATE)
                $drawsOverTime = [JLong]::toString_1([JR]::ldiv($this.totalOnDraws, $totalTime))
                $stringBuffer.append_1($drawsOverTime)
            }
            return $stringBuffer.toString_0()
        } else {
            return $this.NOT
        }
        return $null
    }
}


