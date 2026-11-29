# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class GameRunnable : JObject {
    static [string] $jinterfaces = ' Runnable '
    [object] $WAIT = 0
    [object] $FAST = 0
    [object] $waitInMillis = 0L

    [void] initFields_GameRunnable() {
        $this.WAIT = 240
        $this.FAST = 60
        $this.waitInMillis = [long]($this.WAIT)
    }
    [object] jinit_GameRunnable_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameRunnable()
        return $this
    }
    [void] run_0() {
        [DisplayInfoSingleton]::getInstance_0().process_0()
    }
    [void] processLoopSleep_0() {
        [Thread]::sleep_1($this.waitInMillis)
    }
}


