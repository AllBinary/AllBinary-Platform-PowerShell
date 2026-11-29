# Generated Code Do Not Modify
# package org.allbinary.game.score

class RemoteErrorHighScoresSingletonFactory : JObject {
    static [object] $SINGLETON = $null

    static RemoteErrorHighScoresSingletonFactory() {
        [RemoteErrorHighScoresSingletonFactory]::SINGLETON = [HighScores]::new().jinit_HighScores_3([CommonStrings]::getInstance_0().LOADING, 'Remote High Scores Did Not Load', [CommonStrings]::getInstance_0().PERIODS)
    }

    [void] initFields_RemoteErrorHighScoresSingletonFactory() {
    }

    [object] jinit_RemoteErrorHighScoresSingletonFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_RemoteErrorHighScoresSingletonFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [RemoteErrorHighScoresSingletonFactory]::SINGLETON
        return $null
    }
}


