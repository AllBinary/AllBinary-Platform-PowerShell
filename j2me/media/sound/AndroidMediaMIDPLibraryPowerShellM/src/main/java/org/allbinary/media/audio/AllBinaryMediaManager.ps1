# Generated Code Do Not Modify
# package org.allbinary.media.audio

class AllBinaryMediaManager : JObject {
    static [object] $THIS = 'AllBinaryMediaManagerAndroid'
    static [object] $mostUsedTotal = 0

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
        [AllBinaryMediaManager]::shutdown_1($soundsFactoryInterface)
        [ProgressCanvasFactory]::getInstance_0().addNormalPortion_2(50, 'Media Manager')
        [TsUtil]::getInstance_0().gc_0()
        [Sounds]::new().jinit_Sounds_1($soundsFactoryInterface).init_0()
        $logUtil.putF_3($commonString.END, [AllBinaryMediaManager]::THIS, $commonString.INIT)
    }
    static [void] shutdown_1($soundsFactoryInterface) {
        $logUtil = [LogUtil]::getInstance_0()
        $commonString = [CommonStrings]::getInstance_0()
        $logUtil.putF_3($commonString.START, [AllBinaryMediaManager]::THIS, 'shutdown')
        if ($soundsFactoryInterface.isInitialized_0()) {
            [Sounds]::new().jinit_Sounds_1($soundsFactoryInterface).stopAll_0()
            $soundInterfaceArray = $soundsFactoryInterface.getSoundInterfaceArray_0()
            $player = $null
            $player2 = $null
            $androidMediaPlayerWrapper = $null
            $i = 0
            for (; ($i -lt $soundInterfaceArray.Length); $i++) {
                if ((-not [JR]::isNull($soundInterfaceArray[$i]))) {
                    $player = $soundInterfaceArray[$i].getPlayerP_0()
                    if ((-not [JR]::isNull($player))) {
                        $player2 = ($player).getPlayerP_0()
                        if ([JR]::instanceOf($player2, [AndroidMediaPlayerWrapper])) {
                            $androidMediaPlayerWrapper = $player2
                            [MediaPlayerUtil]::getInstance_0().waitForMediaPlayer_1($androidMediaPlayerWrapper.getMediaPlayer_0())
                        } else {
                            throw [JR]::throwable([Exception]::new().jinit_Exception_1(('Unknown Property Player: ' + [JR]::getClass($player).getName_0())))
                        }
                    }
                }
            }
            [Sounds]::new().jinit_Sounds_1($soundsFactoryInterface).closeAll_0()
            [TsUtil]::getInstance_0().gc_0()
            $soundsFactoryInterface.setInitialized_1($false)
            [AllBinaryMediaManager]::mostUsedTotal = 0
        }
        $logUtil.putF_3($commonString.START, [AllBinaryMediaManager]::THIS, 'shutdown')
    }
    static [object] createPlayer_1($resource) {
        [AllBinaryMediaManager]::mostUsedTotal++
        $logUtil = [LogUtil]::getInstance_0()
        if ([Features]::getInstance_0().isFeature_1([GameFeatureFactory]::getInstance_0().SOUND)) {
            try {
                return [AndroidMediaPlayerWrapper]::new().jinit_AndroidMediaPlayerWrapper_1($resource)
            } catch {
                $jcaughtN77132 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN77132, [Exception])) {
                    $e = $jcaughtN77132
                $logUtil.put_4((('Could not create AndroidMediaPlayerWrapper using NoPlayer at ' + [CommonLabels]::getInstance_0().TOTAL_LABEL) + [JR]::str([AllBinaryMediaManager]::mostUsedTotal)), [AllBinaryMediaManager]::THIS, 'createPlayer', $e)
                return [NoPlayer]::NO_PLAYER
                } else {
                    throw $jcaughtN77132
                }
            }
        } else {
            return [NoPlayer]::NO_PLAYER
        }
        return $null
    }
    static [object] createPlayerFromInputStream_2($stream, $type) {
        throw [JR]::throwable([MediaException]::new().jinit_MediaException_1('No Input Stream Player'))
        return $null
    }
    static [void] playTone_3($frequency, $time, $volume) {
        throw [JR]::throwable([MediaException]::new().jinit_MediaException_1('No Tone Player'))
    }
    static [object] isInitialized_0() {
        return $true
        return $null
    }
}


