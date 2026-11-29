# Generated Code Do Not Modify
# package org.allbinary.media.audio

class AllBinaryMediaManager : JObject {
    static [object] $THIS = 'AllBinaryMediaManagerNoMediaMIDP1'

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
    static [object] createPlayerFromInputStream_2($stream, $type) {
        $logUtil = [LogUtil]::getInstance_0()
        $commonString = [CommonStrings]::getInstance_0()
        $logUtil.putF_3($commonString.START, [AllBinaryMediaManager]::THIS, 'creatPlayer(InputStream)')
        return [NoPlayer]::NO_PLAYER
        return $null
    }
    static [object] createPlayer_1($locator) {
        $logUtil = [LogUtil]::getInstance_0()
        $commonString = [CommonStrings]::getInstance_0()
        $logUtil.putF_3($commonString.START, [AllBinaryMediaManager]::THIS, 'creatPlayer(locator)')
        return [NoPlayer]::NO_PLAYER
        return $null
    }
    static [void] playTone_3($frequency, $time, $volume) {
    }
    static [object] getSupportedContentTypes_1($protocol) {
        return [StringUtil]::getInstance_0().getArrayInstance_0()
        return $null
    }
    static [object] getSupportedProtocols_1($content_type) {
        return [StringUtil]::getInstance_0().getArrayInstance_0()
        return $null
    }
}


