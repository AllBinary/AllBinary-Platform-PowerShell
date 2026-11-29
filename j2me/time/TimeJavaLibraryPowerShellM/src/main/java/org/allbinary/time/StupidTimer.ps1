# Generated Code Do Not Modify
# package org.allbinary.time

class StupidTimer : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $nullUtil = $null
    [object] $threadObjectUtil = $null

    [void] initFields_StupidTimer() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.nullUtil = [NullUtil]::getInstance_0()
        $this.threadObjectUtil = [ThreadObjectUtil]::getInstance_0()
    }

    [object] jinit_StupidTimer_0() {
        $this.jinit_JObject_0()
        $this.initFields_StupidTimer()
        return $this
    }
    [object] visitBool_1($visitorInterface) {
        $result = $visitorInterface.visit_1($this.nullUtil.NULL_OBJECT)
        $result2 = $result.booleanValue_0()
        return $result2
        return $null
    }
    [void] visit_2($visitorInterface, $timeDelayHelper) {
        $tookTooLong = $false
        $WAITING_FOR = 'Waiting for: '
        [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1($WAITING_FOR).append_1([StringUtil]::getInstance_0().toString_1($visitorInterface)).toString_0(), $this, $this.commonStrings.VISIT)
        $index = 0
        while ($this.visitBool_1($visitorInterface)) {
            if ((($index % 10) -eq 0)) {
                [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1($WAITING_FOR).appendint_1($index).toString_0(), $this, $this.commonStrings.VISIT)
            }
            $index++
            if ($true) {
                $this.threadObjectUtil.waitObjectFor_2($this, 1800)
            }
            if ($timeDelayHelper.isTimeTNT_0()) {
                $tookTooLong = $true
                break
            }
        }
        if ($tookTooLong) {
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.VISIT, [Exception]::new().jinit_Exception_1([StringMaker]::new().jinit_StringMaker_0().append_1('Took Too Long: ').append_1([StringUtil]::getInstance_0().toString_1($visitorInterface)).toString_0()))
        } else {
            [PreLogUtil]::put_3($timeDelayHelper.toString_0(), $this, $this.commonStrings.VISIT)
        }
    }
    [void] stopWaiting_0() {
        if ($true) {
            $this.threadObjectUtil.notifyObject_1($this)
        }
    }
}


