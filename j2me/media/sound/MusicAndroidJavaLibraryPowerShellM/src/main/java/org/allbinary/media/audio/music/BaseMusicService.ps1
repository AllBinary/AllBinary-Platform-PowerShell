# Generated Code Do Not Modify
# package org.allbinary.media.audio.music

class BaseMusicService : Service {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $commonStateStrings = $null
    [object] $ALREADY_PLAYING = $null
    [object] $WAITING_FOR_MUSIC_TO_END = $null
    [object] $player = $null
    [object] $songId = 0
    [object] $leftVolume = 0
    [object] $rightVolume = 0

    [void] initFields_BaseMusicService() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.commonStateStrings = [CommonStateStrings]::getInstance_0()
        $this.ALREADY_PLAYING = 'This is one song per music service'
        $this.WAITING_FOR_MUSIC_TO_END = 'Waiting for music to end'
        $this.player = [NullAndroidCanvas]::NULL_MEDIA_PLAYER
        $this.songId = [JR]::i32(-1)
        $this.leftVolume = [JR]::i32(-1)
        $this.rightVolume = [JR]::i32(-1)
    }

    [object] jinit_BaseMusicService_0() {
        $this.jinit_Service_0()
        $this.initFields_BaseMusicService()
        return $this
    }
    [object] onBind_1($intent) {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStateStrings.BIND)
        return $null
        return $null
    }
    [void] onCreate_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStateStrings.CREATE)
    }
    [void] onDestroy_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStateStrings.DESTROY)
        if ((-not [JR]::eq($this.player, [NullAndroidCanvas]::NULL_MEDIA_PLAYER))) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStateStrings.PAUSE)
            $this.player.stop_0()
            $this.player.reset_0()
            $this.player.release_0()
        }
    }
    [void] pause_0() {
        if ((-not [JR]::eq($this.player, [NullAndroidCanvas]::NULL_MEDIA_PLAYER))) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStateStrings.PAUSE)
            $this.player.pause_0()
        }
    }
    [void] resume_0() {
        if (((-not [JR]::eq($this.player, [NullAndroidCanvas]::NULL_MEDIA_PLAYER)) -and (-not $this.player.isPlaying_0()))) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStateStrings.RESUME)
            $this.player.start_0()
        }
    }
    [void] start_0() {
        $this.player = [MediaPlayer]::create_2($this, $this.songId)
        $this.player.setVolume_2([JR]::f32(([JR]::f32($this.leftVolume)) / [JR]::f32(100.0)), [JR]::f32(([JR]::f32($this.rightVolume)) / [JR]::f32(100.0)))
        $this.player.setLooping_1($false)
        $this.player.start_0()
    }
    [void] onStart_2($intent, $startid) {
        $this.onStartCommandIntent_1($intent)
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStateStrings.START)
    }
    [object] onStartCommand_3($intent, $flags, $startId) {
        $this.onStartCommandIntent_1($intent)
        return [Service]::START_STICKY
        return $null
    }
    [void] onStartCommandIntent_1($intent) {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStateStrings.ON_START_COMMAND)
        $musicStrings = [MusicStrings]::getInstance_0()
        if ((-not [JR]::isNull($intent))) {
            $command = $intent.getIntExtra_2($this.commonStateStrings.ON_START_COMMAND, [JR]::i32(-1))
            $this.logUtil.putF_3(([CommonLabels]::getInstance_0().COMMAND_LABEL + [JR]::str($command)), $this, $this.commonStateStrings.ON_START_COMMAND)
            if (($command -eq 1)) {
                $this.pause_0()
                return
            } elseif (($command -eq 2)) {
                $this.resume_0()
                return
            } else {
                $this.songId = $intent.getIntExtra_2($musicStrings.SONG_EXTRA, [JR]::i32(-1))
                $this.leftVolume = $intent.getIntExtra_2($musicStrings.LEFT_VOLUME, [JR]::i32(-1))
                $this.rightVolume = $intent.getIntExtra_2($musicStrings.RIGHT_VOLUME, [JR]::i32(-1))
            }
        } else {
            throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_1('Started service without intent'))
        }
        if (($this.songId -ne [JR]::i32(-1))) {
            [JSystem]::gc_0()
            if (((-not [JR]::eq($this.player, [NullAndroidCanvas]::NULL_MEDIA_PLAYER)) -and $this.player.isPlaying_0())) {
                $player_l = $this.player
                $this.logUtil.putF_3($this.ALREADY_PLAYING, $this, $this.commonStateStrings.ON_START_COMMAND)
                $runnable = [BaseMusicService_MusicRunnable]::new().jinit_BaseMusicService_MusicRunnable_3($this, $player_l, $intent)
                $thread = [Thread]::new().jinit_Thread_1($runnable)
                $thread.start_0()
                return
            }
            $this.start_0()
        }
    }
}

class BaseMusicService_MusicRunnable : ARunnable {
    [object] $baseMusicService = $null
    [object] $player = $null
    [object] $intent = $null

    [void] initFields_BaseMusicService_MusicRunnable() {
    }
        [object] jinit_BaseMusicService_MusicRunnable_3($baseMusicService_l, $player_l, $intent_l) {
            $this.jinit_ARunnable_0()
            $this.initFields_BaseMusicService_MusicRunnable()
            $this.baseMusicService = $baseMusicService_l
            $this.player = $player_l
            $this.intent = $intent_l
            return $this
        }
        [void] run_0() {
            $logUtil = [LogUtil]::getInstance_0()
            $commonStrings = [CommonStrings]::getInstance_0()
            $commonStateStrings = [CommonStateStrings]::getInstance_0()
            try {
                while ($this.player.isPlaying_0()) {
                    $logUtil.putF_3($this.baseMusicService.WAITING_FOR_MUSIC_TO_END, $this, $commonStateStrings.ON_START_COMMAND)
                    [Thread]::sleep_1(1200)
                }
                $this.baseMusicService.onStartCommandIntent_1($this.intent)
            } catch {
                $jcaughtN73557 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN73557, [Exception])) {
                    $e = $jcaughtN73557
                $logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStateStrings.ON_START_COMMAND, $e)
                } else {
                    throw $jcaughtN73557
                }
            }
        }
}


