# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable.screen

class ScreenRepaintProcessorFactory : JObject {
    static [object] $instance = $null

    static ScreenRepaintProcessorFactory() {
        [ScreenRepaintProcessorFactory]::instance = [ScreenRepaintProcessorFactory]::new().jinit_ScreenRepaintProcessorFactory_0()
    }

    [void] initFields_ScreenRepaintProcessorFactory() {
    }
    static [object] getInstance_0() {
        return [ScreenRepaintProcessorFactory]::instance
        return $null
    }
    [object] jinit_ScreenRepaintProcessorFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ScreenRepaintProcessorFactory()
        return $this
    }
    [object] create_1($displayable) {
        if ((-not [J2MEUtil]::isJ2ME_0())) {
            return [ScreenRepaintProcessor]::new().jinit_ScreenRepaintProcessor_1($displayable)
        } else {
            return [Processor]::getInstance_0()
        }
        return $null
    }
}


