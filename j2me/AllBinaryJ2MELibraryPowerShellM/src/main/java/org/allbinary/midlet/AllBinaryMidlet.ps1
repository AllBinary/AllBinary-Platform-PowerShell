# Generated Code Do Not Modify
# package org.allbinary.midlet

class AllBinaryMidlet : MIDlet {
    static [string] $jinterfaces = ' CommandListener '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $SET_DISPLAY = $null
    [object] $SETTING_ = $null
    [object] $_DISPLAY_ = $null
    [object] $SETTING_NO_TITLE = $null
    [object] $hashtable = $null
    [object] $midletDestroyed = $false
    static [object] $NULL_ALLBINARY_MIDLET = $null

    static AllBinaryMidlet() {
        [AllBinaryMidlet]::NULL_ALLBINARY_MIDLET = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_AllBinaryMidlet() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.SET_DISPLAY = 'setDisplay'
        $this.SETTING_ = 'Setting: '
        $this._DISPLAY_ = ' Display: '
        $this.SETTING_NO_TITLE = 'Setting: No Title, Display: '
        $this.hashtable = [StdUtil]::getInstance_0().createHashtable_0()
    }
    static [object] getNullInstance_0() {
        if (([JR]::eq([AllBinaryMidlet]::NULL_ALLBINARY_MIDLET, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [AllBinaryMidlet]::NULL_ALLBINARY_MIDLET = [AllBinaryMidlet]::new().jinit_AllBinaryMidlet_0()
        }
        return [AllBinaryMidlet]::NULL_ALLBINARY_MIDLET
        return $null
    }
    [object] jinit_AllBinaryMidlet_0() {
        $this.jinit_MIDlet_0()
        $this.initFields_AllBinaryMidlet()
        $this.logUtil.putF_3($this.commonStrings.CONSTRUCTOR, $this, 'AllBinaryMidlet::AllBinaryMidlet')
        return $this
    }
    [void] setDisplay_1($newDisplay) {
        $title = [StringUtil]::getInstance_0().EMPTY_STRING
        if ((-not [JR]::eq($newDisplay, [NullCanvas]::NULL_CANVAS))) {
            $title = $newDisplay.getTitle_0()
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.SETTING_).append_1($title).append_1($this._DISPLAY_).append_1([StringUtil]::getInstance_0().toString_1($newDisplay)).toString_0(), $this, $this.SET_DISPLAY)
        }
        $display = $this.getDisplay_0()
        $display.setCurrent_1($newDisplay)
    }
    [object] getDisplay_0() {
        return [Display]::getDisplay_1($this)
        return $null
    }
    [object] getCurrentDisplayable_0() {
        return [Display]::getDisplay_1($this).getCurrent_0()
        return $null
    }
    [void] setDestroyed_1($destroyed_l) {
        $this.midletDestroyed = $destroyed_l
    }
    [object] isDestroyed_0() {
        return $this.midletDestroyed
        return $null
    }
    [void] startApp_0() {
        [ForcedLogUtil]::log_2([EventStrings]::getInstance_0().PERFORMANCE_MESSAGE, $this)
    }
    [void] pauseApp_0() {
        [ForcedLogUtil]::log_2([EventStrings]::getInstance_0().PERFORMANCE_MESSAGE, $this)
    }
    [void] destroyAppInRunnable_2($unconditional, $isProgress) {
    }
    [void] destroyApp_1($unconditional) {
        $METHOD_NAME = 'AllBinaryMidlet::destroyApp'
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $METHOD_NAME)
            [PreLogUtil]::put_3([Memory]::getInfo_0(), $this, $METHOD_NAME)
            $this.setDestroyed_1($true)
        } catch {
            $jcaughtN88048 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN88048, [Exception])) {
                $e = $jcaughtN88048
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $METHOD_NAME, $e)
            } else {
                throw $jcaughtN88048
            }
        }
    }
    [void] setStartStateHashtable_1($hashtable_l) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1([CommonLabels]::getInstance_0().START_LABEL).append_1([StringUtil]::getInstance_0().toString_1($hashtable_l)).toString_0(), $this, 'setStartStateHashtable')
        $this.hashtable = $hashtable_l
    }
    [object] getStartStateHashtable_0() {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1([CommonLabels]::getInstance_0().START_LABEL).append_1([StringUtil]::getInstance_0().toString_1($this.hashtable)).toString_0(), $this, 'getStartStateHashtable')
        return $this.hashtable
        return $null
    }
    [object] getCurrentStateHashtable_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, 'getStateHashtable')
        return [StdUtil]::getInstance_0().NULL_TABLE
        return $null
    }
    [void] commandAction_2($command, $displayable) {
    }
}


