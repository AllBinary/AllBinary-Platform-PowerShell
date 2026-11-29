# Generated Code Do Not Modify
# package org.allbinary.media.audio

class AndroidMediaPlayerWrapperListener : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $androidMediaPlayerWrapper = $null
    [object] $mOnBufferingUpdateListener = $null
    [object] $mOnPreparedListener = $null
    [object] $mOnErrorListener = $null
    [object] $mOnCompletionListener = $null

    [void] initFields_AndroidMediaPlayerWrapperListener() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.androidMediaPlayerWrapper = [AndroidMediaPlayerWrapper]::NULL_ANDROID_MEDIA_PLAYER_WRAPPER
        $this.mOnBufferingUpdateListener = [AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener]::new().jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener_1($this)
        $this.mOnPreparedListener = [AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener]::new().jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener_1($this)
        $this.mOnErrorListener = [AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener]::new().jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener_1($this)
        $this.mOnCompletionListener = [AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener]::new().jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener_1($this)
    }
    [object] jinit_AndroidMediaPlayerWrapperListener_1($androidMediaPlayerWrapper_l) {
        $this.jinit_JObject_0()
        $this.initFields_AndroidMediaPlayerWrapperListener()
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
            $this.androidMediaPlayerWrapper = $androidMediaPlayerWrapper_l
            $mediaPlayer = $androidMediaPlayerWrapper_l.getMediaPlayer_0()
            $mediaPlayer.setOnCompletionListener_1($this.mOnCompletionListener)
            $mediaPlayer.setOnBufferingUpdateListener_1($this.mOnBufferingUpdateListener)
            $mediaPlayer.setOnPreparedListener_1($this.mOnPreparedListener)
            $mediaPlayer.setOnErrorListener_1($this.mOnErrorListener)
        } catch {
            $jcaughtN71547 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71547, [Exception])) {
                $e = $jcaughtN71547
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.CONSTRUCTOR, $e)
            } else {
                throw $jcaughtN71547
            }
        }
        return $this
    }
}

class AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener : JObject {
    static [string] $jinterfaces = ' MediaPlayer_OnBufferingUpdateListener '

    [void] initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener() {
    }

    [object] jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener_0() {
        $this.jinit_JObject_0()
        $this.initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener()
        return $this
    }
        [void] onBufferingUpdate_2($mediaPlayer, $i) {
        }
}

class AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener : JObject {
    static [string] $jinterfaces = ' MediaPlayer_OnPreparedListener '

    [void] initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener() {
    }

    [object] jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener_0() {
        $this.jinit_JObject_0()
        $this.initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener()
        return $this
    }
        [void] onPrepared_1($mp) {
        }
}

class AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener : JObject {
    static [string] $jinterfaces = ' MediaPlayer_OnErrorListener '

    [void] initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener() {
    }

    [object] jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener_0() {
        $this.jinit_JObject_0()
        $this.initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener()
        return $this
    }
        [object] onError_3($mp, $what, $extra) {
            return $false
            return $null
        }
}

class AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener : JObject {
    static [string] $jinterfaces = ' MediaPlayer_OnCompletionListener '

    [void] initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener() {
    }

    [object] jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener_0() {
        $this.jinit_JObject_0()
        $this.initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener()
        return $this
    }
        [void] onCompletion_1($mp) {
        }
}

class AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener : AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener {
    [object] $ON_BUFFERING_UPDATE = $null
    [object] $androidMediaPlayerWrapperListener = $null

    [void] initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener() {
            $this.ON_BUFFERING_UPDATE = 'onBufferingUpdate()'
    }
        [object] jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener_1($androidMediaPlayerWrapperListener_l) {
            $this.jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener_0()
            $this.initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener()
            $this.androidMediaPlayerWrapperListener = $androidMediaPlayerWrapperListener_l
            return $this
        }
        [void] onBufferingUpdate_2($mediaPlayer, $i) {
            $logUtil = [LogUtil]::getInstance_0()
            $logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Update buffer: ').appendint_1($i).append_1('%').toString_0(), $this, $this.ON_BUFFERING_UPDATE)
            $this.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update_1([PlayerListener]::DEVICE_UNAVAILABLE)
        }
}

class AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener : AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener {
    [object] $ON_PREPARE = $null
    [object] $androidMediaPlayerWrapperListener = $null

    [void] initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener() {
            $this.ON_PREPARE = 'onPrepare()'
    }
        [object] jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener_1($androidMediaPlayerWrapperListener_l) {
            $this.jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener_0()
            $this.initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener()
            $this.androidMediaPlayerWrapperListener = $androidMediaPlayerWrapperListener_l
            return $this
        }
        [void] onPrepared_1($mp) {
            $logUtil = [LogUtil]::getInstance_0()
            $commonStrings = [CommonStrings]::getInstance_0()
            $logUtil.putF_3($commonStrings.START, $this, $this.ON_PREPARE)
            $this.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update_1([PlayerListener]::DEVICE_AVAILABLE)
        }
}

class AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener : AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener {
    [object] $ON_ERROR = $null
    [object] $androidMediaPlayerWrapperListener = $null

    [void] initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener() {
            $this.ON_ERROR = 'onError()'
    }
        [object] jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener_1($androidMediaPlayerWrapperListener_l) {
            $this.jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener_0()
            $this.initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener()
            $this.androidMediaPlayerWrapperListener = $androidMediaPlayerWrapperListener_l
            return $this
        }
        [object] onError_3($mp, $what, $extra) {
            $logUtil = [LogUtil]::getInstance_0()
            $logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1([CommonLabels]::getInstance_0().START_LABEL).append_1('What: ').appendint_1($what).append_1(' Extra: ').appendint_1($extra).toString_0(), $this, $this.ON_ERROR)
            $this.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update_1([PlayerListener]::ERROR)
            return $true
            return $null
        }
}

class AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener : AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener {
    [object] $ON_COMPLETE = $null
    [object] $androidMediaPlayerWrapperListener = $null

    [void] initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener() {
            $this.ON_COMPLETE = 'onComplete()'
    }
        [object] jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener_1($androidMediaPlayerWrapperListener_l) {
            $this.jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener_0()
            $this.initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener()
            $this.androidMediaPlayerWrapperListener = $androidMediaPlayerWrapperListener_l
            return $this
        }
        [void] onCompletion_1($mp) {
            $logUtil = [LogUtil]::getInstance_0()
            $commonStrings = [CommonStrings]::getInstance_0()
            $logUtil.putF_3($commonStrings.START, $this, $this.ON_COMPLETE)
            $this.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update_1([PlayerListener]::END_OF_MEDIA)
        }
}


