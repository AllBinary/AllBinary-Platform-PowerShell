# Generated Code Do Not Modify
# package org.allbinary.canvas

class BaseGameStatistics : JObject {
    [object] $timeDelayHelper = $null
    [object] $updateDelayHelper = $null
    [object] $totalRefreshes = 0L
    [object] $totalFrames = 0L
    [object] $gameTickTimeDelayHelper = $null
    [object] $DEFAULT_SCALE_FACTOR = 0
    [object] $NOT = $null
    [object] $EMPTY_STRING = $null
    [object] $STRING_ARRAY = $null
    [object] $SPACE_CHAR = 0
    [object] $PLUS_CHAR = 0
    [object] $X_CHAR = 0
    [object] $CHAR_ARRAY = $null
    [object] $primitiveLongSingleton = $null

    [void] initFields_BaseGameStatistics() {
        $this.timeDelayHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1([JInteger]::MAX_VALUE)
        $this.updateDelayHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(2000)
        $this.gameTickTimeDelayHelper = [GameTickTimeDelayHelperFactory]::getInstance_0()
        $this.DEFAULT_SCALE_FACTOR = [ScaleFactorFactory]::getInstance_0().DEFAULT_SCALE_FACTOR
        $this.NOT = 'Not enough Time to Calculate'
        $this.EMPTY_STRING = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.STRING_ARRAY = [object[]]@(' Total Time: ', $this.EMPTY_STRING, ' Total Frames: ', $this.EMPTY_STRING, ' Frames/10 Sec: ', $this.EMPTY_STRING, ' Total Paints: ', $this.EMPTY_STRING, ' Paints/10 Sec: ', $this.EMPTY_STRING)
        $this.SPACE_CHAR = 32
        $this.PLUS_CHAR = 43
        $this.X_CHAR = 88
        $this.CHAR_ARRAY = [object[]]@([int[]]@(70, 114, 97, 109, 101, 115, 47, 49, 48, 32, 83, 101, 99, 58), [int[]]@(88, 88), [int[]]@(80, 97, 105, 110, 116, 115, 47, 49, 48, 32, 83, 101, 99, 58), [int[]]@(88, 88))
        $this.primitiveLongSingleton = [PrimitiveLongSingleton]::getInstance_0()
    }
    [object] jinit_BaseGameStatistics_0() {
        $this.jinit_JObject_0()
        $this.initFields_BaseGameStatistics()
        return $this
    }
    [void] init_0() {
        $this.timeDelayHelper.setStartTimeTNT_0()
        $this.totalRefreshes = 0L
        $this.totalFrames = 0L
    }
    [void] add_1($string) {
    }
    [void] process_0() {
    }
    [void] nextFrame_0() {
        $this.totalFrames++
    }
    [void] nextRefresh_0() {
        $this.totalRefreshes++
    }
    [object] getRefreshRate_0() {
        $elapsed = $this.timeDelayHelper.getElapsed_1($this.gameTickTimeDelayHelper.startTime)
        if (($elapsed -gt 1L)) {
            $time = [JR]::i16(([JR]::ldiv($this.totalRefreshes, (([long]$elapsed -shr $this.DEFAULT_SCALE_FACTOR)))))
            return $time
        } else {
            return 0
        }
        return $null
    }
    [object] getTimeDelayHelper_0() {
        return $this.timeDelayHelper
        return $null
    }
    [object] to2DCharArray_0() {
        $totalTime = $this.timeDelayHelper.getElapsed_1($this.gameTickTimeDelayHelper.startTime)
        $totalTime = (([long]$totalTime -shr $this.DEFAULT_SCALE_FACTOR))
        if ((($totalTime -gt 0L) -and $this.updateDelayHelper.isTime_1($this.gameTickTimeDelayHelper.startTime))) {
            $framesPerSec = [JR]::i32(([JR]::ldiv($this.totalFrames, $totalTime)))
            if (($framesPerSec -lt 10)) {
                $this.CHAR_ARRAY[1][0] = $this.SPACE_CHAR
                $this.CHAR_ARRAY[1][1] = $this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[$framesPerSec]
            } elseif (($framesPerSec -lt 100)) {
                $tens = [JR]::idiv($framesPerSec, 10)
                $removeTens = [JR]::imul($tens, 10)
                $this.CHAR_ARRAY[1][0] = $this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[$tens]
                $this.CHAR_ARRAY[1][1] = $this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[[JR]::i32($framesPerSec - $removeTens)]
            } else {
                $this.CHAR_ARRAY[1][0] = $this.PLUS_CHAR
                $this.CHAR_ARRAY[1][1] = $this.PLUS_CHAR
            }
            $refreshesPerSec = [JR]::i32(([JR]::ldiv($this.totalRefreshes, $totalTime)))
            if (($refreshesPerSec -lt 10)) {
                $this.CHAR_ARRAY[3][0] = $this.X_CHAR
                $this.CHAR_ARRAY[3][1] = $this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[$refreshesPerSec]
            } elseif (($refreshesPerSec -lt 100)) {
                $tens = [JR]::idiv($refreshesPerSec, 10)
                $removeTens = [JR]::imul($tens, 10)
                $this.CHAR_ARRAY[3][0] = $this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[[JR]::idiv($refreshesPerSec, 10)]
                $this.CHAR_ARRAY[3][1] = $this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[[JR]::i32($refreshesPerSec - $removeTens)]
            } else {
                $this.CHAR_ARRAY[3][0] = $this.PLUS_CHAR
                $this.CHAR_ARRAY[3][1] = $this.PLUS_CHAR
            }
        }
        return $this.CHAR_ARRAY
        return $null
    }
    [object] toStringArray_0() {
        $totalTime = $this.timeDelayHelper.getElapsed_1($this.gameTickTimeDelayHelper.startTime)
        $totalTime = ([JR]::ldiv($totalTime, 10000L))
        if (($totalTime -gt 0L)) {
            $this.STRING_ARRAY[1] = [JLong]::toString_1($totalTime)
            $this.STRING_ARRAY[3] = [JLong]::toString_1($this.totalFrames)
            $this.STRING_ARRAY[5] = [JLong]::toString_1([JR]::ldiv($this.totalFrames, $totalTime))
            $this.STRING_ARRAY[7] = [JLong]::toString_1($this.totalRefreshes)
            $this.STRING_ARRAY[9] = [JLong]::toString_1([JR]::ldiv($this.totalRefreshes, $totalTime))
        } else {
            $string = $this.EMPTY_STRING
            $this.STRING_ARRAY[1] = $string
            $this.STRING_ARRAY[3] = $string
            $this.STRING_ARRAY[5] = $string
            $this.STRING_ARRAY[7] = $string
            $this.STRING_ARRAY[9] = $string
        }
        return $this.STRING_ARRAY
        return $null
    }
    [object] toStringAt_1($totalTime) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.STRING_ARRAY[0])
        $stringBuffer.appendlong_1($totalTime)
        $stringBuffer.append_1($this.STRING_ARRAY[2])
        $stringBuffer.appendlong_1($this.totalFrames)
        $stringBuffer.append_1($this.STRING_ARRAY[4])
        $stringBuffer.appendlong_1([JR]::ldiv($this.totalFrames, $totalTime))
        if (($this.totalRefreshes -gt 0L)) {
            $stringBuffer.append_1($this.STRING_ARRAY[6])
            $stringBuffer.appendlong_1($this.totalRefreshes)
            $stringBuffer.append_1($this.STRING_ARRAY[8])
            $stringBuffer.appendlong_1([JR]::ldiv($this.totalRefreshes, $totalTime))
            $stringBuffer.append_1([CommonSeps]::getInstance_0().NEW_LINE)
        }
        return $stringBuffer.toString_0()
        return $null
    }
    [object] toString_0() {
        $totalTime = $this.timeDelayHelper.getElapsed_1($this.gameTickTimeDelayHelper.startTime)
        $totalTime = ([JR]::ldiv($totalTime, 1000L))
        if (($totalTime -gt 0L)) {
            return $this.toStringAt_1($totalTime)
        } else {
            return $this.NOT
        }
        return $null
    }
}


