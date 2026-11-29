# Generated Code Do Not Modify
# package org.allbinary.media.audio

class SecondaryPlayerQueueFactory : JObject {
    static [object] $SINGLETON = $null

    static SecondaryPlayerQueueFactory() {
        [SecondaryPlayerQueueFactory]::SINGLETON = [PlayerQueue]::new().jinit_PlayerQueue_1(4)
    }

    [void] initFields_SecondaryPlayerQueueFactory() {
    }

    [object] jinit_SecondaryPlayerQueueFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_SecondaryPlayerQueueFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [SecondaryPlayerQueueFactory]::SINGLETON
        return $null
    }
}


