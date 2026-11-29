# Generated Code Do Not Modify
# package org.allbinary.canvas

class FullScreenUtil : JObject {
    static [object] $instance = $null

    static FullScreenUtil() {
        [FullScreenUtil]::instance = [FullScreenUtil]::new().jinit_FullScreenUtil_0()
    }

    [void] initFields_FullScreenUtil() {
    }

    [object] jinit_FullScreenUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_FullScreenUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [FullScreenUtil]::instance
        return $null
    }
    [void] initOnRun_2($fullScreenInterface, $commandListener) {
        ($fullScreenInterface).waitOnNotify_1(0)
        if ((-not [JR]::isNull($commandListener))) {
            $this.init_1($fullScreenInterface)
        }
    }
    [void] init_1($fullScreenInterface) {
        $mainFeatureFactory = [MainFeatureFactory]::getInstance_0()
        $features = [Features]::getInstance_0()
        if ($features.isFeature_1($mainFeatureFactory.FULL_SCREEN)) {
            $fullScreenInterface.setFullScreenMode_1($true)
        } else {
            $fullScreenInterface.setFullScreenMode_1($false)
        }
    }
    [object] isScreenChange_1($isFullScreen) {
        $mainFeatureFactory = [MainFeatureFactory]::getInstance_0()
        $features = [Features]::getInstance_0()
        if (($features.isFeature_1($mainFeatureFactory.FULL_SCREEN) -ne $isFullScreen)) {
            return $true
        }
        return $false
        return $null
    }
    [object] isScreenChangeCanvas_1($fullScreenInterface) {
        return $this.isScreenChange_1($fullScreenInterface.isFullScreenMode_0())
        return $null
    }
}


