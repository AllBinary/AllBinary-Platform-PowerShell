# Generated Code Do Not Modify
# package org.allbinary.media.audio

class AndroidMediaPlayerWrapper : BasicPlayer {
    [object] $logUtil = $null
    [object] $mediaPlayer = $null
    static [object] $NULL_ANDROID_MEDIA_PLAYER_WRAPPER = $null

    static AndroidMediaPlayerWrapper() {
        [AndroidMediaPlayerWrapper]::NULL_ANDROID_MEDIA_PLAYER_WRAPPER = [AndroidMediaPlayerWrapper]::createPlayerWrapper_0()
    }

    [void] initFields_AndroidMediaPlayerWrapper() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.mediaPlayer = [NullAndroidCanvas]::NULL_MEDIA_PLAYER
    }
    static [object] createPlayerWrapper_0() {
        try {
            return [AndroidMediaPlayerWrapper]::new().jinit_AndroidMediaPlayerWrapper_1([StringUtil]::getInstance_0().EMPTY_STRING)
        } catch {
            $jcaughtN73201 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73201, [Exception])) {
                $e = $jcaughtN73201
            throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
            } else {
                throw $jcaughtN73201
            }
        }
        return $null
    }
    [object] jinit_AndroidMediaPlayerWrapper_1($resource) {
        $this.jinit_BasicPlayer_0()
        $this.initFields_AndroidMediaPlayerWrapper()
        try {
            if (([JR]::eq($resource, [StringUtil]::getInstance_0().EMPTY_STRING))) {
            } else {
                $resourceUtil = [ResourceUtil]::getInstance_0()
                $mediaPlayer_l = [MediaPlayer]::create_2($resourceUtil.getContext_0(), $resourceUtil.getResourceId_1($resource).intValue_0())
                if (([JR]::isNull($mediaPlayer_l))) {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1([StringMaker]::new().jinit_StringMaker_0().append_1('Failed to create media player for: ').append_1($resource).append_1(' with id: ').append_1($resourceUtil.getResourceId_1($resource).toString_0()).toString_0()))
                }
                $this.setMediaPlayer_1($mediaPlayer_l)
                $this.mediaPlayer.setLooping_1($false)
            }
        } catch {
            $jcaughtN73490 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73490, [Exception])) {
                $e = $jcaughtN73490
            $this.logUtil.put_4(($this.commonStrings.EXCEPTION_LABEL + $resource), $this, $this.commonStrings.CONSTRUCTOR, $e)
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN73490
            }
        }
        return $this
    }
    [void] setLoopCount_1($count) {
        ([BasicPlayer]$this).setLoopCount_1($count)
        if (((-not [JR]::eq($this.mediaPlayer, [NullAndroidCanvas]::NULL_MEDIA_PLAYER)) -and (-not [JR]::isNull($this.mediaPlayer)))) {
            if (($count -eq 0)) {
                $this.mediaPlayer.setLooping_1($false)
            } else {
            }
        }
    }
    [void] addPlayerListener_1($playerListener) {
        ([BasicPlayer]$this).addPlayerListener_1($playerListener)
    }
    [void] removePlayerListener_1($playerListener) {
        ([BasicPlayer]$this).removePlayerListener_1($playerListener)
    }
    [object] getState_0() {
        if ($this.mediaPlayer.isPlaying_0()) {
            return [Player]::STARTED
        } else {
            return [Player]::PREFETCHED
        }
        return $null
    }
    [void] close_0() {
        try {
            $this.mediaPlayer.release_0()
            $this.mediaPlayer = [NullAndroidCanvas]::NULL_MEDIA_PLAYER
        } catch {
            $jcaughtN74607 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74607, [Exception])) {
                $e = $jcaughtN74607
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.CLOSE, $e)
            } else {
                throw $jcaughtN74607
            }
        }
    }
    [void] start_0() {
        try {
            if ($this.mediaPlayer.isPlaying_0()) {
                $this.mediaPlayer.pause_0()
                $this.mediaPlayer.seekTo_1(0)
            }
            $this.mediaPlayer.start_0()
            ([BasicPlayer]$this).start_0()
        } catch {
            $jcaughtN74819 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74819, [Exception])) {
                $e = $jcaughtN74819
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.START_METHOD_NAME, $e)
            } else {
                throw $jcaughtN74819
            }
        }
    }
    [void] stop_0() {
        try {
            $this.mediaPlayer.stop_0()
            $this.mediaPlayer.prepare_0()
            ([BasicPlayer]$this).stop_0()
        } catch {
            $jcaughtN75116 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75116, [Exception])) {
                $e = $jcaughtN75116
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'stop', $e)
            } else {
                throw $jcaughtN75116
            }
        }
    }
    [void] update_1($event_) {
        $this.logUtil.putF_3(('LineEvent: ' + $event_), $this, $this.commonStrings.UPDATE)
        $size = $this.listenersList.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $listener = $this.listenersList.objectArray[$index]
            $listener.playerUpdate_3($this, $event_, [NullUtil]::getInstance_0().NULL_OBJECT)
        }
    }
    [void] setVolume_2($leftVolume, $rightVolume) {
        $this.mediaPlayer.setVolume_2([JR]::f32(([JR]::f32($leftVolume)) / [JR]::f32(100.0)), [JR]::f32(([JR]::f32($rightVolume)) / [JR]::f32(100.0)))
    }
    [object] getDuration_0() {
        return [JR]::d2l($this.mediaPlayer.getDuration_0())
        return $null
    }
    [void] setMediaPlayer_1($mediaPlayer_l) {
        $this.mediaPlayer = $mediaPlayer_l
    }
    [object] getMediaPlayer_0() {
        return $this.mediaPlayer
        return $null
    }
}


