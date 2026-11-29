# Generated Code Do Not Modify
# package org.allbinary.game.input

class KeyFactoryInitializer : Init {
    [object] $logUtil = $null

    [void] initFields_KeyFactoryInitializer() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }

    [object] jinit_KeyFactoryInitializer_0() {
        $this.jinit_Init_0()
        $this.initFields_KeyFactoryInitializer()
        return $this
    }
    [void] init_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.INIT)
        [SmallIntegerSingletonFactory]::getInstance_0().initWithRange_2(0x2D0, 6)
    }
}


