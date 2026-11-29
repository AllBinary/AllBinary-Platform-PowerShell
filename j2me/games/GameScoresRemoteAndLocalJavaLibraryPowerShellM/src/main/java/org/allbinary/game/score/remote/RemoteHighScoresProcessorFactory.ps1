# Generated Code Do Not Modify
# package org.allbinary.game.score.remote

class RemoteHighScoresProcessorFactory : JObject {
    static [object] $SINGLETON = $null

    static RemoteHighScoresProcessorFactory() {
        [RemoteHighScoresProcessorFactory]::SINGLETON = [RemoteHighScoresProcessor]::new().jinit_RemoteHighScoresProcessor_0()
    }

    [void] initFields_RemoteHighScoresProcessorFactory() {
    }

    [object] jinit_RemoteHighScoresProcessorFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_RemoteHighScoresProcessorFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [RemoteHighScoresProcessorFactory]::SINGLETON
        return $null
    }
}


