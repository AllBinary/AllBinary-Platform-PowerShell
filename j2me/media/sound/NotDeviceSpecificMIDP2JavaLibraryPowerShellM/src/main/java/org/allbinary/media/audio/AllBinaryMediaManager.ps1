# Generated Code Do Not Modify
# package org.allbinary.media.audio

class AllBinaryMediaManager : JObject {
    static [object] $THIS = 'AllBinaryMediaManagerNoMIPD2'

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
        if ([Features]::getInstance_0().isFeature_1([GameFeatureFactory]::getInstance_0().SOUND)) {
            if (([TsUtil]::getInstance_0().compareTo_2($resource, [Manager]::TONE_DEVICE_LOCATOR) -eq 0)) {
                return [Manager]::createPlayer_1($resource)
            } else {
                $inputStream = [ResourceUtil]::getInstance_0().getResourceAsStream_1($resource)
                return [MIDPUtil]::getInstance_0().createPlayerFromInputStream_2($inputStream, [AudioContentTypeDataFactory]::getInstance_0().MIME_AUDIO_WAV.getName_0())
            }
        } else {
            return [NoPlayer]::NO_PLAYER
        }
        return $null
    }
    static [void] playTone_3($frequency, $time, $volume) {
        if ([Features]::getInstance_0().isFeature_1([GameFeatureFactory]::getInstance_0().SOUND)) {
            [Manager]::playTone_3($frequency, $time, $volume)
        }
    }
}


