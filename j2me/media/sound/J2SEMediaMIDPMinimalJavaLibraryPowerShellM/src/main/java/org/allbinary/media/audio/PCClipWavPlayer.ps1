# Generated Code Do Not Modify
# package org.allbinary.media.audio

class PCClipWavPlayer : BasicPlayer {
    static [string] $jinterfaces = ' LineListener '
    [object] $logUtil = $null
    [object] $audioInputStream = $null
    [object] $clip = $null

    [void] initFields_PCClipWavPlayer() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_PCClipWavPlayer_1($inputStream) {
        $this.jinit_BasicPlayer_0()
        $this.initFields_PCClipWavPlayer()
        $audioInputStream_l = [AudioInputStream]::new().jinit_AudioInputStream_3([ByteArrayInputStream]::new().jinit_ByteArrayInputStream_1([NullUtil]::getInstance_0().NULL_BYTE_ARRAY), [NullAudioFormat]::NULL_AUDIO_FORMAT, 0)
        $clip_l = [NullClip]::new().jinit_NullClip_0()
        try {
            $audioInputStream_l = [AudioSystem]::getAudioInputStream_1($inputStream)
            $clip_l = $this.create_1($audioInputStream_l)
            if (([JR]::isNull($clip_l))) {
                $this.logUtil.put_4('Clip was null', $this, $this.commonStrings.CONSTRUCTOR, [Exception]::new().jinit_Exception_0())
                throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
            }
        } catch {
            $jcaughtN83028 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN83028, [Exception])) {
                $e = $jcaughtN83028
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.CONSTRUCTOR, $e)
            } else {
                throw $jcaughtN83028
            }
        }
        $this.audioInputStream = $audioInputStream_l
        $this.clip = $clip_l
        return $this
    }
    [void] close_0() {
        [MusicThreadPool]::getInstance_0().runTask_1([PCClipWavPlayer_PCClipWavPlayer_Anon_close_1]::new().jinit_PCClipWavPlayer_PCClipWavPlayer_Anon_close_1_1($this))
    }
    [void] close2_0() {
        $this.clip.drain_0()
        $this.clip.flush_0()
        $this.clip.close_0()
    }
    [object] getContentType_0() {
        return [StringUtil]::getInstance_0().EMPTY_STRING
        return $null
    }
    [void] start_0() {
        [MusicThreadPool]::getInstance_0().runTask_1([PCClipWavPlayer_PCClipWavPlayer_Anon_start_1]::new().jinit_PCClipWavPlayer_PCClipWavPlayer_Anon_start_1_1($this))
    }
    [void] start2_0() {
        $this.clip.setFramePosition_1(0)
        $this.clip.loop_1($this.getLoopCount_0())
        $this.clip.start_0()
        ([BasicPlayer]$this).start_0()
    }
    [object] create_1($audioInputStream_l) {
        $clip_l = [AudioSystem]::getClip_0()
        $clip_l.addLineListener_1($this)
        $clip_l.open_1($audioInputStream_l)
        return $clip_l
        return $null
    }
    [void] stop_0() {
        [MusicThreadPool]::getInstance_0().runTask_1([PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1]::new().jinit_PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1_1($this))
    }
    [void] stop2_0() {
        $this.clip.stop_0()
        ([BasicPlayer]$this).stop_0()
    }
    [object] getControl_1($controlType) {
        return [NullControl]::new().jinit_NullControl_0()
        return $null
    }
    [object] getControls_0() {
        return [object[]]::new(0)
        return $null
    }
    [void] setVolume_2($leftVolume, $rightVolume) {
        $this.setVolumeF_1([JR]::f32(([JR]::f32($leftVolume)) / [JR]::f32(100.0)))
    }
    [object] getVolume_0() {
        $masterGainFloatControl = $this.clip.getControl_1([FloatControl]::Type.MASTER_GAIN)
        return [JR]::f32([JMath]::pow_2([JR]::f32(10.0), ($masterGainFloatControl.getValue_0() / [JR]::f32(20.0))))
        return $null
    }
    [void] setVolumeF_1($volume) {
        if ((($volume -lt [JR]::f32(0.0)) -or ($volume -gt [JR]::f32(1.0)))) {
            throw [JR]::throwable([IllegalArgumentException]::new().jinit_IllegalArgumentException_1(('Volume: ' + [JR]::floatString($volume))))
        }
        $masterGainFloatControl = $this.clip.getControl_1([FloatControl]::Type.MASTER_GAIN)
        $masterGainFloatControl.setValue_1([JR]::f32([JR]::f32(20.0) * [JR]::f32([JMath]::log10_1($volume))))
    }
    [object] getDuration_0() {
        return [JR]::ldiv($this.clip.getMicrosecondLength_0(), 1000L)
        return $null
    }
    [void] update_1($event_) {
        if ($event_.getType_0().equals_1([LineEvent]::Type.STOP)) {
            $size = $this.listenersList.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $listener = $this.listenersList.get_1($size)
                $listener.playerUpdate_3($this, [PlayerListener]::END_OF_MEDIA, $null)
            }
        }
    }
}

class PCClipWavPlayer_PCClipWavPlayer_Anon_close_1 : ARunnable {
    [object] $jouter = $null

    [void] initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_close_1() {
    }
        [object] jinit_PCClipWavPlayer_PCClipWavPlayer_Anon_close_1_1($jouter_l) {
            $this.jinit_ARunnable_0()
            $this.initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_close_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] run_0() {
            try {
                $this.jouter.close2_0()
            } catch {
                $jcaughtN85566 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN85566, [Exception])) {
                    $e = $jcaughtN85566
                [PreLogUtil]::putOE_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.PROCESS, $e)
                } else {
                    throw $jcaughtN85566
                }
            }
        }
}

class PCClipWavPlayer_PCClipWavPlayer_Anon_start_1 : ARunnable {
    [object] $jouter = $null

    [void] initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_start_1() {
    }
        [object] jinit_PCClipWavPlayer_PCClipWavPlayer_Anon_start_1_1($jouter_l) {
            $this.jinit_ARunnable_0()
            $this.initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_start_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] run_0() {
            try {
                $this.jouter.start2_0()
            } catch {
                $jcaughtN85838 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN85838, [Exception])) {
                    $e = $jcaughtN85838
                [PreLogUtil]::putOE_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.PROCESS, $e)
                } else {
                    throw $jcaughtN85838
                }
            }
        }
}

class PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1 : ARunnable {
    [object] $jouter = $null

    [void] initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1() {
    }
        [object] jinit_PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1_1($jouter_l) {
            $this.jinit_ARunnable_0()
            $this.initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1()
            $this.jouter = $jouter_l
            return $this
        }
        [void] run_0() {
            try {
                $this.jouter.stop2_0()
            } catch {
                $jcaughtN86110 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN86110, [Exception])) {
                    $e = $jcaughtN86110
                [PreLogUtil]::putOE_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.PROCESS, $e)
                } else {
                    throw $jcaughtN86110
                }
            }
        }
}


