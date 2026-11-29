# Generated Code Do Not Modify
# package org.allbinary.emulator.swt

class SWTProcessor : JObject {
    [object] $runnable = $null
    static [object] $instance = $null

    static SWTProcessor() {
        [SWTProcessor]::instance = [SWTProcessor]::new().jinit_SWTProcessor_0()
    }

    [void] initFields_SWTProcessor() {
        $this.runnable = [NullRunnable]::getInstance_0()
    }

    [object] jinit_SWTProcessor_0() {
        $this.jinit_JObject_0()
        $this.initFields_SWTProcessor()
        return $this
    }
    static [object] getInstance_0() {
        return [SWTProcessor]::instance
        return $null
    }
    [void] process_1($display) {
        $display.sleep_0()
    }
}


