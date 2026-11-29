# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class BasicTouchButtonsBuilder : BaseTouchInput {
    [object] $logUtil = $null
    static [object] $SINGLETON = $null

    static BasicTouchButtonsBuilder() {
        [BasicTouchButtonsBuilder]::SINGLETON = [BasicTouchButtonsBuilder]::new().jinit_BasicTouchButtonsBuilder_0()
    }

    [void] initFields_BasicTouchButtonsBuilder() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }

    [object] jinit_BasicTouchButtonsBuilder_0() {
        $this.jinit_BaseTouchInput_0()
        $this.initFields_BasicTouchButtonsBuilder()
        return $this
    }
    static [object] getInstance_0() {
        return [BasicTouchButtonsBuilder]::SINGLETON
        return $null
    }
    [object] getList_0() {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.GET_LIST)
            $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            return $list
        } catch {
            $jcaughtN68040 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68040, [Exception])) {
                $e = $jcaughtN68040
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_LIST, $e)
            return [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0()
            } else {
                throw $jcaughtN68040
            }
        }
        return $null
    }
}


