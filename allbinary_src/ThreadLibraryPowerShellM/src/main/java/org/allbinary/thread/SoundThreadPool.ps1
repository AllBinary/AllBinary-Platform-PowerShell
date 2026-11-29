# Generated Code Do Not Modify
# package org.allbinary.thread

class SoundThreadPool : JObject {
    static [object] $instance = $null

    static SoundThreadPool() {
        [SoundThreadPool]::instance = [ThreadPool]::new().jinit_ThreadPool_3('Sound', 1, [ThreadPool]::NORMAL_PRIORITY)
    }

    [void] initFields_SoundThreadPool() {
    }

    [object] jinit_SoundThreadPool_0() {
        $this.jinit_JObject_0()
        $this.initFields_SoundThreadPool()
        return $this
    }
    static [object] getInstance_0() {
        return [SoundThreadPool]::instance
        return $null
    }
}


