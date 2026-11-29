# Generated Code Do Not Modify
# package org.allbinary.game.score

class LastFetchHighScoresFactory : JObject {
    [object] $highScoresArray = $null
    static [object] $instance = $null

    static LastFetchHighScoresFactory() {
        [LastFetchHighScoresFactory]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_LastFetchHighScoresFactory() {
        $this.highScoresArray = [NoHighScoresFactory]::getInstance_0().NO_HIGH_SCORES
    }

    [object] jinit_LastFetchHighScoresFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_LastFetchHighScoresFactory()
        return $this
    }
    static [object] getInstance_0() {
        if (([JR]::eq([LastFetchHighScoresFactory]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [LastFetchHighScoresFactory]::instance = [LastFetchHighScoresFactory]::new().jinit_LastFetchHighScoresFactory_0()
        }
        return [LastFetchHighScoresFactory]::instance
        return $null
    }
}


