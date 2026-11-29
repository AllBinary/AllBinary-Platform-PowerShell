# Generated Code Do Not Modify
# package org.allbinary.graphics

class ScreenCaptureFactory : JObject {
    static [object] $instance = $null

    static ScreenCaptureFactory() {
        [ScreenCaptureFactory]::instance = [ScreenCaptureNoneFactory]::getInstance_0()
    }

    [void] initFields_ScreenCaptureFactory() {
    }

    [object] jinit_ScreenCaptureFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ScreenCaptureFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [ScreenCaptureFactory]::instance
        return $null
    }
}


