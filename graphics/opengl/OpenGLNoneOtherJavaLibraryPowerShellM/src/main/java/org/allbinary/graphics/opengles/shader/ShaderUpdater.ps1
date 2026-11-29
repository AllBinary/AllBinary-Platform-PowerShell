# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader

class ShaderUpdater : JObject {
    [object] $commonStrings = $null
    [object] $rendererStrings = $null
    static [object] $instance = $null

    static ShaderUpdater() {
        [ShaderUpdater]::instance = [ShaderUpdater]::new().jinit_ShaderUpdater_0()
    }

    [void] initFields_ShaderUpdater() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.rendererStrings = [RendererStrings]::getInstance_0()
    }

    [object] jinit_ShaderUpdater_0() {
        $this.jinit_JObject_0()
        $this.initFields_ShaderUpdater()
        return $this
    }
    static [object] getInstance_0() {
        return [ShaderUpdater]::instance
        return $null
    }
    [void] onSurfaceCreated_2($gl, $eglConfig) {
    }
}


