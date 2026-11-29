# Generated Code Do Not Modify
# package org.allbinary.game.configuration.event

class ChangedGameFeatureListener : BaseChangedGameFeatureListener {
    static [object] $gameFeatureListener = $null

    static ChangedGameFeatureListener() {
        [ChangedGameFeatureListener]::gameFeatureListener = [ChangedGameFeatureListener]::new().jinit_ChangedGameFeatureListener_0()
    }

    [void] initFields_ChangedGameFeatureListener() {
    }

    [object] jinit_ChangedGameFeatureListener_0() {
        $this.jinit_BaseChangedGameFeatureListener_0()
        $this.initFields_ChangedGameFeatureListener()
        return $this
    }
    static [object] getInstance_0() {
        return [ChangedGameFeatureListener]::gameFeatureListener
        return $null
    }
    [object] isChangedGameConfiguration_1($gameConfiguration) {
        return $this.list.contains_1($gameConfiguration)
        return $null
    }
}


