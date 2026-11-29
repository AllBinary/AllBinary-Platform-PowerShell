# Generated Code Do Not Modify
# package org.allbinary.emulator

class InitEmulatorFactory : JObject {
    [object] $initEmulator = $false
    static [object] $instance = $null

    static InitEmulatorFactory() {
        [InitEmulatorFactory]::instance = [InitEmulatorFactory]::new().jinit_InitEmulatorFactory_0()
    }

    [void] initFields_InitEmulatorFactory() {
        $this.initEmulator = $false
    }

    [object] jinit_InitEmulatorFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_InitEmulatorFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [InitEmulatorFactory]::instance
        return $null
    }
    [void] setInitEmulator_1($initEmulator_l) {
        $this.initEmulator = $initEmulator_l
    }
    [object] isInitEmulator_0() {
        return $this.initEmulator
        return $null
    }
}


