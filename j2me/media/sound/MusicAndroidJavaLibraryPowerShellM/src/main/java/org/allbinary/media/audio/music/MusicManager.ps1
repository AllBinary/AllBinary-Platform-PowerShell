# Generated Code Do Not Modify
# package org.allbinary.media.audio.music

class MusicManager : JObject {
    [object] $PLAY = $null
    [object] $FOR = $null
    [object] $commonStrings = $null
    [object] $musicStrings = $null
    [object] $commonStateStrings = $null
    [object] $basicArrayListUtil = $null
    [object] $resourceUtil = $null
    [object] $androidServicesUtil = $null
    [object] $gameTickTimeDelayHelper = $null
    [object] $timeDelayHelper = $null
    [object] $timeDelayHelper2 = $null
    [object] $songList = $null
    [object] $currentSongSound = $null
    [object] $nextSongSound = $null
    [object] $leftVolume = 0
    [object] $rightVolume = 0
    [object] $musicServiceClass = $null
    [object] $currentIntent = $null

    [void] initFields_MusicManager() {
        $this.PLAY = 'Play '
        $this.FOR = ' for: '
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.musicStrings = [MusicStrings]::getInstance_0()
        $this.commonStateStrings = [CommonStateStrings]::getInstance_0()
        $this.basicArrayListUtil = [BasicArrayListUtil]::getInstance_0()
        $this.resourceUtil = [ResourceUtil]::getInstance_0()
        $this.androidServicesUtil = [AndroidServicesUtil]::getInstance_0()
        $this.gameTickTimeDelayHelper = [GameTickTimeDelayHelperFactory]::getInstance_0()
        $this.timeDelayHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(0)
        $this.timeDelayHelper2 = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(1200)
        $this.currentSongSound = [NoSound]::getInstance_0()
        $this.nextSongSound = [NoSound]::getInstance_0()
        $this.leftVolume = 100
        $this.rightVolume = 100
    }
    [object] jinit_MusicManager_2($musicServiceClass_l, $songList_l) {
        $this.jinit_JObject_0()
        $this.initFields_MusicManager()
        [PreLogUtil]::put_3(($this.commonStateStrings.CONTEXT + [JR]::str($this.resourceUtil.getContext_0())), $this, $this.commonStrings.CONSTRUCTOR)
        $this.musicServiceClass = $musicServiceClass_l
        $this.currentIntent = [Intent]::new().jinit_Intent_2($this.resourceUtil.getContext_0(), $musicServiceClass_l)
        $this.songList = $songList_l
        return $this
    }
    [void] nextSong_3($nextSongSound_l, $leftVolume_l, $rightVolume_l) {
        if (([JR]::isNull($nextSongSound_l))) {
            $nextSongSound_l = [NoSound]::getInstance_0()
        }
        $this.nextSongSound = $nextSongSound_l
        $this.leftVolume = $leftVolume_l
        $this.rightVolume = $rightVolume_l
        $this.reset_0()
    }
    [void] reset_0() {
        $this.timeDelayHelper.delay = 0
    }
    [void] process_0() {
        if (($this.songList.size_0() -eq 0)) {
            return
        }
        if ($this.timeDelayHelper.isTime_1($this.gameTickTimeDelayHelper.startTime)) {
            $this.startNewSong_0()
            return
        }
        if ($this.timeDelayHelper2.isTime_1($this.gameTickTimeDelayHelper.startTime)) {
            if ($this.androidServicesUtil.isServiceRunning_1($this.musicServiceClass.getName_0())) {
            } else {
                $this.startNewSong_0()
            }
        }
    }
    [void] show_0() {
        $index = $this.songList.size_0()
        for (; ((--$index) -ge 0); ) {
            $sound = $this.songList.get_1($index)
            $duration = [long]($sound.getDuration_0())
            [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.PLAY).append_1($sound.getResource_0()).append_1($this.FOR).appendlong_1($duration).toString_0(), $this, $this.commonStrings.PROCESS)
        }
    }
    [void] startNewSong_0() {
        try {
            $this.resourceUtil.getContext_0().stopService_1($this.currentIntent)
            if (([JR]::eq($this.nextSongSound, [NoSound]::getInstance_0()))) {
                $this.currentSongSound = $this.basicArrayListUtil.getRandom_1($this.songList)
            } else {
                $this.currentSongSound = $this.nextSongSound
                $this.nextSongSound = [NoSound]::getInstance_0()
            }
            $duration = [JR]::d2l($this.currentSongSound.getDuration_0())
            [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.PLAY).append_1($this.currentSongSound.getResource_0()).append_1($this.FOR).appendlong_1($duration).toString_0(), $this, $this.commonStrings.PROCESS)
            $this.timeDelayHelper.delay = [JR]::i32($duration)
            $this.currentIntent.putExtra_2($this.musicStrings.SONG_EXTRA, $this.resourceUtil.getResourceId_1($this.currentSongSound.getResource_0()).intValue_0())
            $this.currentIntent.putExtra_2($this.musicStrings.LEFT_VOLUME, $this.leftVolume)
            $this.currentIntent.putExtra_2($this.musicStrings.RIGHT_VOLUME, $this.rightVolume)
            $this.resourceUtil.getContext_0().startService_1($this.currentIntent)
        } catch {
            $jcaughtN71691 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71691, [Exception])) {
                $e = $jcaughtN71691
            $resource = [StringUtil]::getInstance_0().EMPTY_STRING
            if ((-not [JR]::isNull($this.currentSongSound))) {
                $resource = $this.currentSongSound.getResource_0()
            }
            [PreLogUtil]::putOE_4(($this.commonStrings.EXCEPTION_LABEL + $resource), $this, $this.commonStrings.PROCESS, $e)
            } else {
                throw $jcaughtN71691
            }
        }
    }
    [void] stop_0() {
        $this.resourceUtil.getContext_0().stopService_1($this.currentIntent)
    }
    static [void] pause_2($activity, $musicServiceClass_l) {
        $commonStateStrings_l = [CommonStateStrings]::getInstance_0()
        $musicPauseIntent = [Intent]::new().jinit_Intent_2($activity, $musicServiceClass_l)
        $musicPauseIntent.putExtra_2($commonStateStrings_l.ON_START_COMMAND, 1)
        $activity.startService_1($musicPauseIntent)
    }
    static [void] resume_2($activity, $musicServiceClass_l) {
        if ([AndroidServicesUtil]::getInstance_0().isServiceRunning_1($musicServiceClass_l.getName_0())) {
            $commonStateStrings_l = [CommonStateStrings]::getInstance_0()
            $musicResumeIntent = [Intent]::new().jinit_Intent_2($activity, $musicServiceClass_l)
            $musicResumeIntent.putExtra_2($commonStateStrings_l.ON_START_COMMAND, 2)
            $activity.startService_1($musicResumeIntent)
        }
    }
}


