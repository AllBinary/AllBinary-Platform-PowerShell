# Generated Code Do Not Modify
# package org.allbinary.thread

class NullRunnable : ARunnable {
    static [object] $instance = $null

    static NullRunnable() {
        [NullRunnable]::instance = [NullRunnable]::new().jinit_NullRunnable_0()
    }

    [void] initFields_NullRunnable() {
    }
    static [object] getInstance_0() {
        return [NullRunnable]::instance
        return $null
    }
    [object] jinit_NullRunnable_0() {
        $this.jinit_ARunnable_0()
        $this.initFields_NullRunnable()
        return $this
    }
}


