# Generated Code Do Not Modify
# package org.allbinary.media.audio

class AllBinaryMediaManagerShutdown : JObject {
    static [object] $instance = $null

    static AllBinaryMediaManagerShutdown() {
        [AllBinaryMediaManagerShutdown]::instance = [AllBinaryMediaManagerShutdown]::new().jinit_AllBinaryMediaManagerShutdown_0()
    }

    [void] initFields_AllBinaryMediaManagerShutdown() {
    }

    [object] jinit_AllBinaryMediaManagerShutdown_0() {
        $this.jinit_JObject_0()
        $this.initFields_AllBinaryMediaManagerShutdown()
        return $this
    }
    static [void] shutdown_1($soundsFactoryInterface) {
        $logUtil = [LogUtil]::getInstance_0()
        $commonStrings = [CommonStrings]::getInstance_0()
        $logUtil.putF_3($commonStrings.START, [AllBinaryMediaManagerShutdown]::instance, 'shutdown')
        [AllBinaryMediaManager]::shutdown_1($soundsFactoryInterface)
    }
}


