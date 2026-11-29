# Generated Code Do Not Modify
# package org.allbinary.thread

class NullABRunnable : ABRunnable {
    static [object] $instance = $null

    static NullABRunnable() {
        [NullABRunnable]::instance = [NullABRunnable]::new().jinit_NullABRunnable_0()
    }

    [void] initFields_NullABRunnable() {
    }

    [object] jinit_NullABRunnable_0() {
        $this.jinit_ABRunnable_0()
        $this.initFields_NullABRunnable()
        return $this
    }
    static [object] getInstance_0() {
        return [NullABRunnable]::instance
        return $null
    }
    [object] isRunning_0() {
        return $false
        return $null
    }
}


