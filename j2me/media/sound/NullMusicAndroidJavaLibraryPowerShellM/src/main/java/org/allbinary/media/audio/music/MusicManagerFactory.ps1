# Generated Code Do Not Modify
# package org.allbinary.media.audio.music

class MusicManagerFactory : JObject {

    [void] initFields_MusicManagerFactory() {
    }

    [object] jinit_MusicManagerFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_MusicManagerFactory()
        return $this
    }
    static [object] createMusicManager_1($soundList) {
        return [MusicManager]::new().jinit_MusicManager_2([MusicService], $soundList)
        return $null
    }
}


