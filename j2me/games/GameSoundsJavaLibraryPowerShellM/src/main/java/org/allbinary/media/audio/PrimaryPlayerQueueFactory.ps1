# Generated Code Do Not Modify
# package org.allbinary.media.audio

class PrimaryPlayerQueueFactory : JObject {
    static [object] $SINGLETON = $null

    static PrimaryPlayerQueueFactory() {
        [PrimaryPlayerQueueFactory]::SINGLETON = [PlayerQueue]::new().jinit_PlayerQueue_1(4)
    }

    [void] initFields_PrimaryPlayerQueueFactory() {
    }

    [object] jinit_PrimaryPlayerQueueFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_PrimaryPlayerQueueFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [PrimaryPlayerQueueFactory]::SINGLETON
        return $null
    }
}


