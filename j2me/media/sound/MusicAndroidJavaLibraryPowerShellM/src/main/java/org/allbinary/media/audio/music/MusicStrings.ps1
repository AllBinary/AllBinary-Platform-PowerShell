# Generated Code Do Not Modify
# package org.allbinary.media.audio.music

class MusicStrings : JObject {
    [object] $SONG_EXTRA = $null
    [object] $LEFT_VOLUME = $null
    [object] $RIGHT_VOLUME = $null
    static [object] $instance = $null

    static MusicStrings() {
        [MusicStrings]::instance = [MusicStrings]::new().jinit_MusicStrings_0()
    }

    [void] initFields_MusicStrings() {
        $this.SONG_EXTRA = 'SONG'
        $this.LEFT_VOLUME = 'LEFT_VOLUME'
        $this.RIGHT_VOLUME = 'RIGHT_VOLUME'
    }

    [object] jinit_MusicStrings_0() {
        $this.jinit_JObject_0()
        $this.initFields_MusicStrings()
        return $this
    }
    static [object] getInstance_0() {
        return [MusicStrings]::instance
        return $null
    }
}


