# Generated Code Do Not Modify
# package org.allbinary.media.audio

class MediaPlayerUtil : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static MediaPlayerUtil() {
        [MediaPlayerUtil]::instance = [MediaPlayerUtil]::new().jinit_MediaPlayerUtil_0()
    }

    [void] initFields_MediaPlayerUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }

    [object] jinit_MediaPlayerUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_MediaPlayerUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [MediaPlayerUtil]::instance
        return $null
    }
    [void] waitForMediaPlayer_1($mediaPlayer) {
        $MESSAGE = 'Not Stopped Waiting'
        $METHOD_NAME = 'wait'
        $index = 0
        while (($mediaPlayer.isPlaying_0() -and ($index -lt 50))) {
            $this.logUtil.putF_3($MESSAGE, $this, $METHOD_NAME)
            [Thread]::sleep_1(100)
            $index++
        }
    }
}


