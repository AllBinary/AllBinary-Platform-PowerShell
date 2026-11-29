# Generated Code Do Not Modify
# package org.allbinary.media.audio

class AllBinaryMediaManager : JObject {
    static [object] $THIS = 'AllBinaryMediaManagerPC'
    static [object] $CREATE_PLAYER = 'createPlayer'

    [void] initFields_AllBinaryMediaManager() {
    }
    [object] jinit_AllBinaryMediaManager_0() {
        $this.jinit_JObject_0()
        $this.initFields_AllBinaryMediaManager()
        return $this
    }
    static [object] isMuted_0() {
        return $false
        return $null
    }
    static [void] setMuted_1($aMuted) {
    }
    static [object] update_0() {
        return $true
        return $null
    }
    static [void] init_1($soundsFactoryInterface) {
        $logUtil = [LogUtil]::getInstance_0()
        $commonString = [CommonStrings]::getInstance_0()
        $logUtil.putF_3($commonString.START, [AllBinaryMediaManager]::THIS, $commonString.INIT)
        [ProgressCanvasFactory]::getInstance_0().addNormalPortion_2(50, 'Media Manager')
        [Sounds]::new().jinit_Sounds_1($soundsFactoryInterface).init_0()
    }
    static [void] shutdown_1($soundsFactoryInterface) {
        [Sounds]::new().jinit_Sounds_1($soundsFactoryInterface).stopAll_0()
        [Sounds]::new().jinit_Sounds_1($soundsFactoryInterface).closeAll_0()
        [TsUtil]::getInstance_0().gc_0()
    }
    static [object] createPlayer_1($resource) {
        if ($resource.startsWith_1([Manager]::TONE_DEVICE_LOCATOR)) {
            return [AllBinaryMediaManager]::createPlayerFromInputStream_2([ByteArrayInputStream]::new().jinit_ByteArrayInputStream_1([NullUtil]::getInstance_0().NULL_BYTE_ARRAY), [AudioContentTypeDataFactory]::getInstance_0().MIME_AUDIO_TONE.getName_0())
        } elseif ([Features]::getInstance_0().isFeature_1([GameFeatureFactory]::getInstance_0().SOUND)) {
            try {
                $inputStream = [ResourceUtil]::getInstance_0().getResourceAsStream_1($resource)
                $bufferedInputStream = [BufferedInputStream]::new().jinit_BufferedInputStream_1($inputStream)
                return [PCClipWavPlayer]::new().jinit_PCClipWavPlayer_1($bufferedInputStream)
            } catch {
                $jcaughtN76892 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN76892, [Exception])) {
                    $e = $jcaughtN76892
                $logUtil = [LogUtil]::getInstance_0()
                $commonString = [CommonStrings]::getInstance_0()
                $logUtil.put_4($commonString.EXCEPTION, [AllBinaryMediaManager]::THIS, [AllBinaryMediaManager]::CREATE_PLAYER, $e)
                return [NoPlayer]::NO_PLAYER
                } else {
                    throw $jcaughtN76892
                }
            }
        } else {
            return [NoPlayer]::NO_PLAYER
        }
        return $null
    }
    static [object] createPlayerFromInputStream_2($stream, $type) {
        throw [JR]::throwable([MediaException]::new().jinit_MediaException_1('No Impl'))
        return $null
    }
    static [void] playTone_3($frequency, $time, $volume) {
        throw [JR]::throwable([MediaException]::new().jinit_MediaException_1('No Impl'))
    }
    static [object] isInitialized_0() {
        return $true
        return $null
    }
}


