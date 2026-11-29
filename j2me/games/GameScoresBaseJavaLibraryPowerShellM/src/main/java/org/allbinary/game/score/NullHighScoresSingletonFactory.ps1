# Generated Code Do Not Modify
# package org.allbinary.game.score

class NullHighScoresSingletonFactory : JObject {
    static [object] $SINGLETON = $null

    static NullHighScoresSingletonFactory() {
        [NullHighScoresSingletonFactory]::SINGLETON = [HighScores]::new().jinit_HighScores_3([CommonStrings]::getInstance_0().LOADING, 'High Scores Not Loaded', [CommonStrings]::getInstance_0().PERIODS)
    }

    [void] initFields_NullHighScoresSingletonFactory() {
    }

    [object] jinit_NullHighScoresSingletonFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_NullHighScoresSingletonFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [NullHighScoresSingletonFactory]::SINGLETON
        return $null
    }
}


