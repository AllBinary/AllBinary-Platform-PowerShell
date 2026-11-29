# Generated Code Do Not Modify
# package org.allbinary.time

class GameTickTimeDelayHelperFactory : JObject {
    static [object] $instance = $null

    static GameTickTimeDelayHelperFactory() {
        [GameTickTimeDelayHelperFactory]::instance = [GameTickTimeDelayHelper]::new().jinit_GameTickTimeDelayHelper_1([JR]::i32(-1))
    }

    [void] initFields_GameTickTimeDelayHelperFactory() {
    }
    static [object] getInstance_0() {
        return [GameTickTimeDelayHelperFactory]::instance
        return $null
    }
    [object] jinit_GameTickTimeDelayHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameTickTimeDelayHelperFactory()
        return $this
    }
}


