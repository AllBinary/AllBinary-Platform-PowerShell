# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader

class CompositeShaderUpdater : ShaderUpdater {
    [object] $commonSeps = $null
    static [object] $instanceC = $null

    static CompositeShaderUpdater() {
        [CompositeShaderUpdater]::instanceC = [CompositeShaderUpdater]::new().jinit_CompositeShaderUpdater_4([StringUtil]::getInstance_0().getArrayInstance_0(), [StringUtil]::getInstance_0().getArrayInstance_0(), [StringUtil]::getInstance_0().getArrayInstance_0(), [NullUtil]::getInstance_0().NULL_INT_ARRAY)
    }

    [void] initFields_CompositeShaderUpdater() {
        $this.commonSeps = [CommonSeps]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [CompositeShaderUpdater]::instanceC
        return $null
    }
    [object] jinit_CompositeShaderUpdater_4($uniformBlockArray, $uniformArray, $attributeArray, $attributeHandleArray) {
        $this.jinit_ShaderUpdater_0()
        $this.initFields_CompositeShaderUpdater()
        return $this
    }
    [void] onSurfaceCreated_3($gl, $eglConfig, $programHandle) {
    }
    [void] onSurfaceDestroyed_1($gl) {
    }
}


