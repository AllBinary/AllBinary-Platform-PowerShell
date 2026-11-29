# Generated Code Do Not Modify
# package org.allbinary.media.audio

class SoundStrings : JObject {
    [object] $STOP_ALL = $null
    [object] $CLOSE_ALL = $null
    [object] $SOUND = $null
    [object] $INIT_SOUND = $null
    [object] $STOPPING_SOUND = $null
    [object] $CLOSING_SOUND = $null
    static [object] $instance = $null

    static SoundStrings() {
        [SoundStrings]::instance = [SoundStrings]::new().jinit_SoundStrings_0()
    }

    [void] initFields_SoundStrings() {
        $this.STOP_ALL = 'stopAll'
        $this.CLOSE_ALL = 'closeAll'
        $this.SOUND = ' Sound: '
        $this.INIT_SOUND = 'Initializing Sound: '
        $this.STOPPING_SOUND = 'Stopping Sound: '
        $this.CLOSING_SOUND = 'Closing Sound: '
    }

    [object] jinit_SoundStrings_0() {
        $this.jinit_JObject_0()
        $this.initFields_SoundStrings()
        return $this
    }
    static [object] getInstance_0() {
        return [SoundStrings]::instance
        return $null
    }
}


