# Generated Code Do Not Modify
# package org.allbinary.midlet

class ExitRunnable : JObject {
    static [string] $jinterfaces = ' Runnable '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $midlet = $null
    [object] $processor = $null
    [object] $isProgress = $false

    [void] initFields_ExitRunnable() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_ExitRunnable_3($midlet_l, $processor_l, $isProgress_l) {
        $this.jinit_JObject_0()
        $this.initFields_ExitRunnable()
        $this.midlet = $midlet_l
        $this.isProgress = $isProgress_l
        $this.processor = $processor_l
        return $this
    }
    [void] run_0() {
        try {
            $this.logUtil.putF_3($this.commonStrings.START_RUNNABLE, $this, $this.commonStrings.RUN)
            $this.midlet.destroyAppInRunnable_2($false, $this.isProgress)
            $this.midlet.setDisplay_1([NullCanvas]::NULL_CANVAS)
            $this.midlet.notifyDestroyed_0()
            $this.logUtil.putF_3($this.commonStrings.END_RUNNABLE, $this, $this.commonStrings.RUN)
            $this.processor.process_0()
        } catch {
            $jcaughtN68085 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68085, [Exception])) {
                $e = $jcaughtN68085
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.RUN, $e)
            try {
                $this.processor.process_0()
            } catch {
                $jcaughtN68451 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN68451, [Exception])) {
                    $e2 = $jcaughtN68451
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.RUN, $e)
                } else {
                    throw $jcaughtN68451
                }
            }
            } else {
                throw $jcaughtN68085
            }
        }
    }
}


