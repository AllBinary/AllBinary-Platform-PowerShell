# Generated Code Do Not Modify
# package org.allbinary.emulator.swt

class SWTRunnableProcessor : SWTProcessor {
    static [object] $instanceR = $null

    static SWTRunnableProcessor() {
        [SWTRunnableProcessor]::instanceR = [SWTRunnableProcessor]::new().jinit_SWTRunnableProcessor_0()
    }

    [void] initFields_SWTRunnableProcessor() {
    }
    static [object] getInstance_0() {
        return [SWTRunnableProcessor]::instanceR
        return $null
    }
    [object] jinit_SWTRunnableProcessor_0() {
        $this.jinit_SWTProcessor_0()
        $this.initFields_SWTRunnableProcessor()
        return $this
    }
    [void] process_1($display) {
        $this.runnable.run_0()
    }
}


