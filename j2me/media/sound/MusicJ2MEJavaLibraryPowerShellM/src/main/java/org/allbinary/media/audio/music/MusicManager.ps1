# Generated Code Do Not Modify
# package org.allbinary.media.audio.music

class MusicManager : JObject {
    [object] $commonStrings = $null
    [object] $commonSeps = $null
    [object] $basicArrayListUtil = $null
    [object] $gameTickTimeDelayHelper = $null
    [object] $playerStateUtil = $null
    [object] $timeDelayHelper = $null
    [object] $playerListener = $null
    [object] $PLAY = $null
    [object] $SONG = $null
    [object] $NEXT_SONG = $null
    [object] $STOPPING = $null
    [object] $ENDING = $null
    [object] $WAITING_FOR_MEDIA_TO_END = $null
    [object] $ALREADY_PLAYING = $null
    [object] $ALREADY_ENDED = $null
    [object] $songList = $null
    [object] $currentSongSound = $null
    [object] $nextSongSound = $null
    [object] $reset = $false
    [object] $noDuration = $false
    [object] $stopped = $false

    [void] initFields_MusicManager() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.commonSeps = [CommonSeps]::getInstance_0()
        $this.basicArrayListUtil = [BasicArrayListUtil]::getInstance_0()
        $this.gameTickTimeDelayHelper = [GameTickTimeDelayHelperFactory]::getInstance_0()
        $this.playerStateUtil = [PlayerStateUtil]::getInstance_0()
        $this.timeDelayHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(0)
        $this.playerListener = [MusicManager_MusicManagerPlayerListener]::new().jinit_MusicManager_MusicManagerPlayerListener_1($this)
        $this.PLAY = 'Play '
        $this.SONG = ' for: '
        $this.NEXT_SONG = ([CommonLabels]::getInstance_0().NEXT + ' Song: ')
        $this.STOPPING = 'Stopping Current Song: '
        $this.ENDING = 'Ending Current Song: '
        $this.WAITING_FOR_MEDIA_TO_END = 'Waiting for media to end'
        $this.ALREADY_PLAYING = 'Already Playing: '
        $this.ALREADY_ENDED = 'Last Song already ended: '
        $this.currentSongSound = [NoSound]::getInstance_0()
        $this.nextSongSound = [NoSound]::getInstance_0()
        $this.stopped = $true
    }
    [object] jinit_MusicManager_2($musicServiceClass, $songList_l) {
        $this.jinit_JObject_0()
        $this.initFields_MusicManager()
        $this.songList = $songList_l
        return $this
    }
    [void] startNewSong_0() {
        if (([JR]::eq($this.nextSongSound, [NoSound]::getInstance_0()))) {
            $randomSongSound = $this.basicArrayListUtil.getRandom_1($this.songList)
            $this.nextSong_3($randomSongSound, 0, 0)
        }
        $this.process_0()
    }
    [void] nextSong_3($nextSongSound_l, $leftVolume, $rightVolume) {
        [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.NEXT_SONG).append_1($nextSongSound_l.getResource_0()).toString_0(), $this, $this.commonStrings.PROCESS)
        $this.nextSongSound = $nextSongSound_l
        $this.reset_0()
        $this.stopped = $false
    }
    [void] reset_0() {
        $this.reset = $true
    }
    [void] process_0() {
        try {
            if ($this.stopped) {
                return
            }
            if (($this.songList.size_0() -eq 0)) {
                return
            }
            if (((($this.timeDelayHelper.isTime_1($this.gameTickTimeDelayHelper.startTime) -and (-not $this.noDuration))) -or $this.reset)) {
                $this.reset = $false
                $this.noDuration = $false
                $endingCurrentSongSound = $this.currentSongSound
                $nextSongSound_l = $this.nextSongSound
                $this.nextSongSound = [NoSound]::getInstance_0()
                if (([JR]::eq($nextSongSound_l, [NoSound]::getInstance_0()))) {
                    $this.currentSongSound = [BasicArrayListUtil]::getInstance_0().getRandom_1($this.songList)
                } else {
                    $this.currentSongSound = $nextSongSound_l
                }
                $startingCurrentSongSound = $this.currentSongSound
                $duration = [JR]::d2l($this.currentSongSound.getDuration_0())
                $this.timeDelayHelper.delay = [JR]::i32($duration)
                if (($duration -le 0L)) {
                    $NO_DURATION_FOR = 'No Duration for: '
                    [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1($NO_DURATION_FOR).append_1($this.currentSongSound.getResource_0()).toString_0(), $this, $this.commonStrings.PROCESS)
                    $this.currentSongSound.getPlayerP_0().addPlayerListener_1($this.playerListener)
                    $this.noDuration = $true
                }
                if ((-not [JR]::eq($endingCurrentSongSound, [NoSound]::getInstance_0()))) {
                    if ((([JR]::eq($endingCurrentSongSound, $startingCurrentSongSound)) -and ([JR]::eq($endingCurrentSongSound.getPlayerP_0().getState_0(), [Player]::STARTED)))) {
                        [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.ALREADY_PLAYING).append_1($endingCurrentSongSound.getResource_0()).toString_0(), $this, $this.commonStrings.PROCESS)
                        [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.STOPPING).append_1($endingCurrentSongSound.getResource_0()).append_1($this.SONG).appendlong_1($duration).toString_0(), $this, $this.commonStrings.PROCESS)
                        $endingCurrentSongSound.getPlayerP_0().stop_0()
                        $this.waitForStateChange_2($endingCurrentSongSound, $startingCurrentSongSound)
                    } else {
                        if (([JR]::eq($endingCurrentSongSound.getPlayerP_0().getState_0(), [Player]::STARTED))) {
                            [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.STOPPING).append_1($endingCurrentSongSound.getResource_0()).append_1($this.SONG).appendlong_1($duration).toString_0(), $this, $this.commonStrings.PROCESS)
                            $endingCurrentSongSound.getPlayerP_0().stop_0()
                            $this.waitForStateChange_2($endingCurrentSongSound, $startingCurrentSongSound)
                        } else {
                            [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.ALREADY_ENDED).append_1($this.PLAY).append_1($startingCurrentSongSound.getResource_0()).toString_0(), $this, $this.commonStrings.PROCESS)
                            if ([AvianUtil]::isAvian_0()) {
                                $endingCurrentSongSound.getPlayerP_0().stop_0()
                                $startingCurrentSongSound.getPlayerP_0().stop_0()
                            }
                            $startingCurrentSongSound.getPlayerP_0().start_0()
                        }
                    }
                } else {
                    [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.PLAY).append_1($this.currentSongSound.getResource_0()).append_1($this.SONG).appendlong_1($duration).toString_0(), $this, $this.commonStrings.PROCESS)
                    $this.currentSongSound.getPlayerP_0().start_0()
                }
            }
        } catch {
            $jcaughtN75614 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75614, [Exception])) {
                $e = $jcaughtN75614
            $resource = [StringUtil]::getInstance_0().EMPTY_STRING
            if ((-not [JR]::eq($this.currentSongSound, [NoSound]::getInstance_0()))) {
                $resource = $this.currentSongSound.getResource_0()
            }
            [PreLogUtil]::putOE_4(($this.commonStrings.EXCEPTION_LABEL + $resource), $this, $this.commonStrings.PROCESS, $e)
            } else {
                throw $jcaughtN75614
            }
        }
    }
    [void] waitForStateChange_2($endingCurrentSongSound, $startingCurrentSongSound) {
        while (([JR]::eq($endingCurrentSongSound.getPlayerP_0().getState_0(), [Player]::STARTED))) {
            [PreLogUtil]::put_3($this.WAITING_FOR_MEDIA_TO_END, $this, $this.commonStrings.PROCESS)
            [Thread]::sleep_1(100)
        }
        [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.playerStateUtil.convert_1($endingCurrentSongSound.getPlayerP_0().getState_0())).append_1($this.commonSeps.SPACE).append_1($this.PLAY).append_1($startingCurrentSongSound.getResource_0()).toString_0(), $this, $this.commonStrings.PROCESS)
        $startingCurrentSongSound.getPlayerP_0().start_0()
    }
    [void] stop_0() {
        try {
            $currentSongSound_l = $this.currentSongSound
            if ((-not [JR]::eq($currentSongSound_l, [NoSound]::getInstance_0()))) {
                $this.stopped = $true
                [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.ENDING).append_1($currentSongSound_l.getResource_0()).toString_0(), $this, $this.commonStrings.PROCESS)
                $currentSongSound_l.getPlayerP_0().stop_0()
            }
            $this.timeDelayHelper.setStartTime_1(0)
            [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.commonStrings.END).append_1([StringUtil]::getInstance_0().toString_1($currentSongSound_l)).toString_0(), $this, $this.commonStrings.END)
        } catch {
            $jcaughtN78441 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78441, [Exception])) {
                $e = $jcaughtN78441
            $resource = [StringUtil]::getInstance_0().EMPTY_STRING
            if ((-not [JR]::eq($currentSongSound_l, [NoSound]::getInstance_0()))) {
                $resource = $currentSongSound_l.getResource_0()
            }
            [PreLogUtil]::putOE_4(($this.commonStrings.EXCEPTION_LABEL + $resource), $this, $this.commonStrings.END, $e)
            } else {
                throw $jcaughtN78441
            }
        }
    }
}

class MusicManager_MusicManagerPlayerListener : JObject {
    static [string] $jinterfaces = ' PlayerListener '
    [object] $musicManager = $null

    [void] initFields_MusicManager_MusicManagerPlayerListener() {
    }
        [object] jinit_MusicManager_MusicManagerPlayerListener_1($musicManager_l) {
            $this.jinit_JObject_0()
            $this.initFields_MusicManager_MusicManagerPlayerListener()
            $this.musicManager = $musicManager_l
            return $this
        }
        [void] playerUpdate_3($player, $event_, $eventData) {
            [PreLogUtil]::put_3($event_, $this, $this.musicManager.commonStrings.PROCESS)
            if (((([JR]::eq($event_, [PlayerListener]::END_OF_MEDIA)) -or ([JR]::eq($event_, [PlayerListener]::STOPPED))) -or ([JR]::eq($event_, [PlayerListener]::CLOSED)))) {
                $this.musicManager.reset_0()
            }
        }
}


