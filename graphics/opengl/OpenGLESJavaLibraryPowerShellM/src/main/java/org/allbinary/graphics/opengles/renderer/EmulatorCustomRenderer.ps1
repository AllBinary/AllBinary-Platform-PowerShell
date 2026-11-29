# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.renderer

class EmulatorCustomRenderer : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $renderStrings = $null

    [void] initFields_EmulatorCustomRenderer() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.renderStrings = [RendererStrings]::getInstance_0()
    }

    [object] jinit_EmulatorCustomRenderer_0() {
        $this.jinit_JObject_0()
        $this.initFields_EmulatorCustomRenderer()
        return $this
    }
    [void] onSurfaceCreated_2($gl, $eglConfig) {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.renderStrings.ON_SURFACE_CREATED)
        $initEmulatorFactory = [InitEmulatorFactory]::getInstance_0()
        if ((-not $initEmulatorFactory.isInitEmulator_0())) {
            try {
                $WAIT_FOR_EMULATOR = 'Waiting on Emulator Initialization'
                while ((-not $initEmulatorFactory.isInitEmulator_0())) {
                    [PreLogUtil]::put_3($WAIT_FOR_EMULATOR, $this, $this.renderStrings.ON_SURFACE_CREATED)
                    [Thread]::sleep_1(180)
                }
            } catch {
                $jcaughtN71318 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN71318, [Exception])) {
                    $e = $jcaughtN71318
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.renderStrings.ON_SURFACE_CREATED, $e)
                } else {
                    throw $jcaughtN71318
                }
            }
        }
    }
}


