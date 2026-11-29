# Generated Code Do Not Modify
# package org.allbinary.game.input

class NoPlayerGameInput : PlayerGameInput {
    static [object] $SINGLETON = $null

    static NoPlayerGameInput() {
        [NoPlayerGameInput]::SINGLETON = [NoPlayerGameInput]::new().jinit_NoPlayerGameInput_0()
    }

    [void] initFields_NoPlayerGameInput() {
    }
    static [object] getInstance_0() {
        return [NoPlayerGameInput]::SINGLETON
        return $null
    }
    [object] jinit_NoPlayerGameInput_0() {
        $this.jinit_PlayerGameInput_3([BasicArrayListD]::new().jinit_BasicArrayListD_0(), [BasicArrayListD]::new().jinit_BasicArrayListD_0(), [JR]::i32(-1))
        $this.initFields_NoPlayerGameInput()
        return $this
    }
    [void] onDownGameKeyEvent_1($gameKeyEvent) {
    }
    [void] onUpGameKeyEvent_1($gameKeyEvent) {
    }
}


