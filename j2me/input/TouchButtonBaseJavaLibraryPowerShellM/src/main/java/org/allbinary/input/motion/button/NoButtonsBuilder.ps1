# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class NoButtonsBuilder : BaseTouchInput {
    [object] $logUtil = $null

    [void] initFields_NoButtonsBuilder() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }

    [object] jinit_NoButtonsBuilder_0() {
        $this.jinit_BaseTouchInput_0()
        $this.initFields_NoButtonsBuilder()
        return $this
    }
    [object] getList_0() {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
            $list = [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0()
            return $list
        } catch {
            $jcaughtN67831 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67831, [Exception])) {
                $e = $jcaughtN67831
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_LIST, $e)
            return [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0()
            } else {
                throw $jcaughtN67831
            }
        }
        return $null
    }
}


