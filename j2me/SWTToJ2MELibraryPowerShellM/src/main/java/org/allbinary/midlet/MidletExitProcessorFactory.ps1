# Generated Code Do Not Modify
# package org.allbinary.midlet

class MidletExitProcessorFactory : JObject {
    static [object] $instance = $null

    static MidletExitProcessorFactory() {
        [MidletExitProcessorFactory]::instance = [MidletExitProcessorFactory]::new().jinit_MidletExitProcessorFactory_0()
    }

    [void] initFields_MidletExitProcessorFactory() {
    }

    [object] jinit_MidletExitProcessorFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_MidletExitProcessorFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [MidletExitProcessorFactory]::instance
        return $null
    }
    [object] getExitInstance_1($midlet) {
        if (([AppletUtil]::isAppletLoader_1($midlet) -or [J2MEUtil]::isJ2ME_0())) {
            return [Processor]::getInstance_0()
        } else {
            return [MidletExitProcessor]::new().jinit_MidletExitProcessor_1($midlet)
        }
        return $null
    }
}


