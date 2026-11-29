# Generated Code Do Not Modify
# package org.allbinary.canvas

class ProfilingRefreshHelper : AndroidGameStatistics {
    [object] $firstTime = $false
    [object] $bestFrameProcessingTime = 0
    [object] $worstFrameProcessingTime = 0
    [object] $frameProcessingTimeElapsed = 0L
    static [object] $instance = $null

    static ProfilingRefreshHelper() {
        [ProfilingRefreshHelper]::instance = [ProfilingRefreshHelper]::new().jinit_ProfilingRefreshHelper_0()
    }

    [void] initFields_ProfilingRefreshHelper() {
        $this.firstTime = $true
    }
    static [object] getInstance_0() {
        return [ProfilingRefreshHelper]::instance
        return $null
    }
    [object] jinit_ProfilingRefreshHelper_0() {
        $this.jinit_AndroidGameStatistics_0()
        $this.initFields_ProfilingRefreshHelper()
        return $this
    }
    [void] initView_1($view_l) {
        ([AndroidGameStatistics]$this).initView_1($view_l)
        $this.frameProcessingTimeElapsed = $this.getTimeDelayHelper_0().getStartTime_0()
        $this.bestFrameProcessingTime = [JInteger]::MAX_VALUE
        $this.worstFrameProcessingTime = 0
    }
    [void] nextFrame_0() {
        $this.frameProcessingTimeElapsed = [JR]::i64([JSystem]::currentTimeMillis_0() - $this.frameProcessingTimeElapsed)
        if (($this.firstTime -ne $true)) {
            if (($this.frameProcessingTimeElapsed -gt [long]($this.worstFrameProcessingTime))) {
                $this.worstFrameProcessingTime = [JR]::i32($this.frameProcessingTimeElapsed)
            }
            if (($this.frameProcessingTimeElapsed -lt [long]($this.bestFrameProcessingTime))) {
                $this.bestFrameProcessingTime = [JR]::i32($this.frameProcessingTimeElapsed)
            }
        } else {
            $this.firstTime = $false
        }
        ([AndroidGameStatistics]$this).nextFrame_0()
    }
    [object] toString_0() {
        return [StringMaker]::new().jinit_StringMaker_0().append_1(([AndroidGameStatistics]$this).toString_0()).append_1(' Worst: ').appendint_1($this.worstFrameProcessingTime).append_1(' Best: ').appendint_1($this.bestFrameProcessingTime).toString_0()
        return $null
    }
}


