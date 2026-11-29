# Generated Code Do Not Modify
# package org.allbinary.thread

class ABRunnable : JObject {
    static [string] $jinterfaces = ' RunnableInterface '
    [object] $running = $false

    [void] initFields_ABRunnable() {
        $this.running = $false
    }

    [object] jinit_ABRunnable_0() {
        $this.jinit_JObject_0()
        $this.initFields_ABRunnable()
        return $this
    }
    [void] setThread_1($thread) {
    }
    [object] isRunning_0() {
        return $this.running
        return $null
    }
    [void] setRunning_1($running_l) {
        $this.running = $running_l
    }
    [void] run_0() {
    }
    [object] getType_0() {
        return [JR]::i32(-1)
        return $null
    }
}


