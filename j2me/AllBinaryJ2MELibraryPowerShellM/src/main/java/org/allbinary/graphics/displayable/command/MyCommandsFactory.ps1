# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable.command

class MyCommandsFactory : JObject {
    [object] $NO_COMMAND = $null
    [object] $GAUGE_CHANGE = $null
    [object] $SET_DISPLAYABLE = $null
    [object] $PAUSE_COMMAND = $null
    [object] $RESUME_COMMAND = $null
    static [object] $instance = $null

    static MyCommandsFactory() {
        [MyCommandsFactory]::instance = [MyCommandsFactory]::new().jinit_MyCommandsFactory_0()
    }

    [void] initFields_MyCommandsFactory() {
        $this.NO_COMMAND = [JCommand]::new().jinit_JCommand_4([StringUtil]::getInstance_0().EMPTY_STRING, [StringUtil]::getInstance_0().EMPTY_STRING, [JR]::i32(-1), [JR]::i32(-1))
        $this.GAUGE_CHANGE = [JCommand]::new().jinit_JCommand_4('GAUGE_CHANGE', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::ITEM, 1)
        $this.SET_DISPLAYABLE = [JCommand]::new().jinit_JCommand_4('Display', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 2)
        $this.PAUSE_COMMAND = [JCommand]::new().jinit_JCommand_4('Pause', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 0)
        $this.RESUME_COMMAND = [JCommand]::new().jinit_JCommand_4('Resume', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 0)
    }
    static [object] getInstance_0() {
        return [MyCommandsFactory]::instance
        return $null
    }
    [object] jinit_MyCommandsFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_MyCommandsFactory()
        return $this
    }
}


